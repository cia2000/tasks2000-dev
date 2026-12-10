# vision.md

Este documento incluye una descripción inicial de una herramienta de productividad para la gestión del tiempo y la priorización de tareas en base a objetivos, coste de realización y otros parámetros. El nombre clave de la herramienta es `Tasks2000`

Inicialmente se ha elegido la matriz de Eisenhower como sistema primario para la priorización de tareas. A esta matríz se le une una lista en la que se anotan las tareas que tienen una fecha y hora fija para ser completadas, por ejemplo una cita en la peluquería o una reunión de trabajo. 

Este método ha demostrado su eficacia cuando se ha implementado en otras herramientas similares. Es simple y permite crear un modelo de entidades inicial sobre el que trabajar en la fase de análisis.

El modelo de proceso de desarrollo elegido es iterativo e incremental, centrado en el usuadio (DCU), con un enfoque mobile-first tal y como se describe en el material de la asignatura.

Se pretende integrar soluciones basadas en IA en diversas operativas que ayuden al usuario a completarlas de forma activa, así como explorar soluciones innovadoras en usabilidad y experiencia de usuario.

La premisa es la simpleza y la elegancia de la solución. El diseño ha de centrarse en el usuario, en el contexto de uso, en las características de los dispositivos, etc.

## Alcance del proyecto `Tasks2000`

El proyecto `Tasks2000` se enmarca en el contenido de la asignatura y la dedicación en horas de trabajo es limitada.

Es imprescindible entregar el **prototipo funcional del ciclo 1**, que incluye clasificación manual y matriz de Eisenhower. Este incremento no tiene por qué ser el MVP. Su alcance y condiciones de comprobación se recogen en el [plan de ciclos](../../proc/requirements/plan-ciclos.md).

El MVP incorpora matriz, lista de citas, relación con objetivos y asignación automática de importancia y urgencia. Su automatización puede basarse en un algoritmo o IA; los datos de entrada y el mecanismo están pendientes de definición. No se exige para la entrega obligatoria.

Los ciclos posteriores son voluntarios y podrán mejorar la calificación si aportan incrementos completos y comprobados. La ponderación y la rúbrica concretas están pendientes de aprobación.



## Conclusiones de la fase previa de investigación con usuarios

Debido al alcance del proyecto, acortaremos esta fase previa de investigación y posteriores interacciones con los usuarios, intentando en lo posible probar la herramienta con la audiencia más heterogenea posible, dando por validadas las siguientes hipótesis:

- Los usuarios necesitan una herramienta eficaz para anotar y priorizar sus tareas en base a unos objetivos
- La matriz de Eisehower combinada con una lista de tareas con fecha y hora fijas (citas) es un método eficaz y efectivo para priorizar tareas

Tambien se da por validado un único arquetipo de usuario representado por la Persona "Anna", que se descibrirá mas adelante.

### Objetivos de usuario (Anna)

Se da por validada la siguiente lista inicial de objetivos de "Anna", sin que esto signifique que es la lista definitiva:
- Recordar y planificar nuevas tareas pendientes,anotandolas y asociandolas a unos objetivos que previamente ha definido
- Decidir en que orden ejecutar las tareas pendientes, ordenandolas previamente según el plazo para completar la tarea y la prioridad del objetivo al que está asociada
- Consultar las tareas pendientes y las tareas completadas en cualquier momento
- Gestionar la lista de tareas pendientes y objetivos, modificando o eliminando aquello que sea necesario


### Empatía (Anna)

