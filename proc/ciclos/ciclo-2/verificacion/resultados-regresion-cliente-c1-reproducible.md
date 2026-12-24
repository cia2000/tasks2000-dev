# Regresión web reproducible del cliente del ciclo 1

| Campo | Resultado |
|---|---|
| Caso | `P2-04` del [plan de pruebas](plan-pruebas.md) |
| Fecha | 2026-12-24 |
| Resultado | Recorridos web y variantes previstas ejecutados satisfactoriamente con los datos de prueba indicados; límites al final de este documento. |
| Fuentes | `HEAD` `00ffed6a4562089eab8d0abec520f411f2919879`, con cambios locales sin commit en la API y documentación. Las huellas de los archivos Dart y Python están en el resultado JSON. |
| Entorno | Flutter 3.50.2, Dart 3.14.2, Chrome 144.0.7559.132 en modo *headless*, ChromeDriver 144.0.7559.133 y Selenium 4.20.0. |
| Servicio | Python 3.11.5, FastAPI 0.168.0, PyMongo 4.20.3; MongoDB `mongo:8.0` en contenedor temporal aislado. |
| Imagen MongoDB | `sha256:443e510c2df6c5867ab4af4d12bb38b22d1e31629547c0352dcc8e19c74921a5` en la ejecución registrada. |

El cliente Flutter de referencia se compiló y ejecutó **sin modificar sus
fuentes**, contra la API ampliada y una base MongoDB nueva y aislada. El
guion automatizó Chrome mediante el árbol semántico de Flutter y consultó la API
para contrastar la persistencia.

## Resultados

| Comprobación | Resultado observado |
|---|---|
| `C1-AC-01` | Se crearon tareas con y sin descripción, pendientes y recuperables; la descripción se observó tras reabrir el cliente. |
| `C1-AC-02` | Se rechazaron las cuatro combinaciones de título vacío o con espacios, con y sin descripción, sin crear tareas. |
| `C1-AC-03` | Se indicaron y cambiaron manualmente importancia y urgencia entre combinaciones opuestas. |
| `C1-AC-04` | Se comprobaron los cuatro cuadrantes, una aparición por tarea en su sección, el paso de una tarea parcialmente clasificada a su cuadrante y el estado vacío tras completar las tareas. |
| `C1-AC-05` | Una tarea parcialmente clasificada apareció en la sección separada «Sin clasificar». |
| `C1-AC-06` | Una tarea clasificada y otra con ambos valores sin indicar dejaron de aparecer en pendientes al completarlas; la API conservó el estado `completed`. |
| `C1-AC-07` | Tras cerrar el navegador y abrir otro cliente, se recuperaron descripción, clasificación y tarea sin clasificar; se comprobó también el estado completado mediante la API. |
| `C1-AC-08` | En Chrome con ventana emulada de 360 × 800 se creó, consultó, clasificó y completó una tarea. Se comprobó el ancho del documento y los límites horizontales de los controles semánticos presentes en seis estados de la interfaz. |

Además, se creó una cita mediante la API y no apareció en el árbol semántico
del cliente C1 reabierto. Esto no es una prueba de un cliente de ciclo 2.

Evidencias de la ejecución final:

- [Resultados, huellas y mediciones de controles](evidencias/p204-2026-12-24-04/resultados.json).
- Capturas móviles: [inicio](evidencias/p204-2026-12-24-04/movil-01-inicio.png),
  [tarea pendiente](evidencias/p204-2026-12-24-04/movil-02-tarea-pendiente.png),
  [diálogo](evidencias/p204-2026-12-24-04/movil-03-dialogo.png),
  [valores seleccionados](evidencias/p204-2026-12-24-04/movil-04-dialogo-seleccionado.png),
  [clasificada](evidencias/p204-2026-12-24-04/movil-05-clasificada.png) y
  [completada](evidencias/p204-2026-12-24-04/movil-06-completada.png).
