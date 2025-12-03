import psycopg2
import time
import em
import getpass
import base64
from cryptography.fernet import Fernet

# Configuración de la base de datos local donde se ejecuta el script
DB_NAME = "replication_db"
DB_PORT = "5434"

# Intervalo en segundos para la ejecución periódica (ajustable)
INTERVALO_SEGUNDOS = 5  # Cambia este valor según sea necesario


def obtener_fuentes():
    """Obtiene las bases de datos fuente desde replication_groups y sus credenciales desde db_config."""
    try:
        conn = psycopg2.connect(port=DB_PORT, dbname=DB_NAME)
        cur = conn.cursor()

        query = """
            SELECT distinct dc.host, dc.port, dc.database, dc.db_user, dc.password
            FROM replication_groups rg
            JOIN db_config dc ON rg.source = dc.id
            WHERE rg.status = 0;
        """
        cur.execute(query)
        fuentes = cur.fetchall()

        cur.close()
        conn.close()
        return fuentes

    except Exception as e:
        print(f"Error al obtener fuentes: {e}")
        return []


def obtener_datos_audit_log(host, port, database, user, password):
    """Se conecta a una fuente y obtiene los datos de _gbo_audit_log con status = false."""
    try:
        conn = psycopg2.connect(host=host, port=port, dbname=database, user=user, password=password)
        cur = conn.cursor()

        query = "SELECT id, event_type, table_name, keys, key_value, changed_at, status, group_id, key_value_old FROM _gbo_audit_log WHERE status = false FOR UPDATE;"
        cur.execute(query)
        datos = cur.fetchall()

        if datos:
            ids = [str(row[0]) for row in datos]  # Asume que el primer campo es el ID único
        else:
            ids = []

        cur.close()
        conn.close()
        return datos, ids

    except Exception as e:
        print(f"Error al obtener datos de {database}@{host}:{port} - {e}")
        return [], []


def insertar_datos_audit_log(datos):
    """Inserta los datos en la tabla audit_log en una transacción. Si algo falla, revierte todo."""
    if not datos:
        return []

    try:
        conn = psycopg2.connect(port=DB_PORT, dbname=DB_NAME)
        cur = conn.cursor()

        query = """
            INSERT INTO audit_log (source_id, event_type, table_name, keys, key_value, changed_at, status, group_id, key_value_old)
            VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s);
        """
        cur.executemany(query, datos)

        conn.commit()

        cur.close()
        conn.close()

        print(f"Insertados {len(datos)} registros en audit_log.")
        return [row[0] for row in datos]  # Retornamos los mismos IDs de origen

    except Exception as e:
        conn.rollback()
        print(f"Error al insertar datos en audit_log: {e}")
        return []

def actualizar_status_audit_log(host, port, database, user, password, ids):
    """Actualiza el status en _gbo_audit_log solo para los registros insertados correctamente."""
    if not ids:
        return

    try:
        conn = psycopg2.connect(host=host, port=port, dbname=database, user=user, password=password)
        cur = conn.cursor()

        # Convertimos los IDs a strings para evitar el error
        ids_str = ",".join(map(str, ids))

        query = f"UPDATE _gbo_audit_log SET status = true WHERE id IN ({ids_str});"
        cur.execute(query)

        conn.commit()
        cur.close()
        conn.close()

        print(f"Actualizados {len(ids)} registros en _gbo_audit_log en {database}.")

    except Exception as e:
        print(f"Error al actualizar status en {database}@{host}:{port} - {e}")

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

def main():
    password = getpass.getpass("Introduce la clave de desencriptación: ")

    conn = psycopg2.connect(port=DB_PORT, dbname=DB_NAME)
    cur = conn.cursor()
    cur.execute("SELECT password FROM db_config WHERE id = 1;")
    result = cur.fetchone()
    encryption_key = em.decrypt_string(password, result[0])
    encryption_key = base64.urlsafe_b64decode(encryption_key)
    global ENCRYPTION_KEY
    ENCRYPTION_KEY = encryption_key
    cur.close()
    conn.close()
    
    """Ejecuta el proceso de replicación periódicamente."""
    while True:
        print("Iniciando proceso de replicación...")

        fuentes = obtener_fuentes()
        if not fuentes:
            print("No hay fuentes activas en replication_groups.")
        else:
            for host, port, database, user, password in fuentes:
                password=decrypt_password(password)
                print(f"Procesando fuente: {database}@{host}:{port}")

                datos, ids = obtener_datos_audit_log(host, port, database, user, password)
                if not datos:
                    print("No hay nuevos registros para copiar.")
                    continue

                inserted_ids = insertar_datos_audit_log(datos)

                if inserted_ids:
                    actualizar_status_audit_log(host, port, database, user, password, inserted_ids)

        print(f"Esperando {INTERVALO_SEGUNDOS} segundos para la próxima ejecución...\n")
        time.sleep(INTERVALO_SEGUNDOS)


if __name__ == "__main__":
    main()
