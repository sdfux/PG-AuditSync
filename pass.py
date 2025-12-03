from cryptography.fernet import Fernet

ENCRYPTION_KEY = b'fuvxxw6w2QaHSd6oePT4cfXIKCJi0xtbZ6U1qqtIUyE='  # Cambia esto por una clave segura


def encrypt_password(password: str) -> bytes:
    """Encripta la contraseña usando Fernet."""
    fernet = Fernet(ENCRYPTION_KEY)
    encrypted = fernet.encrypt(password.encode())
    return encrypted

def decrypt_password(encrypted_password: bytes) -> str:
    """Desencripta la contraseña usando Fernet."""
    fernet = Fernet(ENCRYPTION_KEY)
    decrypted = fernet.decrypt(encrypted_password).decode()
    return decrypted


t = encrypt_password('hola');
print(t);
d = decrypt_password(t);
print(d);


