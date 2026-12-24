# Arquitectura del incremento — ciclo 1

| Campo | Valor |
|---|---|
| Estado | Descripción del prototipo implementado para el ciclo 1; el cierre y sus límites constan en el [acta](../acta-cierre.md) |
| Referencia común | [Modelo arquitectónico consolidado `ARQ-001`](../../../architecture/modelo-arquitectonico.md) |
| Alcance funcional | [Alcance del ciclo](../alcance.md) |
| Trazabilidad y verificación | [Trazabilidad](../trazabilidad.md) y [resultados consolidados](../verificacion/resultados-consolidados.md) |

Este documento es la **vista específica del incremento**. El modelo común
describe componentes, interfaces, despliegue y decisiones; aquí se registra qué
parte se usa en el ciclo 1 y qué queda fuera. La documentación de `docs/` es
auxiliar y no sustituye al modelo arquitectónico de `proc/architecture/`.

## Arquitectura aplicada

```mermaid
flowchart LR
    P["Persona"] --> C["Flutter<br/>web o Android"]
    C -->|"REST / JSON"| A["API FastAPI<br/>servicio de datos"]
    A -->|"PyMongo"| M[("MongoDB<br/>tasks")]
    M --- V[("Volumen Docker")]
```

Flutter presenta las tareas y deriva las secciones de la matriz. La API valida
y procesa las operaciones; MongoDB conserva los datos confirmados. Compose
ejecuta API y MongoDB, mientras que el cliente se ejecuta fuera de Compose.
Durante el desarrollo la API puede ejecutarse desde PyCharm o terminal en lugar
de su contenedor. No se presupone un backend de varios microservicios de negocio.

## Correspondencia con el alcance del ciclo

| Capacidad | Elementos arquitectónicos | Referencias del ciclo |
|---|---|---|
| Crear y consultar tareas | Formulario, `TaskApi`, rutas REST, `TaskService`, repositorio y MongoDB. | `RF-001`, `C1-AC-01`–`02` |
| Clasificar y mostrar pendientes | Diálogo, `PATCH` de clasificación y valores persistidos; el cliente deriva los cuadrantes y la sección sin clasificar. | `RF-011`, `RF-012`, `C1-AC-03`–`05` |
| Completar | Acción del cliente y `PATCH` que registra `completed`; la consulta de pendientes excluye la tarea. | Parte de `RF-004`, `C1-AC-06` |
| Recuperar datos | API, MongoDB y volumen persistente, manteniendo el servicio accesible al reabrir el cliente. | `RNF-010`, `C1-AC-07` |
| Uso móvil | Interfaz Flutter adaptable; la verificación no se deduce únicamente de la arquitectura. | Parte de `RNF-001`, `C1-AC-08` |

## Decisiones y límites del incremento

- Los datos se almacenan en la colección `tasks`. Importancia y urgencia pueden
  quedar sin indicar; el cliente deriva la ubicación, sin persistir cuadrantes.
- El cliente necesita conexión con la API. El volumen de MongoDB no implica
  funcionamiento sin conexión, sincronización ni recuperación mediante cuenta.
- La configuración entregada es de desarrollo local, sin autenticación ni
  protección de transporte de producción. No debe utilizarse para exponer datos
  privados a redes no confiables.
- Las funciones de citas, objetivos, reapertura, lista de completadas,
  clasificación automática y orden avanzado no se incluyen en el incremento.
  `/api/v1/reports` es un ejemplo didáctico y no una API funcional de informes.
- La valoración funcional y la evaluación comunicadas por el promotor, así
  como sus límites, se documentan en las evidencias del ciclo. No se declara
  satisfecha por ello la prueba específica de `RNF-008`.

## Relación con los bocetos

Los [borradores de diseño](../diseno/bocetos/diseño.draft.md) reflejan
exploraciones previas, incluidas propuestas de interfaz y despliegue más amplias.
No describen necesariamente la implementación final. Para la arquitectura
implementada prevalecen esta vista y el [modelo consolidado](../../../architecture/modelo-arquitectonico.md).
