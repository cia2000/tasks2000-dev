# requirements.backlog.md

## Metadatos

| Campo | Valor |
|---|---|
| Proyecto | Cliente IRC Web |
| Version | v0.6 |
| Estado | validado |
| Responsable | Equipo de desarrollo |
| Fecha | 2026-08-25 |

## Proposito

Planificar los requisitos validados del sistema por ciclos de desarrollo, justificando prioridad, dependencias, valor, riesgo y viabilidad.

## Criterios de priorizacion

| Criterio | Descripcion | Escala |
|---|---|---|
| Valor | Aporta utilidad directa al usuario o al objetivo de validar un cliente IRC web funcional. | Alto/Medio/Bajo |
| Riesgo | Reduce incertidumbre funcional, tecnica, de comunicacion IRC o de integracion navegador-backend. | Alto/Medio/Bajo |
| Dependencia | Bloquea otros requisitos o entregables del prototipo. | Alta/Media/Baja |
| Coste | Esfuerzo estimado relativo para el prototipo. | Alto/Medio/Bajo |
| Viabilidad | Puede implementarse y validarse en el ciclo previsto con alcance controlado. | Alta/Media/Baja |

## Backlog de requisitos

| ID | Tipo | Resumen | Prioridad | Valor | Riesgo | Dependencias | Ciclo | Estado |
|---|---|---|---|---|---|---|---|---|
| `REQ-001` | REQ | Introducir servidor, puerto si aplica, modo TLS, apodo y canal. | Alta | Alto | Medio | Ninguna | `cycle-001` | aceptado |
| `REQ-002` | REQ | Conectar con servidor IRC mediante backend propio y WebSocket hacia navegador. | Alta | Alto | Alto | `REQ-001`, `RNF-005`, `RES-003`, `RES-006` | `cycle-001` | aceptado_con_limitaciones |
| `REQ-003` | REQ | Desconectar una sesion IRC iniciada o activa. | Alta | Alto | Medio | `REQ-002` | `cycle-001` | aceptado |
| `REQ-004` | REQ | Usar el apodo indicado por el usuario ante el servidor IRC. | Alta | Alto | Medio | `REQ-001`, `REQ-002` | `cycle-001` | aceptado_con_limitaciones |
| `REQ-005` | REQ | Incorporarse a un canal IRC activo, permitir cambiarlo y recuperar la ultima configuracion que alcanzo un canal. | Alta | Alto | Medio | `REQ-002`, `REQ-004`, `REQ-011`, `REQ-013`, `RES-013` | `cycle-001`; `cycle-002` | aceptado |
| `REQ-006` | REQ | Mostrar estado de conexion con servidor y canal activo como estados relacionados pero independientes. | Alta | Alto | Medio | `REQ-002`, `REQ-005`, `REQ-014`, `RES-010` | `cycle-001`; `cycle-002` | aceptado_con_limitaciones |
| `REQ-007` | REQ | Recibir y mostrar mensajes del canal activo sin recarga manual. | Alta | Alto | Alto | `REQ-002`, `REQ-005`, `RNF-005` | `cycle-001` | aceptado |
| `REQ-008` | REQ | Enviar mensajes de texto al canal activo sin comandos libres obligatorios. | Alta | Alto | Alto | `REQ-002`, `REQ-005`, `REQ-007`, `RNF-005` | `cycle-001` | aceptado_con_limitaciones |
| `REQ-009` | REQ | Informar errores relevantes de conexion, identificacion, entrada en canal, obtencion de canales o comunicacion. | Alta | Alto | Medio | `REQ-001`, `REQ-002`, `REQ-005`, `REQ-008`, `REQ-012`, `REQ-014`, `REQ-015` | `cycle-001`; `cycle-002` | aceptado_con_limitaciones |
| `REQ-010` | REQ | Usar la funcionalidad inicial sin cuenta propia de la aplicacion. | Media | Medio | Bajo | `RNF-003`, `RES-005` | `cycle-001` | aceptado |
| `RNF-001` | RNF | Compatibilidad con Chrome/Chromium y Firefox estables. | Alta | Alto | Medio | Interfaz web y pruebas de aceptacion | `cycle-001` | aceptado_con_limitaciones |
| `RNF-002` | RNF | Interfaz sencilla y comprensible para la sesion IRC basica. | Media | Alto | Medio | `REQ-001`, `REQ-006`, `REQ-007`, `REQ-008` | `cycle-001` | aceptado |
| `RNF-003` | RNF | No pedir ni almacenar credenciales; soportar TLS hacia IRC cuando se seleccione. | Alta | Alto | Alto | `REQ-001`, `REQ-002`, `RES-006` | `cycle-001` | aceptado_con_limitaciones |
| `RNF-004` | RNF | Base extensible con separacion de interfaz, comunicacion IRC y estado de sesion. | Media | Medio | Medio | Diseno arquitectonico del ciclo | `cycle-001` | aceptado |
| `RNF-005` | RNF | Mensajes entregados al navegador mediante WebSocket sin recarga manual. | Alta | Alto | Alto | `REQ-002`, `REQ-007`, `REQ-008`, `RES-003` | `cycle-001` | aceptado |
| `RES-001` | RES | Ejecutar en navegador web moderno. | Alta | Alto | Medio | `RNF-001` | `cycle-001` | aceptado_con_limitaciones |
| `RES-002` | RES | Mantener alcance de prototipo funcional reducido. | Alta | Alto | Bajo | Todas las funcionalidades del MVP | `cycle-001` | aceptado |
| `RES-003` | RES | Comunicacion con servidores IRC activos mediante backend puente WebSocket-IRC. | Alta | Alto | Alto | `REQ-002`, `RNF-005` | `cycle-001` | aceptado |
| `RES-004` | RES | No desarrollar aplicaciones nativas de escritorio o movil. | Media | Medio | Bajo | `RES-001` | `cycle-001` | aceptado |
| `RES-005` | RES | No implementar sistema propio de registro o cuentas. | Media | Medio | Bajo | `REQ-010`, `RNF-003` | `cycle-001` | aceptado |
| `RES-006` | RES | Considerar limitaciones de seguridad, comunicacion y compatibilidad del navegador. | Alta | Alto | Alto | `REQ-002`, `RNF-003`, `RNF-005` | `cycle-001` | aceptado |
| `RES-007` | RES | Facilitar incorporacion futura de funcionalidades. | Media | Medio | Medio | `RNF-004` | `cycle-001` | aceptado_con_limitaciones |
| `REQ-011` | REQ | Incorporar mecanismo de herramientas con `Conexion` inicial y `Canales` habilitada al conectar. | Alta | Alto | Medio | `REQ-002`, `RNF-006`, `RES-011`, `RES-012` | `cycle-002` | aceptado |
| `REQ-012` | REQ | Consultar y visualizar canales, mostrando nombre y, si el servidor lo proporciona, numero de usuarios. | Alta | Alto | Alto | `REQ-002`, `REQ-011`, `RES-008`, `RES-009`, `Q-002-002`, `Q-002-003`, `Q-002-006` | `cycle-002` | aceptado |
| `REQ-013` | REQ | Seleccionar un canal desde `Canales`, ignorar el mismo canal activo, y quedar conectado sin canal si falla el cambio. | Alta | Alto | Alto | `REQ-005`, `REQ-011`, `REQ-012`, `REQ-014`, `RES-013` | `cycle-002` | aceptado |
| `REQ-014` | REQ | Mantener conexion con servidor si falla el canal inicial y la conexion sigue activa. | Alta | Alto | Alto | `REQ-002`, `REQ-006`, `REQ-009`, `REQ-011`, `RES-010` | `cycle-002` | aceptado |
| `REQ-015` | REQ | Construir y actualizar progresivamente la lista de canales cuando la respuesta sea extensa o gradual. | Media | Medio | Alto | `REQ-012`, `RES-008`, `RES-009`, `Q-002-001`, `Q-002-007` | `cycle-002` | aceptado_con_limitaciones |
| `REQ-016` | REQ | Cargar desde `.txt` un canal por linea, conservar canales manuales por servidor entre sesiones, reiniciarlos y distinguirlos de `LIST`. | Alta | Alto | Medio | `REQ-002`, `REQ-011`, `REQ-012`, `REQ-013`, `RES-008`, `Q-002-010`, `Q-002-011` | `cycle-002` | aceptado |
| `RNF-006` | RNF | Mantener usabilidad de la interfaz al incorporar herramientas sin bloquear el chat. | Media | Alto | Medio | `REQ-011`, `REQ-012`, `REQ-013`, `RES-012` | `cycle-002` | aceptado |
| `RES-008` | RES | No asumir que el servidor IRC devuelve una lista completa de canales. | Alta | Alto | Alto | `REQ-012`, `REQ-015` | `cycle-002` | aceptado_con_limitaciones |
| `RES-009` | RES | No depender de paginacion estandar para obtener canales; admitir respuestas progresivas. | Alta | Medio | Alto | `REQ-012`, `REQ-015` | `cycle-002` | aceptado_con_limitaciones |
| `RES-010` | RES | Tratar conexion al servidor y pertenencia a canal como estados independientes. | Alta | Alto | Alto | `REQ-006`, `REQ-014` | `cycle-002` | aceptado |
| `RES-011` | RES | Solo `Canales` tendra funcionalidad operativa en el ciclo 002. | Alta | Medio | Medio | `REQ-011` | `cycle-002` | aceptado |
| `RES-012` | RES | Conservar comportamiento desconectado y chat validado en `cycle-001`. | Alta | Alto | Medio | `REQ-001` a `REQ-010`, `REQ-011`, `RNF-006` | `cycle-002` | aceptado |
| `RES-013` | RES | Mantener un unico canal activo para la sesion de chat; el cambio de canal no implica multicanal simultaneo. | Alta | Alto | Medio | `REQ-005`, `REQ-013`, `DIF-009` | `cycle-002` | aceptado |
| `REQ-017` | REQ | Incorporar `Usuarios` como tercera herramienta, visible siempre y habilitada solo con canal activo. | Alta | Alto | Medio | `REQ-011`, `RNF-006`, `RES-014`, decision `Q-003-007` | `cycle-003` | aceptado |
| `REQ-018` | REQ | Agregar sin duplicados un participante al seleccionar su apodo admisible, sin insertar mencion. | Alta | Alto | Medio | `REQ-007`, `REQ-017`, decisiones `Q-003-001`, `Q-003-002`, `Q-003-005` | `cycle-003` | aceptado |
| `REQ-019` | REQ | Gestionar una relacion persistente y excluyente por servidor/canal, con baneo local, favorito visual y cita desde la fila. | Alta | Alto | Alto | `REQ-018`, decisiones `Q-003-001`, `Q-003-003`, `Q-003-006`, `RES-015` | `cycle-003` | aceptado |
| `REQ-020` | REQ | Eliminar un participante y restaurar la visibilidad de sus mensajes historicos y futuros. | Media | Medio | Medio | `REQ-018`, `REQ-019`, decision `Q-003-004` | `cycle-003` | aceptado |
| `RNF-007` | RNF | Integrar `Usuarios` sin impedir lectura, envio ni navegacion entre herramientas. | Media | Alto | Medio | `REQ-017` a `REQ-020`, `RNF-006`, `RES-014` | `cycle-003` | aceptado |
| `RES-014` | RES | Conservar los flujos aceptados, con seleccion sin cita desde `xE030` y cita acumulativa desde `xE025`. | Alta | Alto | Medio | Incrementos `cycle-001`, `cycle-002`; `REQ-018`, `REQ-019` | `cycle-003` | aceptado |
| `RES-015` | RES | Tratar `baneado` como filtro local y excluir conversaciones privadas de `cycle-003`. | Alta | Alto | Medio | `REQ-019`, `DIF-004` | `cycle-003` | aceptado |
| `REQ-021` | REQ | Iniciar y recibir conversaciones privadas IRC por apodo, separadas del timeline de canal. | Alta | Alto | Alto | `REQ-017` a `REQ-020`, `RES-003` | `cycle-004` | aceptado_con_limitaciones |
| `REQ-022` | REQ | Mantener varias conversaciones privadas en memoria por servidor/apodo y continuarlas mediante modal. | Alta | Alto | Alto | `REQ-021` | `cycle-004` | aceptado_con_limitaciones |
| `RNF-008` | RNF | Mantener la usabilidad de sesion y chat al abrir o cerrar un modal privado fijo y accesible. | Media | Alto | Medio | `REQ-021`, `REQ-022`, `RNF-006`, `RNF-007` | `cycle-004` | aceptado_con_limitaciones |
| `RES-016` | RES | Conservar flujos aceptados y limitar los privados a memoria de la sesion. | Alta | Alto | Medio | `REQ-021`, `REQ-022`, `RES-014`, `RES-015` | `cycle-004` | aceptado_con_limitaciones |

