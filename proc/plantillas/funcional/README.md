# Plantillas para el análisis funcional de un ciclo

Estas plantillas permiten elaborar artefactos funcionales adaptados a cualquier ciclo; el [ciclo 1](../../ciclos/ciclo-1/funcional/) contiene ejemplos de escenario y flujos, y el [modelo funcional común](../../funcional/modelo-funcional.md) contiene casos de uso del proyecto:

- [Escenario de uso](escenario-uso.template.md).
- [Modelo funcional basado en casos de uso](modelo-funcional.template.md).
- [Flujos de interacción](flujos-interaccion.template.md).

Copiad las plantillas de escenario y flujos necesarias a `proc/ciclos/ciclo-N/funcional/`, quitad `.template` de los nombres y completad los campos entre corchetes. Usad la plantilla de casos de uso para ampliar el modelo funcional común, sin crear una segunda versión independiente. Añadid o retirad secciones según el alcance; no presentéis como hechos observaciones o pruebas que no se hayan realizado.

El escenario describe el contexto y objetivo de la persona; el modelo funcional identifica actores y casos de uso; los flujos detallan las interacciones y variantes que resulte útil analizar. Evitad duplicar información innecesariamente y enlazad los artefactos relacionados.

Usad identificadores estables del proyecto para casos de uso, por ejemplo `CU-006`, e identificadores propios del ciclo para escenarios o flujos. Conservad las referencias a requisitos y criterios reales del proyecto; los identificadores de esta guía son ejemplos, no requisitos nuevos.
