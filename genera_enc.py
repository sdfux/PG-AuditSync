from cryptography.fernet import Fernet

# Genera una nueva clave de 32 bytes URL-safe codificada en base64
ENCRYPTION_KEY = Fernet.generate_key()  # Esto te genera una clave válida

print(f"🔑 La clave generada es: {ENCRYPTION_KEY}")