## Definicion del MVP

El MVP sera un prototipo web que permita a un usuario abrir la aplicacion en Chrome/Chromium o Firefox, introducir datos de conexion IRC, conectar mediante un backend propio, entrar en un unico canal activo de un servidor IRC local, enviar mensajes, recibir mensajes sin recargar la pagina, ver el estado de conexion/canal y desconectarse.

El MVP excluye cuentas propias, persistencia de preferencias distintas de las listas de canales manuales por servidor y de la ultima configuracion de conexion confirmada, multiples servidores simultaneos, multiples canales simultaneos, conversaciones privadas, gestion avanzada de usuarios y comandos IRC libres. La lista de usuarios del canal solo se considerara si no compromete la entrega del MVP.

## Plan por ciclos

| Ciclo | Objetivo | Requisitos incluidos | Entregable esperado | Criterios de cierre |
|---|---|---|---|---|
| `cycle-001` | Construir y validar la sesion IRC basica completa del MVP. | `REQ-001` a `REQ-010`, `RNF-001` a `RNF-005`, `RES-001` a `RES-007` | Prototipo funcional con frontend web, backend puente WebSocket-IRC y validacion contra servidor IRC local. | Usuario conecta, entra en un canal, envia y recibe mensajes, ve estados/errores basicos y desconecta; pruebas planificadas ejecutadas con evidencia minima. |
| `cycle-002` | Ampliar el cliente conectado con mecanismo de herramientas y herramienta `Canales`, incorporando limitaciones aceptadas de validacion del ciclo anterior. | Requisitos nuevos `REQ-011` a `REQ-016`, `RNF-006`, `RES-008` a `RES-013`; requisitos reformulados `REQ-005`, `REQ-006`, `REQ-009`; limitaciones `VAL-LIM-001`, `VAL-LIM-002`. | Prototipo con selector de herramientas y herramienta `Canales` para listar, importar canales conocidos y cambiar canal, manteniendo chat existente. | Cerrado con limitaciones aceptadas y trabajo diferido documentado. |
| `cycle-003` | Incorporar gestion local de participantes mediante la herramienta `Usuarios`, sin conversaciones privadas. | `REQ-017` a `REQ-020`, `RNF-007`, `RES-014`, `RES-015`; decisiones `Q-003-001` a `Q-003-007` resueltas. | Prototipo con tercera herramienta, lista persistente por servidor/canal, estados locales excluyentes, scroll independiente y citas acumulativas. | Cerrado; requisitos aceptados y trabajo diferido documentado. |
| `cycle-004` | Incorporar conversaciones privadas IRC en memoria y su modal, preservando canal y `Usuarios`. | `REQ-021`, `REQ-022`, `RNF-008`, `RES-016`; decisiones `Q-004-001` a `Q-004-005` resueltas. | Prototipo con varias conversaciones privadas activas por servidor/apodo, modal fijo de continuidad y gestion de errores IRC. | Cerrado con limitaciones: privados verificados con canal comun; se difieren entrada sin canal y baneo contextual por politica `+c` del entorno local. |

