import psycopg2
from cryptography.fernet import Fernet
import base64
import sys
import em
import getpass

DB_NAME = "replication_db"
DB_USER = "replicator_user"
DB_PASSWORD = "astalaVista01#"
DB_PORT = "5434"

def encrypt_password(password: str) -> str:
    """Encripta la contraseña usando Fernet y devuelve el resultado como base64."""
    fernet = Fernet(ENCRYPTION_KEY)
    encrypted = fernet.encrypt(password.encode())
    return base64.urlsafe_b64encode(encrypted).decode('utf-8')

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

def create_db_config_table():
    """Crea la tabla db_config si no existe y genera la clave de encriptación."""
    try:
        conn = psycopg2.connect(port=DB_PORT, dbname="postgres")
        conn.autocommit = True
        cur = conn.cursor()

        cur.execute(f"SELECT 1 FROM pg_database WHERE datname = '{DB_NAME}';") 
        exists = cur.fetchone()

        # Si no existe, crear la base de datos
        if not exists: 
             print("\n🔹 Creando base de datos...")
             cur.execute(f"CREATE DATABASE {DB_NAME} OWNER postgres;")
       
        cur.close()
        conn.close()


        conn = psycopg2.connect(port=DB_PORT, dbname=DB_NAME)
        conn.autocommit = True
        cur = conn.cursor()
        

        cur.execute("""
            CREATE TABLE IF NOT EXISTS db_config (
                id SERIAL PRIMARY KEY,
                host TEXT NOT NULL,
                port INT NOT NULL,
                database TEXT NOT NULL,
                db_user TEXT NOT NULL,
                password TEXT NOT NULL,
                UNIQUE(host, database)
            );
        """)



        cur.execute("SELECT last_value FROM db_config_id_seq;")
        current_value = cur.fetchone()[0]

        # Si el valor actual de la secuencia es mayor o igual a 2, no se necesita reiniciar
        if current_value < 2:
            cur.execute("ALTER SEQUENCE db_config_id_seq RESTART WITH 2;")                                                           
        cur.execute("SELECT password FROM db_config WHERE id = 1;")
        result = cur.fetchone()

        if result is None:
            encryption_key = Fernet.generate_key()
            encrypted_key = base64.urlsafe_b64encode(encryption_key).decode('utf-8')

            encrypted_key = em.encrypt_string(password, encrypted_key)

            cur.execute("""
                INSERT INTO db_config (id, host, port, database, db_user, password)
                VALUES (1, '_gbo_', 1, '_gbo_', 'gbo', %s)
                ON CONFLICT (id) DO NOTHING;
            """, (encrypted_key,))

            print("✅ Clave de encriptación generada y guardada en db_config.")
        else:
            encryption_key = em.decrypt_string(password, result[0])
            encryption_key = base64.urlsafe_b64decode(encryption_key)

        global ENCRYPTION_KEY
        ENCRYPTION_KEY = encryption_key

    except Exception as e:
        print(f"❌ Error al crear/verificar la tabla 'db_config': {e}")                                     

    finally:
        cur.close()
        conn.close()

