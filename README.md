# Tasks2000

Tasks2000 es un proyecto docente de una aplicación de productividad centrada en
las necesidades de las personas usuarias. Parte de la
[visión de Anna](docs/vision/vision.md) y se desarrolla de forma iterativa e
incremental, combinando diseño centrado en las personas, requisitos,
arquitectura, implementación y verificación.

Este repositorio público reúne los artefactos del proyecto y una implementación
de referencia. Los grupos pueden utilizarlos para analizar y rediseñar la
solución y desarrollar su propia versión, siguiendo el enunciado y las
indicaciones docentes de cada actividad.

## Estado del proyecto

| Incremento | Alcance de la referencia | Estado |
|---|---|---|
| [Ciclo 1](proc/ciclos/ciclo-1/alcance.md) | Crear, consultar, clasificar manualmente y completar tareas ordinarias; matriz de importancia y urgencia. | Cerrado por decisión del promotor, con los límites de su [acta](proc/ciclos/ciclo-1/acta-cierre.md). |
| [Ciclo 2](proc/ciclos/ciclo-2/alcance.md) | Citas pendientes de inicio fijo, objetivos de un nivel y asociaciones opcionales con tareas o citas, manteniendo el ciclo 1. | Servicio y cliente de referencia implementados; ciclo cerrado por el promotor con los límites de su [acta](proc/ciclos/ciclo-2/acta-cierre.md). |
| Ciclo 3 | Propuestas automáticas de importancia y urgencia, pendientes de concreción y desarrollo. | No implementado en la referencia. Según el [plan de ciclos](proc/requirements/plan-ciclos.md), es una posible ampliación autónoma del alumnado, sin algoritmo ni apoyo específico proporcionados para ese ciclo. |

El proyecto de referencia **no es el MVP completo**: la clasificación
automática pertenece al ciclo 3. Tampoco implementa tareas con fecha límite
`DEADLINE`, conversión entre tipos, cuentas ni funcionamiento sin conexión.

Los cierres de los ciclos 1 y 2 aceptan limitaciones de la evidencia de uso:
no está acreditada la representatividad de quienes evaluaron el prototipo. En
el ciclo 2, `P2-17`, `P2-18` y `P2-19` permanecen parciales; el cierre no
convierte esas pruebas en completas ni declara satisfecho `RNF-008`. Consultad
las actas y la [matriz de cobertura del ciclo 2](proc/ciclos/ciclo-2/verificacion/matriz-cobertura.md)
para conocer las condiciones y límites.

## Actividades y trabajo de los grupos

El [plan de ciclos](proc/requirements/plan-ciclos.md) establece el ciclo 1
como incremento obligatorio y el ciclo 2 como ampliación opcional. Para el
proyecto final se plantea rediseñar el cliente con atención especial al diseño
centrado en las personas y al enfoque *mobile-first*. Los requisitos concretos,
entregables y condiciones de cada actividad se comunicarán en su enunciado.

El código y los artefactos de referencia sirven como punto de partida; no
obligan a reproducir la interfaz existente. Cada grupo debe desarrollar,
comprobar y documentar su propia solución. Para la **actividad 1** está
disponible el [enunciado de requisitos](docs/students/enunciado.md), que incluye
indicaciones para preparar el repositorio privado del grupo. No es el
enunciado del proyecto final.

## Contenido del repositorio

