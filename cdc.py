import psycopg2
from concurrent.futures import ThreadPoolExecutor
import time
import traceback
import em
import getpass
import base64
from cryptography.fernet import Fernet
import datetime
import threading

# Parámetros de conexión a la base bastion (postgres15)
DB_PORT = 5434              # Actualiza según corresponda
DB_NAME = 'replication_db'         # Nombre de la base de datos bastion

# Intervalo de ejecución en segundos (cada N tiempo se consulta por nuevos registros)
SLEEP_INTERVAL = 5  # configurable

MAX_RETRIES = 3  # Número máximo de reintentos
RETRY_INTERVAL = 5  # Tiempo de espera entre reintentos en segundos


def decrypt_password(encrypted_password: str) -> str:
    """Desencripta la contraseña usando Fernet, esperando que el valor esté en formato base64."""
    fernet = Fernet(ENCRYPTION_KEY)
    try:
        # Añadir padding a la cadena base64 para asegurarse de que es válida
        encrypted_password = encrypted_password + '=' * (4 - len(encrypted_password) % 4)
        encrypted_bytes = base64.urlsafe_b64decode(encrypted_password)
        return fernet.decrypt(encrypted_bytes).decode('utf-8')
    except Exception as e:
        print(f"❌ Error al desencriptar la contraseña: {e}")
        return None

def get_bastion_connection():
    """Retorna una nueva conexión a la base de datos bastion con reintentos."""
    retries = 0
    while retries < MAX_RETRIES:
        try:
            return psycopg2.connect(port=DB_PORT, dbname=DB_NAME)
        except psycopg2.OperationalError as e:
            print(f"🔄 Error de conexión a bastion, reintentando... ({retries + 1}/{MAX_RETRIES})")
            retries += 1
            time.sleep(RETRY_INTERVAL)
    raise Exception("❌ No se pudo establecer la conexión con bastion tras varios intentos.")


def get_connection(config):
    """Devuelve una conexión a una base de datos remota con reintentos."""
    retries = 0
    while retries < MAX_RETRIES:
        try:
            return psycopg2.connect(
                host=config['host'],
                port=config['port'],
                dbname=config['database'],
                user=config['db_user'],
                password=config['password']
            )
        except psycopg2.OperationalError as e:
            print(f"🔄 Error de conexión a {config['host']}, reintentando... ({retries + 1}/{MAX_RETRIES})")
            retries += 1
            time.sleep(RETRY_INTERVAL)
    raise Exception(f"❌ No se pudo establecer la conexión con {config['host']} tras varios intentos.")


def parse_array(text):
    """
    Convierte una cadena que representa un arreglo (por ejemplo "{value1, value2}")
    en una lista de valores.
    Si 'text' ya es una lista, simplemente la devuelve.
    """
    if isinstance(text, list):  # Si es ya una lista, no necesitamos hacer nada
        return text
    if isinstance(text, str):
        # Si es una cadena de texto que parece un arreglo
        if text.startswith("{") and text.endswith("}"):
            # Limpiar los caracteres de llaves y dividir por comas
            return text[1:-1].split(",")
    return []


def format_value(value):
    if isinstance(value, (str, datetime.date, datetime.datetime)):  
        return f"'{value}'"  # Agrega comillas a strings y fechas
    elif value is None:
        return "NULL"  # Maneja valores NULL
    return str(value)  # Deja los números sin comillas



def build_condition(keys_text, key_values_text):
    """
    Crea la condición para la consulta WHERE en base a las llaves primarias.
    Usando parámetros de consulta para evitar SQL Injection. \n
    condition_parts: "colx = %s AND colx2 = %s AND ..." \n
    condition_params: list de valores
    """
    keys = parse_array(keys_text)  # Parsear keys (si vienen como una lista en formato de texto)
    key_values = parse_array(key_values_text)  # Parsear key_values (lo mismo que keys)

    condition_parts = []  # Lista que almacenará las partes de la condición WHERE
    condition_params = []  # Lista que almacenará los valores para los parámetros de la consulta
    
    # Iteramos por las claves y valores y construimos la condición
    for key, value in zip(keys, key_values):
        condition_parts.append(f"{key} = %s")  # Cada condición usa %s como marcador para un parámetro
        condition_params.append(value)  # Agregamos el valor correspondiente para el parámetro
    
    # Unimos las partes de la condición con "AND" (si hay múltiples condiciones)
    condition = " AND ".join(condition_parts)

    return condition, condition_params  # Retornamos tanto la condición como los parámetros