- Anna utiliza LLMs como ChatGPT en su trabajo y en su vida privada y sabe que puede planificar su agenda con ellas pero le resulta complicado expresarle a la IA sus instrucciones y nunca obtiene los resultados deseados
- Anna siempre esta liada y teme olvidar asuntos importantes. Utiliza a menudo una aplicación de notas en su smartphone para anotar tareas, pero rara vez se acuerda de consultar esas notas y deja pasar cosas que importan
- Anna utiliza una aplicación de calendario para anotar y consultar sus tareas. Anota la tarea en la posición correspondiente al día y la hora en que tiene que estar realizada la tarea en el calendario. Le resulta dificil planificar las tareas en base a este único dato temporal, especialmente cuando surgen nuevas tareas que se solapan con las ya anotadas en el calendario
- Anna ha intentado varios métodos para organizar sus tareas combinando listas, calendarios y horarios. El uso de horarios le permitio organizar mejor sus tareas y repartirlas según su horario de trabajo, su tiempo libre e incluso sus trayectos entre su casa y su lugar de trabajo. Lamentablemente organizar y mantener actualizados esos horarios resulta una tarea tediosa y dificil, especialmente cuando surgen tareas nuevas y es necesario reorganizar la distribución del conjunto de tareas pendientes en el horario   
- En cuanto al calendario, Anna se olvida algunas veces de consultarlo durante días y esto le ocasiona problemas y estrés cuando descubre que no tiene tiempo para completar las tareas pendientes
- Anna escucha y lee a menudo casos de personas que son estafadas a través de internet. Además le preocupa un poco que personas ajenas conozcan información privada sobre ella, como el contenido de sus comunicaciones, información bancaria, su agenda, etc.
- Anna quiere aprovechar mejor su tiempo para vivir más tranquila y reducir su nivel de estrés y ansiedad. Sabe que planificar correctamente las tareas pendientes le procurará un ahorro de tiempo y una mejor gestión de su energía


### Persona (Anna)

**Edad:** 40 años
**Profesión:** Administrativa
**Estado:** Separada, madre de un niño de 7 años y una niña de 10 
**Modo de vida:** De lunes a viernes trabaja de 9 a 18 en el departamento financiero de una empresa. Deja a sus hijos en el colegio a las 8 y se traslada en metro a la oficina en un trayecto que dura media hora. Anna utiliza un ordenador portatil en la oficina que habitualmente esta en su escritorio, excepto cuando lo lleva a una reunión. A media mañana desayuna en la cafetería de la empresa y come un par de horas mas tarde. A menudo come y desayuna acompañada. Cuando lo hace sola, suele consultar su smartphone para distraerse o ponerse al día. A las 16 horas la madre de Anna recoge a los niños en el colegio y los lleva a casa. Anna vuelve a casa realizando el trayecto de metro en sentido contrario al de la mañana. Una vez en casa atiende a los niños hasta que se van a la cama, a eso de las 10 de la noche. A esa hora, algunos dias Anna se sienta delante de su ordenador para organizar o avanzar con su trabajo, otros se acurruca en el sofa y ve una serie mientras consulta en su tablet su correo electrónico, el calendario o sus redes sociales. El tiempo libre y los fines de semana los dedica alternamente a sus hijos, al ocio o a trabajar en sus cosas cuando está sola. A veces pasa largas horas organizando facturas, presupuestos, su agenda durante su tiempo libre.

**Acceso a dispositivos**
Anna posee los siguientes dispositivos:
- Un smartphone de gama media
- Una tablet de gama media
- Un PC de sobremesa bastante apañado
- Un ordenador portatil de su empresa

Anna utiliza con frecuencia herramientas informáticas en el trabajo y está acostumbrada a utilizar aplicaciones en su smartphone y su tablet. 

Utiliza algunas veces herramientas con IA para tareas de su trabajo o de su vida privada. Ha probado cosas como generar imágenes o video por curiosidad o entretenimiento.


## Matriz de Eisenhower + Lista de citas + otros componentes

Como ya se ha contado, el método de la matriz de Eisehower combinado con una lista de citas ha demostrado ser relativamente eficaz para la priorización de tareas.

En la matriz de Eisehower las tareas se agrupan en cuatro cuadrantes:
- Importante y urgente
  - tareas que han de realizarse lo antes posible
  - incremento del estrés y la ansiedad cuando se acumulan tareas en este cuadrante
- Importante y no urgente
  - tareas cuya resolución puede planificarse
- No importante y urgente
  - tareas que han de realizarse lo antes posible pero pueden delegarse
