# requirements.spec.md

## Metadatos

| Campo | Valor |
|---|---|
| Proyecto | Cliente IRC Web |
| Version | v0.6 |
| Estado | validado |
| Responsable | Equipo de desarrollo |
| Fecha | 2026-08-25 |

## Proposito

Especificar los requisitos funcionales, requisitos no funcionales y restricciones del sistema de forma clara, verificable y trazable.

## Alcance del sistema

El sistema es un prototipo funcional de cliente IRC accesible mediante navegador web. El alcance validado incluye una sesion basica, las herramientas `Canales`, `Usuarios` y `Privados`: introducir parametros de conexion, conectarse y desconectarse, usar un apodo, entrar o cambiar el unico canal activo, enviar y recibir mensajes, consultar canales, importar canales manuales por servidor, gestionar relaciones locales y mantener conversaciones privadas efimeras por apodo.

La comunicacion se realizara mediante un backend propio. El navegador se comunicara con ese backend mediante WebSocket y el backend establecera la conexion IRC con el servidor indicado por el usuario. La validacion inicial se realizara contra un servidor IRC local, aunque el formulario permitira introducir cualquier servidor IRC.

`cycle-004` acepta con limitaciones las conversaciones privadas en memoria y su modal asociado. Siguen fuera del alcance las aplicaciones nativas, las cuentas propias de la aplicacion, la conexion simultanea a multiples servidores o canales, la personalizacion avanzada, la persistencia no aprobada y el soporte amplio de comandos IRC. La recepcion privada sin canal activo y el baneo contextual quedan diferidos hasta disponer de un perfil IRC que no aplique `+c`.

## Actores y partes interesadas

| ID | Nombre | Tipo | Objetivo | Relacion con el sistema |
|---|---|---|---|---|
| `ACT-001` | Usuario del cliente IRC | Usuario principal | Conectarse a un servidor IRC, acceder a un canal y enviar y recibir mensajes desde el navegador. | Usa la interfaz web y aporta los datos de conexion. |
| `ACT-002` | Equipo de desarrollo | Interesado interno | Validar la viabilidad tecnica y mantener una base extensible. | Construye, valida y evoluciona el prototipo. |
| `ACT-003` | Servidor IRC | Sistema externo | Aceptar conexiones IRC y gestionar canales y mensajes. | Proporciona la red de comunicacion con la que interactua el cliente. |

## Requisitos funcionales

