import psycopg2
from psycopg2 import pool
import threading
import random
from datetime import datetime
import time
import sys
import string
import argparse

parser = argparse.ArgumentParser()
parser.add_argument('--modo-update', choices=['todas', 'no_pk', 'incluye_pk'], default='incluye_pk',
                    help='Modo de actualización: todas (por defecto), no_pk (excluye llaves primarias), incluye_pk (puede incluirlas)')
parser.add_argument('-d', '--duracion', type=int, default=5*60,
                    help='Duración total de ejecución en segundos (default: 300s)')
args = parser.parse_args()


#python generar_datos.py --modo-update todas         # ← Actualiza todas las columnas (default)
#python generar_datos.py --modo-update no_pk         # ← Solo columnas que NO son PK
#python generar_datos.py --modo-update incluye_pk    # ← Columnas al azar (puede incluir PK)

def parse_duracion(valor):
    try:
        if valor.endswith('m'):
            return int(valor[:-1]) * 60
        elif valor.endswith('h'):
            return int(valor[:-1]) * 3600
        elif valor.endswith('s'):
            return int(valor[:-1])
        else:
            return int(valor)  # Asumimos segundos si no tiene sufijo
    except ValueError:
        raise argparse.ArgumentTypeError(f"Duración inválida: {valor}. Usa formatos como 300, 5m, 2h, 45s.")



# Configuración de conexión
BASTION_CONN = {
    'port': 5434,
    'dbname': "replication_db"
}

DESTINO_CONN = {
    'port': 5432,
    'dbname': "prueba2",
    'host': "10.128.0.35",
    'user': "postgres",
    'password': "astalaVista01#"
}

# Pool de conexiones (máximo 50 conexiones simultáneas)
CONNECTION_POOL = psycopg2.pool.ThreadedConnectionPool(1, 50, **DESTINO_CONN)

def obtener_tablas():
    """Obtiene las tablas que coinciden con el patrón 't[0-9]{3}' en su nombre.

    Returns:
           List[Tuple[str, str]]: table_schema, table_name.
    """
    with psycopg2.connect(**BASTION_CONN) as conn:
        with conn.cursor() as cursor:
            cursor.execute("""
                SELECT table_schema, table_name
                FROM replication_groups_tables 
                WHERE table_name ~ '^t[0-9]{3}$';
            """)
            #cursor.execute("""
            #    SELECT 's4', 't033';
            #""")

            return cursor.fetchall()

def obtener_columnas_de_todas_las_tablas(tablas):
    """

    Returns:
           Dict: table_schema, table_name, character_maximum_length.
    """
    columnas_por_tabla = {}
    
    for schema, tabla in tablas:
        with psycopg2.connect(**DESTINO_CONN) as conn:
            with conn.cursor() as cursor:
                cursor.execute(f"""
                    SELECT column_name, data_type, character_maximum_length
                    FROM information_schema.columns 
                    WHERE table_schema = %s AND table_name = %s;
                """, (schema, tabla))
                
                # Guardar las columnas en el diccionario con la clave (schema, tabla)
                columnas_por_tabla[(schema, tabla)] = cursor.fetchall()
    
    return columnas_por_tabla

def obtener_llaves_primarias_de_todas_las_tablas(tablas):
    """

    Returns:
           Dict: table_schema, table_name, character_maximum_length.
    """
    llaves_primarias_por_tabla = {}
    
    for schema, tabla in tablas:
        with psycopg2.connect(**DESTINO_CONN) as conn:
            with conn.cursor() as cursor:
                cursor.execute(f"""
                    SELECT 
                        a.attname, 
                        a.atttypid::regtype, 
                        c.character_maximum_length
                    FROM 
                        pg_index i
                    JOIN 
                        pg_attribute a 
                        ON a.attrelid = i.indrelid 
                        AND a.attnum = ANY(i.indkey)
                    JOIN 
                        information_schema.columns c 
                        ON c.table_schema = '{schema}'
                        AND c.table_name = '{tabla}'
                        AND c.column_name = a.attname
                    WHERE 
                        i.indrelid = '{schema}.{tabla}'::regclass 
                        AND i.indisprimary;
                """)
                # Almacenar las llaves primarias y sus tipos, incluyendo llaves compuestas
                llaves_primarias_por_tabla[(schema, tabla)] = cursor.fetchall()

    return llaves_primarias_por_tabla


def generar_valores_aleatorios(tipos_datos):
    valores = []
    for tipo_dato, tam in tipos_datos:
        if "bit" in tipo_dato:
            valores.append(random.choice(["1", "0"]))
        elif "character" in tipo_dato or "varchar" in tipo_dato:
            max_length = int(tam)
            aleatorio = ''.join(random.choices(string.ascii_letters + string.digits, k=max_length))
            valores.append(aleatorio)
        elif "integer" in tipo_dato:
            valores.append(random.randint(1, 2147483647))
        elif "text" in tipo_dato:
            aleatorio = ''.join(random.choices(string.ascii_letters + string.digits, k=100))
            valores.append(aleatorio)
        elif "timestamp" in tipo_dato:
            valores.append(datetime.now())
        elif "time" in tipo_dato:
            valores.append(datetime.now().time())
        elif "date" in tipo_dato:
            valores.append(datetime.now().date())
        elif "boolean" in tipo_dato:
            valores.append(random.choice([True, False]))
        else:
            valores.append(None)
    return valores