def get_db_config():
    """Obtiene la configuración y permite actualizarla o agregar nuevas."""
    try:
        #conn = psycopg2.connect(port=DB_PORT)
        conn = psycopg2.connect(port=DB_PORT, dbname=DB_NAME)
        conn.autocommit = True
        cur = conn.cursor()

        while True:
            cur.execute("SELECT host, port, database FROM db_config where id <> 1;")
            rows = cur.fetchall()

            if rows:
                print("\n🔹 Hosts y bases de datos ya registrados:")
                for row in rows:
                    print(f"   - Host: {row[0]}, Puerto: {row[1]}, Base de datos: {row[2]}")
            else:
                print("No hay configuraciones previas.")

            action = input("\n¿Deseas actualizar, agregar una nueva configuración o continuar? (u = actualizar, a = agregar, c = continuar, s = salir): ").strip().lower()
            
            if action == "u":
                host = input("Ingresa el host a actualizar: ").strip()
                database = input("Ingresa la base de datos a actualizar: ").strip()

                cur.execute("SELECT port, db_user, password FROM db_config WHERE host = %s AND database = %s", (host, database))
                result = cur.fetchone()

                if result:
                    port, db_user, encrypted_password  = result
                    #print('result ',result)
                    password = decrypt_password(encrypted_password)

                    #print(f"\nConfiguración actual:\n  - Puerto: {port}\n  - Usuario: {db_user}\n  - Contraseña: {password}")
                    print(f"\nConfiguración actual:\n  - Puerto: {port}\n  - Usuario: {db_user}\n")

                    new_port = input(f"Nuevo puerto ({port}): ").strip() or port
                    new_db_user = input(f"Nuevo usuario ({db_user}): ").strip() or db_user
                    new_password = input("Nueva contraseña (dejar en blanco para mantener actual): ").strip() or password

                    save_db_config({
                        "host": host,
                        "port": new_port,
                        "database": database,
                        "db_user": new_db_user,
                        "password": new_password,
                    })
                else:
                    print("❌ No se encontró ninguna configuración con ese host y base de datos.")

            elif action == "a":
                host = input("Ingresa el nuevo host: ").strip()
                port = input("Ingresa el puerto: ").strip()
                database = input("Ingresa el nombre de la base de datos: ").strip()
                db_user = input("Ingresa el usuario: ").strip()
                password = input("Ingresa la contraseña: ").strip()

                save_db_config({
                    "host": host,
                    "port": port,
                    "database": database,
                    "db_user": db_user,
                    "password": password
                })

            elif action == "c":
                print("✅ Continuando con la configuración...")
                break
            elif action == "s":
                print("✅ Saliendo...")
                sys.exit()
            else:
                print("❌ Opción no válida. Intenta nuevamente.")

    except Exception as e:
        print(f"❌ Error al obtener configuración: {e}")
    
    finally:
        cur.close()
        conn.close()

def save_db_config(config):
    """Guarda la configuración en la base de datos local."""
    try:
        #conn = psycopg2.connect(port=DB_PORT)
        conn = psycopg2.connect(port=DB_PORT, dbname=DB_NAME)
        cur = conn.cursor()
        
        encrypted_password = encrypt_password(config["password"])

        cur.execute("""
            INSERT INTO db_config (host, port, database, db_user, password)
            VALUES (%s, %s, %s, %s, %s)
            ON CONFLICT (host, database) DO UPDATE 
            SET port = EXCLUDED.port, db_user = EXCLUDED.db_user, password = EXCLUDED.password;
        """, (config["host"], config["port"], config["database"], config["db_user"], encrypted_password))
        
        conn.commit()
        print("✅ Configuración guardada o actualizada.")
    
    except Exception as e:
        print(f"❌ Error al guardar configuración: {e}")
    
    finally:
        cur.close()
        conn.close()