| ID | Enunciado | Justificacion | Criterios de aceptacion | Prioridad | Estado | Origen |
|---|---|---|---|---|---|---|
| `REQ-001` | El sistema debe permitir introducir los parametros basicos de conexion necesarios para iniciar una sesion IRC. | El usuario necesita indicar a que servidor conectarse y con que identidad IRC. | Dado un usuario en la aplicacion, puede introducir como minimo servidor, puerto si aplica, modo TLS, apodo y canal objetivo antes de conectar. | Alta | validado | `OBJ-002`, vision/alcance inicial, `Q-003`, `Q-004` |
| `REQ-002` | El sistema debe permitir establecer conexion con un servidor IRC activo mediante backend propio y WebSocket hacia el navegador. | La conexion con IRC es la funcionalidad central del prototipo y el navegador no debe asumir conexion IRC directa. | Con datos validos y un servidor IRC local disponible, el backend inicia una sesion IRC y el navegador recibe por WebSocket el estado conectado o equivalente. | Alta | validado | `OBJ-003`, `RES-003`, `Q-001`, `Q-002` |
| `REQ-003` | El sistema debe permitir desconectarse de una sesion IRC iniciada o activa. | El usuario debe poder cerrar la comunicacion desde la aplicacion. | Durante una sesion iniciada o activa, el usuario puede solicitar desconexion y el sistema refleja el estado desconectado o cierre equivalente. | Alta | validado | vision/alcance inicial |
| `REQ-004` | El sistema debe usar el apodo indicado por el usuario para identificarse ante el servidor IRC. | IRC requiere un identificador visible para participar en la red. | Al conectar, el sistema envia o registra el apodo introducido; si el servidor lo rechaza, el usuario recibe informacion del problema. | Alta | validado | `OBJ-002`, vision/objetivos |
| `REQ-005` | El sistema debe permitir incorporarse a un canal IRC activo indicado inicialmente o seleccionado durante una sesion conectada, y recuperar la ultima configuracion que logró entrar en un canal. | La conversacion IRC se organiza en canales y el ciclo candidato `cycle-002` permite cambiar el canal activo sin reiniciar la conexion y reutilizar una configuracion confirmada. | Tras conectar, el usuario puede entrar en el canal indicado inicialmente o seleccionar posteriormente otro canal disponible; si cambia de canal, solo queda un canal activo para la sesion de chat. Cuando alcanza un canal activo, la aplicacion conserva localmente servidor, puerto, TLS, apodo y canal configurado, y los muestra al cargar de nuevo la interfaz. Un intento fallido no sustituye esta configuracion. | Alta | validado | `OBJ-004`, vision/alcance inicial, `Q-006`, `vision.cycle.2.md`: `NC-002-004`, `CC-002-003`, `CC-002-004`, `RN-002-007`; Usuario, 2026-08-24 |
| `REQ-006` | El sistema debe mostrar informacion basica del estado de conexion con el servidor y del canal activo, tratandolos como estados relacionados pero independientes. | El usuario necesita saber si esta conectado al servidor, si pertenece a un canal y si puede enviar o recibir mensajes. | La interfaz muestra estados observables como desconectado, conectando, conectado sin canal activo, uniendo canal, canal activo, error recuperable y error terminal cuando aplique. | Alta | validado | `OBJ-006`, vision/alcance inicial, `vision.cycle.2.md`: `CC-002-001`, `RN-002-004`, `CA-002-007` |
| `REQ-007` | El sistema debe recibir y mostrar mensajes del canal IRC activo en tiempo real o con latencia aceptable para conversacion. | La recepcion de mensajes valida la utilidad del cliente IRC. | Cuando otro participante envia un mensaje al canal activo, el usuario lo ve en la conversacion sin recargar manualmente la pagina. | Alta | validado | `OBJ-005`, vision/objetivos |
| `REQ-008` | El sistema debe permitir enviar mensajes de texto al canal IRC activo. | La participacion en conversaciones requiere envio de mensajes. | Con sesion conectada y canal activo, el usuario escribe un mensaje y el sistema lo envia al canal; el envio queda visible o confirmado en la conversacion. No se requiere soporte de comandos IRC libres en el MVP. | Alta | validado | `OBJ-005`, vision/objetivos, `Q-005` |
| `REQ-009` | El sistema debe informar al usuario de errores relevantes de conexion, identificacion, entrada en canal, obtencion de canales o comunicacion. | Los fallos son probables al trabajar con servidores externos, datos de conexion y capacidades IRC variables. | Ante un fallo relevante, la interfaz muestra un mensaje comprensible y evita presentar como operativo aquello que no lo esta; si falla el acceso a un canal pero la conexion al servidor sigue activa, la sesion debe poder continuar sin canal activo. | Alta | validado | `RES-003`, `RES-006`, dudas iniciales, `validation.report.md`, `vision.cycle.2.md`: `NC-002-005`, `Q-002-002`, `Q-002-003` |
| `REQ-010` | El sistema debe permitir utilizar la funcionalidad inicial sin crear una cuenta propia de la aplicacion. | El alcance inicial excluye registro y gestion de cuentas. | Un usuario puede iniciar una sesion IRC basica sin registrarse ni autenticarse en la aplicacion. | Media | validado | `RES-005`, vision/fuera de alcance |
| `REQ-011` | El sistema debe incorporar un mecanismo de herramientas de sesion que incluya `Conexion` y `Canales`. | El usuario necesita acceder a la conexión y a funcionalidades auxiliares sin sustituir el chat existente. | La interfaz muestra una zona de herramientas con selector; `Conexion` aparece seleccionada por defecto. `Canales` permanece visible y desactivada sin sesión IRC, y se habilita al conectar. Las opciones reservadas para futuro no ejecutan funcionalidad en `cycle-002`. | Alta | validado | `vision.cycle.2.md`: `NC-002-001`, `NC-002-002`, `CC-002-002`, `RN-002-005`, `CA-002-002`, `CA-002-003`, `CA-002-004`; Usuario, 2026-08-24 |
| `REQ-012` | El sistema debe permitir consultar y visualizar la lista de canales que el servidor IRC ponga a disposicion del cliente. | La herramienta `Canales` necesita representar los canales que el servidor permita descubrir. | Tras conectar, el cliente solicita informacion de canales y muestra en `Canales` los canales devueltos efectivamente por el servidor, sin asumir que la lista sea completa; si el servidor proporciona numero de usuarios, ese dato se muestra junto al nombre del canal. | Alta | validado | `vision.cycle.2.md`: `NC-002-002`, `NC-002-003`, `RN-002-001`, `CA-002-008`, `CA-002-010`, `Q-002-008` |
| `REQ-013` | El sistema debe permitir seleccionar un canal desde la herramienta `Canales` para acceder a el. | El usuario debe poder navegar entre canales disponibles durante una sesion conectada. | Si no hay canal activo, al seleccionar un canal el cliente intenta acceder a el; si ya hay canal activo distinto, abandona el canal actual antes de intentar acceder al nuevo; si el usuario selecciona el mismo canal activo, la accion se ignora sin salir ni reentrar. Si falla el acceso al nuevo canal tras abandonar el anterior, la sesion queda conectada al servidor sin canal activo y con error visible. | Alta | validado | `vision.cycle.2.md`: `NC-002-004`, `CC-002-004`, `RN-002-007`, `CA-002-012`, `CA-002-013`, `CA-002-014`, `CA-002-015`, `Q-002-004`, `Q-002-005` |
| `REQ-014` | El sistema debe conservar la conexion con el servidor IRC cuando falle el acceso al canal configurado inicialmente, siempre que la conexion al servidor siga activa. | La sesion conectada debe permitir acciones posteriores aunque el canal inicial no sea accesible. | Si el acceso automatico al canal inicial falla tras conectar con el servidor, el usuario ve el error, la conexion permanece activa y la herramienta `Canales` sigue disponible. | Alta | validado | `vision.cycle.2.md`: `NC-002-005`, `CC-002-001`, `RN-002-004`, `CA-002-005`, `CA-002-007`; `validation.report.md`: limitaciones negativas |
| `REQ-015` | El sistema debe poder construir y actualizar progresivamente la lista de canales cuando el servidor IRC entregue la informacion en varias respuestas o en volumen elevado. | Las respuestas IRC de listado de canales pueden ser extensas y progresivas. | La herramienta `Canales` puede mostrar o actualizar entradas conforme se reciben, sin requerir que toda la respuesta este disponible antes de procesarla. | Media | validado | `vision.cycle.2.md`: `NC-002-006`, `RN-002-002`, `RN-002-003`, `CA-002-009`, `CA-002-011`, `Q-002-001` |
| `REQ-016` | Una vez conectado a un servidor IRC, el sistema debe permitir al usuario cargar un fichero `.txt` con canales conocidos y asociarlos a ese servidor entre sesiones. | El servidor puede devolver un listado parcial, filtrado o no fiable, pero el usuario puede conocer canales que desea utilizar. | El fichero contiene un nombre de canal IRC por linea con prefijo `#`, `&`, `+` o `!`, sin espacios ni caracteres de control. Las lineas vacias, no validas o repetidas se omiten y se informa del resultado; cada carga agrega solo los canales manuales nuevos. Tras cargarlo durante una sesion conectada, los canales importados se conservan asociados al servidor para sesiones posteriores y se muestran en `Canales` aunque no figuren en `LIST`. Si un canal aparece tambien en `LIST`, se muestra una unica entrada con ambos origenes. Un refresco sustituye solo la lista automatica; la manual no cambia. La interfaz distingue visualmente los canales manuales de los automaticos y permite reiniciar manualmente la lista de canales manuales del servidor conectado, sin eliminar los automaticos. La seleccion de un canal manual intenta el acceso normal y su resultado sigue dependiendo de la respuesta del servidor IRC. | Alta | validado | Usuario, 2026-08-24; `Q-002-012` a `Q-002-016` |
| `REQ-017` | El sistema debe incorporar `Usuarios` como herramienta de sesion seleccionable junto a `Conexion` y `Canales`. | El usuario necesita gestionar relaciones locales con participantes sin abandonar el chat. | El selector muestra `Usuarios` en todos los estados; permanece deshabilitada sin canal activo y se habilita al entrar en uno. Activarla no interrumpe conexion, canal, conversacion ni compositor. | Alta | aceptado | `vision.cycle.3.md`: `NC-003-001`, `CC-003-001`, `AR-003-002`, `AR-003-003`; `Q-003-007` |
| `REQ-018` | El sistema debe permitir agregar a `Usuarios` un participante observado en un mensaje del canal activo mediante la seleccion de su apodo. | La lista se construye explicitamente a partir de participantes con los que el usuario desea gestionar una relacion. | Al seleccionar un apodo ajeno y no perteneciente al sistema, aparece una sola entrada asociada al servidor y canal activos; la comparacion no distingue mayusculas y un cambio de apodo se trata como participante nuevo. La pulsacion no inserta `[apodo]` en el compositor. | Alta | aceptado | `vision.cycle.3.md`: `NC-003-002`, `NC-003-003`, `CC-003-002`; `Q-003-001`, `Q-003-002`, `Q-003-005` |
| `REQ-019` | El sistema debe permitir asignar a cada participante seleccionado un unico estado local entre `indiferente`, `baneado` y `favorito`, y citarlo desde su fila. | El usuario necesita expresar y gestionar su relacion local con participantes habituales u ocasionales, y poder citar participantes ya seleccionados. | Una entrada nueva comienza como `indiferente`; el usuario puede marcar o desmarcar `baneado` o `favorito`, que son mutuamente excluyentes y persisten por servidor y canal. Mientras esta `baneado`, se ocultan sus mensajes historicos y futuros sin enviar comandos IRC. `favorito` solo modifica la identificacion visual. Al pulsar `xE025`, el compositor conserva su borrador, recibe `[apodo]` y permite acumular varias citas. | Alta | aceptado | `vision.cycle.3.md`: `NC-003-004`, `NC-003-005`, `RN-003-002`; `Q-003-001`, `Q-003-003`, `Q-003-006`; Usuario, 2026-08-25 |
| `REQ-020` | El sistema debe permitir eliminar de `Usuarios` un participante seleccionado. | El usuario debe poder dejar de gestionar una relacion local. | La accion elimina la entrada y su relacion persistente para ese servidor y canal; si estaba `baneado`, vuelven a mostrarse sus mensajes historicos y futuros. | Media | aceptado | `vision.cycle.3.md`: `NC-003-003`; `Q-003-004` |
| `REQ-021` | El sistema debe permitir iniciar y recibir conversaciones privadas IRC con participantes mediante su apodo. | El usuario necesita intercambiar mensajes directos sin sustituir la conversacion de canal. | Desde una relacion de participante, el usuario puede iniciar una conversacion privada que envia mensajes IRC al apodo de destino. Al recibir un `PRIVMSG` dirigido al apodo propio, el cliente crea o actualiza la conversacion privada correspondiente y muestra el mensaje sin incorporarlo al timeline de canal. La conversacion aplica el baneo de su canal de origen; un apodo no listado se agrega como participante `indiferente` cuando existe canal activo y un apodo baneado se silencia. Si no hay canal activo, el privado se conserva sin crear participante contextual. Si IRC rechaza el envio, se informa del error y se conserva la conversacion para reintentar. | Alta | aceptado_con_limitaciones | `vision.delta.cycle.3.md`, seccion "Operativa de conversacion privada"; Usuario, 2026-08-25 |
| `REQ-022` | El sistema debe mantener varias conversaciones privadas simultaneas en memoria y permitir continuarlas en un modal. | Cerrar el modal no debe interrumpir una conversacion privada activa ni perder los mensajes recibidos mientras permanece cerrado. | Cada conversacion activa se identifica por servidor y apodo remoto, conserva su historial solo durante la sesion y sigue accesible aunque cambie el canal activo. El usuario puede abrir, cerrar y reabrir su modal; al reabrirlo visualiza el historial actual. El primer mensaje entrante crea una `solicitud`; un mensaje saliente del usuario marca `en espera`, y una respuesta entrante posterior marca `en curso`. Finalizar elimina el historial de memoria y deja la conversacion sin actividad. | Alta | aceptado_con_limitaciones | `vision.delta.cycle.3.md`, secciones "Acciones de conversacion privada" y "Modal de conversacion privada"; bocetos `AR-004-001`, `AR-004-002`; Usuario, 2026-08-25 |

