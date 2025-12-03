import psycopg2
import base64
import em
import getpass
from cryptography.fernet import Fernet
from functools import lru_cache

@lru_cache(maxsize=1)  # Almacena solo el resultado más reciente
def __get_pass() -> bytes:
    password = getpass.getpass("Introduce la clave de desencriptación: ")
    conn_bastion = psycopg2.connect(port=5434, dbname='replication_db')
    cur_bastion = conn_bastion.cursor()
    cur_bastion.execute("SELECT password FROM db_config WHERE id = 1;")
    result = cur_bastion.fetchone()
    encryption_key = em.decrypt_string(password, result[0])
    encryption_key = base64.urlsafe_b64decode(encryption_key)
    cur_bastion.close()
    conn_bastion.close()
    return encryption_key

def __decrypt_password(encrypted_password: str, encryption_key: bytes) -> str:
    """Desencripta la contraseña usando Fernet, esperando que el valor esté en formato base64."""
    fernet = Fernet(encryption_key)
    try:
        encrypted_password = encrypted_password + '=' * (4 - len(encrypted_password) % 4)
        encrypted_bytes = base64.urlsafe_b64decode(encrypted_password)
        return fernet.decrypt(encrypted_bytes).decode('utf-8')
    except Exception as e:
        print(f"❌ Error al desencriptar la contraseña: {e}")
        return None

def get_db_config(id):
    """
    INPUT: id de db_config \n
    OUTPUT: tuple: id, host, port, database, db_user, password
    """
    encryption_key=__get_pass()
    conn_bastion = psycopg2.connect(port=5434, dbname='replication_db')
    cur_bastion = conn_bastion.cursor()
    cur_bastion.execute("SELECT id, host, database, db_user, password, port FROM db_config WHERE id = %s", (id,))
    db_config = cur_bastion.fetchone()
    db_config = db_config[:4] + (__decrypt_password(db_config[4], encryption_key),) + db_config[5:]
    cur_bastion.close()
    conn_bastion.close()
    return db_config

def get_group(id):
    """
    Obtiene el origen y destino de un grupo.

    Parameters:
        id (int): El ID del grupo.

    Returns:
        tuple: Contiene dos tuplas con los detalles de origen y destino:
            - Origen: (id, host, database, db_user, password, port, source)
            - Destino: (id, host, database, db_user, password, port, target)
    """
    conn_bastion = psycopg2.connect(port=5434, dbname='replication_db')
    cur_bastion = conn_bastion.cursor()
    cur_bastion.execute("select source, target from replication_groups where id = %s", (id,)) 
    config = cur_bastion.fetchone()
    source, target = config
    cur_bastion.close()
    conn_bastion.close()
    source=get_db_config(source) + ('source',)
    target=get_db_config(target) + ('target',)
    db_config = (source, target)
    return db_config