def update_replication_status(group_id, status):
    #print('update_replication_status', group_id, ',', status)
    """
    Actualiza el estado de replication_groups para el grupo indicado en bastion.
    status: 0 (inactivo), 1 (en proceso) o 2 (error)
    """
    try:
        conn = get_bastion_connection()
        cur = conn.cursor()
        cur.execute("UPDATE replication_groups SET status = %s WHERE id = %s;", (status, group_id))
        conn.commit()
        cur.close()
        conn.close()
    except Exception as e:
        print(f"Error al actualizar replication_groups para grupo {group_id}: {e}")

def update_replication_tables_status(schema, table, status):
    """
    Actualiza el estado de replication_groups para el grupo indicado en bastion.
    status: 0 (inactivo), 1 (en proceso) o 2 (error)
    """
    try:
        conn = get_bastion_connection()
        cur = conn.cursor()
        cur.execute("UPDATE replication_groups_tables SET status = %s WHERE table_schema = %s and table_name = %s;", (status, schema, table))
        conn.commit()
        cur.close()
        conn.close()
    except Exception as e:
        print(f"Error al actualizar replication_groups para grupo {schema}.{table}: {e}")

def log_error(audit_id=0, error_message="Error desconocido" ):
    """
    Registra el error en la tabla error_log en bastion.
    Se asume que error_log tiene (group_id, error_date, error_message).
    """
    try:
        conn = get_bastion_connection()
        cur = conn.cursor()
        cur.execute(
            "INSERT INTO error_log (audit_log_id, error_date, error_message) VALUES (%s, NOW(), %s);",
            (audit_id, error_message)
        )
        conn.commit()
        cur.close()
        conn.close()
    except Exception as e:
        print(f"Error al registrar el error para grupo {audit_id}: {e}")


def recursive_search(key_value_old, table_name):
    recursive_query = f"""
    WITH RECURSIVE search_log(id, event_type, key_value, key_value_old) AS (
        -- Primer paso: obtener los valores iniciales de la tabla
        SELECT id, event_type, key_value, key_value_old
        FROM audit_log
        WHERE key_value = %s and key_value<>key_value_old and table_name = %s

        UNION ALL
        
        -- Paso recursivo: buscar el valor en key_value_old y continuar la búsqueda
        SELECT al.id, al.event_type, al.key_value, al.key_value_old
        FROM audit_log al
        JOIN search_log sl ON sl.key_value_old @> al.key_value
        WHERE al.key_value IS NOT NULL
    )
    SELECT key_value
    FROM search_log
    ORDER BY id DESC;
    """

    # Lista de valores antiguos (sin comillas adicionales)
    old_values = list(key_value_old)  # Asegurar que sea una lista de Python
    
    # Ejecutar la consulta recursiva en la base de datos de bastión
    bastion_conn = get_bastion_connection()
    bastion_cur = bastion_conn.cursor()
    bastion_cur.execute(recursive_query, (old_values,table_name))
    bastion_result = bastion_cur.fetchall()
    bastion_cur.close()  # CERRAR cursor de bastión
    bastion_conn.close() # CERRAR conexión de bastión inmediatamente tras obtener configuración
    return bastion_result



