# Tasks2000: proyecto de la asignatura

Este directorio es la raíz del proyecto de vuestro grupo. Tasks2000 es una propuesta de aplicación de productividad centrada en Anna. Empezad por la [visión](docs/vision/vision.md) y completad la [actividad 1](docs/students/enunciado.md).

## Preparar el repositorio del grupo

Uno de los integrantes realiza la configuración inicial; después, el resto puede colaborar en el repositorio privado.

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

- **Para ejecutar o modificar el prototipo:** comienza por la
  [guía de desarrollo](docs/guides/development.md) y después consulta la
  [guía de pruebas](docs/guides/testing.md). La evaluación de uso del ciclo 1
  sigue pendiente.
- `docs/vision/`: visión y contexto de Anna.
- [`dev/`](dev/): implementación común del servicio, cliente y despliegue.
- [Guía de desarrollo](docs/guides/development.md) y [arquitectura inicial](docs/architecture/overview.md).
- `docs/students/`: instrucciones de las actividades.
- `docs/assets/`: imágenes y ejemplos de documentación. Los documentos del **Cliente IRC Web** son ejemplos de otro proyecto, no requisitos de Tasks2000.
- [`proc/`](proc/README.md): artefactos comunes del proyecto y documentación específica de cada ciclo.
  - `proc/research/`: plantillas y trabajo de investigación y análisis.
  - `proc/requirements/`: especificación de requisitos y rúbrica.
  - `proc/domain/`: modelo de dominio.
  - `proc/ciclos/ciclo-N/`: artefactos específicos del ciclo N.

La actividad 1 termina con la propuesta de requisitos de cada grupo. El docente combinará las respuestas para preparar una especificación común desde la que abordar el diseño.

## Privacidad y seguridad

- Un repositorio privado limita el acceso, pero no sustituye el cuidado de la información. No subáis contraseñas, tokens, claves, archivos de credenciales ni datos personales reales innecesarios.
- El archivo `.gitignore` ayuda a excluir algunos archivos locales habituales, pero **no detecta todos los secretos ni protege archivos ya seguidos por Git**. Revisad siempre lo que vais a añadir.
- Usad la información de Anna proporcionada para la actividad; no añadáis datos de personas reales sin autorización e instrucciones docentes.
- Si exponéis un secreto, avisad al docente y revocadlo o sustituidlo inmediatamente. Borrarlo del último archivo no lo elimina necesariamente del historial de Git.