- No importante y no urgente
  - tareas que pueden posponerse o desecharse si se acumulan tareas en los otros cuadrantes

La **lista de citas** permite ubicar tareas como citas y reuniones que se celebran (si ó si) en una fecha y hora concreta. Estas tareas conservan su caracter de importancia y deja de tener sentido para ellas su caracter de .

Se añade el concepto de **objetivo como parte del plan de vida usuario**, refiriendose a objetivos vitales como completar unos estudios, progresar a nivel laboral, educar a sus criaturas, etc. Cada objetivo tiene su importancia o prioridad e implica el realizar varias tareas para alcanzarlo. La prioridad del objetivo afecta al orden en el que se ejecutan las tareas.

También se deja abierta la posibilida de explorar la integración de los horarios del usuario (e incluso su localización prevista) para mejorar la priorización de tareas para optimizar el consumo de tiempo.


## Modelo de entidades conceptual de dominio de negocio de la herramienta

Dado que el alcance del proyecto está muy limitado por el tiempo, se parte de un modelo de entidades conceptual como base para el diseño del dominio de negocio de la aplicación y de las reglas de negocio de esta.

En un proceso normal este modelo se ha de inferir en la fase de investigación o puede venir impuesto por un esquema de datos existente (p.e. el esquema de base de datos que maneja una entidad bancaría que encarga una aplicación para sus clientes).

<figure>
  <img src="../assets/entidades-conceptual-001.jpg" alt="Entidades conceptual 1" style="width:100%">
  <figcaption>Fig.1 - Modelo de entidades conceptual (1).</figcaption>
</figure>

<figure>
  <img src="../assets/entidades-conceptual-002.jpg" alt="Entidades conceptual 2" style="width:100%">
  <figcaption>Fig.2 - Modelo de entidades conceptual (2).</figcaption>
</figure>


Las figuras 1 y 2 muestran el modelo de entidades conceptual del dominio de negocio de la herramienta `Tasks2000`. 

El modelo incluye abstracciones de las entidades que manejará esta herramienta, es decir aquellas entidades candidatas a ser persistidas en su capa de almacenamiento, que será probablemente un sistema de gestión de base de datos (SGBD).

El modelo de entidades aparece incompleto. Es posible que faltén o sobren algunas entidades y atributos, es por ello necesario revisar y completar este modelo a medida que se avance en las fases de investigación, definición y diseño de cada ciclo del proceso de desarrollo.

### Entidades y relaciones representadas en el modelo de entidades

Puede considerarse a `Task` como la entidad "central" del modelo. Esta entidad representa a tareas del usuario, pendientes de completar o completadas ya.


#### Plan de usuario (Plan -> PlanItem -> Task) 

La figura 1 muestra la relación de `Task` con la entidad `PlanItem`, entidad que a su vez se relaciona con `Plan`.

`Plan` representa el "plan del usuario", y esta compuesto de instancias (objetos) de la entidad `PlanItem` que se relacionan consigo mismo en una estructura jerarquica multinivel.


<figure>
  <img src="../assets/objetos-conceptual-001.jpg" alt="Objetos conceptual" style="width:100%">
  <figcaption>Fig.3 - Modelo de instancias para la anotación de tareas.</figcaption>
</figure>

Conceptualmente se puede asignar un rol a cada nivel de la jerarquía de instancias de tipo `PlanItem`. Así podemos definir que las instancias de primer nivel representan objetivos del usuario y las de segundo nivel actividades que ha de completar el usuario para alcanzar el objetivo.

El nivel más profundo de la jerarquía (nodos hoja) se asocia a instancias de tipo `Task`, que representan las tareas que el usuario ha de completar para completar una actividad (en jerarquias de `PlanItem` de dos niveles) o un objetivo (en jerarquias de `PlanItem` de un solo nivel).

La figura 3 ilustra lo anterior. La instancia de tipo `Plan` esta asociada a dos instancias de tipo `PlanItem` que representan los objetivos del usuario.

La primera instancia de `PlanItem` (primer objetivo) se asocia a dos instancias de esta misma clase, que representan las actividades que el usuario ha de completar para alcanzar el objetivo.

