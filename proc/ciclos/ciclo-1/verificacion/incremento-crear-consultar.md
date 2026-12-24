# Verificación parcial: crear y consultar tareas

Este documento registra comprobaciones de desarrollo en el momento del
incremento, no el estado posterior. Véanse los
[resultados consolidados](resultados-consolidados.md).

| Referencia | Comprobación | Resultado |
|---|---|---|
| C1-AC-01 | API crea tarea pendiente con título y descripción opcional; valores de clasificación nulos. | Pruebas automatizadas de API e integración con MongoDB; verificación parcial. |
| C1-AC-02 | Títulos vacíos o solo con espacios se rechazan. | Pruebas automatizadas de API y validación de formulario; verificación parcial. |
| C1-AC-07 | Consulta de la tarea tras volver a crear la aplicación API. | Prueba de integración con MongoDB; no verifica cierre y reapertura del cliente ni reinicio del contenedor. |

Se comprobó además la creación y recuperación mediante HTTP real con una API
local y MongoDB, utilizando `tasks2000_test` y retirando el documento temporal.
Las pruebas Flutter usan un cliente HTTP simulado. No se ha comprobado el recorrido
completo en navegador o Android, ni persistencia tras reiniciar los contenedores.

La matriz, la clasificación y la finalización quedan pendientes. Por tanto no se
declara superado ningún criterio completo ni se cierra el ciclo. Los comandos de
ejecución se encuentran en [la guía de pruebas](../../../../docs/guides/testing.md).
