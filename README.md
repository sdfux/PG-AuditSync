<details>
<summary><h2><code>PG AuditSync</code> English</h2></summary>

**PG AuditSync** is a tool specialized in **Key-Based Audit Synchronization (KBAS)**, designed for the asynchronous migration and replication of data from **legacy PostgreSQL 8.2 systems** to modern versions of PostgreSQL (15+).

The main value of `PG AuditSync` lies in the fact that it was developed specifically as a bridge solution for **older databases**. Standard market replication tools do not offer support for versions as old as 8.2, and a direct upgrade of the source database is not always a viable option. `PG AuditSync` resolves this gap, allowing for near real-time synchronization where it was previously not possible.

This approach differs from traditional CDC (Change Data Capture) based on WAL logs. Instead, `PG AuditSync` operates by reading custom audit tables (usually populated via database *triggers*) and manages data integrity and change traceability through the explicit use of the primary keys of the affected tables.

## Pros and Cons of `PG AuditSync` (KBAS)

### Advantages (Pros)

The advantages of this tool are directly linked to the reason it was created: compatibility with very old environments.

| Pro | Description |
| :--- | :--- |
| **Legacy Version Compatibility (PostgreSQL 8.2)** | **This is the main advantage.** `PG AuditSync` works where modern tools fail. It overcomes the limitation that PostgreSQL 8.2 does not support native logical replication nor produce WAL logs in a format that version 15+ can easily consume. |
| **Near Real-Time Synchronization (Asynchronous)** | Offers a level of data freshness far superior to a batch migration or a manual `pg_dump`. It allows the source system to remain operational while data is continuously replicated. |
| **Granular and Selective Data Control** | By relying on audit tables and primary keys, you can choose exactly which schemas, tables, or even specific rows to audit and synchronize, something that can be more complex with physical or system-level logical replication. |
| **Audit Workload Isolation** | The main processing load (recursive logic and connection retries) runs on the "bastion" database (Postgres 15+), minimizing the performance impact on the source 8.2 server, which often has limited resources. |
| **Network Error Resilience** | The retry mechanism (`MAX_RETRIES`, `RETRY_INTERVAL`) and the storage of changes in the local `audit_log` allow synchronization to pause and resume automatically if there are temporary network outages between the source and destination. |

### Disadvantages (Cons)

The disadvantages are the "price" paid for the flexibility and compatibility offered by the custom system:

| Con | Description |
| :--- | :--- |
| **Maintenance and Configuration Complexity** | The system requires significant manual configuration: *triggers* must be installed on all relevant source tables, and the structure of the `audit_log` and `error_log` tables must be maintained on the bastion. |
| **Trigger Dependency (Source Overhead)** | Although the processing load is low, the source 8.2 database must execute SQL *triggers* for every `INSERT` / `UPDATE` / `DELETE`. This adds a small transactional overhead that WAL-based CDC avoids. |
| **Higher Data Propagation Latency** | Synchronization is inherently asynchronous. Latency can be configured via the execution interval, but it means data is not perfectly synchronized millisecond-to-millisecond. |
| **Limited High-Volume Scalability** | For databases with a volume of millions of transactions per minute, this approach may struggle to keep up due to the overhead of the *triggers* and the sequential processing of audit records. |
| **Risk of Data Loss if Triggers Fail** | If a *trigger* on the source fails or is accidentally disabled, changes will never reach the `audit_log` table and, therefore, will never be replicated. |

---

### ⚠️ IMPORTANT IMPLEMENTATION NOTE

Given the custom nature and complexity of the **Key-Based Audit Synchronization** approach, it is **crucial** to perform exhaustive performance tests (stress tests) and validate data integrity in a *staging* or testing environment before its final implementation in a production environment.
</details>

<details>
<summary><h2><code>PG AuditSync</code> Español</h2></summary>

**PG AuditSync** es una herramienta especializada en **Key-Based Audit Synchronization (KBAS)** (Sincronización de Auditoría Basada en Claves), diseñada para la migración y replicación asíncrona de datos desde **sistemas heredados PostgreSQL 8.2** hacia versiones modernas de PostgreSQL (15+).

El valor principal de `PG AuditSync` reside en que fue desarrollada específicamente como una solución puente para **bases de datos antiguas**. Las herramientas de replicación estándar del mercado no ofrecen soporte para versiones tan antiguas como la 8.2, y la actualización directa de la base de datos de origen no siempre es una opción viable. `PG AuditSync` resuelve este vacío, permitiendo una sincronización casi en tiempo real donde antes no era posible.

