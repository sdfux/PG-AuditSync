import argparse
import psycopg2
import json
import time
import getpass
import pdec
from datetime import datetime, date, time
import sys
from psycopg2 import sql,errors
from operator import itemgetter
import csv


def connect_db(host, database, user, password, port=5432, retries=3, delay=5):
    """Establece conexión con reintentos en caso de fallo."""
    for attempt in range(retries):
        try:
            return psycopg2.connect(host=host, database=database, user=user, password=password, port=port)
        except Exception as e:
            print(f"Error de conexión ({attempt+1}/{retries}): {e}")
            if attempt == retries - 1:
                raise
            time.sleep(delay)

def get_primary_keys(conn, schema, table):
    """Obtiene las llaves primarias de una tabla."""
    query = f"""
    SELECT a.attname
    FROM pg_index i
    JOIN pg_attribute a ON a.attrelid = i.indrelid AND a.attnum = ANY(i.indkey)
    JOIN pg_class c ON c.oid = i.indrelid
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE i.indisprimary AND n.nspname = '{schema}' AND c.relname = '{table}';
    """
    with conn.cursor() as cur:
        cur.execute(query)
        return [row[0] for row in cur.fetchall()]

def get_sort_column(conn, schema, table):
    """Obtiene la mejor columna para ordenar cuando no hay llave primaria."""
    query = f"""
    SELECT attname
    FROM pg_attribute a
    JOIN pg_type t ON a.atttypid = t.oid
    WHERE a.attnum > 0
      AND NOT a.attisdropped
      AND a.attrelid = '{schema}.{table}'::regclass
    ORDER BY
      CASE
        WHEN t.typname IN ('date', 'timestamp', 'timestamptz') THEN 1
        WHEN t.typname IN ('int4', 'int8', 'int2', 'numeric', 'decimal') THEN 2
        ELSE 3
      END,
      a.attnum
    LIMIT 1;
    """
    cur = conn.cursor()
    cur.execute(query)
    result = cur.fetchone()
    cur.close()
    return [result[0] if result else None]

# Función para obtener los índices de las llaves en la lista de columnas
def obtener_indices_llave(keys, columnas):
    return [columnas.index(k) for k in keys]

# Función para ordenar por múltiples índices
def ordenar_por_llaves(rows, indices, orden):
    return sorted(rows, key=itemgetter(*indices), reverse=(orden.lower() == "desc"))


def comparar_datos(conn_origen, conn_destino, schema, table_name, keys, orden, limite):
    errores = []
    # Consultas para obtener los datos
    try:
        query_origen = f"SELECT * FROM {schema}.{table_name} ORDER BY {', '.join(keys)} {orden} LIMIT {limite};"
        cur_origen = conn_origen.cursor()
        cur_origen.execute(query_origen)
        # Obtener los nombres de las columnas desde la descripción de la consulta
        columnas_origen = [desc[0] for desc in cur_origen.description]
        rows_origen = cur_origen.fetchall()
    except errors.UndefinedTable:
        conn_origen.rollback()
        errores.append({
                "schema": schema,
                "table_name": table_name,
                "estado": "error",
                "descripcion:": "❌ No Existe En Origen",
                "timestamp": datetime.now().strftime("%Y-%m-%d %H:%M:%S")
        })
        return errores


    try:
        query_destino = f"SELECT * FROM {schema}.{table_name} ORDER BY {', '.join(keys)} {orden} LIMIT {limite};"
        cur_destino = conn_destino.cursor()
        cur_destino.execute(query_destino)
        columnas_destino = [desc[0] for desc in cur_destino.description]
        rows_destino = cur_destino.fetchall()
    except errors.UndefinedTable:
        conn_destino.rollback()
        errores.append({
                "schema": schema,
                "table_name": table_name,
                "estado": "error",
                "descripcion:": "❌ No Existe En Destino",
                "timestamp": datetime.now().strftime("%Y-%m-%d %H:%M:%S")
        })
        return errores

    # Obtener índices de columnas clave
    indices_llave = obtener_indices_llave(keys, columnas_origen)

    # Ordenar los resultados en Python
    rows_origen = ordenar_por_llaves(rows_origen, indices_llave, orden)
    rows_destino = ordenar_por_llaves(rows_destino, indices_llave, orden)

    #with open("rows_origen.csv", "w", newline="", encoding="utf-8") as f:
    #    writer = csv.writer(f)
    #    writer.writerows(rows_origen)
    #with open("rows_destino.csv", "w", newline="", encoding="utf-8") as f:
    #    writer = csv.writer(f)
    #    writer.writerows(rows_destino)

    # Verificar que las columnas en ambas bases de datos coincidan
    if set(columnas_origen) != set(columnas_destino):
        raise ValueError(f"Las columnas en las tablas {schema}.{table_name} no coinciden entre origen y destino")
    
    indices_keys = {key: columnas_origen.index(key) for key in keys}

    diferencias_detectadas = 0
    max_diferencias = 50

    # Comparar los datos
    for i, (row_origen, row_destino) in enumerate(zip(rows_origen, rows_destino)):
        # Crear un diccionario con los valores de las claves primarias
        key_values = {key: row_origen[idx] for key, idx in indices_keys.items()}
        columnas_diferentes = {}
        
        for j, (valor_origen, valor_destino) in enumerate(zip(row_origen, row_destino)):

            # Se asegura de que solo se comparen las columnas que no son claves primarias
            if valor_origen != valor_destino:
                columna_nombre = columnas_origen[j]  # Usar el nombre real de la columna
                
                #if columna_nombre in keys:
                #    continue  # Ignorar columnas clave primaria
                
                columnas_diferentes[columna_nombre] = {
                    "origen": valor_origen,
                    "destino": valor_destino
                }
        
        if columnas_diferentes:
            errores.append({
                "schema": schema,
                "table_name": table_name,
                "grupo": f"{schema}.{table_name}",
                "estado": "error",
                "descripcion:": "❌ Datos Diferentes",
                "keys": key_values,
                "columnas": columnas_diferentes,
                "timestamp": datetime.now().strftime("%Y-%m-%d %H:%M:%S")
            })
            diferencias_detectadas += 1
            if diferencias_detectadas >= max_diferencias:
                break

    
    cur_origen.close()
    cur_destino.close()
    
    return errores

