import psycopg2
import base64
from collections import defaultdict
import em
import getpass
from cryptography.fernet import Fernet

# Conexión al bastión
conn_bastion = psycopg2.connect(port=5434, dbname='replication_db')
cur_bastion = conn_bastion.cursor()

# Función para codificar valores en base64
def encode_to_base64(value):
    if value is None:
        return None
    if isinstance(value, (int, float, bool)):
        value = str(value).encode()
    elif not isinstance(value, bytes):
        value = str(value).encode()
    return base64.b64encode(value).decode()

# Función para obtener los grupos de replicación activos
def get_replication_groups():
    cur_bastion.execute("""
        SELECT t.table_schema, t.table_name, t.group_id, g.status, g.source, g.target
        FROM replication_groups_tables t
        JOIN replication_groups g ON g.id = t.group_id;
    """)
    return cur_bastion.fetchall()

# Función para obtener la configuración de la base de datos por su ID
def get_db_config(source_id):
    cur_bastion.execute("SELECT id, host, port, database, db_user, password FROM db_config WHERE id = %s", (source_id,))
    return cur_bastion.fetchone()

# Función para obtener las columnas de la llave primaria
def get_primary_key_columns(cur, schema, table_name):
    cur.execute("""
        SELECT a.attname
        FROM   pg_index i
        JOIN   pg_attribute a ON a.attrelid = i.indrelid
                             AND a.attnum = ANY(i.indkey)
        JOIN   pg_class c ON c.oid = i.indrelid
        JOIN   pg_namespace n ON n.oid = c.relnamespace
        WHERE  c.relname = %s
        AND    n.nspname = %s
        AND    i.indisprimary;
    """, (table_name, schema))
    return [row[0] for row in cur.fetchall()]

# Función para generar los scripts SQL para la creación de triggers
def generate_sql_for_database(cur_source, db_config, tables):
    id, host, port, dbname, db_user, password = db_config

    sql_content = """
            CREATE TABLE _gbo_audit_log (
                id SERIAL PRIMARY KEY,
                event_type CHAR(6) CHECK (event_type IN ('INSERT', 'UPDATE', 'DELETE')), 
                table_name TEXT NOT NULL,
                keys TEXT[] NOT NULL,  
                key_value TEXT[],
                changed_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
                status boolean DEFAULT FALSE,
                group_id INT NOT NULL,
                key_value_old TEXT[]
            );
            
            """
    
    for table_schema, table_name, group_id in tables:
        full_table_name = f"{table_schema}.{table_name}"

        # Obtener columnas de llave primaria
        pk_columns = get_primary_key_columns(cur_source, table_schema, table_name)
        pk_columns_str = ', '.join(f"'{col}'" for col in pk_columns)

        cur_bastion.execute("""
            UPDATE replication_groups_tables
            SET keys = ARRAY[{}]
            WHERE table_schema = %s AND table_name = %s;
        """.format(pk_columns_str), (table_schema, table_name))
        conn_bastion.commit()


        # Generar trigger SQL para la tabla
        trigger_sql = f"""
        CREATE OR REPLACE FUNCTION {table_schema}._gbo_log_{table_schema}_{table_name}_changes() RETURNS trigger AS $$
        BEGIN
            IF TG_OP = 'INSERT' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id)
                VALUES (
                    TG_OP,
                    '{full_table_name}',
                    ARRAY[{pk_columns_str}],
                    ARRAY[{', '.join([f"NEW.{col}::TEXT" for col in pk_columns])}],
                    {group_id}
                );
                RETURN NEW;
            ELSIF TG_OP = 'UPDATE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, key_value, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    '{full_table_name}',
                    ARRAY[{pk_columns_str}],
                    ARRAY[{', '.join([f"NEW.{col}::TEXT" for col in pk_columns])}],
                    {group_id},
                    ARRAY[{', '.join([f"OLD.{col}::TEXT" for col in pk_columns])}]
                );
                RETURN NEW;
            ELSIF TG_OP = 'DELETE' THEN
                INSERT INTO _gbo_audit_log (event_type, table_name, keys, group_id, key_value_old)
                VALUES (
                    TG_OP,
                    '{full_table_name}',
                    ARRAY[{pk_columns_str}],
                    {group_id},
                    ARRAY[{', '.join([f"OLD.{col}::TEXT" for col in pk_columns])}]
                );
                RETURN OLD;
            END IF;
            
        END;
        $$ LANGUAGE plpgsql;

        CREATE TRIGGER _gbo_{table_schema}_{table_name}_trigger
        AFTER INSERT OR UPDATE OR DELETE ON {full_table_name}
        FOR EACH ROW EXECUTE PROCEDURE {table_schema}._gbo_log_{table_schema}_{table_name}_changes();
        """
        
        sql_content += trigger_sql + "\n"

    # Escribir en el archivo de SQL correspondiente
    with open(f"{host}_{dbname}.sql", "a") as f:
        f.write(sql_content)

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

password = getpass.getpass("Introduce la clave de desencriptación: ")
conn_p = psycopg2.connect(port=5434, dbname='replication_db')
cur_p = conn_p.cursor()
cur_p.execute("SELECT password FROM db_config WHERE id = 1;")
result = cur_p.fetchone()
encryption_key = em.decrypt_string(password, result[0])
encryption_key = base64.urlsafe_b64decode(encryption_key)
global ENCRYPTION_KEY
ENCRYPTION_KEY = encryption_key
cur_p.close()
conn_p.close()

# Obtener los grupos de replicación
replication_groups = get_replication_groups()

# Agrupar las tablas por `source_id`
grouped_tables = defaultdict(list)
for table_schema, table_name, group_id, status, source_id, target in replication_groups:
    grouped_tables[source_id].append((table_schema, table_name, group_id))

print(grouped_tables)
# Procesar cada base de datos una sola vez
for source_id, tables in grouped_tables.items():
    db_config = get_db_config(source_id)
    print(db_config)
    if db_config:
        id, host, port, dbname, db_user, password = db_config
        password=decrypt_password(password)

        # Conectar a la base de datos de origen una sola vez
        if host in ["localhost", "127.0.0.1"]:
            conn_source = psycopg2.connect(port=port, dbname=dbname)
        else:
            conn_source = psycopg2.connect(port=port, dbname=dbname, user=db_user, password=password, host=host)

        cur_source = conn_source.cursor()

        # Generar SQL para todas las tablas de esta conexión
        generate_sql_for_database(cur_source, db_config, tables)

        # Cerrar conexión después de procesar todas las tablas de esta base de datos
        cur_source.close()
        conn_source.close()

# Cerrar conexión al bastión
cur_bastion.close()
conn_bastion.close()

print("Archivos SQL generados exitosamente.")