def setup_bastion(db_config):
    """Configura la base de datos y el usuario en el bastión."""
    try:
        #conn = psycopg2.connect(port=DB_PORT)
        conn = psycopg2.connect(port=DB_PORT, dbname=DB_NAME)
        conn.autocommit = True
        cur = conn.cursor()


        print("🔹 Creando usuario replicator_user...")
        cur.execute(f"CREATE USER {DB_USER} WITH ENCRYPTED PASSWORD '{DB_PASSWORD}';")

        cur.execute("SELECT current_database();")
        db_name = cur.fetchone()[0]
        print(f"Conectado a la base de datos: {db_name}")
        print(f"Conectado a la base de datos: {conn.info.dbname}")

        try:
            print("🔹 Otorgando permisos al usuario replicator_user...")
            cur.execute(f"GRANT CONNECT ON DATABASE {DB_NAME} TO {DB_USER};")
            cur.execute(f"ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE,REFERENCES ON TABLES TO {DB_USER};")
            cur.execute(f"grant references on all tables in schema public to replicator_user;")
        except psycopg2.Error as e:
            print(f"Error al ejecutar GRANT: {e}")

        #conn.close()
        #conn = psycopg2.connect(port=DB_PORT, dbname=DB_NAME)
        #cur = conn.cursor()

        cur.execute(f"GRANT USAGE, CREATE ON SCHEMA public TO {DB_USER};")
        cur.execute(f"GRANT ALL ON SCHEMA public TO {DB_USER};")
        conn.commit()

        cur.execute(f"SET ROLE {DB_USER};")
        print("🔹 Creando tablas en la base de replicación...")  
        cur.execute("""
            CREATE TABLE IF NOT EXISTS replication_groups (
                id SERIAL PRIMARY KEY,
                status INT NOT NULL DEFAULT 0 CHECK (status IN (0,1,2)),
                source INT NOT NULL,
                target INT NOT NULL,
                CONSTRAINT fk_replication_groups_db_config_source FOREIGN KEY (source) REFERENCES db_config(id) ON DELETE RESTRICT,
                CONSTRAINT fk_replication_groups_db_config_target FOREIGN KEY (target) REFERENCES db_config(id) ON DELETE RESTRICT
            );
        """)
        cur.execute("COMMENT ON COLUMN replication_groups.status IS '0 = Libre, 1 = En proceso, 2 = Error';")
                                                                                                                
        cur.execute("""
            CREATE TABLE IF NOT EXISTS replication_groups_tables (
                id SERIAL PRIMARY KEY,
                table_schema TEXT NOT NULL,
                table_name TEXT NOT NULL,
                group_id INT NOT NULL,
                keys TEXT[],
                last_key_value TEXT[],
                verify boolean DEFAULT FALSE,
                status smallint DEFAULT 0, 
                CONSTRAINT fk_replication_groups_table_id FOREIGN KEY (group_id) REFERENCES replication_groups(id) ON DELETE RESTRICT
            );
        """)
                 
        cur.execute("""
            CREATE TABLE IF NOT EXISTS audit_log (
                id SERIAL PRIMARY KEY,
                source_id INT,
                event_type CHAR(6) CHECK (event_type IN ('INSERT', 'UPDATE', 'DELETE')), 
                table_name TEXT NOT NULL,
                keys TEXT[] NOT NULL,  
                key_value TEXT[],
                changed_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
                status boolean DEFAULT FALSE,
                group_id INT NOT NULL,
                key_value_old TEXT[],
                CONSTRAINT fk_audit_log_db_config FOREIGN KEY (group_id) REFERENCES replication_groups(id) ON DELETE RESTRICT
            );
        """)
        cur.execute("CREATE INDEX idx_audit_log_partial ON audit_log (group_id, table_name, changed_at) WHERE status = FALSE;")
        cur.execute("CREATE INDEX idx_audit_log_key_value_gin ON audit_log USING GIN (key_value);")
        cur.execute("CREATE INDEX idx_audit_log_key_value_old_gin ON audit_log USING gin (key_value_old);")
        cur.execute("CREATE INDEX idx_audit_log_table_kv ON audit_log (table_name, key_value);")
                                

        cur.execute("""
            create table error_log(
                id serial,
                audit_log_id int,
                error_date timestamp WITH TIME ZONE,
                error_message text
        """)

        print("🔹 Creando vistas...")
        cur.execute("""
            create view v_replication_groups as
                select rgt.table_schema, rgt.table_name, cs.host source_host, cs.database source_database, ct.host target_host, ct.database target_database
                from replication_groups_tables rgt
                join replication_groups rg on rg.id = rgt.group_id
                join db_config cs on cs.id = rg.source
                join db_config ct on ct.id = rg.target;
        """)
        cur.execute("""
            create view v_audit_log as
                select a.id, a.event_type, cs.host source_host, cs.database source_database, rgt.table_schema, rgt.table_name, a.keys, a.key_value, a.changed_at, a.status, a.group_id, a.key_value_old,  ct.host target_host, ct.database target_database
                from audit_log a
                join replication_groups_tables rgt on rgt.group_id = a.group_id and rgt.table_schema = (string_to_array(a.table_name, '.'))[1] and rgt.table_name = (string_to_array(a.table_name, '.'))[2] 
                join replication_groups rg on rg.id = a.group_id
                join db_config cs on cs.id = rg.source
                join db_config ct on ct.id = rg.target;
        """)

        print("🔹 Asignando permisos a replicator_user...")
        cur.execute(f"GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO {DB_USER};")

        conn.commit()
        print("\n✅ Configuración completada con éxito.")

    except Exception as e:
        print(f"❌ Error en la configuración: {e}")
    
    finally:
        cur.close()
        conn.close()

if __name__ == "__main__":
    global password
    password = getpass.getpass("Introduce la clave de desencriptación: ")
    create_db_config_table()
    get_db_config()
    setup_bastion({})
