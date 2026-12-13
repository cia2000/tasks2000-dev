# 12. Recursos y solución de problemas

Este capítulo reúne un procedimiento para diagnosticar problemas habituales y localizar información fiable. No es necesario leerlo de principio a fin: puedes consultarlo cuando una instalación, compilación o ejecución no produzca el resultado esperado.

## 12.1. Antes de empezar

Un mismo síntoma puede tener causas diferentes. Por ejemplo, que una aplicación no se abra en Android puede deberse al emulador, a la configuración del SDK, a la compilación o al propio código.

Antes de cambiar la configuración o reinstalar herramientas:

1. Identifica **qué esperabas** y **qué ocurrió**.
2. Lee el primer mensaje de error relevante y comprueba la ruta y la línea a las que se refiere.
3. Anota el comando o la acción que produjo el problema.
4. Comprueba qué cambió desde la última ejecución correcta.
5. Reproduce el problema con los pasos mínimos posibles.

Guarda los cambios de trabajo antes de modificar archivos de configuración. No compartas contraseñas, tokens, claves privadas ni datos personales al solicitar ayuda.

## 12.2. Información útil para el diagnóstico

Abre una terminal y ejecuta:

```bash
flutter --version
```

```bash
flutter doctor -v
```

Si el problema está relacionado con la ejecución, comprueba los dispositivos:

```bash
flutter devices
```

Anota también:

- Sistema operativo y versión.
- Destino utilizado: Chrome, emulador Android o dispositivo físico.
- Versión de Flutter y salida relevante de `flutter doctor -v`.
- Comando ejecutado o pasos realizados en VS Code.
- Mensaje completo del error, incluyendo las primeras líneas relevantes.
- Cambios recientes en código, dependencias o configuración.

Revisa y elimina información sensible de las rutas y mensajes antes de compartirlos. Para consultar más comandos, utiliza el [anexo B](anexo-b-comandos-flutter.md).

## 12.3. Diagnóstico por síntomas

### Flutter no se reconoce

**Síntoma:** la terminal indica que no encuentra `flutter`.