## Requisitos no funcionales

| ID | Categoria | Enunciado | Medida o criterio | Prioridad | Estado | Origen |
|---|---|---|---|---|---|---|
| `RNF-001` | Compatibilidad | El sistema debe ejecutarse en navegadores web modernos. | La interfaz principal se abre y permite operar desde las ultimas versiones estables de Chrome/Chromium y Firefox. | Alta | validado | `RES-001`, `Q-009` |
| `RNF-002` | Usabilidad | El sistema debe ofrecer una interfaz sencilla y comprensible para la sesion IRC basica. | Un usuario puede identificar los campos de conexion, el estado, el canal activo, el historial de mensajes y la accion de envio sin instrucciones externas extensas. | Media | validado | `OBJ-006` |
| `RNF-003` | Seguridad | El sistema debe tratar los datos de conexion introducidos por el usuario sin exponerlos innecesariamente y sin pedir ni almacenar credenciales en el MVP. | No se solicitan passwords ni credenciales propias; se soporta conexion TLS hacia servidores IRC cuando el usuario la seleccione. | Alta | validado | `RES-006`, `Q-004`, `Q-010` |
| `RNF-004` | Mantenibilidad | La solucion debe estructurarse como base extensible para funcionalidades futuras. | La arquitectura separa responsabilidades de interfaz, comunicacion IRC y estado de sesion cuando se defina el diseno. | Media | validado | `OBJ-007`, `RES-007` |
| `RNF-005` | Tiempo real | La recepcion y visualizacion de mensajes debe ser adecuada para una conversacion interactiva. | Los mensajes se entregan al navegador mediante WebSocket y no requieren recarga manual de pagina. | Alta | validado | `OBJ-005`, `Q-001` |
| `RNF-006` | Usabilidad | La ampliacion con herramientas debe conservar la comprensibilidad del cliente IRC y no impedir el uso del chat. | En estado conectado, el usuario puede identificar el selector de herramientas, la herramienta activa, el canal activo si existe y el area de mensajes sin instrucciones externas extensas. | Media | validado | `vision.cycle.2.md`: `CC-002-002`, `RN-002-006`, `CA-002-002`, `CA-002-016` |
| `RNF-007` | Usabilidad | La herramienta `Usuarios` debe integrarse sin impedir la lectura ni el envio de mensajes del canal. | El usuario puede cambiar entre `Conexion`, `Canales` y `Usuarios`, identificar el estado de cada participante y continuar usando el chat sin perder la sesion. | Media | aceptado | `vision.cycle.3.md`: `NC-003-001`, `RN-003-003`, `AR-003-003` |
| `RNF-008` | Usabilidad | El modal de conversaciones privadas debe permitir gestionar una conversacion sin bloquear los flujos de sesion y canal ya aceptados. | Con un modal privado abierto o cerrado, la sesion IRC y el historial del canal permanecen disponibles y una nueva conversacion privada recibe mensajes sin perderse. El modal es fijo, recibe el foco al abrirse y lo devuelve al control que lo abrio al cerrarse. | Media | aceptado_con_limitaciones | `vision.delta.cycle.3.md`, seccion "Modal de conversacion privada"; boceto `AR-004-002`; Usuario, 2026-08-25 |

