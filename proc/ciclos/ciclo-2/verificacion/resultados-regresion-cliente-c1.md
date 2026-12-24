# Regresión del cliente del ciclo 1 frente a la API ampliada

| Campo | Resultado |
|---|---|
| Caso | `P2-04` del [plan de pruebas](plan-pruebas.md) |
| Fecha | 2026-12-24 |
| Resultado global | **Parcial**: recorridos principales ejecutados; faltan las variantes indicadas abajo. |
| Cliente | Fuentes Flutter del ciclo 1 sin modificar durante la prueba; compilación web real, no `MockClient`. |
| Revisión | `HEAD` `00ffed6a4562089eab8d0abec520f411f2919879`, con cambios locales sin commit en la API y documentación. La ejecución no corresponde a un commit íntegro reproducible. |
| Entorno | Flutter 3.50.2, Dart 3.14.2, Chrome 144.0.7559.132 en modo *headless*, ChromeDriver 144.0.7559.133 y Selenium 4.20.0. |
| Servicio | FastAPI en proceso local con Python 3.11.5; MongoDB `mongo:8.0` en contenedor temporal exclusivo, con una base de prueba nueva. |

## Procedimiento realizado

Se compiló el cliente web existente con `flutter build web --no-pub`, apuntando
`API_BASE_URL` a una API temporal publicada en localhost. Se sirvió la
compilación desde una dirección local independiente, autorizada por CORS en la
API de prueba. Selenium interactuó con Chrome mediante la capa semántica de
Flutter; se consultó la API para contrastar estados y crear una cita.

La API y el servidor web se iniciaron como procesos temporales y se cerraron al
terminar. MongoDB utilizó el contenedor dedicado y una base cuyo nombre se generó
para la ejecución; el contenedor se detuvo y eliminó después. **No se usó ni
limpió la base de desarrollo.** Los datos de prueba de ese contenedor no se han
conservado. Se produjeron intentos previos de preparación en la misma instancia
aislada; la ejecución registrada usó una base nueva distinta.

## Resultados por comprobación

| Criterio | Resultado observado | Límite |
|---|---|---|
| `C1-AC-01` | Se creó una tarea sin descripción, pendiente y sin clasificar. Otra conservó su descripción al consultar la API y tras reabrir el cliente. | Se comprobó un ejemplo de cada variante; no todas las combinaciones posibles. |
| `C1-AC-02` | Se rechazaron el título vacío sin descripción y el título de espacios con descripción; la API no devolvió tareas creadas. | No se ejercitaron las otras dos combinaciones de título vacío/espacios con y sin descripción. |
| `C1-AC-03` | Una tarea se clasificó, cambió a la combinación opuesta y volvió a cambiar; se observaron las secciones correspondientes. | Prueba automatizada, no evaluación de uso. |
| `C1-AC-04` | Cuatro tareas aparecieron en las secciones correspondientes a las cuatro combinaciones; una tarea parcialmente clasificada apareció en «Sin clasificar». | No se comprobó expresamente la unicidad en todos los cuadrantes, el paso de esa tarea parcial a un cuadrante ni el estado vacío final tras completar todas. |
| `C1-AC-05` | La tarea parcialmente clasificada se observó en la sección identificada «Sin clasificar», separada de la matriz. | Se observó el recorrido con un ejemplo. |
| `C1-AC-06` | Una tarea clasificada y otra parcialmente clasificada dejaron de aparecer tras completarlas; la consulta individual a la API devolvió `completed`. | No se completó en este recorrido una tarea con ambos valores sin indicar. |
| `C1-AC-07` | Tras cerrar el navegador y abrir un cliente nuevo se recuperaron una tarea clasificada y otra parcialmente clasificada; la API conservaba la descripción de esta última. | No se reabrió de nuevo el cliente después de completar las tareas para comprobar el estado completado. |
| `C1-AC-08` | Con emulación de ventana de **360 × 800**, se creó, clasificó y completó una tarea. El ancho del documento observado fue 360 píxeles. | Esta muestra y la captura no demuestran por sí solas que todos los controles de todos los recorridos sean accesibles ni que no exista desbordamiento interno en cualquier estado. |

Además, se creó una cita mediante la API y no apareció en el árbol semántico
del cliente C1 al reabrirlo. Esto es una comprobación puntual de aislamiento,
no una prueba de interfaz de citas de ciclo 2.

![Cliente a 360 × 800 tras clasificar la tarea de prueba](evidencias/p204-movil-360x800.png)

La captura corresponde al estado móvil tras clasificar y antes de completar
`P204-movil`. La automatización también comprobó su finalización. No constituye
una evaluación con personas usuarias.

## Identificación de las fuentes observadas

Huella SHA-256 de los archivos Dart de `lib/` usados en la compilación:

```text
503e34a3d2b712aa7568f643cd2b42003531d3f139e0df490d91c4d586a4a8f5  lib/main.dart
fd12f22e35149732f464b8011ea5ad2d64e4d25be8f70f5c0297cc6c70302fba  lib/app.dart
7ca23a9cd87b805801d34663e35377f8d8e27ff2047e24d9a340e5aadc239eeb  lib/config/app_config.dart
6b3afcd5aaea1c565dc616f109ffc41e702b235acf58f6a9b99a08d512643ea4  lib/features/tasks/classification_dialog.dart
5d8b08c6b53c320271dc80d65065d733ea5065a3b1ef916832306c78b05a7309  lib/models/task.dart
8a66dc6b6ea4b4e6970f6ebbc2c4243a1d642a890995fe790a917a28e85ea5a2  lib/services/task_api.dart
```

La huella agregada SHA-256 del listado ordenado de huellas de los archivos
`app/**/*.py` de la API fue
`57318d5fbdaad2bc20bbac679dd82d938c23340fa749dbc2fb4957129d882781`.
La automatización se preparó en un archivo temporal y no se conserva como
prueba reproducible en el repositorio. Estos identificadores ayudan a reconocer
las fuentes, pero **no sustituyen un commit ni un registro ejecutable**.

## Pendiente

Completar las variantes indicadas y registrar una ejecución reproducible antes
de considerar `P2-04` cubierto por completo. La prueba web no acredita Android,
la evaluación de uso ni los recorridos de un cliente del ciclo 2.

**Actualización posterior:** las variantes se ejecutaron con un guion
conservado; véase [regresión web reproducible](resultados-regresion-cliente-c1-reproducible.md).
Este documento conserva los resultados y límites de la primera ejecución.