- [Registro de la API](evidencias/p204-2026-12-24-04/api.log),
  [servidor web](evidencias/p204-2026-12-24-04/web.log) y
  [compilación Flutter](evidencias/p204-2026-12-24-04/flutter-build.log).

La ejecución [anterior](evidencias/p204-2026-12-24-03/resultados.json) cubrió
los recorridos de escritorio, pero se detuvo al capturar el diálogo móvil por
una espera insuficiente en el guion. Se corrigió esa sincronización y se repitió
la batería completa; no se atribuyó el fallo de la prueba al cliente.

## Reproducir

El guion está en
[`scripts/regresion_cliente_c1_web.py`](scripts/regresion_cliente_c1_web.py).
En la ejecución final su SHA-256 era
`cf172d546a5d0922ef4287e4c63e86375c1c05b27a6811d3baeebff30e91c4d8`.
El código ejecutado y las fuentes de la API seguían sin commit; un commit
posterior permitiría fijar toda la revisión.

Requisitos: Linux, Docker operativo con la imagen local `mongo:8.0`, Flutter y
las dependencias del cliente ya preparadas, Chrome y un ChromeDriver compatible,
Python con Selenium y un intérprete Python del servicio con sus dependencias
instaladas. El guion usa `/tmp/opencode` para la compilación temporal y
`--pull=never`: no descarga la imagen MongoDB. Consulta los
[README del cliente](../../../../dev/clients/flutter/README.md) y
[servicio](../../../../dev/backend/data-service/README.md) para preparar sus
entornos.

Por ejemplo, desde la raíz se puede preparar un entorno separado para el guion
y otro para la API; `uv sync` utiliza el bloqueo del servicio:

```bash
mkdir -p /tmp/opencode
python3 -m venv /tmp/opencode/p204-runner
/tmp/opencode/p204-runner/bin/python -m pip install selenium==4.20.0
cd dev/backend/data-service
UV_PROJECT_ENVIRONMENT=/tmp/opencode/p204-api uv sync --locked --extra test
```

Después vuelve a la raíz del repositorio. Estos comandos pueden necesitar acceso
al registro de paquetes si las dependencias no están disponibles en caché.
Si aún no se han preparado las dependencias Flutter, ejecuta `flutter pub get`
desde `dev/clients/flutter/`; el guion compila con `--no-pub`.

Desde la raíz del repositorio, sustituyendo las rutas de los intérpretes y
ChromeDriver por las del entorno:

```bash
/tmp/opencode/p204-runner/bin/python \
  proc/ciclos/ciclo-2/verificacion/scripts/regresion_cliente_c1_web.py \
  --api-python /tmp/opencode/p204-api/bin/python \
  --chromedriver /ruta/al/chromedriver \
  --output proc/ciclos/ciclo-2/verificacion/evidencias/p204-nueva-ejecucion
```

El Python que ejecuta el guion debe tener Selenium instalado; el de `--api-python`
debe poder importar las dependencias del servicio. El directorio `--output`
**no debe existir**: se crea para guardar JSON, capturas y registros sin
sobrescribir evidencias. El guion crea su propio contenedor y base de prueba,
usa puertos locales asignados dinámicamente y detiene únicamente los procesos y
el contenedor que crea. Si no puede retirar algún recurso lo comunica como
error. No limpia ni utiliza la base de desarrollo.

## Límites

La ejecución corresponde a **web automatizada**, no a Android ni a una
evaluación con personas usuarias. Las mediciones y capturas comprueban los
estados y controles ejercitados, pero no garantizan la ausencia de todos los
posibles desbordamientos internos con cualquier contenido. La versión `tzdata`
instalada en el entorno de la API era `2026.6`; no se ha identificado de forma
independiente la versión de la base IANA del sistema que `zoneinfo` pudo usar.

La evidencia apoya la regresión web de `P2-04`; no declara cerrado el ciclo 2
ni acredita los recorridos de un cliente de ciclo 2.