## Restricciones

| ID | Tipo | Descripcion | Impacto | Estado | Origen |
|---|---|---|---|---|---|
| `RES-001` | Tecnica | La aplicacion debe ejecutarse en un navegador web moderno. | Condiciona tecnologias, seguridad y compatibilidad. | validado | vision/restricciones |
| `RES-002` | Proyecto | La primera version tendra caracter de prototipo funcional de alcance reducido. | Se priorizan funcionalidades esenciales frente a optimizacion o personalizacion. | validado | vision/restricciones |
| `RES-003` | Tecnica | El sistema debe poder comunicarse con servidores IRC activos mediante un backend propio que actue como puente entre WebSocket e IRC. | Condiciona arquitectura, despliegue y pruebas. | validado | vision/restricciones, `Q-001` |
| `RES-004` | Alcance | No se desarrollaran inicialmente aplicaciones nativas para escritorio o dispositivos moviles. | La solucion se orienta al navegador. | validado | vision/restricciones |
| `RES-005` | Alcance | No se implementara inicialmente un sistema propio de registro o gestion de cuentas. | El usuario accede sin cuenta propia de la aplicacion. | validado | vision/restricciones |
| `RES-006` | Tecnica | Deben considerarse las limitaciones de seguridad, comunicacion y compatibilidad propias de los navegadores. | Se resuelve con backend propio y WebSocket hacia navegador; el backend gestionara la conexion IRC y el soporte TLS. | validado | vision/restricciones, `Q-001`, `Q-004` |
| `RES-007` | Diseno | La arquitectura debe facilitar la incorporacion de nuevas funcionalidades. | Favorece modularidad y separacion de responsabilidades. | validado | vision/restricciones |
| `RES-008` | Tecnica | El cliente no debe asumir que el servidor IRC proporciona una lista completa de todos los canales existentes. | La herramienta `Canales` trabaja solo con los canales que el servidor permita consultar y devuelva efectivamente. | validado | `vision.cycle.2.md`: `RN-002-001` |
| `RES-009` | Tecnica | La obtencion de canales no debe depender de un mecanismo estandar de paginacion disponible en todos los servidores IRC. | El procesamiento debe basarse en las respuestas IRC recibidas y admitir entregas progresivas o capacidades especificas del servidor. | validado | `vision.cycle.2.md`: `RN-002-002`, `RN-002-003` |
| `RES-010` | Funcional | La conexion con el servidor IRC y la pertenencia a un canal deben tratarse como estados independientes. | El cliente puede permanecer conectado al servidor aunque no pertenezca temporalmente a ningun canal. | validado | `vision.cycle.2.md`: `RN-002-004`, `NC-002-005` |
| `RES-011` | Alcance | Durante el ciclo candidato `cycle-002` solo la herramienta `Canales` tendra funcionalidad implementada. | Otras opciones del selector quedan reservadas para ciclos posteriores. | validado | `vision.cycle.2.md`: `RN-002-005` |
| `RES-012` | Regresion | El comportamiento desconectado y las capacidades actuales de envio y recepcion en un canal activo deben conservarse. | Los cambios de `cycle-002` no deben romper los flujos validados en `cycle-001`. | validado | `vision.cycle.2.md`: `RN-002-006`; `acceptance.md`; `cycle.review.md` |
| `RES-013` | Alcance | Solo puede existir un canal activo para la sesion de chat en el flujo definido para `cycle-002`. | El cambio de canal implica abandonar el canal actual antes de acceder al nuevo; no se implementa participacion simultanea multicanal. | validado | `vision.cycle.2.md`: `RN-002-007`; `DIF-009` |
| `RES-014` | Regresion | `cycle-003` debe conservar los flujos de conexion, canales, conversacion y compositor aceptados, salvo las acciones explicitas sobre apodos de `Usuarios`. | La seleccion de `xE030` agrega participantes sin insertar menciones; la pulsacion de `xE025` agrega citas acumulativas al compositor sin interrumpir el chat. | aceptado | `vision.cycle.3.md`: `RN-003-003`, `CC-003-002`; cierre de `cycle-002`; `Q-003-002`; Usuario, 2026-08-25 |
| `RES-015` | Alcance | El estado `baneado` de `cycle-003` es un filtro local y no un ban IRC; las conversaciones privadas quedan fuera del ciclo. | No se envian modos de canal ni se implementan mensajes privados o el modal asociado. | aceptado | `vision.cycle.3.md`: `RN-003-001`, `RN-003-002` |
| `RES-016` | Regresion y alcance | `cycle-004` debe conservar los flujos aceptados de canal, `Usuarios` y compositor, y limitar las conversaciones privadas a memoria de la sesion. | No se modifica el canal activo ni se persiste el historial privado entre sesiones. Finalizar una conversacion solo elimina su estado local; no se envia un comando IRC de cierre. | aceptado_con_limitaciones | Cierres de `cycle-003`; `vision.delta.cycle.3.md` |

