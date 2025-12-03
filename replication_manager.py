import psycopg2

# Configuración de conexión
DB_PORT = "5434"
DB_NAME = "replication_db"
conn = psycopg2.connect(port=DB_PORT, dbname=DB_NAME)
conn.autocommit = True
cursor = conn.cursor()

def mostrar_db_config():
    """Muestra las opciones disponibles en db_config (para source y target)."""
    cursor.execute("SELECT id, host, port, database FROM db_config where id > 1;")
    rows = cursor.fetchall()
    print("\nOpciones disponibles en db_config:")
    for row in rows:
        print(f"ID: {row[0]}, Host: {row[1]}, Puerto: {row[2]}, DB: {row[3]}")
    return [row[0] for row in rows]

def mostrar_grupos(filtrar_tabla=None):
    """Muestra los grupos existentes."""
    if filtrar_tabla:
        cursor.execute(
            """
            SELECT rg.id, rg.source, rg.target
            FROM replication_groups rg
            JOIN replication_groups_tables rgt ON rg.id = rgt.group_id
            WHERE rgt.table_name ILIKE %s;
            """,
            (f"%{filtrar_tabla}%",),
        )
    else:
        cursor.execute("SELECT id, source, target FROM replication_groups;")

    rows = cursor.fetchall()
    if not rows:
        print("\nNo hay grupos disponibles.")
        return []
    
    print("\nGrupos disponibles:")
    for row in rows:
        print(f"ID: {row[0]}, Source: {row[1]}, Target: {row[2]}")
    return rows

def seleccionar_grupo():
    """Permite al usuario seleccionar un grupo."""
    filtro = input("\nBuscar grupo por nombre de tabla (dejar vacío para mostrar todos): ")
    grupos = mostrar_grupos(filtro if filtro else None)

    if not grupos:
        return None

    while True:
        try:
            group_id = int(input("\nElige el ID del grupo: "))
            for grupo in grupos:
                if grupo[0] == group_id:
                    return grupo
            print("ID inválido. Inténtalo de nuevo.")
        except ValueError:
            print("Entrada inválida. Ingresa un número.")

def agregar_grupo():
    """Agrega un nuevo grupo a replication_groups."""
    mostrar_db_config()
    
    source = int(input("\nElige el ID del source: "))
    target = int(input("Elige el ID del target: "))

    cursor.execute(
        "INSERT INTO replication_groups (source, target) VALUES (%s, %s) RETURNING id;",
        (source, target),
    )
    group_id = cursor.fetchone()[0]

    print(f"\nGrupo agregado con ID: {group_id}")

def modificar_grupo():
    """Permite modificar status, source o target de un grupo."""
    grupo = seleccionar_grupo()
    if not grupo:
        return

    group_id, source, target = grupo
    cursor.execute("SELECT status FROM replication_groups WHERE id = %s;", (group_id,))
    status = cursor.fetchone()[0]

    nuevo_status = input(f"Nuevo status (Actual: {status}) [Enter para mantener]: ") or status
    mostrar_db_config()
    nuevo_source = input(f"Nuevo source (Actual: {source}) [Enter para mantener]: ") or source
    nuevo_target = input(f"Nuevo target (Actual: {target}) [Enter para mantener]: ") or target

    cursor.execute(
        "UPDATE replication_groups SET status = %s, source = %s, target = %s WHERE id = %s;",
        (int(nuevo_status), int(nuevo_source), int(nuevo_target), group_id),
    )
    print("Grupo actualizado correctamente.")

