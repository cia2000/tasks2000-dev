# Borrador de diseño

Este documento contiene borradores de los modelos de interfaz de usuario y su lógica y de despliege del prototipo funcional, entregable del ciclo-1.

Se trata de borradores básicos de los modelos, que pueden servir como referencia para la transición del modelo funcional al modelo arquitectónico de la herramienta.

El borrador incluye una propuesta para una interfaz de usuario de una aplicación que permitirá al usuario realizar el flujo de interacción descrito en el documento [flujos de interacción](../../funcional/flujos-interaccion.md), que sirvio de base para el desarrollo de la versión 0.1 del [modelo funcional](../../../../../proc/funcional/modelo-funcional.md).

También incluye un modelo que describe la interfaz de usuario de la aplicación, a partir de los componentes mostrados al usuario, y el flujo de datos entre los componentes de la interfaz y la capa de datos de la aplicación.

Por último se incluye un diagrama que describe el modelo de despliegue de la aplicación y el backend que le da soporte.

## Interfaz de usuario

### Vista principal

<figure>
  <img src="./assets/main-view.png" alt="Main view" style="width:100%">
  <figcaption>Fig.1 - Vista principal de la aplicación</figcaption>
</figure>

A la izquierda de la vista principal se encuentra la matriz con sus cuatro cuadrantes. Dentro de cada cuadrante se muestran las tareas, contenidas en tarjetas (cards) que incluyen el título de la tarea, la fecha límite, si existe, y la duración estimada.

A la derecha la lista de citas y la lista de tareas completadas. En el caso de las tareas completadas, la fecha indica cuando se completó la tarea.

En la parte inferior derecha de la pantalla se muestra el botón `añadir tarea`. Al hacer clic en este botón se muestra el modal que permite crear y añadir una nueva tarea a la lista de tareas.

Al hacer clic en cualquier tarjeta de una tarea, se abre el modal que permite modificar o eliminar esa tarea.

### Modal nueva tarea

<figure>
  <img src="./assets/new-task-modal.png" alt="Main view" style="width:300px">
  <figcaption>Fig.2 - Modal nueva tarea</figcaption>
</figure>

El modal nueva tarea muestra un formulario que permite completar los datos requeridos y no requeridos para una nueva tarea. 

En la parte inferior se encuentran los botones `añadir` y `cancelar`. El primero permite crear una nueva tarea a partir de los datos incluidos en el formulario y persistirla, el segundo cierra el modal sin persistir ninguna tarea.


### Modal editar tarea

<figure>
  <img src="./assets/edit-task-modal.png" alt="Main view" style="width:300px">
  <figcaption>Fig.3 - Modal editar tarea</figcaption>
</figure>

*(Este formulario debería incluir un campo para indicar que la tarea está completada.)*

El modal nueva tarea muestra el formulario en el que se incluyen los datos de la tarea seleccionada. 

Este formulario permite al usuario modificar los datos de una tarea y persistir los cambios.

En la parte inferior se encuentran los botones `añadir` y `eliminar` y `cancelar`. El primero permite crear una nueva tarea a partir de los datos incluidos en el formulario y persistirla, el segundo eliminar la tarea y el tercero cierra el modal sin persistir ninguna tarea.


## Modelo de componentes de aplicación

### Componentes de interfaz de usuario

#### Vista principal (Main view)

<figure>
  <img src="./assets/ui-Component-Diagram.jpg" alt="Main view" style="width:100%">
  <figcaption>Fig.4 - Modelo de componentes de la vista principal (Main View)</figcaption>
</figure>

La figura 4 nuestra el modelo de componentes para la vista principal. Esta vista incluye la matriz, con cuatro contenedores de tarjetas (`task container`), uno para cada celda de la matriz.

La vista principal también incluye dos contendor de tarjetas para las citas y las tareas completadas.

Por último incluye el componente `actions` que, a su vez, incluye el botón `add task btn`. Al hacer clic en este botón se abre el modal `add task modal` que permite crear una nueva tarea.

#### ReactStore (estado de la aplicación)

<figure>
  <img src="./assets/ui-Component-Diagram 2.jpg" alt="Main view" style="width:100%">
  <figcaption>Fig.5 - Modelo de componentes que controlan el estado de la aplicación y de la interfaz de usuario</figcaption>
</figure>

El componente `ReactStore` controla el estado de la aplicación. Almacena la matriz de tareas, y las listas de citas y tareas completadas. Estos datos definen el estado de la aplicación.

Cuando el estado de la aplicación cambia, por ejemplo: cuando se inicia la aplicación y se carga la matriz y las listas de citas y tareas completadas, la interfaz de usuario se recrea reflejando el nuevo estado.

El componente `ReactStore` recibe llamadas de controles de la interfaz de usuario, en este caso los botones de los modales que permiten crear, editar y eliminar tareas. Al recibir esta llamadas utiliza los servicios de datos para realizar estas operaciones, que permiten leer o persistir las tareas.


#### Modelo de despliegue

<figure>
  <img src="./assets/microservices-Deployment-Diagram.jpg" alt="Main view" style="width:100%">
  <figcaption>Fig.6 - Modelo de despliegue</figcaption>
</figure>

La figura 6 muestra un modelo básico de despligue para la aplicación. A la izquierda se muestra la aplicación, que será una aplicación web, una aplicación móvil, etc. Esta aplicación incluye el servicio `data service` que es el encargado de conectar la aplicación con el backend que contiene la lógica y la capa de persistencia del sistema.

`Task2000 backend` representa la arquitectura de microservicios que da soporte a la aplicación. Esta arquitectura es accesible a través de un API Rest (`task2000 API`).