Este enfoque difiere del CDC tradicional (Change Data Capture) basado en registros WAL. En su lugar, `PG AuditSync` opera mediante la lectura de tablas de auditoría personalizadas (pobladas usualmente a través de *triggers* de base de datos) y gestiona la integridad de los datos y la trazabilidad de los cambios mediante el uso explícito de las claves primarias de las tablas afectadas.

## Pros y Contras de `PG AuditSync` (KBAS)

### Ventajas (Pros)

Las ventajas de esta herramienta están directamente ligadas a la razón por la que fue creada: la compatibilidad con entornos muy antiguos.

| Pro | Descripción |
| :--- | :--- |
| **Compatibilidad con Versiones Heredadas (PostgreSQL 8.2)** | **Es la principal ventaja.** `PG AuditSync` funciona donde las herramientas modernas fallan. Supera la limitación de que PostgreSQL 8.2 no soporta replicación lógica nativa ni produce los WAL logs en un formato que las versiones 15+ puedan consumir fácilmente. |
| **Sincronización Casi en Tiempo Real (Asíncrona)** | Ofrece un nivel de frescura de datos muy superior a una migración por lotes (batch) o a un `pg_dump` manual. Permite que el sistema de origen permanezca operativo mientras los datos se replican continuamente. |
| **Control Granular y Selectivo de Datos** | Al basarse en tablas de auditoría y claves primarias, puedes elegir exactamente qué esquemas, tablas o incluso qué filas específicas auditar y sincronizar, algo que puede ser más complejo con la replicación física o lógica a nivel de sistema. |
| **Aislamiento de la Carga de Trabajo de Auditoría** | La carga de procesamiento principal (la lógica recursiva y los reintentos de conexión) se ejecuta en la base de datos "bastión" (Postgres 15+), minimizando el impacto en el rendimiento del servidor 8.2 de origen, más limitado en recursos. |
| **Resiliencia ante Errores de Red** | El mecanismo de reintentos (`MAX_RETRIES`, `RETRY_INTERVAL`) y el almacenamiento de cambios en el `audit_log` local permiten que la sincronización se pause y reanude automáticamente si hay cortes de red temporales entre el origen y el destino. |

### Desventajas (Contras)

Las desventajas son el "precio" que se paga por la flexibilidad y compatibilidad que ofrece el sistema personalizado:

| Contra | Descripción |
| :--- | :--- |
| **Complejidad de Mantenimiento y Configuración** | El sistema requiere una configuración manual significativa: se deben instalar *triggers* en todas las tablas relevantes del origen y mantener la estructura de las tablas `audit_log` y `error_log` en el bastión. |
| **Dependencia de Triggers (Overhead en Origen)** | Aunque la carga de procesamiento es baja, la base de datos 8.2 de origen debe ejecutar los *triggers* SQL para cada `INSERT` / `UPDATE` / `DELETE`. Esto añade una pequeña sobrecarga transaccional que el CDC basado en WAL logs evita. |
| **Mayor Latencia de Propagación de Datos** | La sincronización es inherentemente asíncrona. La latencia puede ser configurada mediante el intervalo de ejecución, pero significa que los datos no están perfectamente sincronizados milisegundo a milisegundo. |
| **Escalabilidad Limitada a Volumen Alto** | Para bases de datos con un volumen de millones de transacciones por minuto, este enfoque puede tener dificultades para mantener el ritmo debido a la sobrecarga de los *triggers* y el procesamiento secuencial de los registros de auditoría. |
| **Riesgo de Pérdida de Datos si fallan los Triggers** | Si un *trigger* en el origen falla o se deshabilita accidentalmente, los cambios nunca llegarán a la tabla `audit_log` y, por lo tanto, nunca se replicarán. |

---

### ⚠️ NOTA IMPORTANTE SOBRE LA IMPLEMENTACIÓN

Dada la naturaleza personalizada y la complejidad del enfoque **Key-Based Audit Synchronization**, es **crucial** realizar pruebas de rendimiento (stress tests) exhaustivas y validar la integridad de los datos en un ambiente de *staging* o pruebas antes de su implementación final en un entorno de producción.
</details>