## Actualizacion tras cycle-002

| Elementos | Resultado | Estado |
|---|---|---|
| `REQ-005`, `REQ-006`, `REQ-009`, `REQ-011` a `REQ-016`, `RNF-006`, `RES-008` a `RES-013` | Implementados y aceptados por el usuario el 2026-08-24. | aceptado_con_limitaciones |
| `VAL-LIM-001`, `VAL-LIM-002` | No forman parte del incremento funcional de `cycle-002`; se mantienen como limitaciones heredadas y trabajo candidato futuro. | diferido |
| `IDEA-001` a `IDEA-003`, `DIF-001` a `DIF-012` | Permanecen fuera del alcance del incremento cerrado. | pendiente_futuro |

Estado final de `cycle-001`: cerrado con limitaciones aceptadas. Las limitaciones quedan registradas como `VAL-LIM-001` y `VAL-LIM-002` y no bloquean el MVP validado.

## Requisitos diferidos

| ID | Descripcion | Motivo | Posible ciclo futuro |
|---|---|---|---|
| `DIF-001` | Aplicaciones nativas de escritorio o movil. | Fuera del alcance inicial orientado a navegador. | Futuro no planificado |
| `DIF-002` | Sistema propio de registro, autenticacion o gestion de cuentas. | No necesario para validar la sesion IRC basica. | Futuro no planificado |
| `DIF-003` | Gestion basada en lista completa de usuarios, presencia, eventos de entrada/salida o moderacion IRC. | `cycle-003` solo propone participantes seleccionados desde mensajes y relaciones locales. | Ciclos posteriores |
| `DIF-004` | Conversaciones privadas simultaneas y modal privado. | Implementado y aceptado con limitaciones en `cycle-004`. | completado |

