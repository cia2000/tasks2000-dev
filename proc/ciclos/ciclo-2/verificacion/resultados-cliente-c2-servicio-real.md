# Cliente C2: widgets con servicio y MongoDB aislados

| Campo | Resultado |
|---|---|
| Fecha | 2026-12-24 |
| Resultado | Una prueba de widgets con HTTP real superada; evidencia parcial de `P2-18`. |
| Fuentes | `HEAD` `00ffed6a4562089eab8d0abec520f411f2919879` con cambios locales sin commit; huellas de código y prueba en [resultados.json](evidencias/cliente-c2-servicio-real-01/resultados.json). No es una revisión íntegra inmutable. |
| Entorno | Flutter 3.50.2; API FastAPI con Python 3.11.5; MongoDB `mongo:8.0` en contenedor temporal nuevo y base exclusiva de prueba; zona `Europe/Madrid`. |

El [guion de ejecución](scripts/cliente_c2_servicio_real.py) crea el contenedor
MongoDB con puerto local dinámico y una base aleatoria, inicia un proceso de API
exclusivo y ejecuta la [prueba de widgets](../../../../dev/clients/flutter/test/integration/cycle2_real_service_test.dart)
contra ese servicio. Los datos se crean mediante la API como preparación:
un objetivo, una tarea y una cita asociados. La prueba comprueba:

1. La tarea y su objetivo visibles en el cliente y la cita en su lista,
   con hora `2027-04-15 10:00` en `Europe/Madrid` y su objetivo.
2. Desmontar el árbol de widgets, construir una nueva instancia del cliente y
   recuperar de nuevo la tarea, la cita y sus asociaciones.
3. La cita no aparece en la pantalla de tareas en la muestra comprobada.

La ejecución usa una superficie de 360 × 800 para este ejemplo. Se retiró
únicamente el contenedor creado por el guion; no se utilizó ni limpió la base
de desarrollo. Resultado detallado: [salida Flutter](evidencias/cliente-c2-servicio-real-01/flutter-test.txt)
y [metadatos y huellas](evidencias/cliente-c2-servicio-real-01/resultados.json).
El registro `api.log` existe en local, pero está excluido por la regla `*.log`
de Git y no debe suponerse disponible en una copia basada en Git.

## Reproducir

Requiere Docker, imagen local `mongo:8.0`, Flutter y dependencias del cliente,
y un Python con las dependencias del servicio. Desde la raíz:

```bash
python3 proc/ciclos/ciclo-2/verificacion/scripts/cliente_c2_servicio_real.py \
  --api-python /ruta/al/python-del-servicio \
  --output /ruta/a/directorio-nuevo
```

El directorio de salida no debe existir. El guion crea recursos temporales
identificados y solo detiene su propio proceso y contenedor. No se debe ejecutar
la prueba Flutter manualmente contra la API de desarrollo: **crea datos**.
En la batería Flutter habitual la prueba de servicio real se omite si no se
proporciona su configuración explícita.

## Límites

Una [ejecución posterior de fallos controlados](resultados-cliente-c2-fallos-reales.md)
ha añadido una pérdida real de respuesta y una interrupción de consulta desde
widgets; los límites siguientes describen esta ejecución de recuperación.

- La creación de datos de este caso se realizó por HTTP, no desde los
  formularios. La prueba reconstruye widgets en el mismo proceso de pruebas;
  no cierra y abre una aplicación web o Android real.
- No comprueba reconexión después de una caída, todos los estados de error ni
  una respuesta realmente perdida desde el cliente. `P2-17` y `P2-18` siguen
  parciales.
- No es una ejecución web ni mide todos los controles móviles; no acredita
  `P2-19`, accesibilidad integral o evaluación con personas usuarias.
- Los intentos preparatorios se detuvieron por errores del propio guion de
  prueba y se corrigieron antes de la ejecución registrada: uno no compilaba y
  otros usaban un buscador de texto no acotado durante una transición.
  No se atribuyen al cliente como defectos.
- La batería normal obtuvo 30 pruebas superadas y una omitida por falta de
  configuración aislada; la prueba omitida se ejecutó por separado en esta
  comprobación. `flutter analyze --no-pub` no señaló incidencias.
