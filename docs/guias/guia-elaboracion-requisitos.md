# Guía para elaborar la especificación de requisitos

## 1. Propósito y punto de partida

Esta guía propone un método para pasar de lo que necesitan Anna y Marco y los problemas que encuentran a una **especificación inicial de requisitos verificables y trazables**. Se utilizará cuando el docente indique la actividad correspondiente. La [plantilla de requisitos](../../proc/requirements/requisitos.template.md) es el lugar donde registraréis vuestra propuesta; la [rúbrica](../../proc/requirements/rubrica-requisitos.md) os ayudará a revisarla.

La guía contiene **un único ejemplo de una tarea**, no una especificación completa ni una solución que debáis copiar. Las decisiones y medidas del ejemplo se proponen para enseñar el método y no están aprobadas o validadas.

### Material de trabajo

1. Leed la [visión de Tasks2000](../vision/vision.md), especialmente los objetivos, la empatía y la persona Anna. Sus afirmaciones son **premisas facilitadas para el proyecto**, no entrevistas realizadas por vuestro equipo.
2. Revisad los [hallazgos y necesidades de Anna](../../proc/research/users/Anna/hallazgos.md), sus fichas `tarea-*.md` y la [definición de sus problemas](../../proc/research/users/Anna/definicion-problema.md).
3. Revisad la [persona, necesidades, tareas y problemas de Marco](../../proc/research/users/Marco/README.md). Marco es un **perfil ficticio compuesto**, construido a partir de hallazgos; sus escenarios no son relatos de una única persona real.
4. Consultad la [comparativa de necesidades](../../proc/research/users/comparativa-Anna-Marco/comparativa-necesidades.md) y la [comparativa de tareas y problemas](../../proc/research/users/comparativa-Anna-Marco/comparativa-tareas-problemas.md). Si falta una fuente que Marco referencia fuera de `project/`, indicad que no habéis podido consultarla; no inventéis sus resultados.
5. Diferenciad **hechos o premisas de origen**, **interpretaciones**, **dudas**, **restricciones del proyecto** y **decisiones propuestas**. Los hallazgos de DCU-002 orientan la investigación, pero no prueban que una solución concreta funcione ni cambian por sí solos el alcance docente.

### Conceptos que no conviene mezclar

| Elemento | Pregunta que responde | Ejemplo breve |
|---|---|---|
| Necesidad | ¿Qué resultado necesita conseguir la persona? | Conservar un compromiso para recuperarlo después. |
| Tarea | ¿Qué hace o intenta hacer, en qué contexto? | Registrar un compromiso cuando aparece. |
| Problema | ¿Qué dificultad encuentra, en qué circunstancias y con qué consecuencia posible? | Registrar puede costar esfuerzo y lo no conservado puede ser difícil de recuperar. |
| Requisito funcional (**RF**) | ¿Qué comportamiento o capacidad debe proporcionar el sistema? | Permitir guardar una tarea con una descripción. |
| Requisito no funcional (**RNF**) | ¿Qué condición de calidad o restricción medible debe cumplir el sistema o un comportamiento? | Que el registro sea operable en un tamaño de pantalla acordado. |
| Criterio de aceptación (**AC**) | ¿Qué condición y resultado permitirán decidir si se cumple una parte del requisito? | Guardar una descripción válida y comprobar que se puede recuperar. |
| Diseño o implementación | ¿Cómo se materializará el requisito? | Elegir un componente de interfaz, framework o esquema de almacenamiento. |

Un criterio es una condición de aceptación; una **prueba** describe cómo comprobarla y su ejecución aporta un resultado y una evidencia. Escribir un AC no demuestra que se cumpla.

## 2. Método de trabajo

Trabajad por **bloques de tareas relacionadas**: permite mantener el contexto y evitar redactar un requisito por cada fila sin pensar en las relaciones. Anotad las dudas al encontrarlas; no bloqueéis toda la actividad por una decisión pendiente.

### Paso 1. Preparad las fuentes y el alcance

