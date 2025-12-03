import base64

# Función para codificar cualquier valor en base64
def encode_to_base64(value):
    if value is None:
        return None
    if isinstance(value, (int, float, bool)):  # Convertir números a string antes de codificar
        value = str(value).encode()
    elif not isinstance(value, bytes):  # Convertir otros tipos a bytes
        value = str(value).encode()

    return base64.b64encode(value).decode()

def decode_from_base64(encoded_value):
    if encoded_value is None:
        return None
    return base64.b64decode(encoded_value).decode()

# Ejemplo de uso
encoded = encode_to_base64('')  # Esto devuelve 'Z2Fibw=='
decoded = decode_from_base64(encoded)  # Esto devuelve 'gabo'

print(f"Codificado: {encoded}")  # Z2Fibw==
print(f"Decodificado: {decoded}")  # gabo
