import psycopg2
import base64
from cryptography.fernet import Fernet

#Este script es para encriptar una clave ingresada de un usuario:
#Ingrese password: <- este password se encripta y se guara

# Función para derivar una clave de usuario
def derive_key(password: str) -> bytes:
    return base64.urlsafe_b64encode(password.ljust(32).encode()[:32])

# Función para conectar a la base de datos
def get_db_connection():
    return psycopg2.connect(
        dbname="replication_db",
        port="5434"
    )

# Función para encriptar un string y guardarlo en la base de datos
def encrypt_and_store(password: str, original_string: str):
    key = derive_key(password)
    cipher = Fernet(key)
    encrypted_string = cipher.encrypt(original_string.encode())

    conn = get_db_connection()
    try:
        with conn:
            with conn.cursor() as cur:
                cur.execute("""
                    CREATE TABLE IF NOT EXISTS encrypted_data (
                        id SERIAL PRIMARY KEY,
                        encrypted_value TEXT NOT NULL
                    )
                """)
                cur.execute("INSERT INTO encrypted_data (encrypted_value) VALUES (%s)", (encrypted_string.decode(),))
                print("✅ Valor encriptado guardado exitosamente.")
    finally:
        conn.close()

# Función para encriptar un string
def encrypt_string(password: str, original_string: str) -> str:
    key = derive_key(password)
    cipher = Fernet(key)
    encrypted_string = cipher.encrypt(original_string.encode())
    return encrypted_string.decode()

# Función para desencriptar un string recibido
def decrypt_string(password: str, encrypted_string: str) -> str:
    key = derive_key(password)
    cipher = Fernet(key)

    try:
        decrypted_string = cipher.decrypt(encrypted_string.encode()).decode()
        return decrypted_string
    except Exception:
        raise ValueError("❌ Clave incorrecta o datos corruptos.")

# Función para obtener el último string encriptado de la base de datos y desencriptarlo
def decrypt_from_db(password: str) -> str:
    conn = get_db_connection()
    try:
        with conn.cursor() as cur:
            cur.execute("SELECT encrypted_value FROM encrypted_data ORDER BY id DESC LIMIT 1")
            row = cur.fetchone()
            if row:
                encrypted_value = row[0]
                return decrypt_string(password, encrypted_value)
            else:
                raise ValueError("❌ No hay datos en la base de datos.")
    finally:
        conn.close()
