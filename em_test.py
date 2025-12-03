import em

# Parámetros de prueba
password = "astalaVista01#"
string_a_encriptar = "UXM0NWdWRTRWWDBMQUVKVDlMcU1FRTgtMUtVcDFCSlEtaW1oRzdhSVQyRT0="

# Encriptar y almacenar en la base de datos
#em.encrypt_and_store(password, string_a_encriptar)

# Obtener el último string encriptado y desencriptarlo
try:
    decrypted = em.decrypt_from_db(password)
    print(f"🔓 String desencriptado desde la base de datos: {decrypted}")
except ValueError as e:
    print(e)

# Si tienes un string encriptado externo, también puedes desencriptarlo
encrypted_string = "gAAAAABnuH6QJiSgm90O3mT0m71me_GVhJ1aApK8OX7e6y2D-T19gmG75LaWi6_H2Ujov1lMikCuSKOQHP4lxqL0pUlEI5RvbBR7YPamHSVYkxVrR5gZILQacYw-XyWx6APVEPJEVnVuzHFTekpsMleuZZESetr69A=="
try:
    decrypted_external = em.decrypt_string(password, encrypted_string)
    print(f"🔓 String desencriptado desde variable externa: {decrypted_external}")
except ValueError as e:
    print(e)
