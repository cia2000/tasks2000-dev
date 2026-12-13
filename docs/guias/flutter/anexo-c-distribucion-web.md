# Anexo C. Compilación y distribución web

Este anexo explica cómo generar una versión web de una aplicación Flutter, comprobarla localmente y preparar su publicación. No depende de un proveedor concreto de alojamiento.

## C.1. Requisitos

Necesitas un proyecto Flutter con soporte web, Flutter instalado y una aplicación que se ejecute correctamente en Chrome. Los comandos de Flutter se ejecutan desde la raíz del proyecto, donde se encuentra `pubspec.yaml`.

Para publicar necesitarás además un servidor web o servicio de alojamiento estático y permisos para cargar archivos y configurar el sitio. Si la aplicación utiliza una API, también necesitarás conocer su dirección y sus requisitos de acceso.

## C.2. Generar la versión web

Desde la raíz del proyecto ejecuta:

```bash
flutter build web
```

**Resultado esperado:** el comando termina sin errores y Flutter indica la ubicación de los archivos generados, habitualmente:

```text
build/web/
```

Esta carpeta contiene los archivos estáticos necesarios para servir la aplicación. La salida de producción no es lo mismo que la sesión de desarrollo iniciada con `flutter run`: conviene comprobar ambas.

La compilación no publica automáticamente la aplicación ni configura un servidor. Tampoco garantiza que todos los recursos, rutas o servicios funcionen correctamente una vez desplegados.

## C.3. Comprobar la compilación localmente

Sirve la carpeta generada mediante HTTP en lugar de abrir `index.html` directamente con `file://`. Por ejemplo, si tienes Python 3 instalado, desde la raíz del proyecto:

```bash
python3 -m http.server 8000 --directory build/web --bind 127.0.0.1
```

En Windows, si el comando anterior no está disponible, puedes probar:

```powershell
py -3 -m http.server 8000 --directory build/web --bind 127.0.0.1
```

Abre <http://127.0.0.1:8000/> en el navegador. **Resultado esperado:** se muestra la versión compilada de la aplicación. Para detener el servidor, vuelve a la terminal y pulsa `Ctrl+C`.

Este servidor es solo una herramienta sencilla para una comprobación local; no es una configuración de producción. Si el puerto está ocupado, utiliza otro y cambia también la dirección del navegador. Si cambias el código, vuelve a compilar antes de repetir la prueba.

## C.4. Publicar en la raíz de un sitio

Para una dirección como:

```text
https://ejemplo.com/
```

el procedimiento general es:

1. Compilar con `flutter build web`.
2. Publicar el **contenido** de `build/web/` en la raíz configurada por el proveedor.
3. Abrir la dirección pública y comprobar que la aplicación y sus recursos cargan.

Las herramientas de publicación y los permisos dependen del proveedor. Consulta sus instrucciones para cargar los archivos y configurar HTTPS.

## C.5. Publicar en una subruta

Si la aplicación se va a alojar en una dirección como:

```text
https://ejemplo.com/mi-aplicacion/
```

debe conocer esa ruta base para resolver correctamente sus recursos. Desde la raíz del proyecto:

```bash
flutter build web --base-href /mi-aplicacion/
```

La ruta indicada debe comenzar y terminar con `/`. Publica el contenido de `build/web/` en la ubicación que el servidor exponga como `/mi-aplicacion/`. Compila de nuevo si cambia la ruta de publicación.

La comprobación local de la sección C.3 sirve la aplicación en la raíz `/`; **no reproduce por sí sola el despliegue en una subruta**. Para probar ese caso, configura el servidor local de modo que exponga los archivos bajo `/mi-aplicacion/` y abre esa dirección, o utiliza un entorno de prueba con la misma configuración que producción.

## C.6. Navegación y recarga de rutas

Una aplicación puede representar sus rutas web de distintas maneras:

| Estrategia | Ejemplo | Consideración |
| --- | --- | --- |
| Con fragmento | `https://ejemplo.com/#/detalle` | La parte posterior a `#` no se envía al servidor como ruta HTTP. |
| Sin fragmento | `https://ejemplo.com/detalle` | Una petición directa o recarga solicita `/detalle` al servidor. |

Con rutas sin fragmento, normalmente hay que configurar el servidor para que las rutas de la aplicación devuelvan su `index.html`, sin interceptar indebidamente archivos estáticos o rutas de API. La configuración concreta depende del proveedor.

Sin ese ajuste, navegar desde la aplicación podría funcionar, pero **recargar una ruta interna o abrir su enlace directamente puede devolver un 404**. La aplicación también debe estar configurada para reconocer la ruta solicitada: la configuración del servidor no crea por sí sola la navegación.

Para una aplicación en subruta, el ajuste del servidor y la configuración de rutas deben respetar esa misma subruta. Consulta la [documentación de estrategias de URL de Flutter](https://docs.flutter.dev/ui/navigation/url-strategies) y la de tu proveedor.

## C.7. APIs, CORS y HTTPS

El navegador aplica restricciones de origen cruzado. Una API puede funcionar en Android y, sin embargo, no permitir que la aplicación web lea su respuesta desde el dominio publicado. El servidor de la API debe autorizar los orígenes y peticiones correspondientes mediante **CORS**.

Si la web se sirve mediante HTTPS, el navegador también puede bloquear peticiones inseguras a servicios HTTP. Utiliza conexiones seguras y revisa la consola y la pestaña de red del navegador cuando una petición falle.

No desactives la seguridad del navegador como solución de producción ni incluyas claves privadas en el código distribuido: los archivos web son accesibles para quien utiliza la aplicación.

## C.8. Comprobación tras el despliegue

Antes de dar por válida una publicación:

- [ ] Abre la dirección pública y comprueba la pantalla inicial.
- [ ] Verifica imágenes, fuentes y demás recursos.
- [ ] Si existen rutas internas, navega a una, recárgala y ábrela directamente en otra pestaña.
- [ ] Comprueba las consultas a servicios y revisa errores de red, CORS y contenido inseguro.
- [ ] Prueba tamaños de ventana y navegadores que la aplicación deba soportar.
- [ ] Comprueba la versión publicada después de cada actualización; las cachés del navegador o del alojamiento pueden afectar a lo que se muestra.

La caché y la actualización de archivos dependen de la configuración de Flutter y del proveedor. Si se ve una versión antigua, revisa las cabeceras, los recursos almacenados y la documentación aplicable antes de modificar la configuración.

## Referencias

- [Compilar una aplicación web con Flutter](https://docs.flutter.dev/platform-integration/web/building).
- [Distribuir una aplicación Flutter Web](https://docs.flutter.dev/deployment/web).
- [Estrategias de URL](https://docs.flutter.dev/ui/navigation/url-strategies).
- [Índice de la guía](README.md).
