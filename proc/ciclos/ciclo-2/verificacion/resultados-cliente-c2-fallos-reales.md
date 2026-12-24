# Cliente C2: respuesta perdida y reconexión controladas

| Campo | Resultado |
|---|---|
| Fecha | 2026-12-24 |
| Alcance | Escenarios específicos relacionados con `P2-17` y `P2-18`; no verificación integral del ciclo. |
| Resultado | Una prueba de widgets con API y MongoDB reales superada; interrupciones provocadas por un intermediario TCP/HTTP local de prueba. |
| Versión | `HEAD` `00ffed6a4562089eab8d0abec520f411f2919879`, con cambios locales sin commit; [huellas y metadatos](evidencias/cliente-c2-fallos-reales-01/resultados.json). No es una revisión íntegra inmutable. |

## Resultados observados

La [prueba Flutter](../../../../dev/clients/flutter/test/integration/cycle2_faults_test.dart)
utilizó la interfaz de citas del cliente, conectada por HTTP al
[intermediario controlado](scripts/intermediario_c2.py), una API real y un
MongoDB `mongo:8.0` efímero. Zona configurada: `Europe/Madrid`.

1. La interfaz envió una petición de creación de cita. La API respondió `201`
   al intermediario, que consumió la respuesta y cerró la conexión sin
   entregársela al cliente.
2. El cliente informó de que la cita podía haberse guardado y deshabilitó el
   botón de guardar. Una consulta directa a la API comprobó que había una sola
   cita con el título de prueba; el registro del intermediario muestra un solo
   `POST` de creación. Al volver a la lista, la cita apareció.
3. En una instancia nueva de la pantalla se interrumpió la consulta de citas.
   La interfaz mostró un error de carga, no un estado de lista vacía. Tras
   restaurar el paso y pulsar «Volver a cargar», volvió a mostrar la cita.

El [registro del intermediario](evidencias/cliente-c2-fallos-reales-01/intermediario.json),
la [salida Flutter](evidencias/cliente-c2-fallos-reales-01/flutter-test.txt)
y los [metadatos](evidencias/cliente-c2-fallos-reales-01/resultados.json)
recogen la ejecución. El registro `api.log` está ignorado por Git.

El guion creó un contenedor, base y proceso de API exclusivos, y retiró sus
propios recursos al finalizar. No se utilizó ni limpió la base de desarrollo.

## Reproducir

Con Docker, la imagen local `mongo:8.0`, Flutter y un Python que tenga las
dependencias del servicio, desde la raíz:

```bash
python3 proc/ciclos/ciclo-2/verificacion/scripts/cliente_c2_servicio_real.py \
  --faults --api-python /ruta/al/python-del-servicio \
  --output /ruta/a/directorio-nuevo
```

La salida debe ser un directorio que no exista. No se debe ejecutar la prueba
manual contra una API de desarrollo: crea datos y necesita el intermediario
específico del guion.

## Límites

- Se trata de widgets Flutter ejecutados en el proceso de pruebas, no de una
  ejecución del navegador o Android. La interrupción se produjo en el
  intermediario, no al detener MongoDB ni la API.
- La pérdida se comprobó para **una creación de cita** que ya estaba persistida.
  No implica que toda desconexión produzca una escritura, ni acredita
  idempotencia o todos los tipos de operación.
- El cliente volvió a cargar tras una acción explícita de la persona; no se
  probó reconexión automática, ni se exige aquí.
- La batería Flutter habitual obtuvo 30 pruebas superadas y dos omitidas: las
  dos pruebas de servicio real requieren configuración aislada y se ejecutan
  por separado. El análisis estático no señaló incidencias.
