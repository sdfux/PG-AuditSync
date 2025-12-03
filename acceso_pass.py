import psycopg2
import base64
import getpass
from cryptography.fernet import Fernet

# Función para derivar una clave de usuario
def derive_key(password: str) -> bytes:
    return base64.urlsafe_b64encode(password.ljust(32).encode()[:32])

# Función para conectar a la base de datos
def get_db_connection():
    return psycopg2.connect(
        dbname="replication_db",
        port="5434"
    )

# Función para encriptar y guardar en la base de datos
def encrypt_and_store():
    password = getpass.getpass("Introduce la clave de encriptación: ")
    key = derive_key(password)
    cipher = Fernet(key)

    # String a encriptar
    original_string = "UXM0NWdWRTRWWDBMQUVKVDlMcU1FRTgtMUtVcDFCSlEtaW1oRzdhSVQyRT0="
    encrypted_string = cipher.encrypt(original_string.encode())

    # Guardar en la base de datos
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
                print("Valor encriptado guardado exitosamente.")
    finally:
        conn.close()

# Función para obtener y desencriptar desde la base de datos
def decrypt_from_db():
    password = getpass.getpass("Introduce la clave de desencriptación: ")
    key = derive_key(password)
    cipher = Fernet(key)

    conn = get_db_connection()
    try:
        with conn.cursor() as cur:
            #cur.execute("SELECT encrypted_value FROM encrypted_data ORDER BY id DESC LIMIT 1")
            cur.execute("SELECT encrypted_value FROM encrypted_data where id = 1")
            row = cur.fetchone()
            if row:
                encrypted_value = row[0]
                try:
                    decrypted_string = cipher.decrypt(encrypted_value.encode()).decode()
                    print(f"String desencriptado: {decrypted_string}")
                except Exception as e:
                    print("Error: Clave incorrecta o datos corruptos.")
            else:
                print("No hay datos en la base de datos.")
    finally:
        conn.close()

# Menú principal
def main():
    while True:
        print("\n1. Encriptar y guardar")
        print("2. Obtener y desencriptar")
        print("3. Salir")
        choice = input("Elige una opción: ")

        if choice == "1":
            encrypt_and_store()
        elif choice == "2":
            decrypt_from_db()
        elif choice == "3":
            break
        else:
            print("Opción no válida, intenta de nuevo.")

if __name__ == "__main__":
    main()
