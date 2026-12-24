# Ciclo 2: matriz de cobertura de pruebas

| Campo | Valor |
|---|---|
| Estado | Revisión documental de cobertura; pendiente de completar los huecos identificados |
| Plan revisado | [Plan de pruebas `P2-01`–`P2-19`](plan-pruebas.md) |
| Evidencia principal | [Ejecución del servicio: 68 pruebas](resultados-citas.md), 2026-12-24 |
| Revisión del código | Archivos locales sin commit; no existe una revisión inmutable asociada a la ejecución registrada. |

Esta matriz contrasta los casos del plan con el código de pruebas y las
evidencias disponibles. La revisión inicial se basó en la batería registrada de
68 pruebas con MongoDB aislado, sin un informe detallado por caso ni un commit
íntegro asociado. Posteriormente se añadió una ejecución reproducible para
`P2-04`, una [batería de 87 pruebas](resultados-cobertura-servicio.md), una
[batería de 90 pruebas](resultados-concurrencia-reinicio.md) y una
[prueba de pérdida de respuesta con 91 pruebas](resultados-perdida-respuesta.md).
La revisión sigue conteniendo cambios sin commit y requiere consolidación.

## Interpretación

- **Cubierto:** el conjunto de pruebas identificado comprueba los resultados y
  niveles indicados en el caso para los datos concretos descritos. No significa
  cobertura exhaustiva de todas las entradas.
- **Parcial:** hay pruebas pertinentes, pero falta al menos una variante, nivel
  o resultado expresamente previsto.
- **Pendiente:** no hay evidencia suficiente del recorrido requerido.

Un estado de cobertura de API **no equivale a satisfacer un criterio funcional**
que también requiera un cliente, interacción móvil o evaluación de uso.
`C2-AC` sigue sujeto a las comprobaciones y evidencias de su alcance.

## Matriz

Las referencias abreviadas de la columna «Pruebas» apuntan a estos archivos:

- **I**: [`tests/integration/test_database.py`](../../../../dev/backend/data-service/tests/integration/test_database.py).
- **A**: [`tests/unit/test_appointments.py`](../../../../dev/backend/data-service/tests/unit/test_appointments.py).
- **T**: [`tests/unit/test_appointment_time.py`](../../../../dev/backend/data-service/tests/unit/test_appointment_time.py).
- **O**: [`tests/unit/test_objectives.py`](../../../../dev/backend/data-service/tests/unit/test_objectives.py).
- **R**: [`tests/unit/test_task_objective.py`](../../../../dev/backend/data-service/tests/unit/test_task_objective.py).
- **K**: [`tests/unit/test_task_types.py`](../../../../dev/backend/data-service/tests/unit/test_task_types.py).
- **G**: [`tests/integration/test_cycle2_coverage.py`](../../../../dev/backend/data-service/tests/integration/test_cycle2_coverage.py).
- **L**: [`tests/integration/test_controlled_lifecycle.py`](../../../../dev/backend/data-service/tests/integration/test_controlled_lifecycle.py).
- **W**: [`test/widget_test.dart`](../../../../dev/clients/flutter/test/widget_test.dart), con HTTP simulado.