def obtener_valores_pk_existentes(schema, tabla, pk_columnas):
    # Construir la consulta para obtener un valor aleatorio de la clave primaria
    columnas_primarias = ', '.join([pk[0] for pk in pk_columnas])  # Las columnas de la PK
    with psycopg2.connect(**DESTINO_CONN) as conn:
        with conn.cursor() as cursor:
            cursor.execute(f"""
                SELECT {columnas_primarias}
                FROM {schema}.{tabla}
                ORDER BY RANDOM()
                LIMIT 1;
            """)
            return cursor.fetchone()  # Retorna los valores de la PK (una tupla)

def insertar_datos(schema, tabla, columnas):
    valores = generar_valores_aleatorios([(col[1], col[2]) for col in columnas])
    columnas_str = ', '.join([col[0] for col in columnas])
    valores_str = ', '.join(['%s'] * len(valores))

    conn = CONNECTION_POOL.getconn()
    try:
        with conn.cursor() as cursor:
            cursor.execute(f"""
                INSERT INTO {schema}.{tabla} ({columnas_str}) 
                VALUES ({valores_str});
            """, valores)
            conn.commit()
    finally:
        CONNECTION_POOL.putconn(conn)

def actualizar_datos(schema, tabla, columnas, pk_columnas):
    # Filtrar columnas según modo
    if args.modo_update == 'no_pk':
        columnas_upd = [col for col in columnas if col[0] not in [pk[0] for pk in pk_columnas]]
    elif args.modo_update == 'incluye_pk':
        columnas_upd = random.sample(columnas, k=random.randint(1, len(columnas)))
    else:  # todas
        columnas_upd = columnas

    if not columnas_upd:
        print(f"No hay columnas disponibles para UPDATE en {schema}.{tabla} con el modo '{args.modo_update}'")
        return

    # Seleccionar un subconjunto aleatorio si no es modo 'todas'
    if args.modo_update != 'todas':
        columnas_upd = random.sample(columnas_upd, k=random.randint(1, len(columnas_upd)))

    # Generar valores nuevos
    valores = generar_valores_aleatorios([(col[1], col[2]) for col in columnas_upd])
    set_clause = ', '.join(f"{col[0]} = %s" for col in columnas_upd)

    # WHERE por PK
    pk_values = obtener_valores_pk_existentes(schema, tabla, pk_columnas)
    if pk_values is None:
        print(f"No se pudo encontrar un registro para hacer el UPDATE en {schema}.{tabla}")
        return

    where_clause = ' AND '.join(f"{pk[0]} = %s" for pk in pk_columnas)

    # Ejecutar UPDATE
    conn = CONNECTION_POOL.getconn()
    try:
        with conn.cursor() as cursor:
            cursor.execute(f"""
                UPDATE {schema}.{tabla}
                SET {set_clause}
                WHERE {where_clause};
            """, valores + list(pk_values))
            conn.commit()
    finally:
        CONNECTION_POOL.putconn(conn)


def eliminar_datos(schema, tabla, pk_columnas):
    # Obtener los valores de las llaves primarias existentes
    pk_values = obtener_valores_pk_existentes(schema, tabla, pk_columnas)
    
    # Si no se encontró ningún registro, no se puede hacer el DELETE
    if pk_values is None:
        print(f"No se pudo encontrar un registro para eliminar en {schema}.{tabla}")
        return
    
    # Construir la cláusula WHERE usando los valores de la PK
    where_clause = ' AND '.join(f"{pk[0]} = %s" for pk in pk_columnas)

    # Ejecutar el DELETE
    conn = CONNECTION_POOL.getconn()
    try:
        with conn.cursor() as cursor:
            cursor.execute(f"""
                DELETE FROM {schema}.{tabla}
                WHERE {where_clause};
            """, pk_values)
            conn.commit()
    finally:
        CONNECTION_POOL.putconn(conn)

def operacion_aleatoria(schema, tabla, columnas, pk_columnas):
    operacion = random.choices(
    ['insert', 'update', 'delete'],   # Opciones posibles
    weights=[.5, .25, .25],           # Pesos para cada opción
    k=1                                 # Generar solo una opción
)[0]  # Tomar el primer (y único) elemento de la lista generada


    if operacion == 'insert':
        insertar_datos(schema, tabla, columnas)
    elif operacion == 'update' and pk_columnas:
        actualizar_datos(schema, tabla, columnas, pk_columnas)
    elif operacion == 'delete' and pk_columnas:
        eliminar_datos(schema, tabla, pk_columnas)

def ejecutar_operaciones():
    tablas = obtener_tablas()
    
    # Obtener las columnas de todas las tablas de la base destino una sola vez
    columnas_por_tabla = obtener_columnas_de_todas_las_tablas(tablas)
    print('col',columnas_por_tabla)
    
    # Obtener las llaves primarias de todas las tablas de la base destino una sola vez
    llaves_primarias_por_tabla = obtener_llaves_primarias_de_todas_las_tablas(tablas)
    print('llaves_primarias_por_tabla',llaves_primarias_por_tabla)

    #sys.exit();
    threads = []

    tiempo_inicio = time.time()  # Tiempo de inicio en segundos
    #duracion = 20 * 60
    duracion = args.duracion
    
    while time.time() - tiempo_inicio < duracion:
        schema, tabla = random.choice(tablas)
        columnas = columnas_por_tabla[(schema, tabla)]  # Usamos las columnas pre-obtenidas
        pk_columnas = llaves_primarias_por_tabla.get((schema, tabla), [])
        
        thread = threading.Thread(target=operacion_aleatoria, args=(schema, tabla, columnas, pk_columnas))
        thread.start()
        threads.append(thread)

        # Controlar que no haya más de 50 tablas en paralelo
        if len(threads) >= 50:
            for thread in threads:
                thread.join()
            threads.clear()

if __name__ == "__main__":
    ejecutar_operaciones()