1. Revisad qué parte del proyecto ha indicado el docente que se debe abordar y qué premisas o restricciones proporciona la visión. No confundáis una propuesta de partida con una necesidad validada.
2. Listad las tareas y problemas disponibles de ambas personas y sus identificadores. Anotad cuáles pertenecen a Anna (`N-...`, `PROB-...`) y cuáles a Marco (`NM-...`, `PM-...`).
3. Identificad situaciones comunes y diferencias con ayuda de la comparativa. Una coincidencia temática **no demuestra que dos necesidades sean idénticas**; un dato ausente para una persona tampoco demuestra que no lo necesite.
4. Registrad información insuficiente o contradictoria como duda. No completéis con hechos inventados la biografía de Marco ni presentéis las premisas de Anna como una observación nueva.

**Resultado:** lista de fuentes consultadas, límites de alcance y dudas iniciales.

### Paso 2. Enumerad candidatos a partir de tareas y problemas

Para cada tarea o grupo de tareas:

1. Indicad **quién** actúa, **qué resultado** persigue, **cuándo o dónde**, qué información necesita y qué dificultad intenta superar.
2. Recorred la actividad desde el inicio al resultado: ¿qué debe poder hacer la persona?, ¿qué debe ocurrir con la información?, ¿qué sucede si falta un dato, cambia algo o se cancela?
3. Anotad candidatos en lenguaje sencillo, uno por comportamiento o condición relevante. Buscad también necesidades transversales —por ejemplo accesibilidad, privacidad, integridad o uso móvil— cuando tengan un origen identificable.
4. Comparad con candidatos ya escritos. **Fusionad** los que expresen la misma obligación bajo las mismas condiciones; **separadlos** si tienen resultados, actores o comprobaciones independientes. Una necesidad puede originar varios requisitos y un requisito puede responder a varias necesidades.
5. Contrastad los candidatos con ambas personas, incluidas las necesidades que solo aparecen en una. Un requisito puede tener una sola persona como origen; no añadáis relaciones para aparentar cobertura.

**Resultado:** inventario provisional de candidatos, sus fuentes y dudas. No seleccionéis todavía tecnologías ni pantallas.

### Paso 3. Clasificad cada candidato

- **RF:** describe una capacidad o respuesta observable del sistema: registrar, consultar, modificar, calcular o comunicar un resultado. Una regla de negocio concreta puede acompañar al comportamiento al que afecta.
- **RNF:** concreta una cualidad o restricción sobre uno o varios comportamientos: condiciones de uso, accesibilidad, seguridad, compatibilidad o rendimiento. Indicad **qué se mide, en qué condiciones y con qué umbral o resultado**.
- **Restricción o premisa:** puede venir del cliente, la asignatura o el entorno. Registrad su origen y no la presentéis como preferencia observada de ambas personas. Si no encaja en la tabla actual, anotadla como restricción o duda y consultad al docente.
- **Decisión de diseño:** elegir una librería, arquitectura, color o disposición de controles no es normalmente una necesidad. Reservadla para diseño, salvo que exista una restricción explícita que la justifique.

**Comprobación:** un RNF no es solo una etiqueta como «usable», «rápido» o «seguro». Un mecanismo como «usar cifrado» describe una posible medida; primero aclarad el riesgo, el objetivo y la condición comprobable, salvo que el mecanismo sea una restricción explícita.

### Paso 4. Redactad los requisitos

1. Usad frases completas con **«El sistema debe…»**, una obligación principal, el objeto afectado y las condiciones necesarias. Por ejemplo: «El sistema debe permitir a la persona registrar una tarea con una descripción».
2. Evitad términos sin medida —«fácilmente», «adecuado», «rápido»— y alternativas ambiguas como «podrá hacer X y/o Y». Dividid obligaciones independientes si no se pueden aceptar o rechazar por separado.
3. Describid **qué resultado** debe existir, no una secuencia de botones ni una implementación no acordada. Definid términos que puedan interpretarse de varias formas, como *tarea*, *cita*, *plazo* o *completada*.
4. Para cada candidato, citad sus necesidades y problemas concretos. Si su origen es una premisa, decisión o restricción del docente, indicadlo expresamente. Si no encontráis origen suficiente, no lo atribuyáis a una persona: dejadlo pendiente.
5. Asignad un ID estable y único en la especificación: `RF-001`, `RF-002`, `RNF-001`… Los IDs descartados **no se reutilizan**. Conservad `N-...`, `NM-...`, `PROB-...` y `PM-...` de sus fuentes: no renumeréis necesidades ajenas para que parezcan de la misma persona.
6. Indicad prioridad inicial y motivo —alta, media o baja— teniendo en cuenta el problema, su impacto, las restricciones y las dudas. Una prioridad **no equivale** a seleccionar el MVP ni a una aprobación. Registrad el estado `Borrador`.

