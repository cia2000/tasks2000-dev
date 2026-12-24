# Acta de cierre — ciclo 2

| Campo | Valor |
|---|---|
| Estado | Ciclo 2 cerrado por decisión del promotor, con los límites expresos de esta acta. |
| Fecha de la decisión | 2026-12-24 |
| Alcance | Incremento opcional del ciclo 2, posterior al ciclo 1 y anterior al MVP completo. |
| Decisión | El promotor confirma el cierre y acepta como suficientes para esta actividad su declaración funcional global y su valoración de uso, con las limitaciones señaladas. |

## Base del cierre

El cliente Flutter de referencia y el servicio implementan las capacidades
seleccionadas de tareas ordinarias, citas pendientes de inicio fijo, objetivos
de un nivel y asociaciones opcionales. La
[consolidación](verificacion/consolidacion-cierre.md) reúne los criterios y
evidencias disponibles.

El promotor comunicó que las pruebas propuestas para el cliente C2 se habían
superado satisfactoriamente. La
[declaración registrada](verificacion/resultados-revision-promotor-cliente-c2.md)
es global: no se dispone de condiciones, resultados ni capturas individuales
para cada criterio. El promotor acepta expresamente esa declaración como
suficiente para la aceptación funcional de esta actividad.

La valoración de uso disponible procede del promotor, quien consideró adecuada
la composición de la interfaz de objetivos y declaró superada la revisión
propuesta del cliente, incluida una valoración de claridad y facilidad de uso.
El promotor acepta esta evidencia como suficiente para esta actividad, **sin
que conste una evaluación con personas usuarias o representantes cuya
adecuación o representatividad esté acreditada**. No se afirma que se haya
evaluado con usuarios finales.

## Límites aceptados

- Los casos `P2-17`, `P2-18` y `P2-19` permanecen **parciales** en la
  [matriz de cobertura](verificacion/matriz-cobertura.md). Las pruebas de
  interrupción y respuesta perdida con servicio real se realizaron mediante
  widgets, en escenarios acotados, no en navegador o Android. El cierre no
  convierte esas pruebas en completas ni acredita variantes no registradas.
- Las evidencias corresponden a cambios locales sin commit; no existe una
  revisión íntegra e inmutable asociada a todas las comprobaciones. Algunas
  fuentes disponen de huellas registradas. No se ha ejecutado commit ni push.
- No se declara satisfecho `RNF-008`, ni la cobertura completa de `RNF-001` o
  la recuperación por cuenta de `RNF-005`.
- El cierre no incorpora tareas `DEADLINE`, duración, conversión, clasificación
  automática ni otras capacidades excluidas del [alcance](alcance.md). Tampoco
  declara completo el ciclo 3 o el MVP.
- La inicialización acordada parte de una base vacía, sin migración de datos
  anteriores. No se ha limpiado la base de desarrollo.

## Artefactos y acciones posteriores

- [Alcance y criterios](alcance.md), [modelo arquitectónico común](../../architecture/modelo-arquitectonico.md)
  y [vista del ciclo](architecture/arquitectura.md).
- [Consolidación de evidencias](verificacion/consolidacion-cierre.md),
  [matriz de cobertura](verificacion/matriz-cobertura.md) y
  [revisión del promotor](verificacion/resultados-revision-promotor-cliente-c2.md).
- Identificar una versión íntegra, completar registros y evaluar el uso con
  participantes adecuados siguen siendo mejoras posibles; el cierre no afirma
  que se hayan realizado.

La preparación de la entrega al alumnado permanece omitida por el momento.
El ciclo 3 queda como ampliación opcional del alumnado, sin apoyo específico ni
algoritmo proporcionados por el profesorado, según el
[plan de ciclos](../../requirements/plan-ciclos.md).
