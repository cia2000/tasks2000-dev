# Ciclo 1: siguientes pasos

El siguiente paso lógico es pasar del **análisis funcional al diseño de la interacción**: decidir cómo podrá una persona realizar los casos de uso del ciclo 1 en un dispositivo móvil.

Ya disponéis del [alcance](alcance.md), un [escenario de uso](funcional/escenario-uso.md), un [modelo funcional basado en casos de uso](../../funcional/modelo-funcional.md) y [flujos de interacción](funcional/flujos-interaccion.md). Esos artefactos describen *qué* debe poder hacerse; todavía no describen con suficiente detalle *cómo se presentará y navegará* en el prototipo.

## 1. Revisar los recorridos antes de dibujar pantallas

Tomad como recorrido principal:

> Registrar una tarea sin clasificar → encontrarla → indicar importancia y urgencia → localizarla en la matriz → completarla.

Revisad también las variantes que pueden afectar al diseño: título vacío, matriz sin tareas, cambio de clasificación y tarea completada que desaparece de pendientes.

El objetivo es detectar decisiones de interacción aún abiertas, por ejemplo:

- ¿Dónde se inicia el registro?
- ¿Cómo se accede a las tareas sin clasificar desde la matriz?
- ¿Cómo se expresan importancia y urgencia sin confundirlas?
- ¿Cómo sabe la persona que una tarea se ha guardado o completado?

No hace falta decidir estas respuestas en abstracto: pueden explorarse mediante propuestas de diseño.

## 2. Elaborar una primera propuesta de interacción

Preparad un **mapa de navegación** y unos **bocetos de baja fidelidad** para los flujos principales. El nivel de detalle debe ser suficiente para recorrerlos, sin invertir todavía en acabado visual.

Como mínimo, la propuesta debe mostrar cómo se llega a:

- La matriz y la sección de tareas sin clasificar.
- El registro de una tarea.
- La selección o modificación de importancia y urgencia.
- La acción de completar una tarea.
- Los estados vacíos y el error de título no válido.

Son elementos que deben poder representarse; **no tienen por qué corresponder cada uno a una pantalla diferente**.

## 3. Evaluar los bocetos y revisarlos

Antes de implementar, intentad que una persona del público objetivo —o un representante adecuado, dejando constancia de esa limitación— recorra el prototipo de diseño con situaciones como las anteriores.

Observad especialmente si encuentra las tareas sin clasificar y si comprende importancia, urgencia y la acción de completar. Registrad dificultades y cambios propuestos, sin presentar una evaluación pequeña como prueba definitiva de usabilidad.

## 4. Diseñar la solución técnica e implementar

Con una propuesta de interacción suficientemente clara, definid la estructura técnica mínima, la gestión del estado y la persistencia en el dispositivo. Entonces podéis comenzar la implementación, contrastándola progresivamente con los criterios del ciclo.

El diseño técnico y el de interacción pueden retroalimentarse; no hace falta que uno esté perfecto antes de iniciar el otro.

## Organización propuesta de los artefactos

Como artefactos **específicos del ciclo**, inicialmente:

```text
proc/ciclos/ciclo-1/
└── diseno/
    ├── navegacion.md
    ├── bocetos/                 # Formato por decidir
    └── evaluacion-diseno.md
```

El [modelo funcional](../../funcional/modelo-funcional.md) y el [modelo de dominio](../../domain/entities/dominio.md) son comunes al proyecto y se actualizan si el diseño revela algún cambio necesario.

El siguiente paso concreto es **revisar el recorrido principal y elaborar una primera propuesta de navegación**. Después podéis realizar los bocetos sobre esa base, sin decidir aún detalles visuales de alta fidelidad.