La segunda instancia de `PlanItem` (segundo objetivo) se asocia directamente a instancias de tipo `Task` que representan las tareas que el usuario ha de completar para alcanzar el objetivo.

El modelo de objetos muestra la versatilidad del modelo de entidades, que permite crear jerarquias de distintos niveles para organizar las tareas:

Estructura de 1 nivel:
```text
Objetivo N
  |_ Tarea 1
  |_ Tarea 2
  |_ ...
  |_ Tarea N
```
Estructura de 2 niveles:
```text
Objetivo N
  |_ Actividad 1
  |    |_ Tarea 1
  |    |_ Tarea 2
  |    |_ ...
  |    |_ Tarea N
  |_ Actividad 2
  |_ ...
  |_ Actividad N
```

### Priorización de tareas

La figura 2 muestra la relación de la entidad `Matrix`, que representa la matriz de Eisenhower, con la entidad `MatrixTask`, que representa a una entrada en la matriz de Eisenhower asociada a una instancia de la entidad `Task`.

Esta es la parte del modelo de entidades de dominio de negocio que representa la priorización de las tareas mediante la matriz de Eisenhower. 

Es necesario observar que en esta parte del modelo de entidades no se incluye ninguna entidad que represente la lista de tareas con fecha y hora fijas (citas) ya que esa información está contenida en el atributo `dateType` de la entidad `Task`.

<figure>
  <img src="../assets/objetos-conceptual-002.jpg" alt="Objetos conceptual" style="width:100%">
  <figcaption>Fig.4 - Modelo de instancias para priorización de tareas.</figcaption>
</figure>

La figura 4 muestra un modelo de instancias derivado del modelo de entidades de dominio de negocio correspondiente a la priorización de tareas.

El estado representado incluye una instancia de la entidad `Matrix` que esta compuesta de dos instancias de la entidad `MatrixTask`, representando cada una de ellas una entrada en la matriz de Eisenhower asociadas a tareas concretas.

La primera entrada esta márcada como $importante$ y $no \, urgente$, la segunda como $importante$ y $urgente$. Estos estados definen la ubicación de cada tarea en un cuadrante determinado de la matriz de Eisehower.


## Estado actual del proceso de desarrollo del proyecto `Tasks2000`

El modelo de proceso de desarrollo elegido es:
- Iterativo
- Incremental
- Basado en el usuario (DCU)
- Sigue un enfoque mobile-first


<figure>
  <img src="../assets/ciclo-iterativo-dcu.svg" alt="Objetos conceptual" style="width:100%">
  <figcaption>Fig.5 - Proceso iterativo DCU.</figcaption>
</figure>

Nos situamos en el **ciclo inicial del proceso DCU** en el que, por el momento, nos hemos centrado en la investigación con usuarios y hemos avanzado en algunos aspectos relacionados con el diseño de la solución.

Es importante recordar que el proceso iterativo ha de ser flexible y versatil. Esta permitido y es recomendable saltar entre fases cuando se obtienen nuevos hallazgos, se descubrén nuevas o mejores soluciones al problema planteado o cuando se considere necesario.

### Ciclo inicial: Fase de Investigación y avances en la fase de definición del problema

Durante la **fase de investigación** se han realizado entrevistas a distintos usuarios y se ha definido un único arquetipo en la Persona Anna.

Debido al limitado alcance del proyecto, **esta fase de investigación ha sido informal y se ha basado en gran parte en experiencias con aplicaciones de gestión de tareas ya implementadas**, basadas en la Matriz de Eisenhower, que han demostrado una relativa efectividad.

La experiencia en el uso de estas herramientas ha permitido avanzar en la **definición del problema mediante un modelo de entidades conceptual que representa el dominio del negocio**. Este modelo aún tiene el **caracter de borrador** y está pendiente de validación, pero ya se considerá una base para comenzar las fases de definición y diseño del ciclo actual.