## Actualizacion tras cycle-004

| Elementos | Resultado | Estado |
|---|---|---|
| `REQ-021`, `REQ-022`, `RNF-008`, `RES-016` | Implementados y aceptados por el usuario. Privados separados del canal, memoria efimera, modal y regresion de interfaz verificados. | aceptado_con_limitaciones |
| `VAL-LIM-004-001` | Validar privado entrante sin canal activo (`ENV-007`) en un IRC que no aplique `+c` o permita excepcion controlada. | diferido |
| `VAL-LIM-004-002` | Validar baneo contextual por canal de origen con el mismo perfil alternativo. | diferido |
| `DIF-005` | Conexion simultanea a multiples servidores. | Aumenta complejidad de sesion y estado. | Ciclos posteriores |
| `DIF-006` | Personalizacion avanzada de interfaz. | No imprescindible para validar viabilidad. | Ciclos posteriores |
| `DIF-007` | Persistencia distinta de configuracion confirmada, canales manuales y relaciones locales de participantes por servidor/canal. | `REQ-005`, `REQ-016`, `REQ-018` y `REQ-019` incorporan las excepciones aprobadas. | Ciclos posteriores |
| `DIF-008` | Soporte amplio de comandos IRC adicionales. | El alcance inicial se limita a conexion, canal y mensajes. | Ciclos posteriores |
| `DIF-009` | Conexion simultanea a multiples canales. | El MVP se limita a un canal activo. | Ciclos posteriores |
| `DIF-010` | Lista de usuarios del canal como funcionalidad obligatoria. | Solo se incorporara si resulta sencillo y no compromete el alcance del MVP. | Opcional en `cycle-001` o ciclos posteriores |
| `DIF-011` | Funcionalidad operativa de herramientas distintas de `Conexion`, `Canales` y la herramienta `Usuarios` candidata. | No se ha formulado ninguna otra herramienta. | Ciclos posteriores |
| `DIF-012` | Participacion simultanea en multiples canales. | `cycle-002` solo permite cambiar el canal activo, no estar en varios canales activos a la vez. | Ciclos posteriores |