## Requisitos rechazados, diferidos o completados

| ID | Descripcion | Motivo | Posible ciclo futuro |
|---|---|---|---|
| `DIF-001` | Aplicaciones nativas de escritorio o movil. | Fuera del alcance inicial orientado a navegador. | Futuro no planificado |
| `DIF-002` | Sistema propio de registro, autenticacion o gestion de cuentas. | No necesario para validar la sesion IRC basica. | Futuro no planificado |
| `DIF-003` | Gestion basada en la lista completa de usuarios, presencia, eventos de entrada/salida o moderacion IRC. | `cycle-003` se limita a participantes seleccionados desde mensajes y relaciones locales. | Ciclos posteriores |
| `DIF-004` | Conversaciones privadas simultaneas y modal privado. | Implementado y aceptado con limitaciones en `cycle-004`; quedan validaciones dependientes de un perfil IRC alternativo. | completado |
| `DIF-005` | Conexion simultanea a multiples servidores. | Aumenta complejidad de sesion y estado. | Ciclos posteriores |
| `DIF-006` | Personalizacion avanzada de interfaz. | No imprescindible para validar viabilidad. | Ciclos posteriores |
| `DIF-007` | Almacenamiento persistente de preferencias distintas de la ultima configuracion confirmada, canales manuales y relaciones locales de participantes por servidor/canal. | `REQ-005`, `REQ-016`, `REQ-018` y `REQ-019` incorporan las excepciones aprobadas entre sesiones. | Ciclos posteriores |
| `DIF-008` | Soporte amplio de comandos IRC adicionales. | El alcance inicial se limita a conexion, canal y mensajes. | Ciclos posteriores |
| `DIF-009` | Conexion simultanea a multiples canales. | El MVP se limita a un canal activo. | Ciclos posteriores |
| `DIF-010` | Lista de usuarios del canal como funcionalidad obligatoria. | Solo se incorporara si resulta sencillo y no compromete el alcance del MVP. | Opcional en ciclo inicial o ciclos posteriores |
| `DIF-011` | Funcionalidad operativa de herramientas distintas de `Conexion`, `Canales` y la herramienta `Usuarios` candidata. | Se mantiene fuera cualquier otra herramienta no formulada expresamente. | Ciclos posteriores |
| `DIF-012` | Participacion simultanea en multiples canales. | `cycle-002` permite cambiar el canal activo, pero mantiene un unico canal activo en la sesion de chat. | Ciclos posteriores |

## Reformulacion candidata previa a cycle-003

