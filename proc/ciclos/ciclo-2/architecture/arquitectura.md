# Arquitectura prevista del incremento — ciclo 2

| Campo | Valor |
|---|---|
| Estado | Dirección validada; servicio y cliente implementados; ciclo cerrado con los límites del [acta](../acta-cierre.md) |
| Referencia común | [Modelo arquitectónico consolidado `ARQ-001`](../../../architecture/modelo-arquitectonico.md) |
| Alcance | [Alcance del ciclo 2](../alcance.md) |
| Fuentes | [Decisiones de diseño](../diseno/decisiones.md), [modelo funcional común](../../../funcional/modelo-funcional.md), [modelo de dominio](../../../domain/entities/dominio.md) |
| Interacción | [Navegación](../diseno/navegacion.md) y [bocetos](../diseno/bocetos/bocetos-baja-fidelidad.md) |

Esta vista conserva la dirección arquitectónica formulada durante el diseño.
El servicio y el cliente de referencia implementan los recorridos seleccionados
del ciclo 2. Algunas formulaciones posteriores en esta vista describen estados
históricos; el [acta](../acta-cierre.md) y el
[modelo común](../../../architecture/modelo-arquitectonico.md) precisan la
situación y sus límites.

## 1. Contexto y límites

El profesorado proporcionará un servicio de datos ampliado para ciclos 1 y 2.
El alumnado podrá implementar en Flutter el incremento opcional del ciclo 2;
no se requiere desarrollar el backend para esa entrega.

El incremento incorporará citas de inicio fijo, objetivos de un nivel y sus
asociaciones opcionales, manteniendo las tareas del ciclo 1. La conversión de
tipos, las tareas con plazo, la finalización de citas y la eliminación de
objetivos quedan fuera del ciclo. La solución seguirá requiriendo conexión con
el servicio: no se incorporan cuentas, sincronización ni modo sin conexión.

## 2. Componentes y responsabilidades previstas

```mermaid
flowchart LR
    P["Persona"] --> C
    subgraph CLIENTE["Cliente Flutter para el ciclo 2 — previsto"]
        C["Interfaz y estado<br/>tareas, citas y objetivos"]
        H["Acceso HTTP<br/>y modelos de cliente"]
        C --> H
    end
    subgraph SERVICIO["Servicio de datos FastAPI — incremento previsto"]
        API["Operaciones API<br/>y validación"]
        APP["Lógica de tareas, citas,<br/>objetivos y asociaciones"]
        TIME["Zona configurada<br/>e interpretación temporal"]
        DATA["Acceso a persistencia"]
        API --> APP
        APP --> TIME
        APP --> DATA
    end
    subgraph DB["MongoDB — representación prevista"]
        ITEMS[("Colección común<br/>tareas y citas")]
        GOALS[("Objetivos<br/>entidades diferenciadas")]
    end
    H -->|"HTTP / JSON"| API
    DATA --> ITEMS
    DATA --> GOALS
```

| Elemento | Responsabilidad prevista |
|---|---|
| Cliente Flutter | Mantener la matriz y los recorridos del ciclo 1; ofrecer consulta y registro de citas, gestión de objetivos y asociaciones. Consultar y mostrar la zona configurada antes de guardar una cita. |
| Operaciones API | Ofrecer las capacidades del incremento y mantener las operaciones usadas por el cliente del ciclo 1. Validar entradas y comunicar errores; la dirección de los contratos está validada y sus detalles siguen pendientes. |
| Lógica de aplicación | Distinguir tareas ordinarias y citas, aplicar las reglas de objetivos y asociaciones y preservar los comportamientos anteriores. |
| Interpretación temporal | Obtener la zona configurada del servicio, validar la fecha y hora local de la cita y conservar un instante inequívoco y la zona original. |
| Persistencia | Conservar tareas y citas en una colección común y objetivos como entidades diferenciadas, según `C2-DIS-03`; resolver asociaciones mostrando los datos actuales del objetivo. |

La tabla describe **responsabilidades**, no obliga a crear un componente,
archivo, proceso o microservicio independiente para cada fila. Su organización
se concretará durante el diseño técnico. El modelo conceptual de producto se
mantiene en [`proc/domain/`](../../../domain/entities/dominio.md); una colección
física no define por sí sola el modelo de dominio.

## 3. Datos, tipos y asociaciones

- Los nuevos documentos distinguirán tareas ordinarias `ANYTIME` y citas
  `FIXED`. `DEADLINE` y la conversión entre tipos no se implementan en C2.
- Las citas conservarán su instante de inicio y la zona utilizada al crearlas.
  Se presentarán en su zona original y se ordenarán por instante. Un cambio de
  zona configurada afectará a las citas nuevas, no a las ya guardadas.
- Una tarea o cita puede tener cero o un objetivo directo. Los objetivos tienen
  identidad propia, nombre y prioridad; los nombres pueden repetirse.
- Las consultas de asociaciones deben permitir mostrar nombre y prioridad
  **actuales** del objetivo. Asociar, cambiar o desvincular no modifica la
  clasificación ni elimina los elementos.