**En un proceso real, con mayor alcance, la investigación debe ser**:
- Rigurosa
- Trazable
- Ha de tener como objetivo contrastar las hipotesis formuladas a partir de la observación de los usuarios y su contexto o de los hallazgos y de lo aprendido durante el proceso de desarrollo. 


### Ciclo inicial -> Objetivos y entregables del ciclo

Antes de continuar es necesario fijar unos objetivos iniciales para el ciclo actual para conseguir el enfoque correcto para planificar los siguientes pasos.

Los entregables esperados al final del ciclo inicial y habitualmente al final de cada ciclo son:
- Una nueva versión de la **especificación de requisitos**
- El **backlog de requisitos** actualizado al final del ciclo
- Un **prototipo funcional** que cumpla los criterios de aceptación para los requisitos incluidos en el  y **todo el conjuntos de artefactos de análisis, diseño, implementación y pruebas** generados durante su desarrollo
- Una nueva versión de la **matriz de trazabilidad** que permita relaciónar requisitos con diferentes elementos y artefactos del proyecto

### Especificación de requisitos

Es el artefacto central del proceso de desarrollo. Recoge los requisitos funcionales y no funcionales que ha de cumplir la solución al problema planteado.

Cada requisito se acompaña de criterios de aceptación que permiten validar, mediante pruebas, que la solución cubra ese requisito.

Todos los demás elementos contenidos en diferentes artefactos del proyecto se relacionan con los requisitos a través de la matríz de trazabilidad.

El backlog de requisitos permite organizar el proceso de desarrollo del proyecto en ciclos en los que se construyen prototipos que cubrén un numero incremental de requisitos.

*El artefacto [requirements.spec.md](../assets/requirements.spec.md) es un ejemplo de backlog del proceso de desarrollo de una aplicación.*

### Backlog de requisitos

El backlog es una herramienta fundamental para planificar, priorizar, gestionar y controlar la evolución del producto hasta alcanzar el MVP (Producto Mínimo Viable).

Sus funciones principales son:
- Centralizar los requisitos: recoge los requisitos, su tipo, su prioridad, su valor, los riesgos, las dependencias, el ciclo en el que se ha planificado su implementación o se han implementado y el estado relativo a los criterios de aceptación de cada requisito.
- Priorizar el desarrollo: permite ordenar los requisitos utilizando diversos criterios como el valor, el riesgo, las dependencias, la importancia para el negocio o el esfuerzo estimado
- Planificar los ciclos: facilita seleccionar, en cada iteración, un conjunto de elementos que el equipo pueda desarrollar y completar
- Definir el MVP en función de los requisitos que ha de cumplir para su verificación y validación

*El artefacto [requirements.backlog.md](../assets/requirements.backlog.md) es un ejemplo de backlog del proceso de desarrollo de una aplicación.*

### Matriz de trazabilidad

La matriz de trazabilidad relaciona cada requisito con elementos definidos en diferentes artefactos del proyecto como ciclo, funcionalidad, interfaz, entidad de dominio de negocio, sevicios, implementación, pruebas, evidencias y estado.

Esta matriz permite trazar cualquier elemento del proyecto y relacionarlo con elementos contenidos en diferentes modelos y capas del desarrollo, facilitando la comprensión y el mantenimiento del sistema.

Es importante mantener esta matriz siempre actualizada para que sea eficaz en su cometido y no provoque errores o malos enterndidos entre los miembros del equipo de desarrollo.

*El artefacto [traceability.matrix.md](../assets/traceability.matrix.md) es un ejemplo de matriz de trazabilidad para el proceso de desarrollo de una aplicación.*

### Prototipo funcional entregable (y otros prototipos)

A lo largo del proceso se desarrollará el prototipo funcional de forma iterativa e incremental. La entrega obligatoria se alcanza al cerrar el ciclo 1; los ciclos voluntarios pueden evolucionarlo hasta producir el MVP.

En cada ciclo se añadirán nuevas funcionalidades y caracteristicas al prototipo, las necesarias para cubrir los requisitos asignados al ciclo.

