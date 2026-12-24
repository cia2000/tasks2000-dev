# Protocolo de evaluación de uso — ciclo 1

| Campo | Valor |
|---|---|
| Estado | Protocolo preparado; evaluación cerrada según valoración del promotor y su equipo; aplicación de este protocolo no confirmada |
| Producto | Prototipo Tasks2000 del ciclo 1 |
| Alcance | Registro, clasificación, consulta y finalización de tareas |
| Referencias | [Alcance del ciclo](../alcance.md), [flujos de interacción](../funcional/flujos-interaccion.md) |

## Objetivo

Observar si las personas pueden realizar el recorrido principal y comprender
las tareas sin clasificar, la importancia, la urgencia, la matriz y la acción
de completar. La evaluación complementa la verificación funcional; no la
sustituye ni pretende demostrar por sí sola el cumplimiento de todos los
requisitos de usabilidad.

## Participantes y condiciones

Invitar a personas del público objetivo o a representantes adecuados. Registrar
en los resultados el número de participantes y, sin identificarles, su relación
con el público objetivo. Cuando se utilicen representantes, indicarlo como
limitación. Una evaluación reducida no acredita automáticamente `RNF-008`.

Preparar un navegador o dispositivo con el cliente, la API y MongoDB funcionando.
Utilizar datos de prueba, sin información personal real, y comprobar que el
entorno está disponible antes de comenzar. Anotar versión o commit, plataforma,
tamaño de pantalla, configuración pertinente y cualquier incidencia del entorno.
Preparar los datos para que cada participante pueda realizar las situaciones
sin depender de las acciones de otra persona.

Solicitar la participación voluntaria y explicar qué se observará y cómo se
registrarán los resultados. No recoger nombres, capturas, grabaciones ni otros
datos personales innecesarios; cualquier registro adicional requiere autorización
e instrucciones aplicables.

## Introducción

Explicar que se está evaluando la herramienta, no a la persona. Pedirle que
actúe como lo haría habitualmente y que, si se siente cómoda, exprese en voz
alta lo que busca, espera o le resulta confuso. El moderador presenta las
situaciones sin señalar controles ni anticipar los pasos.

## Situaciones

Se pueden adaptar los ejemplos de tareas manteniendo el objetivo de cada
situación. Presentarlas de una en una:

1. **Registrar:** «Añade una tarea que quieras recordar. Puedes incluir una
   descripción si te resulta útil; por ahora no decidas su importancia ni
   urgencia».
2. **Encontrar y clasificar:** «Encuentra la tarea que acabas de añadir e
   indica que es importante y urgente».
3. **Localizar y cambiar:** «Busca dónde aparece ahora y cambia su clasificación
   a importante y no urgente».
4. **Dejar un valor sin indicar:** «Deja sin indicar la importancia y vuelve a
   encontrar la tarea».
5. **Completar:** «Marca una tarea como terminada. ¿Qué crees que ha pasado
   con ella?».

No anticipar la ubicación de los controles ni corregir durante el intento. Si
la persona se bloquea, puede darse una ayuda mínima y continuar; registrar qué
ayuda se proporcionó y en qué momento.

## Observación y preguntas finales

Para cada situación anotar si se completó sin ayuda, con ayuda o no se completó;
las dudas, errores, interpretaciones y comentarios relevantes; y cualquier
incidencia técnica. No atribuir una intención o dificultad que no se haya
observado sin indicarlo como interpretación.

Al finalizar, preguntar:

- ¿Qué te ha resultado más claro?
- ¿Qué te ha resultado más difícil o inesperado?
- ¿Qué cambiarías para que fuera más fácil de usar?

## Registro y análisis

Utilizar la [plantilla de resultados](resultados.md). Identificar a las
personas únicamente mediante códigos como `P1` y `P2`. Diferenciar las
observaciones de las interpretaciones y propuestas de mejora; registrar también
las limitaciones, discrepancias y aspectos que funcionaron bien.

Una vez realizadas las sesiones, resumir las dificultades y decidir qué mejoras
abordar, aplazar o investigar. No generalizar a toda la población a partir de
una muestra pequeña ni dar por satisfecho `RNF-008` sin la comprobación que
exija ese requisito.
