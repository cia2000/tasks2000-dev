# Verificación parcial: clasificación y matriz

Este registro describe el momento del incremento. Para el estado posterior,
véanse los [resultados consolidados](resultados-consolidados.md).

- La API acepta ambos valores (`true`, `false` o `null`) y rechaza valores no
  booleanos o campos ausentes. Las pruebas de integración cubren las cuatro
  combinaciones, clasificaciones incompletas, cambios y recuperación desde MongoDB.
- Se comprueban `404` para tareas inexistentes y `409` para tareas completadas.
- Las pruebas de Flutter comprueban el recorrido de clasificación en un viewport
  de 360 × 800 y la presencia de las secciones de la matriz. Utilizan HTTP simulado.
- No se ha realizado evaluación con personas usuarias ni verificado el recorrido
  completo en un navegador o dispositivo Android. La finalización de tareas y
  la persistencia tras reiniciar contenedores siguen pendientes de comprobación.

Estas pruebas aportan evidencia parcial de `C1-AC-03`, `C1-AC-04`, `C1-AC-05`,
`C1-AC-07` y `C1-AC-08`; no se declaran completos los criterios del ciclo.

## Comprobación manual comunicada por el usuario

En una ejecución del cliente conectado a la API, el usuario informó de que creó
tareas para los cuatro cuadrantes, cambió una tarea de «importante y urgente» a
«importante y no urgente» y dejó sin indicar la importancia de otra, que pasó a
«Sin clasificar». Comunicó que los resultados fueron correctos. No se registraron
fecha, versión probada ni capturas; esta observación no sustituye un protocolo
de aceptación completo.