| Ubicación | Contenido |
|---|---|
| [`proc/`](proc/README.md) | Artefactos evolutivos del proceso: investigación, requisitos, dominio, modelo funcional, arquitectura, plantillas y ciclos. |
| [`proc/requirements/`](proc/requirements/) | [Especificación de requisitos](proc/requirements/requisitos.propuesta.md), backlog, decisiones y [plan de ciclos](proc/requirements/plan-ciclos.md). |
| [`proc/domain/`](proc/domain/) y [`proc/funcional/`](proc/funcional/) | [Modelo conceptual de dominio](proc/domain/entities/dominio.md) y [modelo funcional basado en casos de uso](proc/funcional/modelo-funcional.md). |
| [`proc/architecture/`](proc/architecture/) | [Modelo arquitectónico común consolidado](proc/architecture/modelo-arquitectonico.md), referencia arquitectónica del proyecto. |
| [`proc/ciclos/ciclo-1/`](proc/ciclos/ciclo-1/) y [`proc/ciclos/ciclo-2/`](proc/ciclos/ciclo-2/) | Alcances, decisiones, diseño, trazabilidad, verificaciones y actas específicas de cada incremento. |
| [`dev/`](dev/README.md) | Implementación de referencia y configuración de desarrollo: servicio de datos, cliente Flutter y despliegue local. |
| [`dev/backend/data-service/`](dev/backend/data-service/README.md) | API Python/FastAPI y persistencia MongoDB, con pruebas e instrucciones. |
| [`dev/clients/flutter/`](dev/clients/flutter/README.md) | Cliente Flutter para web y Android; incluye su [modelo arquitectónico de software](dev/clients/flutter/modelo-arquitectonico-software.md). |
| [`dev/deploy/compose/`](dev/deploy/compose/README.md) | Configuración Docker Compose para el servicio y MongoDB. |
| [`docs/`](docs/) | Visión, guías, material docente, ejemplos y copia auxiliar del [contrato OpenAPI](docs/api/openapi.json). |

Las guías de `docs/` son material de apoyo; el modelo común de
`proc/architecture/` es la referencia arquitectónica del proyecto. Los
documentos de **Cliente IRC Web** en `docs/assets/` son ejemplos de otro
proyecto, no requisitos de Tasks2000.

## Ejecutar y comprobar la referencia

Empezad por [`dev/README.md`](dev/README.md): explica los requisitos y el
arranque local del servicio, MongoDB y el cliente. Para más detalle consultad:

- [Servicio de datos](dev/backend/data-service/README.md): configuración, API
  y ejecución.
- [Cliente Flutter](dev/clients/flutter/README.md): preparación, ejecución y
  comprobaciones en las plataformas disponibles.
- [Despliegue con Compose](dev/deploy/compose/README.md) y
  [guía de desarrollo](docs/guides/development.md).
- [Guía de pruebas](docs/guides/testing.md) y
  [evidencias del ciclo 2](proc/ciclos/ciclo-2/verificacion/matriz-cobertura.md).

La aplicación de referencia necesita conexión con el servicio. MongoDB conserva
los datos en un volumen persistente: **arrancar o detener los servicios no vacía
la base**. No eliminéis bases ni volúmenes sin identificar su contenido y
confirmar qué datos se pueden borrar. La inicialización acordada para el ciclo 2
parte de una base vacía y no incluye migración de tareas anteriores sin tipo.

## Más recursos

- [Guía para elaborar requisitos](docs/guias/guia-elaboracion-requisitos.md),
  también disponible en [PDF](docs/guias/guia-elaboracion-requisitos.pdf).
- [Guía de desarrollo con Flutter](docs/guias/flutter/README.md), con
  contenidos sobre Dart, interfaces, servicios, pruebas y distribución.
- [Investigación y fuentes de necesidades](proc/research/README.md).

## Privacidad y seguridad

- No subáis contraseñas, tokens, claves, archivos de credenciales ni datos
  personales reales innecesarios. Un repositorio privado limita el acceso, pero
  no sustituye el cuidado de la información.
- `.gitignore` ayuda a excluir archivos locales, pero no detecta todos los
  secretos ni protege archivos que ya estén seguidos por Git. Revisad los
  cambios antes de confirmarlos y publicarlos.
- Usad los datos docentes proporcionados; no añadáis datos de personas reales
  sin autorización e instrucciones. Si exponéis un secreto, avisad al docente y
  revocadlo o sustituidlo: borrarlo del último archivo no elimina el historial.
- La configuración de desarrollo no incluye autenticación y no es apropiada
  para exponer datos privados o desplegar el servicio en producción.
