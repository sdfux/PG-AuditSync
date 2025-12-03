import random
import psycopg2

# =======================
# VARIABLES DE CONFIGURACIÓN
# =======================
DB_NAME = "replication_db"
PORT = 5434
OUTPUT_FILE = "generated_tables.sql"

TIPO_DATOS = [
    "INT", "TEXT", "CHARACTER", "TIMESTAMP WITHOUT TIME ZONE", 
    "TIMESTAMP WITH TIME ZONE", "DATE", "TIME", "BIT", "BOOLEAN", "VARCHAR"
]
CANT_TABLAS = 100
SCHEMAS = ["s1", "s2", "s3", "s4"]
CANT_GRUPOS = 15
MIN_COLUMNAS = 5
MAX_COLUMNAS = 30
MIN_VARCHAR_SIZE = 5
MAX_VARCHAR_SIZE = 100

# =======================
# FUNCIONES
# =======================
def generar_nombre_tabla(indice):
    """Genera nombres de tabla con el formato t001, t002..."""
    return f"t{indice:03d}"

def generar_nombre_columna(indice):
    """Genera nombres de columna con el formato col001, col002..."""
    return f"col{indice:03d}"

def generar_tipo_dato():
    """Genera un tipo de dato aleatorio con tamaño aleatorio si es VARCHAR o CHARACTER."""
    tipo = random.choice(TIPO_DATOS)
    if tipo in ["VARCHAR", "CHARACTER"]:
        return f"{tipo}({random.randint(MIN_VARCHAR_SIZE, MAX_VARCHAR_SIZE)})"
    return tipo

def generar_ddl(tabla, esquema, columnas, llaves_primarias):
    """Genera el DDL completo para una tabla."""
    columnas_definicion = ",\n    ".join([f"{col} {tipo}" for col, tipo in columnas])
    pk_definicion = f",\n    PRIMARY KEY ({', '.join(llaves_primarias)})"
    return f"CREATE TABLE {esquema}.{tabla} (\n    {columnas_definicion}{pk_definicion}\n);"

def insertar_en_replication_groups(cursor, esquema, tabla, group_id):
    """Inserta el registro de la tabla en la tabla replication_groups_tables."""
    cursor.execute("""
        INSERT INTO replication_groups_tables (table_schema, table_name, group_id)
        VALUES (%s, %s, %s);
    """, (esquema, tabla, group_id))

def generar_tablas():
    """Genera todas las tablas y las inserta en replication_groups_tables."""
    with open(OUTPUT_FILE, "w") as ddl_file:
        try:
            conn = psycopg2.connect(port=PORT, dbname=DB_NAME)
            conn.autocommit = True
            cursor = conn.cursor()

            for i in range(1, CANT_TABLAS + 1):
                esquema = random.choice(SCHEMAS)
                tabla = generar_nombre_tabla(i)

                num_columnas = random.randint(MIN_COLUMNAS, MAX_COLUMNAS)
                columnas = [(generar_nombre_columna(j), generar_tipo_dato()) for j in range(1, num_columnas + 1)]

                # Definición de llaves primarias
                columnas_disponibles = [col[0] for col in columnas if col[1].startswith("INT") or "VARCHAR" in col[1] or "TIMESTAMP" in col[1]]

                # Si no hay columnas candidatas, agrega una columna adicional tipo INT
                if not columnas_disponibles:
                    nueva_columna = generar_nombre_columna(len(columnas) + 1)
                    columnas.append((nueva_columna, "INT"))
                    columnas_disponibles = [nueva_columna]

                num_pks = min(random.randint(1, 3), len(columnas_disponibles))  # Evita que num_pks sea mayor que las columnas disponibles
                llaves_primarias = random.sample(columnas_disponibles, num_pks)

                # Generar el DDL
                ddl = generar_ddl(tabla, esquema, columnas, llaves_primarias)
                ddl_file.write(ddl + "\n\n")

                # Insertar en replication_groups_tables
                group_id = random.randint(1, CANT_GRUPOS)
                insertar_en_replication_groups(cursor, esquema, tabla, group_id)

            print(f"Archivo {OUTPUT_FILE} generado correctamente.")
        except Exception as e:
            print(f"Error: {e}")
        finally:
            cursor.close()
            conn.close()

# =======================
# EJECUCIÓN PRINCIPAL
# =======================
if __name__ == "__main__":
    generar_tablas()