| Caso | Estado | Pruebas y evidencia identificadas | Pendiente o límite |
|---|---|---|---|
| `P2-01` | Cubierto | **I:** `test_create_and_retrieve_task`, `test_complete_task_persists_and_is_idempotent`; **G:** `test_task_classification_and_completion_preserve_exact_cycle1_response`. | El cliente Flutter real se comprueba por separado en `P2-04`. |
| `P2-02` | Cubierto | **I:** `test_appointments_time_order_associations_and_task_isolation` crea ambos tipos y comprueba la lista de tareas y la lista ordenada de citas. | No acredita presentación en pantalla ni matriz de un cliente C2. |
| `P2-03` | Cubierto | **G:** `test_all_cross_type_routes_reject_without_changing_either_item` comprueba rutas individuales, clasificación, finalización y asociaciones cruzadas, códigos `404` y conservación de ambos documentos. | La prueba utiliza ejemplos concretos de cada tipo. |
| `P2-04` | Cubierto | [Regresión web reproducible del cliente C1 real](resultados-regresion-cliente-c1-reproducible.md): variantes de `C1-AC-01`–`08`, reapertura y seis estados a 360 × 800 frente a API y MongoDB aislados. | Cobertura de los recorridos y datos de prueba web registrados; no acredita Android, todas las combinaciones de contenido ni evaluación de uso. La revisión contiene cambios sin commit. |
| `P2-05` | Cubierto | **A:** `test_create_uses_original_zone_and_objective_without_changing_response_contract`; **I:** `test_appointments_time_order_associations_and_task_isolation` crea una cita con descripción y objetivo y otra sin ambos; comprueba el instante de Madrid y recuperación. | Las variantes se comprueban con ejemplos concretos, no con todas las zonas. |
| `P2-06` | Cubierto | **A:** `test_invalid_appointment_is_not_created`, `test_required_fields_omitted_or_null_are_rejected_without_write` y `test_invalid_local_format_is_rejected_by_http_without_write`. | La ausencia de escritura se comprueba con repositorio simulado. |
| `P2-07` | Cubierto | **T:** `test_daylight_saving_gap_and_overlap`; **A:** `test_invalid_appointment_is_not_created`; **I:** `test_appointments_time_order_associations_and_task_isolation` comprueba ambos códigos y que no se insertan documentos. | Verificado con los dos ejemplos de `Europe/Madrid`, no con todas las transiciones IANA. |
| `P2-08` | Cubierto | **G:** `test_zone_change_and_invalid_configuration_leave_tasks_working` consulta Madrid, cambia a UTC, rechaza la zona anterior y comprueba tareas con zona ausente o inválida y MongoDB real. | Se cambia la configuración recreando la aplicación, como corresponde a la configuración al arrancar. |
| `P2-09` | Cubierto | **A:** `test_zone_snapshot_is_used_when_configuration_changes_during_creation`; **L:** `test_appointment_zone_snapshot_survives_controlled_change_with_mongodb` comprueba la referencia capturada y su persistencia real. | El cambio durante la petición es artificial: la configuración normal se lee al arrancar y no se ha añadido recarga dinámica. |
| `P2-10` | Cubierto | **I:** `test_appointments_time_order_associations_and_task_isolation`; **G:** `test_appointments_sort_by_instant_when_local_order_is_opposite` distingue el orden local del orden UTC y verifica la zona original. | No se garantiza el orden relativo entre instantes iguales. |
| `P2-11` | Cubierto | **O:** `test_create_and_partial_update`, `test_list_not_found_and_database_error`; **I:** `test_objectives_persist_allow_duplicate_names_and_partial_updates`. | La modificación conjunta se comprueba con repositorio simulado; la persistencia se comprueba mediante cambios parciales separados. |
| `P2-12` | Cubierto | **O:** `test_invalid_create_does_not_write`, `test_invalid_update_does_not_write` y `test_openapi_documents_nonempty_nonnullable_patch`. | No se han definido límites de longitud ni otras validaciones todavía pendientes de decisión. |
| `P2-13` | Cubierto | **R** e **I** comprueban asociación, cambio y desvinculación; **G:** `test_unlink_persists_without_deleting_task_appointment_or_objective` verifica conservación de los elementos y desvinculación tras reconexión. | La reconexión recrea el cliente de prueba, no el proceso completo del servicio. |
| `P2-14` | Cubierto | **R:** `test_invalid_or_missing_association_preserves_previous_value`, `test_create_with_objective_and_missing_objective`; **A:** `test_association_missing_and_invalid_input`, `test_unavailable_zone_or_nonexistent_objective_does_not_create`; **I:** pruebas de asociaciones de tarea y cita comprueban rechazo y conservación de la relación anterior. | La recuperación ante una respuesta perdida sigue siendo un asunto de cliente, no una prueba de rechazo de API. |
| `P2-15` | Cubierto | **I:** consultas reflejan valores actuales; **L:** `test_concurrent_objective_updates_follow_write_order_not_response_order` fuerza dos escrituras y respuestas en orden distinto. | Se comprueba una intercalación controlada, no todas las posibles. |
| `P2-16` | Cubierto | **L:** `test_new_data_survives_actual_api_process_restart` crea los datos y relaciones, detiene y vuelve a arrancar la API y comprueba su recuperación y tipos. | MongoDB permanece activo; no se prueban reinicio de MongoDB ni recuperación del anfitrión. La preparación de la entrega debe documentarse aparte. |
| `P2-17` | Parcial | **L:** pérdida real de respuesta a nivel de servicio; [prueba de cliente con intermediario](resultados-cliente-c2-fallos-reales.md): la API responde `201`, se descarta la respuesta y el widget muestra incertidumbre sin reenvío. | Escenario controlado de creación de cita en widgets, no en navegador o Android; no demuestra idempotencia ni cubre todas las operaciones. |
| `P2-18` | Parcial | [Widgets con servicio real](resultados-cliente-c2-servicio-real.md): recuperación tras reconstruir el cliente. [Interrupción controlada](resultados-cliente-c2-fallos-reales.md): error de consulta y recarga exitosa. El promotor declara superada la [revisión global propuesta](resultados-revision-promotor-cliente-c2.md), incluida reapertura. | No hay registros individuales de la revisión y las pruebas controladas se ejecutaron con widgets, no con una aplicación web o Android real. |
| `P2-19` | Parcial | El promotor declara superada la [revisión global propuesta](resultados-revision-promotor-cliente-c2.md), incluidos los recorridos móviles a 360 × 800; también hay pruebas de widgets a ese tamaño. | No se dispone de registros individuales de controles o recorridos; no acredita accesibilidad integral ni evaluación con participantes representativos. |

## Prioridades propuestas

1. **Resultados inciertos (`P2-17`):** conservar los límites de la prueba de
   pérdida real con widgets y de su escenario de creación de cita.
2. **Consolidación:** fijar una revisión identificable, registrar resultados y
   omisiones y elaborar la trazabilidad entre criterios, implementación y
   pruebas, sin presentar pruebas de API como aceptación integral de cliente.
3. **Cliente C2 (`P2-18`–`P2-19`):** completar las comprobaciones del cliente
   de referencia ya implementado, incluidos reconexión, reapertura de aplicación
   y recorridos móviles, con evidencias identificables.

Los huecos de prueba identificados no son, por sí solos, defectos demostrados.
Si una prueba revela un fallo, debe registrarse y corregirse antes de declarar
superada la comprobación correspondiente.
