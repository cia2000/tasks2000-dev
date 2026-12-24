# Ciclo 2: revisión de preparación para entregar la API

**Estado:** revisión conservada como antecedente. El promotor ha decidido omitir
por el momento la preparación de la entrega y continuar con los ciclos. Este
documento no autoriza una publicación ni declara cerrado el ciclo 2.

## Propósito

Determinar qué falta para proporcionar al alumnado el servicio y los
artefactos necesarios para desarrollar su cliente opcional. Se distingue esa
**entrega docente de la API** del cierre de un incremento desarrollado y
evaluado por un grupo.

Referencias: [alcance y condiciones de entrega](alcance.md#condición-de-entrega-y-cierre),
[trazabilidad](trazabilidad.md), [matriz de pruebas](verificacion/matriz-cobertura.md)
y [plan de ciclos](../../requirements/plan-ciclos.md).

## Revisión de condiciones

| Aspecto | Situación observada | Antes de entregar |
|---|---|---|
| Alcance y diseño | Alcance, decisiones, navegación y bocetos validados en los términos registrados; modelos comunes y contratos disponibles. | Revisar la versión que se facilitará y mantener explícito que los bocetos no son una evaluación de uso. |
| API de ciclos 1 y 2 | Rutas, reglas y persistencia implementadas; el OpenAPI versionado coincide con el generado al realizar esta revisión. | Preparar una versión identificable y revisar que el paquete contiene código, dependencias, contrato e instrucciones coherentes. |
| Pruebas del servicio | Última ejecución registrada: 91 pruebas superadas, ninguna omitida, con MongoDB aislado; advertencia de deprecación de Starlette. `P2-17` mantiene un límite de cliente. | Repetir y registrar la batería sobre la versión concreta que se vaya a distribuir, indicando entorno y omisiones. No inferir aceptación integral de criterios de cliente. |
| Regresión de cliente C1 | `P2-04` registra una ejecución web reproducible contra la API ampliada, incluida una muestra a 360 × 800. | Identificar las versiones distribuidas y conservar evidencias; no presentar el resultado como prueba Android o evaluación con personas usuarias. |
| Inicialización y datos | Compose e instrucciones disponibles; las pruebas han usado bases vacías aisladas y han verificado el reinicio del proceso de API. `C2-DIS-04` excluye migrar los datos anteriores. | Comprobar el arranque desde una instalación limpia o paquete candidato. Explicar claramente la ausencia de migración y que no se debe limpiar una base existente sin identificación y confirmación. |
| Documentación de uso | README del [servicio](../../../dev/backend/data-service/README.md), [cliente](../../../dev/clients/flutter/README.md), [Compose](../../../dev/deploy/compose/README.md) y [`dev/`](../../../dev/README.md) disponibles. | Revisar desde un entorno limpio los comandos, puertos y zona horaria. El [README raíz](../../../README.md) aún presenta la implementación como referencia de ciclo 1 y la [guía de desarrollo](../../../docs/guides/development.md) se centra en C1; aclarar el alcance de la API C2 en la documentación docente de entrega. |
| Evidencias y versión | Existen resultados, JSON y capturas locales. Los cambios siguen sin commit; los registros `api.log`, `web.log` y `flutter-build.log` de `P2-04` coinciden con la regla `*.log` de `.gitignore` y no se incorporarían automáticamente a Git. | Decidir qué evidencias se distribuirán y cómo conservar los registros necesarios sin incluir secretos. Identificar la revisión entregada y comprobar que las referencias funcionen en el paquete real. No se ejecuta ningún commit ni push por esta revisión. |
| Actividad y entregables | La entrega obligatoria C1 y los incrementos opcionales C2/C3 figuran en el plan. El [enunciado disponible](../../../docs/students/enunciado.md) corresponde a la actividad 1, no a la actividad de cierre. | Acordar qué recibe el alumnado —documentación, API y, en su caso, cliente o esqueleto— y redactar enunciado de cierre, entregables, evidencias y rúbrica. |
| Cliente C2 y resultado incierto | `P2-17` es parcial para la reacción del cliente; `P2-18` y `P2-19` esperan un cliente C2. La API no ofrece claves de idempotencia. | Entregar instrucciones que permitan al alumnado tratar respuestas inciertas y comprobar sus clientes. No es necesario desarrollar ahora un cliente de referencia C2, pero sus criterios no se consideran verificados. |

## Cuestiones para decisión

1. **Contenido de la distribución:** seleccionar los artefactos y decidir si
   se entrega el cliente de ciclo 1 completo, un esqueleto u otra combinación.
2. **Identificación y evidencias:** decidir cuándo fijar la revisión de entrega
   y cómo incluir o resumir los registros actualmente ignorados. La copia local
   del plan en `plan/` también está excluida de Git y no debe suponerse incluida.
3. **Cuestiones de contrato:** decidir si límites de longitud, forma pública
   exacta de identificadores y paginación necesitan concretarse antes de la
   entrega o se documentan como límites de esta versión. Los empates de citas no
   tienen orden relativo garantizado.
4. **Condiciones de aceptación docente:** revisar el resultado de una prueba de
   instalación limpia y decidir expresamente si el servicio puede facilitarse,
   con sus límites, antes de publicar o distribuir el material.

No se han ejecutado pruebas nuevas para esta revisión, salvo la comparación local
del OpenAPI versionado con el generado. Los resultados de las pruebas existentes
son los recogidos en sus evidencias y están sujetos a sus límites.