def guardar_log(errores):
    fecha = datetime.now().strftime("%d%m%y%H%M")
    log_filename = f"comparacion_inicial_{fecha}.json"
    
    # Convertir cualquier objeto a cadena
    def default_converter(o):
        return str(o)  # Convierte cualquier objeto a cadena

    with open(log_filename, 'w', encoding="utf-8") as file:
        json.dump(errores, file, indent=4, default=default_converter, ensure_ascii=False)  # Usar default para manejar conversiones


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('-i', type=str, help='Archivo con lista de tablas')
    parser.add_argument('-e', action='store_true', help='Base de datos para comparar todas las tablas con llaves primarias en la base de datos indicada, pedira las conexiones origen y destino de estas')
    parser.add_argument('-f', action='store_true', help='Forzar comparación de todas las tablas, no funcionando')
    parser.add_argument('-b', action='store_true', help='Comparara las tablas que esten como verify = true en replication_groups_tables en el bastión')
    parser.add_argument('-n', type=int, default=100000, help='Número máximo de registros a comparar (default: 100000)')
    parser.add_argument('-a', action='store_true', help='Orden ascendente')
    parser.add_argument('-d', action='store_true', help='Orden descendente')
    args = parser.parse_args()
    
    if len(sys.argv) == 1:  # Solo contiene el nombre del script
        parser.print_help()
        sys.exit(1)



    errores = []

    if args.a and args.d:
        print("No se puede usar -a y -d simultáneamente")
        return
    order = 'ASC' if args.a or not args.d else 'DESC'
    log_file = f"comparacion_inicial_{datetime.now().strftime('%d%m%y%H%M')}.json"
    
    if args.b:
        
        #bastion_conn = connect_db('localhost', 'replication_db', 'user', 'password', port=5434)
        bastion_conn = psycopg2.connect(port=5434, dbname='replication_db')
        with bastion_conn.cursor() as cur:
            cur.execute("SELECT table_schema, table_name, group_id, keys FROM replication_groups_tables WHERE verify=true ORDER BY group_id;")
            tables = cur.fetchall()
        for schema, table, group_id, keys in tables:
            db_configs = pdec.get_group(group_id)
            source_conn = connect_db(*db_configs[0][1:6])
            target_conn = connect_db(*db_configs[1][1:6])
            errores += comparar_datos(source_conn, target_conn, schema, table, keys, order, args.n)
    else:
        
        source_conn = connect_db(input("Host origen: "), input("DB origen: "), input("Usuario: "), getpass.getpass("Password: "), input("Port: "))
        target_conn = connect_db(input("Host destino: "), input("DB destino: "), input("Usuario: "), getpass.getpass("Password: "), input("Port: "))
        #source_conn = connect_db('10.128.0.35','prueba2','postgres','astalaVista01#','5432')
        #target_conn = connect_db('172.24.0.14','prueba2','postgres','astalaVista01#','5432')
        
        tables = []
        if args.i:
            with open(args.i) as f:
                tables = [line.strip().split('.') for line in f]
        elif args.e:
            query = """SELECT n.nspname, c.relname FROM pg_index i JOIN pg_class c ON c.oid = i.indrelid JOIN pg_namespace n ON n.oid = c.relnamespace WHERE i.indisprimary AND n.nspname NOT IN ('pg_toast', 'pg_catalog');"""
            with source_conn.cursor() as cur:
                cur.execute(query)
                tables = cur.fetchall()
        
        for schema, table in tables:
            print('table ',schema,'.',table)
            keys = get_primary_keys(source_conn, schema, table)
            print('keys',keys)
            keys = keys or get_sort_column(source_conn, schema, table)
            print('todo',keys)
            errores += comparar_datos(source_conn, target_conn, schema, table, keys, order, args.n)
    
    if errores:
        guardar_log(errores)
    else:
        print("No se encontraron diferencias.")
    print(f"Comparación finalizada. Resultados en {log_file}")

if __name__ == "__main__":
    main()