Es posible (y recomendable en muchos casos) diseñar e implementar otros prototipos funcionales y no funcionales durante el proceso de desarrollo. Estos prototipos pueden ayudar en pruebas de concepto, para validar decisiones de diseño, etc. 

Al final de cada ciclo, el prototipo funcional entregable se verificará y se validará que cumple con los criterios de aceptación asociados a los requisitos del ciclo: 
- Verificar que el prototipo funciona, no produce errores o efectos colaterales no deseados, etc.
- Validar que el prototipo cumple con los criterios de aceptación, normalmente pidiendo al usuario que ejecute operaciones de principio a fin para validar el proceso y los resultados

### Del requisito al diseño del prototipo funcional dentro del ciclo

**En cada ciclo se seleccionará el nuevo conjunto de requisitos** que debe cumplir el prototipo funcional entregable al final del ciclo.

Este conjunto de requisitos **componen el alcance del ciclo, determinando cual es el resultado esperado al final del mismo**.

El alcance del ciclo **se acompaña de un conjunto de criterios de aceptación** que permiten determinar si se puede considerar cerrado el ciclo.

*El artefacto [cycle.scope.md](../assets/cycle.01.scope.md) incluye el alcance del primer ciclo de desarrollo de una aplicación y define el criterio que sirve para determinar si se ha cerrado de forma válida el ciclo*

Una vez determinado el alcance del ciclo, **el siguiente paso es crear o actualizar el modelo funcional** añadiendo o modificando las funcionalidades necesarias para que el prototipo cumpla los requisitos.

```text
-------------------
| Alcance de ciclo |
--------------------
        ||
     requisito
        ||
        vv
--------------------
| Modelo funcional |
--------------------
        ||
    caso/s de uso
        ||
        VV 
====================
== FASE DE DISEÑO ==
====================
```


Para el diseño de sistemas poco complejos yo prefiero crear un **modelo funcional basado en casos de uso**, pero existen alternativas como el uso de historias de usuario que son, en mi opinión, perfectamente válidas y mas adecuadas para el diseño de sistemas más complejos.

*El artefacto [cycle.scope.md](../assets/cycle.01.scope.md) incluye el alcance del primer ciclo de desarrollo de una aplicación y define el criterio que sirve para determinar si se ha cerrado de forma válida el ciclo*

**A continuación se entrará en la fase de diseño** en la que procede a diseñar los componentes, servicios, la lógica y los conjuntos de pruebas que darán soporte a las funcionalidades definidas por los casos de uso. 

**Durante esta fase se generarán los modelos que servirán para implementar y verificar el funcionamiento del prototipo entregable** antes de su validación por parte del usuario.

## Siguientes pasos

Resumiendo el estado actual del proceso de desarrollo de `Tasks2000`, nos encontramos aún en la fase de análisis y hemos realizado algún avance en la fase de definición del problema.

**Tenemos**:
- Un borrador incompleto del modelo de entidades conceptual del dominio de negocio
- Un arquetipo único de usuario representado por la Persona `Anna`
- Información obtenida a partir de entrevistas con otros usuarios, volcada en el capítulo `Empatía (Anna)` de este documento.

**Necesitamos (de momento):**
- **un modelo de entidades de dominio** completo y coherente para el alcance del ciclo actual
- **una especificación de requisitos** construida en base a las evidencias obtenidas en la fase de incvestigación
- **Un backlog de requisitos** que defina el MVP y permita planificar su desarrollo en ciclos sucesivos, incluyendo el ciclo actual

**Para conseguirlo:**
Debemos avanzar en la fase de definición del problema, usando la información obtenida en la fase de investigación.

**Es recomendable:**
- Crear un artefacto Persona formal para Anna
- Ordenar la información sobre objetivos y necesidades en un mapa de empatía
- Definir tareas que permitan a Anna cubrir sus necesidades:
  - Estudiar como realiza ahora esas tareas (flujo de tarea) y en que escenario lo hace
  - Encontrar los puntos de dolor y los impedimentos que encuentra en el camino
  - Definir que considera Anna terminar con éxito la tarea y cual es el criterio de aceptación para esta

