| Elementos | Cambio | Origen | Estado |
|---|---|---|---|
| `REQ-017` a `REQ-020` | Herramienta `Usuarios`, seleccion y eliminacion de participantes, estados locales excluyentes y filtrado local. | `project/vision/vision.cycle.3.md` | validado |
| `RNF-007` | Integracion usable de una tercera herramienta sin bloquear el chat. | `project/vision/vision.cycle.3.md`, bocetos | validado |
| `RES-014`, `RES-015` | Preservacion de flujos validados, ban exclusivamente local y conversaciones privadas fuera de alcance. | `project/vision/vision.cycle.3.md`, cierre `cycle-002` | validado |
| `DIF-004` | Conversaciones privadas y modal reservados para un ciclo posterior con POC previa. | `vision.delta.cycle.3.md` | reformulado_y_diferido |

## Dudas resueltas para cycle-003

| ID | Pregunta | Impacto | Estado | Origen |
|---|---|---|---|---|
| `Q-003-001` | Deben persistir la lista y sus estados; cual es su asociacion con servidor y canal? | Alto | Resuelta: persisten por servidor y canal. | Usuario, 2026-08-25 |
| `Q-003-002` | La seleccion de apodo agrega a `Usuarios` y conserva la insercion de `[apodo]`, o sustituye el comportamiento actual? | Alto | Resuelta: solo agrega a `Usuarios`. | Usuario, 2026-08-25 |
| `Q-003-003` | El filtro `baneado` afecta solo a mensajes futuros o tambien al historial visible? | Alto | Resuelta: oculta historicos y futuros. | Usuario, 2026-08-25 |
| `Q-003-004` | Que efecto tiene eliminar una entrada sobre su estado, mensajes futuros e historial oculto? | Medio | Resuelta: elimina la relacion y restaura visibilidad completa. | Usuario, 2026-08-25 |
| `Q-003-005` | Como se tratan apodo propio, sistema, mayusculas y cambios de apodo? | Medio | Resuelta: se excluyen propio/sistema, se ignoran mayusculas y un cambio crea otra identidad. | Usuario, 2026-08-25 |
| `Q-003-006` | `favorito` tiene efecto adicional a su identificacion visual? | Medio | Resuelta: solo estado visual. | Usuario, 2026-08-25 |
| `Q-003-007` | Cuando debe habilitarse `Usuarios` si una sesion puede estar conectada sin canal activo? | Medio | Resuelta: visible siempre y habilitada solo con canal activo. | Usuario, 2026-08-25 |

## Dudas resueltas para cycle-004

| ID | Pregunta | Impacto | Estado | Origen |
|---|---|---|---|---|
| `Q-004-001` | Una conversacion privada iniciada desde un participante de un canal debe seguir accesible al cambiar de canal, y cual es su asociacion con la lista de participantes? | Alto | Resuelta: se conserva en memoria por servidor y apodo remoto durante la conexion, independientemente del canal activo. | Usuario, 2026-08-25 |
| `Q-004-002` | Que transiciones exactas definen `solicitud`, `en curso` y `en espera`, y que estado visual debe mostrar el boton de conversacion activa? | Alto | Resuelta: primer privado entrante crea solicitud; envio propio marca espera; respuesta entrante marca en curso. | Usuario, 2026-08-25 |
| `Q-004-003` | Que tratamiento debe aplicarse a un privado entrante de un apodo no listado o marcado como `baneado`? | Alto | Resuelta: el apodo no listado se agrega como indiferente; el baneado se silencia y no crea ni muestra contenido privado. | Usuario, 2026-08-25 |
| `Q-004-004` | Que comportamiento debe tener el cliente cuando el servidor rechace un privado por politicas como `+c`, destinatario ausente u otras restricciones? | Alto | Resuelta: mostrar error comprensible y conservar conversacion e historial para reintentar. | Usuario, 2026-08-25 |
| `Q-004-005` | El desplazamiento libre del modal es obligatorio o una mejora opcional, y que comportamiento de foco se espera al abrirlo o cerrarlo? | Medio | Resuelta: modal fijo; recibe foco al abrir y lo devuelve al control de origen al cerrar. | Usuario, 2026-08-25 |
| `Q-004-006` | Como se determina que un apodo esta baneado para una conversacion privada si la relacion local actual es por servidor y canal, o si llega el privado sin canal activo? | Alto | Resuelta: se aplica el baneo local del canal de origen de la conversacion. | Usuario, 2026-08-25 |
| `Q-004-007` | Que debe ocurrir con un privado entrante de un apodo no listado si la sesion esta conectada sin canal activo y no existe una lista contextual donde agregarlo? | Medio | Resuelta: conservar la conversacion sin crear participante contextual. | Usuario, 2026-08-25 |

## Estado de verificacion tras cycle-001

| Grupo | Estado final | Evidencia | Limitaciones |
|---|---|---|---|
| `REQ-001`, `REQ-003`, `REQ-005`, `REQ-007`, `REQ-010` | aceptado | `EVI-001` a `EVI-004` | Sin limitaciones abiertas para el criterio de aceptacion del MVP. |
| `REQ-002`, `REQ-004`, `REQ-006`, `REQ-008`, `REQ-009` | aceptado_con_limitaciones | `EVI-001` a `EVI-005` | Faltan pruebas negativas formales registradas como `VAL-LIM-001`. |
| `RNF-001`, `RES-001` | aceptado_con_limitaciones | `EVI-004` | Falta evidencia separada en Chrome/Chromium y Firefox registrada como `VAL-LIM-002`. |
| `RNF-002`, `RNF-004`, `RNF-005`, `RES-002`, `RES-003`, `RES-004`, `RES-005`, `RES-006` | aceptado | `EVI-001` a `EVI-005` | Sin limitaciones bloqueantes. |
| `RNF-003`, `RES-007` | aceptado_con_limitaciones | `EVI-001`, `EVI-002`, `EVI-005` | Faltan negativas sistematicas y validacion operacional formal diferidas en `VAL-LIM-001`. |

