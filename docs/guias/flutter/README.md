# Guía de desarrollo de aplicaciones con Flutter

## Índice

0. **[Presentación y recorrido](00-presentacion-y-recorrido.md)**
   - Objetivos y conocimientos previos.
   - Cómo utilizar la guía y el proyecto de ejemplo.
   - Herramientas y destinos de ejecución.
1. **[Introducción a Flutter y Dart](01-introduccion-a-flutter-y-dart.md)**
   - Desarrollo multiplataforma y modelo declarativo.
   - Primer contacto con DartPad y ejecución de ejemplos.
2. **[Preparación del entorno de desarrollo](02-preparacion-del-entorno.md)**
   - Instalación y comprobación del SDK de Flutter.
   - Configuración de Visual Studio Code y sus extensiones.
   - Chrome como primer destino de ejecución.
   - Diagnóstico inicial y herramientas de terminal.
3. **[Fundamentos de Dart](03-fundamentos-de-dart.md)**
   - Variables, tipos, operadores y control de flujo.
   - Funciones, clases y colecciones.
   - Seguridad frente a valores nulos y programación asíncrona.
   - Ejercicios iniciales en DartPad.
4. **[Primera aplicación Flutter](04-primera-aplicacion.md)**
   - Creación y estructura de un proyecto.
   - Ejecución en Chrome desde VS Code y la terminal.
   - Modificación de la aplicación y recarga en caliente.
   - Dependencias y archivo `pubspec.yaml`.
5. **[Interfaces e integración con Material 3](05-interfaces-y-material-3.md)**
   - Modelo declarativo, árbol de widgets y composición.
   - Fundamentos y componentes de Material 3.
   - Configuración del tema: colores, tipografía y modos claro y oscuro.
   - Construcción de pantallas, layouts, recursos e iconos.
   - Diseño adaptable y accesibilidad.
6. **[Interacción, estado y formularios](06-interaccion-estado-y-formularios.md)**
   - Eventos y gestión del estado local con `setState`.
   - Formularios y validación.
   - Estados de carga, vacío y error.
7. **[Navegación y organización del proyecto](07-navegacion-y-organizacion.md)**
   - Navegación entre pantallas y paso de datos.
   - Organización por responsabilidades y separación de interfaz, lógica y datos.
   - Relación entre requisitos, flujos y pantallas implementadas.
8. **[Interfaces mobile-first y diseño adaptable](08-interfaces-mobile-first.md)**
   - Priorización del contenido y diseño inicial para pantallas pequeñas.
   - Restricciones, unidades lógicas y distribución flexible del contenido.
   - Adaptación a diferentes tamaños y orientaciones con `LayoutBuilder` y `MediaQuery`.
   - Navegación, interacción y accesibilidad en distintas pantallas.
   - Comprobación en ventanas, emuladores y dispositivos.
9. **[Datos, persistencia y servicios](09-datos-persistencia-y-servicios.md)**
   - Modelos de datos y JSON.
   - Comunicación HTTP y programación asíncrona.
   - Persistencia local y tratamiento de errores.
   - Privacidad y diferencias entre plataformas.
10. **[Calidad y pruebas](10-calidad-y-pruebas.md)**
   - Formato y análisis estático.
   - Pruebas unitarias y de widgets.
   - Accesibilidad, adaptación y criterios de aceptación.
   - Documentación del proyecto.
11. **[Android: entorno, ejecución y distribución](11-android-entorno-ejecucion-y-distribucion.md)**
    - Android Studio como herramienta de configuración e IDE alternativo.
    - Instalación del SDK de Android y creación de un emulador.
    - Ejecución y depuración desde VS Code.
    - Pruebas en un dispositivo físico.
    - Generación de una versión instalable e introducción a la publicación.
12. **[Recursos y solución de problemas](12-recursos-y-solucion-de-problemas.md)**
    - Comandos de referencia.
    - Problemas habituales de instalación y ejecución.
    - Documentación oficial y recursos complementarios.

**[Anexo A. Aplicación de Material 3 al diseño de interfaces](anexo-a-material-3.md)**

- Principios de diseño y selección de componentes.
- Sistema de color, tipografía, formas y elevación.
- Temas, personalización y coherencia visual en Flutter.
- Estados de componentes, interacción y comunicación con la persona usuaria.
- Diseño adaptable, accesibilidad y comprobación de decisiones visuales.

**[Anexo B. Guía resumida de comandos Flutter](anexo-b-comandos-flutter.md)**

- Diagnóstico, creación y ejecución de proyectos.
- Dependencias, análisis y pruebas.
- Compilación, mantenimiento y ayuda.

**[Anexo C. Compilación y distribución web](anexo-c-distribucion-web.md)**

- Generación y comprobación local de la versión web.
- Publicación en la raíz o en una subruta.
- Navegación, CORS, HTTPS y verificación del despliegue.

## Recursos

Esta tabla se ampliará a medida que se redacten los capítulos.

| Recurso | URL | Utilidad |
| --- | --- | --- |
| Flutter | https://flutter.dev/ | Sitio oficial de Flutter. |
| Documentación de Flutter | https://docs.flutter.dev/ | Guías y referencia oficial del framework. |
| Dart | https://dart.dev/ | Documentación y recursos oficiales del lenguaje. |
| DartPad | https://dartpad.dev/ | Entorno online para probar ejemplos de Dart y Flutter. |
| Visual Studio Code | https://code.visualstudio.com/ | Editor principal utilizado en la guía. |
| Android Studio | https://developer.android.com/studio | IDE y herramientas para configurar el entorno Android. |
| Material Design 3 | https://m3.material.io/ | Guías y componentes del sistema de diseño Material 3. |
| Instalación de Flutter con VS Code | https://docs.flutter.dev/install/with-vs-code | Instrucciones oficiales y requisitos por sistema operativo. |
| Configuración para web | https://docs.flutter.dev/platform-integration/web/setup | Preparación y comprobación del entorno web. |
| Creación de una aplicación Flutter | https://docs.flutter.dev/reference/create-new-app | Referencia oficial para crear proyectos Flutter. |
| Recarga en caliente | https://docs.flutter.dev/tools/hot-reload | Funcionamiento y limitaciones de hot reload. |
| Paquete Material UI | https://pub.dev/packages/material_ui | Paquete oficial de componentes Material para Flutter e instrucciones de instalación. |
| Paquete HTTP | https://pub.dev/packages/http | Cliente HTTP para Dart y Flutter. |
| Shared preferences | https://pub.dev/packages/shared_preferences | Almacenamiento local de preferencias sencillas. |
| Configuración de Android para Flutter | https://docs.flutter.dev/platform-integration/android/setup | Preparación del SDK, emuladores y dispositivos Android. |
| Compilación y distribución Android | https://docs.flutter.dev/deployment/android | Firma, generación y distribución de aplicaciones Android. |