def modificar_tablas():
    """Permite modificar, quitar o agregar tablas en un grupo."""
    grupo = seleccionar_grupo()
    if not grupo:
        return

    while True:
        print(f"\nUsando grupo ID: {grupo[0]}, Source: {grupo[1]}, Target: {grupo[2]}")
        print("1. Agregar tablas")
        print("2. Modificar una tabla")
        print("3. Quitar una tabla específica")
        print("4. Borrar todas las tablas de un grupo")
        print("5. Cambiar grupo")
        print("6. Regresar")

        opcion = input("Selecciona una opción: ")

        if opcion == "1":  # Agregar una tabla
            while True:
                table_schema = input("Escribe el schema de la tabla (Enter para salir): ")
                if not table_schema:
                    break
                table_name = input("Escribe el nombre de la tabla: ")
                cursor.execute(
                    "INSERT INTO replication_groups_tables (table_schema, table_name, group_id) VALUES (%s, %s, %s);",
                    (table_schema, table_name, grupo[0]),
                )
                print(f"Tabla {table_schema}.{table_name} agregada al grupo {grupo[0]}")

        elif opcion == "2":  # Modificar una tabla
            cursor.execute(
                "SELECT id, table_schema, table_name FROM replication_groups_tables WHERE group_id = %s;", (grupo[0],))
            tablas = cursor.fetchall()
            
            if not tablas:
                print("No hay tablas en este grupo.")
                continue
        
            print("\nTablas en este grupo:")
            for tabla in tablas:
                print(f"ID: {tabla[0]}, Schema: {tabla[1]}, Nombre: {tabla[2]}")
        
            try:
                table_id = int(input("Elige el ID de la tabla a modificar: "))
                tabla_seleccionada = next((t for t in tablas if t[0] == table_id), None)
        
                if not tabla_seleccionada:
                    print("ID inválido. Inténtalo de nuevo.")
                    continue
        
                nuevo_schema = input(f"Nuevo schema [Actual: {tabla_seleccionada[1]}] [Enter para mantener]: ") or tabla_seleccionada[1]
                nuevo_nombre = input(f"Nuevo nombre de tabla [Actual: {tabla_seleccionada[2]}] [Enter para mantener]: ") or tabla_seleccionada[2]
        
                cursor.execute("UPDATE replication_groups_tables SET table_schema = %s, table_name = %s WHERE id = %s;",
                               (nuevo_schema, nuevo_nombre, table_id))
                print("Tabla modificada correctamente.")
        
            except ValueError:
                print("Entrada inválida. Ingresa un número.")

        elif opcion == "3":  # Quitar una tabla específica
            cursor.execute(
                "SELECT id, table_schema, table_name FROM replication_groups_tables WHERE group_id = %s;", (grupo[0],))
            tablas = cursor.fetchall()
            if not tablas:
                print("No hay tablas en este grupo.")
                continue

            print("\nTablas en este grupo:")
            for tabla in tablas:
                print(f"ID: {tabla[0]}, Schema: {tabla[1]}, Nombre: {tabla[2]}")
            
            table_id = int(input("Elige el ID de la tabla a quitar: "))
            cursor.execute("DELETE FROM replication_groups_tables WHERE id = %s;", (table_id,))
            print("Tabla eliminada del grupo.")

        elif opcion == "4":  # Borrar todas las tablas de un grupo
            cursor.execute("SELECT id, table_schema, table_name FROM replication_groups_tables WHERE group_id = %s;", (grupo[0],))
            tablas = cursor.fetchall()
            
            if not tablas:
                print("No hay tablas en este grupo para borrar.")
                continue
        
            print("\nTablas en este grupo:")
            for tabla in tablas:
                print(f"ID: {tabla[0]}, Schema: {tabla[1]}, Nombre: {tabla[2]}")
        
            confirmacion = input("\n¿Estás seguro de que quieres borrar todas las tablas de este grupo? (escribe 'CONFIRMAR' para continuar): ")
            
            if confirmacion.strip().upper() == "CONFIRMAR":
                cursor.execute("DELETE FROM replication_groups_tables WHERE group_id = %s;", (grupo[0],))
                print("Todas las tablas del grupo han sido eliminadas.")
            else:
                print("Operación cancelada.")

        elif opcion == "5":  # Cambiar grupo
            grupo = seleccionar_grupo()
            if not grupo:
                return
        
        elif opcion == "6":  # Regresar al menú principal
            break

def borrar_grupo():
    """Elimina un grupo seleccionado por el usuario y sus tablas asociadas."""
    grupo = seleccionar_grupo()

    if grupo:
        # Mostrar tablas asociadas a este grupo
        cursor.execute("SELECT table_schema, table_name FROM replication_groups_tables WHERE group_id = %s;", (grupo[0],))
        tablas = cursor.fetchall()

        if tablas:
            print("\nEste grupo tiene las siguientes tablas asociadas:")
            for tabla in tablas:
                print(f"Schema: {tabla[0]}, Nombre: {tabla[1]}")

        # Confirmación antes de borrar
        confirmacion = input("\n¿Estás seguro de que quieres borrar este grupo y todas las tablas asociadas? (escribe 'CONFIRMAR' para continuar): ")

        if confirmacion.strip().upper() == "CONFIRMAR":
            # Borrar las tablas asociadas
            cursor.execute("DELETE FROM replication_groups_tables WHERE group_id = %s;", (grupo[0],))
            # Borrar el grupo
            cursor.execute("DELETE FROM replication_groups WHERE id = %s;", (grupo[0],))
            print(f"Grupo con ID {grupo[0]} y sus tablas asociadas han sido eliminados correctamente.")
        else:
            print("Operación cancelada.")

# Menú principal
while True:
    print("\n1. Agregar Grupo")
    print("2. Modificar Grupo")
    print("3. Borrar Grupo")
    print("4. Configurar Tablas")
    print("5. Salir")
    
    opcion = input("Selecciona una opción: ")
    
    if opcion == "1":
        agregar_grupo()
    elif opcion == "2":
        modificar_grupo()
    elif opcion == "3":
        borrar_grupo()
    elif opcion == "4":
        modificar_tablas()
    elif opcion == "5":
        break

cursor.close()
conn.close()
