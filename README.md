# Tasks2000: proyecto de la asignatura

Tasks2000 es una propuesta de aplicación de productividad centrada en Anna.
Este repositorio público reúne material docente y una implementación de
referencia para consulta. Cada grupo desarrollará y entregará su propia versión
en un repositorio privado, siguiendo las indicaciones del docente.

Para empezar, consultad la [visión](docs/vision/vision.md), el
[enunciado de las actividades](docs/students/enunciado.md) y las guías
enumeradas en [Contenido](#contenido).

## Preparar el repositorio del grupo

Si el docente facilita un ZIP como punto de partida, uno de los integrantes
realiza la configuración siguiente; después, el resto puede colaborar en el
repositorio privado. Estas instrucciones son para el repositorio **del grupo**,
no para publicar cambios en este repositorio de referencia.

1. Descargad el ZIP facilitado por el docente y descomprimidlo. Abrid una terminal dentro de la carpeta extraída `project`, donde se encuentra este `README.md`. Necesitáis Git instalado y una cuenta de GitHub.
2. En GitHub, cread un repositorio nuevo con visibilidad **Private**. Dejadlo vacío: no añadáis README, `.gitignore` ni licencia desde GitHub. Copiad su dirección HTTPS desde el botón **Code**.
3. En la terminal, ejecutad los comandos siguientes. Sustituid la URL de ejemplo por la del repositorio recién creado, sin los signos `< >`. El primer `push` publica la rama local en el remoto; no es necesario clonar la carpeta que acabáis de inicializar.

   ```bash
   git init
   git branch -M main
   git status
   git add .
   git status
   git commit -m "Inicio del proyecto"
   git remote add origin https://github.com/<USUARIO-O-ORGANIZACION>/<REPOSITORIO>.git
   git push -u origin main
   ```

   Antes de `git add .` y de confirmar el commit, revisad `git status` y aseguraos de que no se van a publicar secretos ni datos personales innecesarios. Si Git solicita una identidad para el commit, configurad nombre y correo siguiendo las indicaciones de vuestra cuenta; podéis usar el correo `noreply` de GitHub para no publicar vuestra dirección personal. GitHub puede solicitar autenticación: usad su mecanismo autorizado, no guardéis tokens en el repositorio ni en la URL.
4. Comprobad en GitHub que el repositorio sigue siendo **Private**, que aparece la rama `main` y que los archivos se han subido.
5. En GitHub, desde el repositorio, abrid **Settings → Collaborators** y elegid **Add people**. Invitad a los demás integrantes y al usuario de GitHub que indique el docente. Cada invitado debe aceptar la invitación. Si el repositorio pertenece a una organización, seguid el procedimiento de acceso de esa organización.
6. Cada integrante que todavía no tenga una copia local puede obtenerla **después** de aceptar la invitación, sustituyendo la URL:

   ```bash
   git clone https://github.com/<USUARIO-O-ORGANIZACION>/<REPOSITORIO>.git
   ```

   `clone` crea una copia local; `push` publica los commits locales en `origin`.

## Trabajo habitual

Antes de empezar, coordinad los cambios del grupo y actualizad vuestra copia con `git pull`. Después de editar, revisad `git status` y `git diff`; añadid solo los archivos que queréis compartir con `git add <archivo>`, cread un commit con `git commit -m "Descripción del cambio"` y publicadlo con `git push`. Resolved los conflictos en equipo, sin sobrescribir el trabajo ajeno.

## Contenido

### Actividades y guías

- [Visión del proyecto](docs/vision/vision.md) y
  [enunciado de las actividades](docs/students/enunciado.md).
- [Guía para elaborar requisitos](docs/guias/guia-elaboracion-requisitos.md),
  también disponible en [PDF](docs/guias/guia-elaboracion-requisitos.pdf).
- [Guía de desarrollo con Flutter](docs/guias/flutter/README.md): recorrido
  desde Dart y la preparación del entorno hasta interfaces, servicios, pruebas
  y distribución web y Android, con anexos de consulta.
- [Guía de desarrollo del prototipo](docs/guides/development.md): puesta en
  marcha y configuración de la API, MongoDB y el cliente Flutter.
- [Guía de pruebas del prototipo](docs/guides/testing.md): pruebas de la API
  y del cliente y actualización del contrato OpenAPI.

### Implementación y documentación técnica

- [`dev/backend/data-service/`](dev/backend/data-service/): servicio de datos
  en Python y FastAPI.
- [`dev/clients/flutter/`](dev/clients/flutter/): cliente Flutter para web y
  Android.
- [`dev/deploy/compose/`](dev/deploy/compose/): configuración de Docker Compose
  para la API y MongoDB.
- [Modelo arquitectónico consolidado](proc/architecture/modelo-arquitectonico.md)
  y vistas de [ciclo 1](proc/ciclos/ciclo-1/architecture/arquitectura.md) y
  [ciclo 2](proc/ciclos/ciclo-2/architecture/arquitectura.md).
  El [contrato OpenAPI](docs/api/openapi.json) y la documentación de `docs/`
  son materiales auxiliares; el modelo de `proc/architecture/` es la referencia
  arquitectónica del proyecto.

El servicio y el cliente de referencia implementan los recorridos seleccionados
de los ciclos 1 y 2: tareas ordinarias, citas pendientes, objetivos y
asociaciones. **No implementan el MVP completo** ni la clasificación
automática del ciclo 3.

El promotor ha cerrado los ciclos [1](proc/ciclos/ciclo-1/acta-cierre.md) y
[2](proc/ciclos/ciclo-2/acta-cierre.md) con los límites que constan en sus
actas. Entre ellos, la representatividad de quienes evaluaron el uso no está
acreditada; en el ciclo 2 algunos casos de prueba siguen parciales. Los grupos
deben comprobar y documentar los resultados de su propia versión.

### Proceso y recursos

- [`proc/`](proc/README.md): investigación, requisitos, dominio, modelo
  funcional, plantillas y artefactos de cada ciclo.
- [`proc/ciclos/ciclo-1/`](proc/ciclos/ciclo-1/): alcance, diseño,
  verificaciones y preparación de la evaluación del primer ciclo.
- [`proc/ciclos/ciclo-2/`](proc/ciclos/ciclo-2/): alcance, diseño,
  verificaciones y acta de cierre del segundo ciclo.
- [`docs/assets/`](docs/assets/): imágenes y ejemplos de documentación. Los
  documentos del **Cliente IRC Web** son ejemplos de otro proyecto, no
  requisitos de Tasks2000.

## Privacidad y seguridad

- Un repositorio privado limita el acceso, pero no sustituye el cuidado de la información. No subáis contraseñas, tokens, claves, archivos de credenciales ni datos personales reales innecesarios.
- El archivo `.gitignore` ayuda a excluir algunos archivos locales habituales, pero **no detecta todos los secretos ni protege archivos ya seguidos por Git**. Revisad siempre lo que vais a añadir.
- Usad la información de Anna proporcionada para la actividad; no añadáis datos de personas reales sin autorización e instrucciones docentes.
- Si exponéis un secreto, avisad al docente y revocadlo o sustituidlo inmediatamente. Borrarlo del último archivo no lo elimina necesariamente del historial de Git.
