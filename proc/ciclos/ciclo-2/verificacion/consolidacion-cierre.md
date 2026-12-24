# Ciclo 2: consolidación y propuesta de cierre

| Campo | Estado |
|---|---|
| Propósito | Presentar las evidencias y sus límites para una decisión del promotor. |
| Decisión | El promotor confirmó el cierre con límites expresos; véase el [acta](../acta-cierre.md). |
| Fuentes | [Alcance](../alcance.md), [plan de ciclos](../../../requirements/plan-ciclos.md), [matriz de pruebas](matriz-cobertura.md) y [trazabilidad](../trazabilidad.md). |
| Versión | Cambios locales sin commit; no se dispone de una revisión íntegra e inmutable asociada a todas las comprobaciones. |

## Evidencia disponible

- **Implementación:** existe un prototipo Flutter con tareas del ciclo 1,
  citas, objetivos y asociaciones, conectado al servicio. Los
  [README del cliente](../../../../dev/clients/flutter/README.md) y
  [servicio](../../../../dev/backend/data-service/README.md) contienen
  instrucciones de ejecución. No se ha revisado una instalación limpia de
  un paquete de entrega.
- **Servicio:** la última ejecución documentada sobre código local registró
  [91 pruebas superadas](resultados-perdida-respuesta.md), con MongoDB
  aislado y una advertencia de deprecación. La
  [regresión web C1](resultados-regresion-cliente-c1-reproducible.md) se
  ejecutó contra el servicio ampliado; no prueba Android.
- **Cliente:** la batería habitual registró 30 pruebas superadas con HTTP
  simulado y dos omitidas por requerir configuración aislada; ambas se han
  ejecutado por separado con servicio real. El análisis Flutter no señaló
  incidencias. Las ejecuciones controladas comprobaron
  [recuperación tras reconstruir widgets](resultados-cliente-c2-servicio-real.md)
  y [una respuesta de creación perdida y recarga tras interrupción](resultados-cliente-c2-fallos-reales.md).
- **Revisión funcional y de uso:** el promotor declaró superada la
  [revisión global propuesta](resultados-revision-promotor-cliente-c2.md),
  que incluía recorridos funcionales, reapertura, prueba móvil y valoración de
  claridad y facilidad de uso. No se dispone de resultados individuales,
  capturas por caso ni de una identificación íntegra de la versión evaluada.
  La composición de objetivos fue valorada anteriormente como adecuada.

## Criterios del incremento

La columna de revisión funcional indica el alcance de la **declaración global**
del promotor, no un registro individual de ejecución ni una aceptación que ya
se haya acordado. La prueba técnica aporta evidencia complementaria y acotada.

| Criterio | Evidencia y límites |
|---|---|
| `C2-AC-01` Crear y recuperar cita | Incluido en la revisión global; `P2-05`, `P2-09` y `P2-16` comprueban variantes de servicio. |
| `C2-AC-02` Validar cita | Incluido en la revisión global; `P2-06`–`P2-08` comprueban validaciones y zonas en servicio. |
| `C2-AC-03` Ordenar citas y excluirlas de matriz | Incluido en la revisión global; `P2-02`, `P2-10` y la comprobación de widgets con servicio real aportan evidencia técnica. |
| `C2-AC-04` Distinguir pendientes y estado vacío | Incluido en la revisión global; las consultas y estados de pantalla tienen pruebas acotadas, incluida interrupción de consulta. |
| `C2-AC-05` Gestionar objetivos | Incluido en la revisión global y en la valoración anterior de la interfaz; `P2-11`, `P2-12` y pruebas de widgets aportan cobertura técnica. |
| `C2-AC-06` Objetivos de un nivel | La revisión global incluía gestión de objetivos; `P2-12` comprueba el rechazo de campos de jerarquía en API. No se dispone de un resultado individual del criterio. |
| `C2-AC-07` Asociación de tarea | Incluida en la revisión global; `P2-13`, `P2-14` y pruebas de widgets comprueban selección, cambio y desvinculación en escenarios acotados. |
| `C2-AC-08` Asociación de cita | Incluida en la revisión global; `P2-13`, `P2-14` y pruebas de widgets comprueban escenarios acotados. |
| `C2-AC-09` Reapertura y recuperación | Incluida en la revisión global; `P2-16` reinicia la API y una prueba reconstruye widgets con servicio real. No hay registro individual de la reapertura manual. |
| `C2-AC-10` Regresión C1 | Incluida en la revisión global; `P2-01`–`P2-04` aportan evidencia adicional de API y del cliente C1 web anterior. |
| `C2-AC-11` Recorridos a 360 × 800 | Incluidos en la revisión global; hay pruebas de widgets a esa superficie. No se conservaron mediciones o capturas individuales de todos los controles C2. |

## Condiciones y límites presentados para la decisión

La sección conserva los puntos presentados antes de la decisión; el promotor
aceptó los límites y confirmó el cierre según el [acta](../acta-cierre.md).

1. **Aceptación funcional:** el promotor ha comunicado una superación global,
   pero aún no ha decidido expresamente si acepta esa declaración como evidencia
   suficiente de los criterios seleccionados, pese a la falta de registros por caso.
2. **Evaluación de uso:** existe la valoración del promotor, pero no se ha
   documentado evaluación con personas usuarias o representantes adecuados.
   Corresponde decidir si realizarla o, de forma análoga a la decisión tomada
   en C1, aceptar expresamente esa limitación para este cierre. No se declara
   satisfecho `RNF-008`.
3. **Pruebas parciales:** `P2-17`, `P2-18` y `P2-19` continúan parciales en la
   [matriz](matriz-cobertura.md). Las pruebas controladas de fallo usan widgets,
   no navegador o Android; la declaración manual no tiene registros por caso.
   Aceptar esos límites para el cierre es distinto de convertirlos en pruebas
   cubiertas o afirmar que se han ejecutado variantes no registradas.
4. **Identificación de la versión:** no hay commit ni instantánea íntegra
   asociada a todas las evidencias. Los JSON incluyen algunas huellas, pero no
   sustituyen esa identificación. No se ha realizado commit ni push.
5. **Alcance del cierre:** un eventual cierre solo abarcaría C2. No acredita
   tareas `DEADLINE`, ciclo 3, MVP completo, recuperación por cuenta
   (`RNF-005`), cobertura completa de `RNF-001` ni `RNF-008`.

La preparación de la entrega al alumnado sigue omitida por decisión del
promotor; no se propone reabrirla en esta revisión.

## Propuesta para el promotor

Elegir entre:

- **Completar evidencia antes del cierre:** identificar la versión, registrar
  los recorridos y condiciones que se consideren necesarios y evaluar el uso
  con participantes adecuados.
- **Considerar un cierre con límites expresos:** si el promotor acepta la
  declaración funcional global y la valoración de uso disponible como
  suficientes para esta actividad, y acepta expresamente sus limitaciones y
  las de las pruebas, registrar esa decisión sin alterar los resultados ni
  declarar cumplidos requisitos ajenos al alcance.

El promotor confirmó la segunda opción. La decisión y sus límites se recogen en
el [acta de cierre](../acta-cierre.md); no altera los resultados registrados ni
convierte las pruebas parciales en completas.