## Transicion candidata hacia cycle-003

| Elemento | Origen | Decision de backlog | Observaciones |
|---|---|---|---|
| `NC-003-001` a `NC-003-005` | `project/vision/vision.cycle.3.md` | Convertidas y validadas como `REQ-017` a `REQ-020`, `RNF-007`, `RES-014` y `RES-015`. | Preparadas para el inicio formal del ciclo. |
| `CC-003-001` a `CC-003-003` | `project/vision/vision.cycle.3.md` | Registrados como impactos sobre selector, apodos y representacion de mensajes. | `xE024` y `xH005` son identificadores provisionales para evitar reutilizar IDs validados. |
| `Q-003-001` a `Q-003-007` | Analisis de la entrada y del incremento cerrado | Resueltas e incorporadas a requisitos y dominio validados. | Inicio formal del ciclo pendiente. |
| Conversaciones privadas | `vision.delta.cycle.3.md`, bocetos privados | `DIF-004` se mantiene diferido y se concreta. | Las POC se prepararan antes de formular el ciclo posterior. |
| `ACT-004`, `VAL-LIM-001`, `VAL-LIM-002` | Cierres anteriores | Permanecen diferidos y no se incorporan automaticamente a `cycle-003`. | Evita ampliar el ciclo sin decision explicita. |