## Reformulacion previa al ciclo candidato cycle-002

| ID | Tipo | Cambio | Origen | Estado |
|---|---|---|---|---|
| `REQ-005` | actualizado | El acceso a canal deja de limitarse al canal configurado inicialmente y admite seleccion posterior desde `Canales`. | `vision.cycle.2.md`: `CC-002-003`, `CC-002-004` | validado |
| `REQ-006` | actualizado | La conexion al servidor y la pertenencia a canal se modelan como estados independientes. | `vision.cycle.2.md`: `RN-002-004` | validado |
| `REQ-009` | actualizado | Los errores de obtencion/listado/cambio de canal y el fallo de canal inicial pasan a cubrirse explicitamente. | `vision.cycle.2.md`: `NC-002-005`, `Q-002-002`; `validation.report.md` | validado |
| `REQ-011` a `REQ-015` | nuevo | Herramientas de sesion, herramienta `Canales`, listado de canales, cambio de canal, conexion sin canal activo, procesamiento progresivo y refresco. | `vision.cycle.2.md` | validado |
| `REQ-016` | nuevo | Importacion mediante `.txt` de canales conocidos, asociacion persistente por servidor, reinicio manual y distincion visual frente a canales automaticos. | Usuario, 2026-08-24 | validado |
| `RNF-006` | nuevo | Usabilidad de la zona de herramientas sin romper el chat. | `vision.cycle.2.md` | validado |
| `RES-008` a `RES-013` | nuevo | Restricciones de listado parcial/progresivo, no paginacion, estados independientes, alcance de herramientas, preservacion de comportamiento y un canal activo. | `vision.cycle.2.md`, `acceptance.md`, `cycle.review.md`, `DIF-009` | validado |

## Estado de validacion de cycle-002

| Elementos | Estado | Evidencia |
|---|---|---|
| `REQ-005`, `REQ-006`, `REQ-009`, `REQ-011` a `REQ-016`, `RNF-006`, `RES-008` a `RES-013` | verificados, aceptados y cerrados por el usuario | `cycles/cycle-002/07-validation/validation.report.md`, `project/process.state.md` |
| `VAL-LIM-001`, `VAL-LIM-002` | incorporado a transicion | Limitaciones aceptadas de `cycle-001` se mantienen como trabajo futuro de validacion. | `validation.report.md`, `defects.md`, `acceptance.md`, `backlog.update.md` | diferido |

## Dudas abiertas para cycle-002

| ID | Pregunta | Impacto | Estado | Origen |
|---|---|---|---|---|
| `Q-002-002` | Que comportamiento debe adoptar el cliente si el servidor no permite obtener la lista de canales, rechaza la peticion o devuelve error? | Alto | Resuelta: mostrar error y seguir. | `vision.cycle.2.md` |
| `Q-002-003` | Debe mostrarse en `Canales` un estado explicito de carga, finalizacion o error mientras se obtiene la lista? | Medio | Resuelta: si. | `vision.cycle.2.md` |
| `Q-002-004` | Si el usuario selecciona el mismo canal activo, debe ignorarse la accion o repetirse salida y acceso? | Bajo | Resuelta: ignorar la accion sin salir ni reentrar. | `vision.cycle.2.md`, usuario |
| `Q-002-005` | Si se abandona el canal actual pero falla el acceso al nuevo, debe permanecer conectado sin canal activo? | Alto | Resuelta: permanecer conectado al servidor sin canal activo, con error visible y `Canales` disponible. | `vision.cycle.2.md`, usuario |
| `Q-002-006` | Debe conservarse la ultima lista recibida durante toda la conexion o refrescarse en momentos definidos? | Medio | Resuelta: conservar la ultima lista recibida. | `vision.cycle.2.md` |
| `Q-002-007` | Debe existir una accion manual para refrescar la lista de canales o solo obtencion automatica tras conectar? | Medio | Resuelta: existe accion manual de refresco. | `vision.cycle.2.md` |
| `Q-002-008` | Que informacion de cada canal debe mostrarse ademas de su nombre si el servidor aporta usuarios o topic? | Medio | Resuelta: mostrar solo nombre y numero de usuarios cuando el servidor proporcione ese dato. | `vision.cycle.2.md`, usuario |
| `Q-002-009` | La vision referencia `connected-client-current(1).png`, pero el archivo disponible en `project/vision/sources/screenshots/` es `connected-client-current.png`. Debe confirmarse si son equivalentes. | Bajo | Resuelta: son equivalentes; usar `connected-client-current.png` como referencia valida. | `vision.cycle.2.md`, revision de fuentes, usuario |
| `Q-002-010` | Que sintaxis debe tener el fichero de canales conocidos? | Medio | Resuelta: fichero `.txt` con un nombre de canal por linea. | Usuario, 2026-08-24 |
| `Q-002-011` | La asociacion de canales conocidos con un servidor debe durar solo la sesion conectada o persistir entre sesiones? | Medio | Resuelta: debe persistir entre sesiones y poder reiniciarse manualmente para el servidor conectado. | Usuario, 2026-08-24; `DIF-007` |
| `Q-002-012` | Como debe tratarse una linea vacia, duplicada o que no identifica un canal IRC valido al importar el fichero `.txt`? | Medio | Resuelta: omitir las lineas no validas o repetidas, importar una vez cada canal valido e informar del resultado. | Usuario, 2026-08-24 |
| `Q-002-013` | Si un canal manual aparece tambien en `LIST`, debe mostrarse como una sola entrada con ambos origenes o como dos entradas independientes? | Medio | Resuelta: una unica entrada con ambos origenes. | Usuario, 2026-08-24 |
| `Q-002-014` | Al cargar un nuevo fichero `.txt` para un servidor, debe sustituir la lista manual existente o agregar los canales nuevos a ella? | Medio | Resuelta: agregar solo los canales nuevos, sin duplicados. | Usuario, 2026-08-24 |
| `Q-002-015` | Al refrescar `LIST`, debe sustituirse la lista automatica anterior por la nueva respuesta y conservar sin cambios los canales manuales? | Medio | Resuelta: sustituir la lista automatica y conservar sin cambios la manual. | Usuario, 2026-08-24 |
| `Q-002-016` | Que sintaxis debe aceptar una linea de canal manual para considerarla valida antes de importar? | Medio | Resuelta: prefijo IRC estandar `#`, `&`, `+` o `!`, sin espacios ni caracteres de control. | Usuario, 2026-08-24 |

