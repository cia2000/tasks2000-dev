# Verificación parcial: completar tareas

Este registro describe el momento del incremento. Para el estado posterior,
véanse los [resultados consolidados](resultados-consolidados.md).

- Las pruebas de integración comprueban tareas clasificadas y sin clasificar:
  cambio a `completed`, exclusión de la consulta de pendientes, conservación
  de clasificación, respuesta al repetir la operación y `404` para tareas
  inexistentes. Utilizan `tasks2000_test` y eliminan solo los documentos de prueba.
- Las pruebas de Flutter, con HTTP simulado, comprueban que se retiran ambas
  clases de tareas tras una respuesta satisfactoria y que se mantiene visible
  una tarea si no se puede confirmar la operación.
- Se comprobó mediante HTTP que una tarea completada permanece en MongoDB y
  fuera de la consulta de pendientes tras detener y arrancar un proceso aislado
  de la API. Se utilizó la base de pruebas y se eliminó el documento temporal.

Estas comprobaciones aportan evidencia parcial de `C1-AC-06` y `C1-AC-07`.
No sustituyen la comprobación completa desde el cliente real, la prueba tras
reiniciar MongoDB o la evaluación con personas usuarias. El ciclo no se
considera cerrado.