- Las citas no aparecerán en la consulta de tareas ordinarias usada por el
  cliente anterior ni en los cuadrantes. La dirección validada del
  [contrato de objetivos](../diseno/api/contrato-objetivos.md) utiliza consultas
  separadas para tareas y citas; sus detalles siguen pendientes.

La [representación física validada](../diseno/persistencia.md) prevé `tasks`
para ambos tipos, `objectives` con identificadores `ObjectId`, referencias
opcionales, inicio de cita como fecha BSON UTC y zona original como texto IANA.
Quedan pendientes algunos nombres físicos, la forma canónica de ausencia de
referencia, los índices y detalles de consulta. La colección común no obliga a
representar la entidad conceptual con los mismos campos.

## 4. Comportamiento temporal previsto

```mermaid
sequenceDiagram
    actor P as Persona
    participant C as Cliente Flutter
    participant A as Servicio de datos
    participant D as MongoDB
    C->>A: Consultar zona configurada
    A-->>C: Zona para citas nuevas
    C-->>P: Mostrar zona
    P->>C: Introducir fecha y hora local y confirmar
    C->>A: Solicitar creación de cita
    A->>A: Validar datos y hora en zona configurada
    alt Hora válida y zona disponible
        A->>D: Conservar cita con instante y zona original
        D-->>A: Resultado de persistencia
        A-->>C: Creación confirmada
        C-->>P: Informar y permitir consultar la cita
    else Hora inexistente o ambigua
        A-->>C: Informar del problema
        C-->>P: Solicitar otra hora no ambigua
    else Zona ausente o inválida
        A-->>C: Informar de configuración no disponible
        C-->>P: No presentar la cita como creada
    end
```

El diagrama es conceptual. La dirección validada del
[contrato de citas](../diseno/api/contrato-citas.md) prevé que el cliente envíe
la zona mostrada y que el servicio rechace la creación si ya no coincide con la
configuración. El servicio captura una única referencia de zona por operación;
se han comprobado casos de API e integración. Si la operación no se
confirma, el cliente no debe afirmar que la cita se guardó.

## 5. Compatibilidad y evolución de datos

La estrategia acordada en `C2-DIS-04` sustituye la migración por iniciar esta
entrega desde una base vacía. No se conservan los datos de prueba anteriores;
para instalaciones que necesiten preservarlos se requerirá otra estrategia.
Las tareas nuevas serán `ANYTIME` y las citas `FIXED`. Los datos nuevos
confirmados deben persistir.

La inicialización y su prueba en una base aislada están pendientes. No se ha
limpiado ninguna base: identificar instancia, base y alcance y obtener una
confirmación separada antes de cualquier limpieza efectiva.

La API ampliada debe conservar las peticiones y campos de respuesta utilizados
por el cliente del ciclo 1; sus consultas de tareas no deberán devolver citas.
La compatibilidad y la regresión se comprobarán antes de entregar el servicio.

## 6. Vista de despliegue prevista

```mermaid
flowchart LR
    subgraph HOST["Máquina de desarrollo"]
        C["Flutter web / Android"]
        subgraph COMPOSE["Docker Compose"]
            API["Servicio de datos<br/>ciclos 1 y 2 previstos"]
            DB[("MongoDB")]
            VOL[("Volumen persistente")]
            API --> DB
            DB --- VOL
        end
        C -->|"HTTP / JSON"| API
    end
```

Se mantiene la dirección arquitectónica de un servicio de datos y un servicio de
almacenamiento; no se presupone añadir microservicios. La zona se lee de
`APPOINTMENT_TIME_ZONE` al arrancar y se puede consultar. La interpretación
temporal está integrada con las citas persistidas. Las rutas y formatos
validados están recogidos en los contratos de diseño, junto a sus detalles pendientes.

Esta vista no añade autenticación, transporte protegido para producción, cuentas,
sincronización ni funcionamiento sin conexión. La configuración de desarrollo
local no debe exponerse como solución de producción para datos privados.

## 7. Correspondencia con el alcance y verificación

| Capacidad | Responsabilidades implicadas | Referencia |
|---|---|---|
| Crear y consultar citas | Cliente, validación e interpretación temporal en el servicio, persistencia común. | `CU-006`, `CU-007`, `C2-AC-01`–`04` |
| Gestionar objetivos | Cliente, operaciones de objetivos, validación y persistencia de objetivos. | `CU-008`–`CU-010`, `C2-AC-05`–`06` |
| Asociar o desvincular | Cliente, validación de objetivo existente y persistencia/consulta de la relación. | `CU-011`, `CU-012`, `C2-AC-07`–`08` |
| Conservar datos nuevos y compatibilidad | Persistencia e inicialización; pruebas del cliente y API anteriores con datos nuevos. | `C2-AC-09`–`10` |
| Uso móvil | Navegación y controles del cliente; la arquitectura no acredita por sí sola la interacción. | `C2-AC-11` |

Las pruebas de API, integración, inicialización y regresión se definirán junto al
contrato. Deben cubrir fechas válidas, inexistentes y ambiguas, modificación
de la zona configurada, citas de zonas diferentes, objetivos duplicados,
objetivos inexistentes, recuperación de datos y compatibilidad del ciclo 1.
La evaluación de uso y sus evidencias se tratarán por separado; esta propuesta
no declara superado ningún criterio.