### Paso 5. Elegid criterios de aceptación

Para **cada requisito**, preguntad qué tendría que observar una persona evaluadora para decidir si se cumple. Seleccionad un conjunto pequeño que cubra lo esencial:

1. **Caso normal:** entrada o situación válida y resultado esperado.
2. **Alternativas relevantes:** ausencia de información opcional, ausencia de resultados o una condición distinta que cambie el comportamiento.
3. **Límites y errores relevantes:** dato obligatorio ausente, formato inválido, falta de permiso, fallo o cancelación, cuando correspondan. No inventéis reglas: proponedlas y señalad que necesitan aprobación.
4. **RNF:** fijad ámbito, entorno, medida y umbral; para seguridad o privacidad, indicad también el actor y el recurso protegidos. Una sola prueba concreta no demuestra por sí sola seguridad o accesibilidad completas.
5. Dad a cada criterio un ID `AC-...` único y vinculadlo al requisito que verifica. Una forma útil es **«Dado… cuando… entonces…»**, pero también sirven condiciones medibles redactadas en una frase clara.

Los criterios deben comprobar el requisito completo sin añadir obligaciones ocultas. Si al escribirlos descubrís que el requisito era ambiguo o mezclaba conductas, volved al paso 4. Una regla o un umbral que no están en las fuentes son **propuestas pendientes**, no una validación.

### Paso 6. Completad la trazabilidad

Usad las columnas de origen y de criterios de la [plantilla](../../proc/requirements/requisitos.template.md) como punto de partida. Para cada requisito dejad un camino consultable:

`fuente o premisa → necesidad → tarea y problema → requisito → criterio de aceptación`

1. Citad los ID y enlazad los archivos de origen con rutas relativas. Indicad tanto el origen de Anna como el de Marco **solo si ambos justifican realmente el requisito**.
2. Revisad en sentido inverso: de cada `RF` o `RNF`, ¿puedo llegar a un origen y explicar por qué existe? ¿Cada requisito tiene al menos un `AC`?
3. Revisad en sentido directo: ¿hay alguna necesidad o problema importante sin candidato? Puede quedar **sin cubrir** por alcance, falta de evidencia o decisión pendiente; registrad el motivo. No es obligatorio inventar un requisito para cerrar una casilla.
4. Más adelante se enlazarán diseño, implementación, pruebas y resultados cuando existan. **No marquéis como verificado** lo que aún no tiene implementación y evidencia de prueba.
5. Mantened visibles los enlaces pendientes, descartes y sustituciones. Si cambia una necesidad, revisad sus problemas, requisitos, criterios y pruebas relacionadas; conservad los identificadores originales.

Para esta actividad bastan las relaciones de la plantilla y enlaces a las fuentes. Cuando el proyecto avance, la matriz de trazabilidad podrá reunir las relaciones hasta diseño, implementación y prueba; no dupliquéis información solo para llenar tablas.

### Paso 7. Revisad la especificación en conjunto

Usad la [rúbrica](../../proc/requirements/rubrica-requisitos.md) y comprobad:

- **Cobertura:** ¿se han considerado ambas personas, diferencias y necesidades sin correspondencia? ¿Hay requisitos sin origen o necesidades importantes sin tratar ni justificar?
- **Calidad:** ¿cada requisito es claro, necesario, factible dentro del alcance y comprobable? ¿Se han evitado duplicados, contradicciones y decisiones técnicas prematuras?
- **Criterios:** ¿cubren caso normal y alternativas relevantes? ¿Tienen condiciones y resultados claros? ¿Un RNF define su ámbito y una comprobación?
- **Trazabilidad:** ¿los ID son únicos, estables y enlazan a fuentes y criterios? ¿Se distingue lo pendiente de lo ya aprobado?
- **Priorización y estado:** ¿cada prioridad tiene motivo y los requisitos figuran como borrador hasta que se decida otra cosa?
- **Riesgos:** ¿habéis revisado privacidad, seguridad, accesibilidad y uso móvil sin prometer coberturas que no se han comprobado?

## 3. Ejemplo completo: registrar un compromiso