## Transicion candidata hacia cycle-004

| Elemento | Origen | Decision de backlog | Observaciones |
|---|---|---|---|
| Conversaciones privadas y modal | `DIF-004`, `vision.delta.cycle.3.md`, bocetos `AR-004-001`, `AR-004-002` | Candidatos `REQ-021`, `REQ-022`, `RNF-008`, `RES-016` para `cycle-004`. | El historial es en memoria y debe permanecer separado del canal. |
| POC de `PRIVMSG` | Entorno InspIRCd local, 2026-08-25 | Riesgo previo de alta prioridad. | El servidor rechaza privados sin canal comun por `+c`; la repeticion con canal comun no fue estable por cierres prematuros. |
| `Q-004-001` a `Q-004-007` | Usuario, 2026-08-25 | Resueltas: contexto servidor/apodo, estados por ultimo mensaje, baneo del canal de origen, privados sin canal, errores conservables y modal fijo accesible. | Preparadas para revision formal de requisitos. |

## Actualizacion tras cycle-001

| ID | Tipo | Descripcion | Motivo | Prioridad | Ciclo sugerido | Estado |
|---|---|---|---|---|---|---|
| `VAL-LIM-001` | Validacion | Ejecutar pruebas negativas formales: apodo duplicado, mensaje vacio, backend detenido, puerto IRC invalido y conflicto de puertos. | Limitaciones aceptadas en `validation.report.md`; no bloquean MVP validado. | Media | `cycle-002` candidato | incorporado_a_transicion |
| `VAL-LIM-002` | Validacion | Generar evidencia separada en Chrome/Chromium y Firefox estables. | `RNF-001` y `RES-001` aceptados con limitacion por falta de evidencia por navegador. | Media | `cycle-002` candidato | incorporado_a_transicion |
| `IDEA-001` | Evolucion | Mostrar topic, lista de usuarios y eventos join/part. | Uso real en IRC publico mostro que ayuda saber si hay actividad y presencia en el canal. | Media | ciclos posteriores | propuesto |
| `IDEA-002` | Evolucion | Evaluar SASL/NickServ, password de servidor/canal y canales moderados. | Compatibilidad con redes IRC publicas menos permisivas. | Baja | ciclos posteriores | propuesto |
| `IDEA-003` | Evolucion | Persistencia opcional de preferencias locales no sensibles. | Facilitaria repetir conexiones sin almacenar credenciales. | Baja | ciclos posteriores | propuesto |

