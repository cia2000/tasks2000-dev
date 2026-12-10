# Alcance del ciclo 001

## Estado

`validado`

## Objetivo del ciclo

Construir y validar el MVP del Cliente IRC Web: una sesion IRC basica desde navegador, con frontend web, backend propio como puente WebSocket-IRC y validacion contra un servidor IRC local.

## Requisitos incluidos

| Requisito | Resumen | Motivo de inclusion | Estado |
|---|---|---|---|
| `REQ-001` | Introducir servidor, puerto si aplica, modo TLS, apodo y canal. | Entrada minima para iniciar una sesion IRC. | Seleccionado |
| `REQ-002` | Conectar con servidor IRC mediante backend propio y WebSocket hacia navegador. | Capacidad tecnica central y mayor riesgo del MVP. | Seleccionado |
| `REQ-003` | Desconectar una sesion IRC iniciada o activa. | Cierre controlado de sesion. | Seleccionado |
| `REQ-004` | Usar el apodo indicado por el usuario ante el servidor IRC. | Identificacion IRC necesaria para conectar y participar. | Seleccionado |
| `REQ-005` | Incorporarse a un canal IRC activo. | Permite validar conversacion en canal. | Seleccionado |
| `REQ-006` | Mostrar estado de conexion y canal activo. | Hace comprensible el estado operativo de la sesion. | Seleccionado |
| `REQ-007` | Recibir y mostrar mensajes del canal activo sin recarga manual. | Valida recepcion en tiempo real. | Seleccionado |
| `REQ-008` | Enviar mensajes de texto al canal activo. | Valida participacion en conversacion. | Seleccionado |
| `REQ-009` | Informar errores relevantes de conexion, identificacion, entrada en canal o comunicacion. | Necesario para operar con servidores externos y fallos previsibles. | Seleccionado |
| `REQ-010` | Usar la funcionalidad inicial sin cuenta propia de la aplicacion. | Mantiene el alcance MVP sin autenticacion propia. | Seleccionado |
| `RNF-001` | Compatibilidad con Chrome/Chromium y Firefox estables. | Navegadores objetivo del prototipo. | Seleccionado |
| `RNF-002` | Interfaz sencilla y comprensible para la sesion IRC basica. | Requisito minimo de uso para validar el MVP. | Seleccionado |
| `RNF-003` | No pedir ni almacenar credenciales; soportar TLS hacia IRC cuando se seleccione. | Reduce riesgo de seguridad en el MVP. | Seleccionado |
| `RNF-004` | Base extensible con separacion de interfaz, comunicacion IRC y estado de sesion. | Evita una solucion monolitica dificil de evolucionar. | Seleccionado |
| `RNF-005` | Mensajes entregados al navegador mediante WebSocket sin recarga manual. | Soporta la experiencia conversacional esperada. | Seleccionado |
| `RES-001` | Ejecutar en navegador web moderno. | Restriccion de plataforma principal. | Seleccionado |
| `RES-002` | Mantener alcance de prototipo funcional reducido. | Controla complejidad del ciclo. | Seleccionado |
| `RES-003` | Comunicacion con servidores IRC mediante backend puente WebSocket-IRC. | Define condicion tecnica de arquitectura. | Seleccionado |
| `RES-004` | No desarrollar aplicaciones nativas. | Limita entrega al navegador. | Seleccionado |
| `RES-005` | No implementar cuentas propias. | Evita autenticacion propia y persistencia asociada. | Seleccionado |
| `RES-006` | Considerar limitaciones de seguridad, comunicacion y compatibilidad del navegador. | Condiciona diseno y validacion tecnica. | Seleccionado |
| `RES-007` | Facilitar incorporacion futura de funcionalidades. | Alinea el MVP con evolucion posterior. | Seleccionado |

## Fuera de alcance

| Elemento | Motivo | Posible ciclo futuro |
|---|---|---|
| Aplicaciones nativas de escritorio o movil. | El ciclo se orienta al navegador. | Futuro no planificado |
| Sistema propio de registro, autenticacion o gestion de cuentas. | No es necesario para validar sesion IRC basica. | Futuro no planificado |
| Gestion avanzada de usuarios. | Excede el flujo basico del MVP. | Ciclos posteriores |
| Conversaciones privadas. | Excede el flujo de canal activo. | Ciclos posteriores |
| Conexion simultanea a multiples servidores. | Aumenta complejidad de sesion y estado. | Ciclos posteriores |
| Conexion simultanea a multiples canales. | El MVP se limita a un canal activo. | Ciclos posteriores |
| Personalizacion avanzada de interfaz. | No aporta valor critico al MVP. | Ciclos posteriores |
| Persistencia de preferencias. | El MVP no conserva configuracion entre sesiones. | Ciclos posteriores |
| Comandos IRC libres o soporte amplio de comandos. | El ciclo se limita a comandos minimos de sesion. | Ciclos posteriores |
| Lista de usuarios como funcionalidad obligatoria. | Solo se incorporara si no compromete el MVP. | Opcional |

## Dependencias principales

| ID | Dependencia | Requisitos afectados | Gestion prevista |
|---|---|---|---|
| `DEP-001` | Backend propio capaz de conectar por IRC TCP/TLS y exponer WebSocket al navegador. | `REQ-002`, `REQ-007`, `REQ-008`, `RNF-005`, `RES-003`, `RES-006` | Formalizar en arquitectura y validar temprano con servidor local. |
| `DEP-002` | Servidor IRC local disponible para validacion. | `REQ-002`, `REQ-005`, `REQ-007`, `REQ-008` | Definir entorno en despliegue y pruebas. |
| `DEP-003` | Modelo explicito de estados de sesion/canal/error. | `REQ-003`, `REQ-006`, `REQ-009` | Definir en modelo funcional y diseno. |
| `DEP-004` | Interfaz web minima de conexion, conversacion y estado. | `REQ-001`, `REQ-006`, `REQ-007`, `REQ-008`, `RNF-002` | Modelar en `ui.components.spec.md` durante diseno detallado. |

## Dudas del ciclo

| ID | Duda | Impacto | Estado | Accion |
|---|---|---|---|---|
| `CQ-001` | Que tecnologia concreta se usara para el backend y la libreria/protocolo IRC? | Alto | Resuelta | Backend Node.js con WebSocket e `irc-framework`; formalizar en `decision.record.md`. |
| `CQ-002` | Como se levantara el servidor IRC local para pruebas? | Alto | Resuelta | Servidor InspIRCd en Docker; concretar configuracion en despliegue y pruebas. |
| `CQ-003` | Si TLS no esta disponible en el servidor local, como se demostrara o limitara el soporte TLS? | Medio | Resuelta | Configurar TLS en el servidor IRC local. |

## Criterios de cierre

- El usuario puede abrir la aplicacion en Chrome/Chromium o Firefox.
- El usuario puede introducir servidor, puerto si aplica, modo TLS, apodo y canal.
- El backend establece una sesion IRC contra un servidor local.
- El usuario puede entrar en un canal activo.
- El usuario puede enviar y recibir mensajes del canal activo sin recargar la pagina.
- La interfaz muestra estado de conexion, canal activo y errores relevantes.
- El usuario puede desconectar la sesion.
- No se solicitan ni almacenan credenciales en el MVP.
- Las pruebas previstas se ejecutan y quedan evidencias minimas localizables.
