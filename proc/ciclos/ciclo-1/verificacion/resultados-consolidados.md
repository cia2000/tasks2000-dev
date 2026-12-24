# Verificación consolidada — ciclo 1

## Estado y alcance

La persona responsable del proyecto comunicó que había **completado con éxito
la verificación funcional** y decidió que su declaración es suficiente para
validar las comprobaciones en esta actividad. Esta afirmación se recoge como
declaración global; no se dispone aquí de un registro individual de ejecución
para cada criterio, ni de fecha, versión probada, entorno completo o capturas
de esa comprobación.

Los documentos de cada incremento conservan resultados y limitaciones de las
pruebas realizadas durante el desarrollo. Sus afirmaciones sobre trabajo
pendiente describen el momento de cada incremento, no necesariamente el estado
actual. Este documento reúne las referencias sin convertir pruebas parciales
en evidencia individual que no se haya registrado.

La [matriz de trazabilidad](../trazabilidad.md) relaciona cada comprobación
con sus fuentes, requisitos, dominio, casos de uso e implementación.

## Criterios y evidencias disponibles

| Criterio | Comprobación | Evidencia registrada |
|---|---|---|
| `C1-AC-01` | Crear una tarea con título obligatorio y descripción opcional. | Pruebas de API y persistencia en [crear y consultar](incremento-crear-consultar.md); verificación funcional global comunicada por el responsable. |
| `C1-AC-02` | Rechazar títulos vacíos o solo con espacios. | Pruebas de API y formulario en [crear y consultar](incremento-crear-consultar.md); verificación funcional global comunicada. |
| `C1-AC-03` | Indicar y cambiar importancia y urgencia. | Pruebas y comprobación manual comunicada en [clasificación](incremento-clasificacion.md); verificación funcional global comunicada. |
| `C1-AC-04` | Distribuir tareas en cuadrantes y distinguir las no clasificadas. | Pruebas y comprobación manual comunicada en [clasificación](incremento-clasificacion.md); verificación funcional global comunicada. |
| `C1-AC-05` | Acceder a la sección separada de tareas sin clasificar. | Pruebas y comprobación manual comunicada en [clasificación](incremento-clasificacion.md); verificación funcional global comunicada. |
| `C1-AC-06` | Completar tareas clasificadas y sin clasificar. | Pruebas en [finalización](incremento-finalizacion.md); el responsable comunicó una comprobación manual de una tarea completada y la verificación funcional global. |
| `C1-AC-07` | Recuperar los datos confirmados al reabrir el prototipo. | Pruebas parciales de persistencia en los documentos de incremento y declaración global del responsable. No se han registrado aquí los pasos ni las condiciones de la comprobación global. |
| `C1-AC-08` | Realizar las operaciones del ciclo a 360 × 800 sin controles inaccesibles ni desplazamiento horizontal de página. | Prueba de widget de clasificación a ese tamaño en [clasificación](incremento-clasificacion.md) y declaración global del responsable. No se ha registrado aquí el procedimiento completo por plataforma. |

Durante el desarrollo se registraron pruebas automatizadas del servicio y del
cliente. La persona responsable comunicó posteriormente una ejecución del
servicio con **11 pruebas superadas y una advertencia de deprecación**. Las
pruebas del cliente usan HTTP simulado; sus resultados no sustituyen por sí
solos un recorrido de extremo a extremo. Los comandos para repetirlas están en
la [guía de pruebas](../../../../docs/guides/testing.md).

## Limitaciones y documentación pendiente

- Incorporar, si están disponibles, fecha, versión o commit, plataformas,
  condiciones y resultados individuales de la verificación comunicada.
- La selección del ciclo no acredita por sí sola las partes de los requisitos
  expresamente diferidas en el [alcance](../alcance.md).
- El promotor ha comunicado una evaluación satisfactoria realizada por él y su
  equipo. Los detalles y la representatividad no constan; véase el
  [registro de evaluación](../evaluacion/resultados.md). No se declara
  satisfecho `RNF-008`. El cierre documental excepcional fue
  [revocado](../cierre.md); posteriormente el promotor decidió
  [cerrar el ciclo](../acta-cierre.md) aceptando expresamente que la
  representatividad del equipo evaluador no está acreditada.