contador_ejecucion=0
def process_group(group_id, records):
    """
    Procesa todos los registros de audit_log de un mismo grupo en orden.
    Se mantiene una única conexión a cada base de datos (bastion, origen y destino).
    En caso de error se hace rollback y se registra en error_log.
    """
    global contador_ejecucion
    contador_ejecucion += 1

    #print(f"Iniciando procesamiento del grupo {group_id}")

    # 1. Obtener configuración de conexión con UNA SOLA CONEXIÓN AL BASTION
    bastion_conn = get_bastion_connection()
    bastion_cur = bastion_conn.cursor()
    
    query = """
    SELECT 
      rg.source,
      rg.target,
      ds.host AS source_host,
      ds.port AS source_port,
      ds.database AS source_database,
      ds.db_user AS source_user,
      ds.password AS source_password,
      dt.host AS target_host,
      dt.port AS target_port,
      dt.database AS target_database,
      dt.db_user AS target_user,
      dt.password AS target_password
    FROM replication_groups rg
      JOIN db_config ds ON rg.source = ds.id
      JOIN db_config dt ON rg.target = dt.id
    WHERE rg.id = %s;
    """
    
    bastion_cur.execute(query, (group_id,))
    group_conf = bastion_cur.fetchone()

    if not group_conf:
        #print(f"No se encontró configuración para el grupo {group_id}")
        bastion_cur.close()
        bastion_conn.close()
        return

    source_config = {
        'host': group_conf[2],
        'port': group_conf[3],
        'database': group_conf[4],
        'db_user': group_conf[5],
        'password': decrypt_password(group_conf[6])
    }
    target_config = {
        'host': group_conf[7],
        'port': group_conf[8],
        'database': group_conf[9],
        'db_user': group_conf[10],
        'password': decrypt_password(group_conf[11])
    }

    bastion_cur.close()  # CERRAR cursor de bastión
    bastion_conn.close() # CERRAR conexión de bastión inmediatamente tras obtener configuración

    try:
        # 2. ACTUALIZAR ESTADO DEL GRUPO EN UNA SOLA CONEXIÓN AL BASTIÓN
        update_replication_status(group_id, 1)

        # 3. MANTENER UNA ÚNICA CONEXIÓN A DESTINO PARA TODA LA TRANSACCIÓN
        tgt_conn = get_connection(target_config)
        tgt_conn.autocommit = False
        tgt_cursor = tgt_conn.cursor()

        # 4. MANTENER UNA ÚNICA CONEXIÓN A ORIGEN PARA OBTENER DATOS
        src_conn = get_connection(source_config)
        src_cursor = src_conn.cursor()

        processed_audit_ids = []

        for rec in records:
            grp_id, table_name, keys_text, key_values_text, event_type, changed_at, audit_id, key_value_old = rec[:8]
            condition, condition_params = build_condition(keys_text, key_values_text)
            #print(f"========================\nGrupo {group_id} - Procesando registro id {audit_id}: {event_type} en {table_name}")

            if event_type in ('INSERT', 'UPDATE'):
                # 5. MANTENER UNA SOLA CONEXIÓN AL ORIGEN PARA TODOS LOS REGISTROS
                select_query = f"SELECT * FROM {table_name} WHERE {condition};"
                #query_with_values = select_query.format(*condition_params)
                #print('Query with values:', query_with_values)
                #print('select_query',select_query)
                src_cursor.execute(select_query, condition_params)  # ✅ SEGURIDAD: Parámetros protegidos
                row = src_cursor.fetchone()
                
                if row: #si se encontro un registro en origen
                    columns = [desc[0] for desc in src_cursor.description]
                    placeholders = ', '.join(['%s'] * len(columns))  # Crea placeholders para cada valor

                    if event_type == 'INSERT':
                        
                        insert_query = f"INSERT INTO {table_name} ({', '.join(columns)}) VALUES ({placeholders})"
                        #print(f"---------Grupo {group_id} - Ejecutando INSERT en destino: \n{insert_query}  \n registro id:{audit_id} contador_ejecucion:{contador_ejecucion} \n new {key_values_text} \n old {key_value_old}")
                        tgt_cursor.execute(insert_query, row)  # ✅ SEGURIDAD: Paso de valores como parámetro
                        #tgt_conn.commit()
                        
                    elif event_type == 'UPDATE': #si se aplico el insert
                        #Si antes de ejecutarse el cdc se hizo un update a una primaria en un insert no procesado todavia, entonces como no existe ya ese id, no se llevo a cabo el insert y por lo tanto no existira un registro para hace un update.
                        #hay que revisar que exista un id que actualizar y si no, entonces hacer un insert con los datos que estan en row, si por alguna razon se volvio a actualizar una primaria antes de procesar se el insert y el update anterior,
                        #no pasaria nada ya que cuando llegue a un update que si se obtenga ese registro de destino se insertará
                        #Un merge no se puede usar en este caso ya que este actua sobre la primaria y si se hace un update a una llave primaria entonces no actualizaria, sino siempre se insertaria un nuevo registro y eso generaria registros de mas, ya que se conservarian los id anteriores.

                        set_parts = [f"{col} = %s" for col in columns]
                        set_clause = ', '.join(set_parts)
                        old_condition, old_condition_params = build_condition(keys_text, key_value_old)


                        #select_query = f"SELECT * FROM {table_name} WHERE {condition};"
                        #tgt_cursor.execute(select_query, old_condition_params)
                        #row_update = src_cursor.fetchone()
                        #print('row_update',row_update)

                        
                        update_query = f"UPDATE {table_name} SET {set_clause} WHERE {old_condition}"
                        #print(f"---------Grupo {group_id} - Ejecutando UPDATE en destino: \n{update_query} \n registro id:{audit_id} contador_ejecucion:{contador_ejecucion} \n old {key_value_old}")
                        tgt_cursor.execute(update_query, row + tuple(old_condition_params))  # ✅ SEGURIDAD
                        #print('key_values_text',key_values_text)
                        #print('tgt_cursor.rowcount',tgt_cursor.rowcount)
                        
                        



                        # AQUI: Comienza la búsqueda recursiva
                        if tgt_cursor.rowcount <= 0:
                            # 1. Realizar una búsqueda recursiva para encontrar los valores antiguos
                            #print(f"No se encontró el registro para el UPDATE, buscando recursivamente los valores antiguos: {key_value_old}")
                            bastion_result = recursive_search(key_value_old,table_name)

                            if bastion_result:
                                # Construimos las condiciones OR
                                or_conditions = []
                                all_params = []
                                for row_audit_log in bastion_result:
                                    if isinstance(row_audit_log, tuple) and isinstance(row_audit_log[0], list):
                                        row_values = row_audit_log[0]
                                        condition_part = " AND ".join([f"{col} = %s" for col in keys_text])
                                        or_conditions.append(f"({condition_part})")
                                        all_params.extend(row_values)

                                if or_conditions:
                                    full_condition = " OR ".join(or_conditions)

                                    # Para UPDATE
                                    update_query = f"UPDATE {table_name} SET {set_clause} WHERE {full_condition}"
                                    tgt_cursor.execute(update_query, row + tuple(all_params))

                                    if tgt_cursor.rowcount <= 0:
                                        # Hacer INSERT si el UPDATE no afectó filas
                                        insert_query = f"INSERT INTO {table_name} ({', '.join(columns)}) VALUES ({placeholders})"
                                        tgt_cursor.execute(insert_query, row)

                            else:
                                # Si no se encontraron resultados, hacer un INSERT
                                #print(f"No se encontraron valores antiguos para el UPDATE, haciendo un INSERT.")
                                insert_query = f"INSERT INTO {table_name} ({', '.join(columns)}) VALUES ({placeholders})"
                                tgt_cursor.execute(insert_query, row)  # ✅ SEGURIDAD









                            
                #else:
                #    print(f"\nGrupo {group_id} - Registro no Encontrado {audit_id}: {event_type} en {table_name}\n new {key_values_text} \n old {key_value_old}") 


            elif event_type == 'DELETE':
                old_condition, old_condition_params = build_condition(keys_text, key_value_old)
                delete_query = f"DELETE FROM {table_name} WHERE {old_condition};"
                #print(f"Grupo {group_id} - Ejecutando DELETE en destino: {delete_query}")
                tgt_cursor.execute(delete_query, old_condition_params)  # ✅ SEGURIDAD: Parámetros protegidos
                #print('tgt_cursor.rowcount',tgt_cursor.rowcount)
                if tgt_cursor.rowcount <= 0:
                    #print(f"No se encontró el registro para el DELETE, buscando recursivamente los valores antiguos: {key_value_old}")
                    bastion_result = recursive_search(key_value_old,table_name)

                    # Si obtenemos resultados, procesamos el primer conjunto de valores
                    if bastion_result:
                        # Construimos las condiciones OR
                        or_conditions = []
                        all_params = []
                        for row_audit_log in bastion_result:
                            if isinstance(row_audit_log, tuple) and isinstance(row_audit_log[0], list):
                                row_values = row_audit_log[0]
                                condition_part = " AND ".join([f"{col} = %s" for col in keys_text])
                                or_conditions.append(f"({condition_part})")
                                all_params.extend(row_values)

                        if or_conditions:
                            full_condition = " OR ".join(or_conditions)

                            # Para UPDATE
                            delete_query = f"DELETE FROM {table_name} WHERE {full_condition};"
                            tgt_cursor.execute(delete_query, tuple(all_params))

            else:
                raise Exception(f"Tipo de evento desconocido: {event_type} para registro id {audit_id}")

            processed_audit_ids.append(audit_id)

        # 6. COMMIT ÚNICO EN DESTINO SI TODO FUE BIEN
        tgt_conn.commit()

        # CERRAR conexiones
        tgt_cursor.close()
        tgt_conn.close()
        src_cursor.close()
        src_conn.close()

        # 7. ACTUALIZAR audit_log en bastion EN UNA SOLA CONSULTA
        bastion_conn = get_bastion_connection()
        bastion_cur = bastion_conn.cursor()
        bastion_cur.execute("UPDATE audit_log SET status = true WHERE id = ANY(%s);", (processed_audit_ids,))  # ✅ SEGURIDAD
        bastion_conn.commit()
        bastion_cur.close()
        bastion_conn.close()

        # 8. FINALIZAR REPORTE DE ESTADO
        update_replication_status(group_id, 0)
        time.sleep(2)
        #print(f"Finalizado procesamiento del grupo {group_id} exitosamente.")

    except Exception as e:
        try:
            if 'tgt_conn' in locals():
                tgt_conn.rollback()
                tgt_cursor.close()
                tgt_conn.close()
        except Exception:
            pass
    
        error_msg = f"Error en grupo {group_id}: {str(e)}\n{traceback.format_exc()}"
        print(error_msg)
    
        if isinstance(e, psycopg2.OperationalError):
            # Si el error fue de conexión, no actualizar a estado 2
            print(f"🚨 Error de conexión en el grupo {group_id}. Se intentará nuevamente en el próximo ciclo.")
        else:
            # Si el error no es de conexión, actualizar a estado 2
            update_replication_status(group_id, 2)
        
        log_error(audit_id, error_msg)

