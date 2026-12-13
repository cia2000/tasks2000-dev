# 0. Presentación y recorrido

## 0.1. Propósito de la guía

Esta guía acompaña el aprendizaje del desarrollo de aplicaciones con **Flutter y Dart**, desde los primeros ejemplos hasta la preparación de una aplicación para Android. Está dirigida a personas con conocimientos básicos de programación que quieran aprender a desarrollar aplicaciones con estas tecnologías.

El recorrido combina explicaciones, ejemplos y ejercicios. Comenzaremos con pequeños fragmentos ejecutables en el navegador y avanzaremos hacia un proyecto completo, organizado, probado y preparado para ejecutarse en diferentes plataformas.

## 0.2. Objetivos

Al finalizar el recorrido, se espera que puedas:

- Preparar y comprobar un entorno de desarrollo con Flutter.
- Leer y escribir código Dart básico, incluidas operaciones asíncronas sencillas.
- Construir interfaces declarativas mediante widgets y componentes Material 3.
- Gestionar la interacción, el estado, los formularios y la navegación.
- Organizar una aplicación e integrar datos locales y servicios externos.
- Aplicar comprobaciones de calidad, pruebas y principios básicos de accesibilidad.
- Ejecutar la aplicación en web y preparar su ejecución y distribución para Android.

Estos objetivos describen el recorrido completo: no es necesario dominarlos antes de empezar.

## 0.3. Conocimientos previos

La guía parte de que conoces los fundamentos de programación: variables, condicionales, bucles, funciones y nociones de programación orientada a objetos. No necesitas experiencia previa con Flutter ni con Dart.

También será útil manejar archivos y directorios, instalar aplicaciones y ejecutar comandos básicos en una terminal. Los comandos necesarios se explicarán en el momento de utilizarlos.

## 0.4. Cómo utilizar la guía

Los capítulos siguen un orden progresivo. Si es tu primer contacto con Flutter, recórrelos en orden y ejecuta los ejemplos antes de continuar. Cada sección práctica indicará los requisitos, los pasos y el resultado esperado, además de proponer ejercicios cuando corresponda.

No te limites a copiar el código: intenta anticipar qué ocurrirá, ejecútalo y modifica pequeños elementos para comprobar tus hipótesis. Si el resultado no coincide con lo esperado, revisa los mensajes de error y los pasos anteriores antes de avanzar.

Los ejemplos y ejercicios indicarán si pueden ejecutarse en **DartPad** o si requieren un proyecto y un entorno local. El código presentado en un capítulo puede depender de los cambios realizados en capítulos anteriores; cuando sea así, se indicará.

Puedes consultar el [índice y la tabla de recursos](README.md) para localizar los capítulos y la documentación complementaria.

## 0.5. Proyecto de ejemplo

La guía utilizará una aplicación de ejemplo que evolucionará de manera incremental. A partir de una primera pantalla, incorporaremos componentes Material 3, interacción, estado, navegación, datos y pruebas.

El caso concreto y sus requisitos se definirán antes de comenzar su implementación. El objetivo es que cada incorporación responda a una necesidad comprensible y permita comprobar el resultado, sin confundir el aprendizaje de Flutter con decisiones de producto todavía no acordadas.

El proyecto de ejemplo sirve para practicar las técnicas de la guía. Puedes aplicarlas a tu propio proyecto, adaptando las decisiones de diseño e implementación a sus requisitos.

## 0.6. Herramientas y destinos de ejecución

| Herramienta o destino | Papel en el recorrido |
| --- | --- |
| **DartPad** | Entorno online para probar ejemplos sencillos de Dart y Flutter sin instalar el SDK. |
| **Flutter SDK** | Herramientas necesarias para crear, ejecutar, analizar y compilar proyectos Flutter en el equipo. |
| **Visual Studio Code** | Editor principal de la guía, con las extensiones de Flutter y Dart. |
| **Chrome** | Primer destino de ejecución local: permite desarrollar y comprobar la aplicación como web. |
| **Android Studio y SDK de Android** | Herramientas para preparar el entorno Android y crear un emulador. Android Studio también puede utilizarse como IDE alternativo. |
| **Emulador o dispositivo Android** | Destino para comprobar el comportamiento de la aplicación en Android. |
| **Terminal** | Alternativa y complemento al editor para ejecutar comandos de Flutter. |

No es necesario instalar todas las herramientas desde el principio. En primer lugar utilizaremos DartPad; después prepararemos Flutter, VS Code y Chrome. La configuración de Android se abordará en su capítulo específico.

La ejecución web facilita comenzar, pero no sustituye las pruebas en Android: hay diferencias de plataforma y algunas capacidades pueden no estar disponibles o comportarse de forma distinta. DartPad también tiene limitaciones y no sustituye a un proyecto local completo.

## 0.7. Del problema a la aplicación

La implementación es una parte del trabajo de creación de una aplicación. Antes y durante el desarrollo, conviene relacionar las decisiones con las necesidades de las personas usuarias, los requisitos, los criterios de aceptación y los diseños de la aplicación.

Por ejemplo, una pantalla implementada debe responder al flujo que representa; sus estados y validaciones deben reflejar los requisitos correspondientes. Las pruebas permiten comprobar los comportamientos previstos y detectar aspectos que necesitan revisión.

## 0.8. Siguiente paso

En el capítulo 1 conoceremos Flutter y Dart y ejecutaremos los primeros ejemplos en DartPad. No es necesario instalar todavía el entorno local.

[Volver al índice](README.md)
