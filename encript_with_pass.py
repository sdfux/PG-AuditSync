from cryptography.hazmat.primitives.kdf.pbkdf2 import PBKDF2HMAC
from cryptography.hazmat.primitives import hashes
from cryptography.hazmat.backends import default_backend
from cryptography.fernet import Fernet
import base64

def generar_clave(password: str) -> bytes:
    """Genera una clave segura derivada de la contraseña proporcionada."""
    kdf = PBKDF2HMAC(
        algorithm=hashes.SHA256(),
        length=32,
        salt=b"",  # No usamos salt
        iterations=2000000,  # Aumentamos iteraciones para mayor seguridad
        backend=default_backend()
    )
    return base64.urlsafe_b64encode(kdf.derive(password.encode()))

def encriptar(mensaje: str, password: str) -> bytes:
    """Encripta un mensaje con una clave derivada de la contraseña."""
    clave = generar_clave(password)
    fernet = Fernet(clave)
    return fernet.encrypt(mensaje.encode())

def desencriptar(mensaje_encriptado: bytes, password: str) -> str:
    """Desencripta un mensaje con la clave derivada de la contraseña."""
    clave = generar_clave(password)
    fernet = Fernet(clave)
    return fernet.decrypt(mensaje_encriptado).decode()

# Ejemplo de uso
password = input("Ingrese clave: ")  # Ejemplo: astalaVista01#
mensaje = "Este es un mensaje secreto."

# Encriptar
mensaje_encriptado = encriptar(mensaje, password)
print(f"Mensaje encriptado: {mensaje_encriptado}")

# Desencriptar
password_ingresada = input("Ingrese la clave nuevamente para desencriptar: ")
mensaje_desencriptado = desencriptar(mensaje_encriptado, password_ingresada)
print(f"Mensaje desencriptado: {mensaje_desencriptado}")


print(desencriptar(b"\x674141414141426e72685678495543764a715743514f655939313359337638462d72707072767632326735754b57597154646b52743046554c356454723549704a396e6d6d79534b7351665332375837595231556a435a3757377232474270324c365337525f46444a6a6d4e5649546c74774967447a7533356d4177516b4336535a4b436d624d5a7a374653574a4b5545495248614763716b774c47772d305379513d3d"))
