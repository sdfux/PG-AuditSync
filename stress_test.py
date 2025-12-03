import psycopg2
import time
import multiprocessing

# Configuración de la base de datos
DB_CONFIG = {
    "dbname": "test",
    "user": "postgres",
    "password": "astalaVista01#",
    "host": "localhost",  # Cambia si la base está en otro servidor
    "port": 5432  # Ajusta si usas otro puerto
}

# Número de inserciones por segundo
INSERTS_PER_SECOND = 500
DURATION = 60  # Duración en segundos

def insert_data(batch_size):
    """ Función que inserta datos en la tabla test """
    try:
        conn = psycopg2.connect(**DB_CONFIG)
        cursor = conn.cursor()

        while True:
            start_time = time.time()
            data = [(f'Nombre_{i}',) for i in range(batch_size)]
            cursor.executemany("INSERT INTO test (nom) VALUES (%s);", data)
            conn.commit()

            elapsed_time = time.time() - start_time
            sleep_time = max(0, 1 - elapsed_time)
            time.sleep(sleep_time)
    except Exception as e:
        print(f"Error: {e}")
    finally:
        cursor.close()
        conn.close()

if __name__ == "__main__":
    num_workers = 4  # Número de procesos en paralelo
    batch_size = INSERTS_PER_SECOND // num_workers  # Registros por proceso

    processes = []
    start_time = time.time()

    for _ in range(num_workers):
        p = multiprocessing.Process(target=insert_data, args=(batch_size,))
        p.start()
        processes.append(p)

    # Ejecutar por un minuto
    while time.time() - start_time < DURATION:
        time.sleep(1)

    # Terminar procesos
    for p in processes:
        p.terminate()
        p.join()

    print("Inserción finalizada.")