- Comprueba que el SDK de Flutter está instalado y que su carpeta `bin` está en el `PATH`.
- Abre una terminal nueva y reinicia VS Code si acabas de cambiar el `PATH`.
- Revisa la [configuración del entorno](02-preparacion-del-entorno.md) y la [guía oficial del PATH](https://docs.flutter.dev/install/add-to-path).

### VS Code no detecta el SDK o las extensiones

- Comprueba que están instaladas las extensiones de Flutter y Dart.
- Verifica que has abierto la carpeta raíz del proyecto, la que contiene `pubspec.yaml`.
- Si VS Code solicita la ubicación del SDK, selecciona el directorio del SDK de Flutter.
- Compara el resultado de `flutter --version` en la terminal integrada con el de una terminal nueva del sistema.

### Chrome no aparece como dispositivo

- Comprueba que Chrome está instalado y que se puede abrir.
- Ejecuta `flutter doctor` y `flutter devices`.
- Consulta la [configuración oficial para web](https://docs.flutter.dev/platform-integration/web/setup).

### El emulador Android no aparece

La lista de `flutter emulators` muestra configuraciones disponibles; `flutter devices` muestra dispositivos detectados para ejecución. Que un emulador esté configurado no significa que ya esté arrancado.

1. Inícialo desde Android Studio o con `flutter emulators --launch <id-del-emulador>`.
2. Espera a que Android termine de arrancar.
3. Ejecuta `flutter devices` y utiliza el ID de dispositivo que aparezca para lanzar la aplicación.
4. Si no aparece, revisa `flutter doctor -v` y el [capítulo 11](11-android-entorno-ejecucion-y-distribucion.md).

### La aplicación no compila o no se instala en Android

- Comprueba que el proyecto tiene soporte Android y que el SDK y sus licencias están configurados.
- Lee el primer error de compilación o instalación, no solo el resumen final.
- Revisa la conexión y el espacio disponible si Flutter o Gradle están descargando componentes.
- Si la instalación indica un conflicto con una aplicación ya instalada, comprueba su identificador y firma. No la desinstales sin valorar que puedes perder sus datos.

### No se encuentra una dependencia

- Comprueba que el paquete está declarado en `pubspec.yaml` y que la terminal está en la raíz correcta.
- Ejecuta `flutter pub get` y revisa el mensaje completo.
- Después de añadir un paquete, detén y vuelve a iniciar la aplicación.
- Si existe un conflicto de versiones, revisa los requisitos de Flutter, Dart y los paquetes implicados. No fuerces versiones sin comprobar su compatibilidad.

`flutter pub outdated` puede mostrar versiones más recientes que no son compatibles con las restricciones actuales; esa información no significa necesariamente que exista un error.

### Los cambios no aparecen

- Guarda los archivos y comprueba que la sesión de ejecución sigue activa.
- Solicita una recarga en caliente; si el cambio no se aplica, prueba un reinicio en caliente o detén y vuelve a iniciar la aplicación.
- Los cambios de dependencias y algunos cambios de configuración requieren reiniciar completamente.
- Si estás probando una compilación web, vuelve a ejecutar `flutter build web`: el código fuente modificado no actualiza por sí solo la carpeta de distribución.

### Una prueba falla

- Ejecuta primero el archivo concreto con `flutter test ruta/al_test.dart`.
- Compara el valor esperado con el obtenido y localiza la línea señalada.
- Revisa que la prueba corresponde al código actual y que no depende del resultado de otra prueba.
- Si has cambiado la plantilla inicial, comprueba que no quede una prueba generada que todavía espere la aplicación original.

### Una consulta HTTP falla

- Comprueba conexión, dirección, disponibilidad del servicio y código de respuesta si está disponible.
- En web, revisa la consola y la pestaña de red del navegador: pueden revelar problemas de CORS o de contenido HTTP inseguro en una página HTTPS.
- No desactives la seguridad del navegador como solución de producción.
- Revisa el [capítulo 9](09-datos-persistencia-y-servicios.md) y, para aplicaciones publicadas, el [anexo C](anexo-c-distribucion-web.md).

### La web publicada muestra una pantalla vacía o faltan recursos

- Comprueba que has publicado el contenido de `build/web/` y que el servidor entrega los archivos esperados.
- Si usas una subruta, revisa la ruta base utilizada al compilar y la ubicación pública.
- Revisa la consola y la pestaña de red del navegador.
- Si solo fallan las recargas de rutas internas sin fragmento, revisa la configuración de rutas del servidor.
- Consulta el [anexo de distribución web](anexo-c-distribucion-web.md).

## 12.4. Cambios y limpieza: precauciones

No es necesario borrar archivos o actualizar herramientas como primer paso de diagnóstico:

- `dart format` modifica los archivos que formatea; revisa sus cambios.
- `flutter clean` elimina archivos generados, incluidos `build/` y `.dart_tool/`; la siguiente compilación puede tardar más.
- `flutter upgrade` modifica la instalación del SDK y puede afectar a la compatibilidad con los proyectos.
- Eliminar datos de un navegador o desinstalar una aplicación puede borrar información persistida localmente.

Antes de cualquiera de estas acciones, comprueba qué se va a modificar o eliminar y conserva lo que necesites. Si trabajas con control de versiones, revisa el estado del proyecto y las diferencias.

## 12.5. Dónde buscar información

| Recurso | Para qué utilizarlo |
| --- | --- |
| [Documentación de Flutter](https://docs.flutter.dev/) | Guías oficiales, conceptos y documentación por plataforma. |
| [Referencia de API de Flutter](https://api.flutter.dev/) | Constructores, propiedades y comportamiento de clases y widgets. |
| [Documentación de Dart](https://dart.dev/) | Sintaxis, lenguaje y herramientas Dart. |
| [pub.dev](https://pub.dev/) | Documentación, versiones y requisitos de paquetes. |
| [Resolución de problemas de instalación](https://docs.flutter.dev/install/troubleshoot) | Diagnóstico de problemas del entorno Flutter. |
| [Soporte y comunidad de Flutter](https://docs.flutter.dev/resources/support) | Opciones para plantear preguntas y buscar ayuda. |
| [Documentación para desarrolladores de Android](https://developer.android.com/docs) | Herramientas, dispositivos y comportamiento de Android. |

Comprueba que la información corresponde a tu versión de Flutter, del paquete y de la plataforma. Los ejemplos antiguos pueden utilizar APIs u opciones diferentes.

## 12.6. Lista final de diagnóstico

- [ ] Puedo describir los pasos, el resultado esperado y el resultado real.
- [ ] He identificado el primer mensaje de error relevante.
- [ ] He comprobado versiones, entorno y dispositivo afectado.
- [ ] He revisado si el problema depende de web, Android o de ambos.
- [ ] He protegido datos y secretos antes de compartir información.
- [ ] He evitado borrar o actualizar componentes sin entender sus consecuencias.

El [índice de la guía](README.md) enlaza los capítulos y anexos para profundizar en cada tema.