group_locks = {}
active_groups = set()
active_groups_lock = threading.Lock()
def process_group_safe(group_id, records):
    #print('process_group_safe')
    global group_locks, active_groups, active_groups_lock

    if group_id not in group_locks:
        #print('group_id', group_id)
        group_locks[group_id] = threading.Lock()
        #print('Se creó el lock para el grupo:', group_locks[group_id])

    #print('Obteniendo lock para el grupo', group_id)
    lock = group_locks[group_id]

    #print(f'Intentando adquirir el lock para el grupo {group_id}')
    with lock:
        try:
            # Marcar grupo como activo
            with active_groups_lock:
                active_groups.add(group_id)
                print(f"[ACTIVO] Grupos activos: {list(active_groups)}")

            print(f"Lock adquirido. Iniciando procesamiento del grupo {group_id} con {len(records)} registros...")
            process_group(group_id, records)
            #print(f"Finalizado procesamiento del grupo {group_id}")

        except Exception as e:
            print(f"Error procesando el grupo {group_id}: {e}")
        
        finally:
            # Remover grupo del set activo
            with active_groups_lock:
                active_groups.discard(group_id)
                print(f"[FINALIZADO] Grupo {group_id} completado. Grupos activos ahora: {list(active_groups)}")




def main():
    """
    Función principal que se ejecuta en un bucle cada N segundos.
    Consulta los grupos pendientes (audit_log.status = false y replication_groups.status = 0)
    y procesa cada grupo en paralelo (cada grupo se procesa independientemente).
    """
    
    password = getpass.getpass("Introduce la clave de desencriptación: ")

    conn = get_bastion_connection()
    cur = conn.cursor()
    cur.execute("SELECT password FROM db_config WHERE id = 1;")
    result = cur.fetchone()
    encryption_key = em.decrypt_string(password, result[0])
    encryption_key = base64.urlsafe_b64decode(encryption_key)
    global ENCRYPTION_KEY
    ENCRYPTION_KEY = encryption_key
    cur.close()
    conn.close()

    
    

    while True:
        try:
            import threading
            # Conexión a bastion para obtener los registros pendientes
            conn = get_bastion_connection()
            cur = conn.cursor()
            query = """
            SELECT al.group_id, al.table_name, al.keys, al.key_value, al.event_type, al.changed_at, al.id, al.key_value_old
            FROM audit_log al
              JOIN replication_groups rg ON al.group_id = rg.id
            WHERE al.status = false AND rg.status = 0
            ORDER BY al.id ASC, al.group_id, al.table_name ASC;
            """
            cur.execute(query)
            audit_records = cur.fetchall()
            cur.close()
            conn.close()
            
            # Agrupar los registros por group_id
            groups = {}
            for rec in audit_records:
                grp_id = rec[0]
                groups.setdefault(grp_id, []).append(rec)
            
            unique_grp_ids = set(groups.keys())
            for grp_id in unique_grp_ids:
                update_replication_status(grp_id, 1)
            
            if groups:
                ##(3, 's3.t040', ['col010'], ['eJrmmullNr1UO3hckToMO9M0cAM20cJ9x4R90fW6W28JX'], 'INSERT', datetime.datetime(2025, 3, 26, 5, 19, 46, 568984, tzinfo=datetime.timezone.utc), 358427, None)
                #print(f"Se encontraron registros pendientes para los grupos: {list(groups.keys())}")
                ## Procesar cada grupo en paralelo
                with ThreadPoolExecutor(max_workers=8) as executor:
                    executor.map(lambda grp: process_group_safe(grp[0], grp[1]), groups.items())
                #for group_id, records in groups.items():
                #    print(f"*************procesando grupo {group_id}")
                #    process_group(group_id, records)
                    
            else:
                print("No se encontraron registros pendientes en este ciclo.")

        except Exception as e:
            print(f"Error en el ciclo principal: {e}")
        
        print(f"Esperando {SLEEP_INTERVAL} segundos para el siguiente ciclo...")
        time.sleep(SLEEP_INTERVAL)

if __name__ == "__main__":
    main()