El ejemplo se limita a la tarea de registro, no resuelve toda la actividad. Sus IDs con prefijo `EJ-` son **solo referencias de esta guía**, no IDs reservados ni requisitos ya incorporados a la plantilla.

### 3.1. Partir de necesidades, tareas y problemas

| Fuente | Dato o inferencia que interesa |
|---|---|
| Anna: [N-002 y N-010](../../proc/research/users/Anna/hallazgos.md), [tarea 02](../../proc/research/users/Anna/tarea-02.md) y [PROB-002](../../proc/research/users/Anna/definicion-problema.md) | Quiere conservar compromisos; usa notas y calendario. Se infiere que el esfuerzo de organizarlos debe ser proporcionado. No se conocen los datos mínimos que exige cada registro. |
| Marco: [NM-01 y NM-06](../../proc/research/users/Marco/hallazgos.md), [TM-01](../../proc/research/users/Marco/tarea-01.md) y [PM-01](../../proc/research/users/Marco/definicion-problema.md) | El perfil construido necesita conservar información recuperable y que organizarse le compense. No sabemos qué anotaría siempre ni dónde. |
| [Comparativa: registrar y recuperar](../../proc/research/users/comparativa-Anna-Marco/comparativa-necesidades.md) | Hay un ámbito relacionado en ambas personas, sin prueba de que registren los mismos datos o usen los mismos soportes. |

**Resultado buscado:** que la persona pueda conservar un compromiso identificable para consultarlo después. **Problema:** necesita hacerlo sin un esfuerzo desproporcionado; guardar no garantiza consultar ni recordar más adelante.

**Dudas:** ¿basta una descripción?, ¿qué longitud admite?, ¿qué datos temporales son opcionales?, ¿qué ocurre al cancelar?, ¿qué dispositivos se incluirán? Las fuentes no resuelven estas cuestiones.

### 3.2. Enumerar, clasificar y decidir

| Candidato | Clasificación y decisión |
|---|---|
| Registrar una tarea y conservar una descripción para identificarla. | **RF propuesto:** responde al resultado de ambas tareas. |
| Impedir guardar una descripción vacía y explicar el problema. | Regla y alternativa de aceptación del RF; se propone como decisión, pues la fuente no fija campos obligatorios. |
| Poder realizar el registro en una pantalla móvil de referencia. | **RNF propuesto:** concreta una condición de uso móvil; el tamaño de prueba es una decisión didáctica. |
| Recordar automáticamente todas las tareas. | **No se deriva de esta tarea por sí sola:** registrar y recordar son problemas distintos. Estudiad las fuentes de consulta y plazos por separado. |
| Usar un botón concreto o una base de datos concreta. | **Diseño/implementación:** no se deduce de las necesidades del ejemplo. |

### 3.3. Redactar los requisitos propuestos

| ID de ejemplo | Tipo y redacción | Origen | Prioridad y estado de ejemplo |
|---|---|---|---|
| EJ-RF-01 | **El sistema debe permitir registrar una tarea con una descripción no vacía y conservarla para su consulta posterior.** | N-002 y PROB-002; NM-01 y PM-01. La descripción obligatoria es una **regla propuesta**, no un dato probado. | Alta como propuesta: permite conservar lo que ambas personas necesitan recuperar. **Borrador.** |
| EJ-RNF-01 | **El registro de EJ-RF-01 debe poder completarse en una ventana de 360 × 800 píxeles sin desplazamiento horizontal de la página ni pérdida de acceso a sus controles.** | N-002 y PROB-002; NM-01 y PM-01; orientación mobile-first de la visión. El tamaño y el umbral son **propuestas de ejemplo**, pendientes de aprobación. | Media como propuesta: comprueba un contexto móvil, pero no representa todos los dispositivos. **Borrador.** |

La referencia a N-010 y NM-06 ayuda a **entender la tensión de esfuerzo**, pero ni el RF ni el tamaño de pantalla demuestran por sí solos que registrar sea suficientemente sencillo. Para evaluar esa necesidad haría falta definir una medida y un procedimiento pertinentes, con el grupo y el docente; no inventéis un tiempo o número de pasos como si proviniera de la investigación.

### 3.4. Seleccionar criterios y verificar la cobertura