## Transicion candidata hacia cycle-002

| Elemento | Origen | Decision de backlog | Observaciones |
|---|---|---|---|
| Nuevas necesidades `NC-002-001` a `NC-002-006` | `project/vision/vision.cycle.2.md` | Convertidas en `REQ-011` a `REQ-015`, `RNF-006`, `RES-008` a `RES-013`. | Planificacion formal iniciada. |
| Cambios `CC-002-001` a `CC-002-004` | `project/vision/vision.cycle.2.md` | Reformulan `REQ-005`, `REQ-006`, `REQ-009`. | Conservan identificadores estables. |
| Restricciones `RN-002-001` a `RN-002-007` | `project/vision/vision.cycle.2.md` | Registradas como `RES-008` a `RES-013` o criterios de requisitos. | Delimitan alcance tecnico y funcional. |
| Limitaciones `VAL-LIM-001`, `VAL-LIM-002` | `validation.report.md`, `acceptance.md`, `defects.md`, `backlog.update.md` | Incorporadas como trabajo candidato de validacion de `cycle-002`. | No son nuevos requisitos funcionales. |
| Dudas `Q-002-001` a `Q-002-008` | `project/vision/vision.cycle.2.md` | Registradas para resolver durante inicio/modelo funcional de `cycle-002`. | No bloquean la reformulacion de requisitos; `Q-002-001` ya ha sido resuelta por la POC. |
| Dudas resueltas `Q-002-001`, `Q-002-002`, `Q-002-003`, `Q-002-004`, `Q-002-005`, `Q-002-006`, `Q-002-007`, `Q-002-008`, `Q-002-009` | Usuario | Incorporadas en `REQ-012`, `REQ-013`, `REQ-015`, dominio y referencias documentales; `Q-002-008` limita la informacion visible a nombre y numero de usuarios. | Ninguna duda abierta en el bloque de recuperacion de `Canales`. |

## Riesgos de planificacion

| ID | Riesgo | Impacto | Probabilidad | Mitigacion |
|---|---|---|---|---|
| `RISK-001` | La integracion IRC por TCP/TLS desde backend puede requerir ajustes de libreria, protocolo o entorno local. | Alto | Media | Validar temprano conexion contra servidor IRC local y formalizar la decision en `decision.record.md`. |
| `RISK-002` | El puente WebSocket-IRC puede complicar sincronizacion de estados y errores. | Alto | Media | Modelar estados explicitos de sesion y canal antes de implementar. |
| `RISK-003` | Permitir introducir cualquier servidor IRC puede abrir riesgos de seguridad o abuso en el backend. | Alto | Media | Mantener MVP sin credenciales, validar entradas y documentar restricciones operativas durante arquitectura/despliegue. |
| `RISK-004` | Soporte TLS hacia IRC puede variar por servidor y configuracion. | Medio | Media | Probar TLS con entorno controlado o documentar limitaciones si el servidor local no lo cubre. |
| `RISK-005` | La lista de usuarios del canal podria ampliar alcance del MVP. | Medio | Media | Tratarla como opcional y no bloquear criterios de cierre. |

## Criterios de validacion

- Todos los requisitos validados tienen estado de planificacion.
- El primer ciclo es viable y produce un incremento evaluable.
- Las dependencias entre requisitos estan identificadas.
- La priorizacion esta justificada.
- El MVP esta definido y su alcance excluido queda explicitado.