## Dudas resueltas

| ID | Pregunta | Respuesta | Afecta a | Estado |
|---|---|---|---|---|
| `Q-001` | Que mecanismo se utilizara para establecer la comunicacion entre el navegador y los servidores IRC? | Backend propio con WebSocket entre navegador y backend; el backend habla IRC con el servidor. | `REQ-002`, `REQ-007`, `REQ-008`, `RNF-005`, `RES-003`, `RES-006` | Resuelta |
| `Q-002-001` | Debe considerarse obligatoria la actualizacion progresiva de `Canales` mientras se recibe la lista, o es aceptable mostrarla solo al finalizar la recepcion? | No es obligatoria; se soporta actualizacion progresiva si el servidor la entrega. | `REQ-012`, `REQ-015`, `RES-008`, `RES-009` | Resuelta |
| `Q-002-002` | Que comportamiento debe adoptar el cliente si el servidor no permite obtener la lista de canales, rechaza la peticion o devuelve error? | Mostrar error y seguir. | `REQ-009`, `REQ-012`, `REQ-014`, `REQ-015` | Resuelta |
| `Q-002-003` | Debe mostrarse en `Canales` un estado explicito de carga, finalizacion o error mientras se obtiene la lista? | Si, con estados visibles durante la obtencion. | `REQ-012`, `REQ-015`, `RNF-006` | Resuelta |
| `Q-002-006` | Debe conservarse la ultima lista recibida durante toda la conexion o refrescarse en momentos definidos? | Conservar la ultima lista recibida mientras la conexion siga activa. | `REQ-012`, `REQ-015` | Resuelta |
| `Q-002-007` | Debe existir una accion manual para refrescar la lista de canales o solo obtencion automatica tras conectar? | Si, existe accion manual de refresco. | `REQ-015`, `RNF-006` | Resuelta |
| `Q-002` | Que servidores IRC deberan considerarse compatibles con el prototipo inicial? | Servidor IRC local para el prototipo inicial y la validacion. | `REQ-002`, `REQ-005`, pruebas | Resuelta |
| `Q-003` | Se permitira al usuario conectarse a cualquier servidor IRC o solo a servidores predefinidos? | El usuario podra introducir cualquier servidor IRC. | `REQ-001`, `REQ-002`, seguridad | Resuelta |
| `Q-004` | Sera necesario soportar conexiones seguras mediante TLS en la primera version? | Si, TLS recomendado y soportado en la primera version. | `REQ-001`, `REQ-002`, `RNF-003`, `RES-006` | Resuelta |
| `Q-005` | Que comandos IRC deberan estar disponibles ademas de conexion, entrada en canal y envio de mensajes? | Solo comandos minimos de sesion basica. | `REQ-008`, alcance funcional | Resuelta |
| `Q-006` | El prototipo debera permitir conexion simultanea a varios canales? | Un canal activo en el MVP. | `REQ-005`, `REQ-006`, `REQ-008` | Resuelta |
| `Q-007` | Sera necesario mostrar la lista de usuarios presentes en cada canal? | Solo si resulta sencillo; no obligatorio en el MVP. | interfaz, alcance funcional | Resuelta |
| `Q-008` | Se conservara algun tipo de configuracion o preferencia del usuario entre sesiones? | Se conservan las excepciones aprobadas: ultima configuracion que alcanzo un canal (`REQ-005`), canales manuales por servidor (`REQ-016`) y participantes/relaciones por servidor y canal (`REQ-018`, `REQ-019`). | persistencia, `REQ-005`, `REQ-016`, `REQ-018`, `REQ-019`, `DIF-007` | Resuelta |
| `Q-009` | Que navegadores deberan considerarse compatibles con la primera version? | Ultimas versiones estables de Chrome/Chromium y Firefox. | `RNF-001`, pruebas | Resuelta |
| `Q-010` | Que requisitos minimos de seguridad deberan aplicarse a la comunicacion y al tratamiento de los datos de conexion? | No se pediran ni almacenaran credenciales en el MVP. | `RNF-003`, `RES-006` | Resuelta |

## Criterios de validacion

- Cada requisito es necesario, claro y verificable.
- No existen contradicciones entre requisitos.
- Los requisitos tienen origen identificable.
- Los requisitos importantes tienen criterios de aceptacion.
- Los requisitos estan preparados para ser priorizados en `requirements.backlog.md`.