| ID de ejemplo | Requisito | Criterio de aceptación propuesto | Qué cubre |
|---|---|---|---|
| EJ-AC-01 | EJ-RF-01 | **Dado** que la persona introduce una descripción no vacía, **cuando** confirma el registro, **entonces** la tarea queda guardada y puede recuperarse después con la misma descripción. | Caso válido y resultado observable. |
| EJ-AC-02 | EJ-RF-01 | **Dado** que la descripción está vacía, **cuando** intenta confirmar, **entonces** no se crea la tarea y se informa de que falta la descripción. | Alternativa para la regla propuesta. |
| EJ-AC-03 | EJ-RF-01 | **Dado** que está introduciendo una tarea, **cuando** cancela antes de confirmar, **entonces** no se crea una tarea nueva. | Cancelación; política propuesta pendiente de acuerdo. |
| EJ-AC-04 | EJ-RNF-01 | **Dada** una ventana de 360 × 800 píxeles, **cuando** se recorre y completa el registro de EJ-RF-01, **entonces** no se necesita desplazamiento horizontal de página y todos los controles necesarios son alcanzables. | Condición, entorno y resultado verificable del RNF. |

**Comprobación de coherencia:** EJ-AC-03 concreta una cancelación que el RF todavía no menciona expresamente. Antes de aceptar el conjunto, acordad esa conducta y ampliad EJ-RF-01 o registradla como requisito separado si el equipo necesita gestionarla independientemente. Una decisión desconocida no debe colarse como obligación silenciosa.

EJ-AC-04 comprueba solo ese tamaño y ese flujo: **no certifica accesibilidad, facilidad de uso ni compatibilidad universal**. Para la conservación de EJ-AC-01 habría que acordar cuánto tiempo y bajo qué condiciones se comprobará la recuperación; si no se ha decidido, anotadlo como pendiente y concretadlo antes de aprobar el requisito.

### 3.5. Registrar trazabilidad y pendientes

| Origen y tarea | Problema | Requisito de ejemplo | Criterios | Pendiente |
|---|---|---|---|---|
| N-002 → tarea 02; NM-01 → TM-01 | PROB-002; PM-01 | EJ-RF-01 | EJ-AC-01, EJ-AC-02; EJ-AC-03 condicionado a acordar cancelación | Campos mínimos, conservación y cancelación. |
| N-002 → tarea 02; NM-01 → TM-01; premisa mobile-first | PROB-002; PM-01 | EJ-RNF-01 | EJ-AC-04 | Tamaños y navegadores representativos. |
| N-010; NM-06 | PROB-002; PM-01 | **Sin requisito de esfuerzo definido en este ejemplo** | Pendiente | Acordar cómo evaluar esfuerzo sin inventar un umbral. |

Si el equipo decide trasladar estas ideas a su especificación, deberá **revisarlas**, asignar sus propios `RF-...`, `RNF-...` y `AC-...`, completar las columnas de la plantilla y registrar las decisiones pendientes. No copie los IDs `EJ-...` como si fueran requisitos aprobados.

## 4. Errores frecuentes

| Error | Por qué dificulta el trabajo | Alternativa |
|---|---|---|
| «La aplicación será fácil y rápida». | No precisa tarea, condiciones ni medida. | Delimitad el flujo y acordad una forma de comprobar cada cualidad. |
| «La persona necesita un botón verde». | Confunde necesidad con diseño. | Expresad primero el resultado que necesita conseguir. |
| «Como Marco usa varias herramientas, necesita una app compartida». | La conclusión no se desprende necesariamente del patrón. | Formulad la necesidad y registrad la colaboración como hipótesis, si procede. |
| «Guardar una tarea garantiza que no se olvide». | Mezcla registro, consulta y recuerdo. | Analizad las tareas por separado y justificad cada comportamiento. |
| «Dado que funciona, se acepta». | No define entrada ni resultado verificable. | Precisad precondiciones, acción y resultado observable. |
| Usar una cifra inventada como si estuviera en la investigación. | Da una falsa apariencia de evidencia. | Marcadla como propuesta, justificadla y pedid decisión antes de aprobar. |
| Añadir una función porque aparece en la visión sin distinguir su estado. | Confunde premisa o idea de solución con necesidad validada. | Indicad el origen y su condición de premisa, restricción o propuesta. |

**Al terminar:** la especificación debe explicar por qué existe cada requisito, qué resultado se espera y cómo se comprobará, sin afirmar que el producto ya ha sido construido o validado.
