# traceability.matrix.md

## Metadatos

| Campo | Valor |
|---|---|
| Proyecto | Cliente IRC Web |
| Version | v1.7 |
| Estado | validado |
| Responsable | Equipo de desarrollo |
| Fecha | 2026-08-26 |

## Proposito

Mantener trazabilidad entre necesidades, requisitos, modelos, decisiones, codigo, pruebas y evidencias.

## Matriz principal historica

| Requisito | Origen | Ciclo | Funcionalidad | Interfaz | Dominio/Entidad | Servicio/Componente | Implementacion | Prueba | Evidencia | Estado |
|---|---|---|---|---|---|---|---|---|---|---|
| `REQ-001` | `OBJ-002`, vision/alcance inicial, `Q-003`, `Q-004` | `cycle-001` | `CDU-001`, `FLOW-002` | `xC002`, `xH001`, `xE004` a `xE009` | `DOM-001`, `DOM-004`, `ENT-001`, `ENT-002`, `ENT-003`, `ENT-004` | `CAP-001`, `SRV-001`, `SRV-004`, `DU-001`, `DU-002` | `TASK-004`, `TASK-006`, `prototype/` | `TEST-FUNC-001`, `TEST-QUAL-003` | `EVI-001`, `EVI-004`, `EVI-005` | aceptado |
| `REQ-002` | `OBJ-003`, `RES-003`, `Q-001`, `Q-002` | `cycle-001` | `CDU-001`, `FLOW-002` | `xE002`, `xE004`, `xE009`, `xE010` | `DOM-002`, `DOM-003`, `ENT-002`, `ENT-006`, `ENT-007` | `CAP-002`, `SRV-002`, `SRV-003`, `SRV-005`, `DU-002`, `DU-003`, `ADR-001` | `TASK-003`, `TASK-005`, `TASK-007`, `prototype/` | `TEST-FUNC-002`, `TEST-FUNC-011`, `TEST-OPS-003` | `EVI-001`, `EVI-002`, `EVI-003` | aceptado_con_limitaciones |
| `REQ-003` | vision/alcance inicial | `cycle-001` | `CDU-004`, `FLOW-005` | `xE002`, `xE003`, `xC005` | `DOM-002`, `ENT-006`, `ENT-007` | `CAP-006`, `SRV-002`, `DU-002` | `TASK-003`, `TASK-005`, `TASK-006`, `prototype/` | `TEST-FUNC-009`, `TEST-OPS-005` | `EVI-002` | aceptado |
| `REQ-004` | `OBJ-002`, vision/objetivos | `cycle-001` | `CDU-001`, `FLOW-002` | `xE007`, `xE010` | `DOM-002`, `DOM-003`, `ENT-001`, `ENT-003`, `ENT-006` | `CAP-003`, `SRV-002`, `SRV-003`, `DU-002`, `DU-003` | `TASK-004`, `TASK-005`, `TASK-006`, `prototype/` | `TEST-FUNC-002`, `TEST-FUNC-003` | `EVI-002`, `EVI-004` | aceptado_con_limitaciones |
| `REQ-005` | `OBJ-004`, vision/alcance inicial, `Q-006`, Usuario 2026-08-24 | `cycle-001`; `cycle-002` | `CDU-001`, `CDU-002`, `CDU-007`, `FLOW-003`, `FLOW-009` | `xC002`, `xH001`, `xE004` a `xE009`, `xE012`, `xC005` | `DOM-002`, `DOM-003`, `ENT-004`, `ENT-006` | `CAP-004`, `SRV-002`, `SRV-003`, `SRV-005`, `DU-002`, `DU-003` | `TASK-004`, `TASK-005`, `TASK-006`, `prototype/` | `TEST-FUNC-004`, `TEST-FUNC-005`, `TEST-FUNC-022` | `UIFIX-032`, `UIFIX-033`, `cycle-002/07-validation/validation.report.md` | validado |
| `REQ-006` | `OBJ-006`, vision/alcance inicial | `cycle-001` | `CDU-001`, `CDU-002`, `CDU-004`, `FLOW-004`, `FLOW-005` | `xE002`, `xE010`, `xE012`, `xC005` | `DOM-001`, `DOM-002`, `ENT-004`, `ENT-006`, `ENT-007` | `CAP-004`, `CAP-006`, `SRV-001`, `SRV-002`, `DU-001`, `DU-002` | `TASK-003`, `TASK-006`, `prototype/` | `TEST-FUNC-002`, `TEST-FUNC-004`, `TEST-FUNC-009`, `TEST-FUNC-010`, `TEST-QUAL-002` | `EVI-002`, `EVI-004`, `EVI-005` | aceptado_con_limitaciones |
| `REQ-007` | `OBJ-005`, vision/objetivos | `cycle-001` | `CDU-003`, `FLOW-003` | `xH002`, `xE013` | `DOM-001`, `DOM-003`, `ENT-004`, `ENT-005`, `ENT-006` | `CAP-005`, `SRV-001`, `SRV-003`, `SRV-005`, `DU-001`, `DU-002`, `DU-003`, `ADR-001` | `TASK-005`, `TASK-006`, `prototype/` | `TEST-FUNC-007`, `TEST-QUAL-005` | `EVI-003`, `EVI-004` | aceptado |
| `REQ-008` | `OBJ-005`, vision/objetivos, `Q-005` | `cycle-001` | `CDU-003`, `FLOW-003` | `xH003`, `xE013`, `xE014`, `xE015` | `DOM-001`, `DOM-003`, `ENT-004`, `ENT-005`, `ENT-006` | `CAP-005`, `SRV-001`, `SRV-002`, `SRV-003`, `SRV-005`, `DU-001`, `DU-002`, `DU-003`, `ADR-001` | `TASK-004`, `TASK-005`, `TASK-006`, `prototype/` | `TEST-FUNC-006`, `TEST-FUNC-008`, `TEST-QUAL-005` | `EVI-002`, `EVI-003`, `EVI-004` | aceptado_con_limitaciones |
| `REQ-009` | `RES-003`, `RES-006`, dudas iniciales | `cycle-001` | `CDU-001`, `CDU-002`, `CDU-003`, `CDU-004`, `FLOW-004` | `xE010`, `xE011`, `xE014`, `xE015` | `DOM-001`, `DOM-002`, `DOM-004`, `ENT-006`, `ENT-007` | `CAP-006`, `SRV-001`, `SRV-002`, `SRV-004`, `DU-001`, `DU-002`, `ADR-001` | `TASK-003`, `TASK-004`, `TASK-005`, `TASK-006`, `prototype/` | `TEST-FUNC-003`, `TEST-FUNC-008`, `TEST-FUNC-010`, `TEST-FUNC-011`, `TEST-QUAL-007` | `EVI-005` | aceptado_con_limitaciones |
| `REQ-010` | `RES-005`, vision/fuera de alcance | `cycle-001` | `CDU-001`, `CDU-004`, `FLOW-001` | `xC002`, `xE004` a `xE009` | `DOM-002`, `DOM-004`, `ENT-001`, `ENT-006` | `CAP-001`, `SRV-002`, `SRV-004`, `DU-002` | `TASK-004`, `TASK-006`, `TASK-009`, `prototype/` | `TEST-FUNC-001`, `TEST-QUAL-003` | `EVI-001`, `EVI-004` | aceptado |
| `RNF-001` | `RES-001`, `Q-009` | `cycle-001` | `FLOW-001` | `xV001` | `DOM-001` | `SRV-001`, `DU-001`, `PLT-002` | `TASK-001`, `TASK-006`, `TASK-008`, `prototype/` | `TEST-QUAL-001` | `EVI-004` | aceptado_con_limitaciones |
| `RNF-002` | `OBJ-006` | `cycle-001` | `CDU-004`, `FLOW-004` | `xV001`, `xC003`, `xE001`, `xE010`, `xE011` | `DOM-001`, `ENT-007` | `CAP-006`, `SRV-001`, `DU-001` | `TASK-006`, `TASK-009`, `prototype/` | `TEST-QUAL-002`, `TEST-QUAL-007` | `EVI-004`, `EVI-005` | aceptado |
| `RNF-003` | `RES-006`, `Q-004`, `Q-010` | `cycle-001` | `CDU-001`, `CDU-004` | `xC002`, `xE006` | `DOM-004`, `ENT-001`, `ENT-002`, `ENT-006` | `CAP-007`, `SRV-004`, `SRV-005`, `DU-002`, `DU-003`, `ADR-001` | `TASK-004`, `TASK-005`, `TASK-007`, `TASK-009`, `prototype/` | `TEST-FUNC-001`, `TEST-FUNC-002`, `TEST-QUAL-003`, `TEST-QUAL-004`, `TEST-QUAL-007` | `EVI-001`, `EVI-002`, `EVI-005` | aceptado_con_limitaciones |
| `RNF-004` | `OBJ-007`, `RES-007` | `cycle-001` | criterio tecnico de mantenibilidad | n/a | `DOM-004` | `SRV-004`, `DU-002` | `TASK-001`, `TASK-002`, `TASK-003`, `TASK-004`, `TASK-005`, `TASK-006`, `prototype/` | `TEST-QUAL-006` | `EVI-001`, `EVI-005` | aceptado |
| `RNF-005` | `OBJ-005`, `Q-001` | `cycle-001` | `CDU-003`, `FLOW-003` | `xH002`, `xH003`, `xE013` a `xE015` | `DOM-003`, `ENT-005`, `ENT-006` | `CAP-002`, `CAP-005`, `SRV-002`, `SRV-003`, `DU-001`, `DU-002`, `ADR-001` | `TASK-002`, `TASK-003`, `TASK-005`, `TASK-006`, `prototype/` | `TEST-FUNC-006`, `TEST-FUNC-007`, `TEST-QUAL-005` | `EVI-002`, `EVI-003`, `EVI-004` | aceptado |
| `RES-001` | vision/restricciones | `cycle-001` | `FLOW-001` | `xV001` | `DOM-001` | `SRV-001`, `DU-001`, `PLT-002` | `TASK-001`, `TASK-006`, `TASK-008`, `prototype/` | `TEST-QUAL-001` | `EVI-004` | aceptado_con_limitaciones |
| `RES-002` | vision/restricciones | `cycle-001` | `CDU-002`, `CDU-003` | `xC004`, `xC005` | `DOM-002` | `CAP-004`, `SRV-002`, `DU-002`, `DU-003` | `TASK-004`, `TASK-005`, `TASK-006`, `prototype/` | `TEST-FUNC-004`, `TEST-FUNC-005` | `EVI-002`, `EVI-004` | aceptado |
| `RES-003` | vision/restricciones, `Q-001` | `cycle-001` | `CDU-001` | n/a | `DOM-003`, `ENT-002`, `ENT-006` | `CAP-002`, `SRV-003`, `DU-002`, `ADR-001` | `TASK-003`, `TASK-005`, `prototype/` | `TEST-FUNC-002`, `TEST-OPS-003` | `EVI-001`, `EVI-002`, `EVI-003` | aceptado |
| `RES-004` | vision/restricciones | `cycle-001` | `FLOW-001` | `xV001` | `DOM-001` | `SRV-001`, `DU-001` | `TASK-006`, `TASK-009`, `prototype/` | `TEST-QUAL-001`, `TEST-QUAL-003` | `EVI-001`, `EVI-004` | aceptado |
| `RES-005` | vision/restricciones | `cycle-001` | `CDU-001`, `CDU-004` | `xC002` | `DOM-004`, `ENT-001`, `ENT-006` | `SRV-004`, `DU-002`, `OP-001` | `TASK-004`, `TASK-006`, `TASK-009`, `prototype/` | `TEST-FUNC-001`, `TEST-QUAL-003` | `EVI-001`, `EVI-004` | aceptado |
| `RES-006` | vision/restricciones, `Q-001`, `Q-004` | `cycle-001` | `CDU-001` | `xE006` | `DOM-003`, `DOM-004`, `ENT-002`, `ENT-006` | `CAP-007`, `SRV-003`, `SRV-005`, `DU-003`, `OP-003`, `ADR-001` | `TASK-005`, `TASK-007`, `TASK-008`, `prototype/` | `TEST-FUNC-002`, `TEST-QUAL-004`, `TEST-OPS-002`, `TEST-OPS-003` | `EVI-002` | aceptado |
| `RES-007` | vision/restricciones | `cycle-001` | criterio tecnico de extensibilidad | n/a | `DOM-004` | `SRV-004`, `DU-002`, `OP-002` | `TASK-001`, `TASK-008`, `TASK-009`, `prototype/` | `TEST-QUAL-006`, `TEST-OPS-004`, `TEST-OPS-006` | `EVI-001`, `EVI-005` | aceptado_con_limitaciones |
| `REQ-011` | `vision.cycle.2.md`: `NC-002-001`, `NC-002-002`, `CC-002-002`, `RN-002-005`; Usuario, 2026-08-24 | `cycle-002` | selector de herramientas de sesion | `xC006`, `xC009`, `xE022`, `xE023`, `xH001`, `xH004` | `ENT-006`, `ENT-008` | `prototype/client/src/` | `TASK-014`, `prototype/` | `TEST-FUNC-021`, `TEST-QUAL-012` | `UIFIX-032`, `UIFIX-033`, validacion visual 2026-08-25 | aceptado |
| `REQ-012` | `vision.cycle.2.md`: `NC-002-002`, `NC-002-003`, `RN-002-001` | `cycle-002` | `CDU-005`, `FLOW-006`, `FLOW-007` | herramienta `Canales` | `ENT-002`, `ENT-004`, `ENT-009` | Catalogo cliente y `IrcAdapter` | `TASK-014`, `prototype/` | `TEST-FUNC-012`, `TEST-FUNC-013`, `TEST-FUNC-021` | `cycle-002/07-validation/validation.report.md` | validado |
| `REQ-013` | `vision.cycle.2.md`: `NC-002-004`, `CC-002-004`, `RN-002-007` | `cycle-002` | `CDU-007`, `FLOW-009` | herramienta `Canales`, conversacion del canal | `ENT-004`, `ENT-006`, `ENT-008` | `SessionController`, `IrcAdapter`, `sessionState` | `prototype/` | `TEST-FUNC-019`, `TEST-FUNC-020`, `TEST-FUNC-022` | `cycle-002/07-validation/validation.report.md` | validado |
| `REQ-014` | `vision.cycle.2.md`: `NC-002-005`, `CC-002-001`, `RN-002-004` | `cycle-002` | `CDU-007`, `FLOW-009` | estado conectado sin canal activo, herramienta `Canales` | `ENT-006`, `ENT-007`, `ENT-008` | `SessionController`, `IrcAdapter`, `sessionState` | `prototype/` | `TEST-FUNC-022`, `TEST-FUNC-026` | `cycle-002/07-validation/validation.report.md` | validado |
| `REQ-015` | `vision.cycle.2.md`: `NC-002-006`, `RN-002-002`, `RN-002-003` | `cycle-002` | `CDU-005`, `FLOW-006` | herramienta `Canales` con actualizacion progresiva y refresco manual | `ENT-002`, `ENT-009` | Catalogo cliente y `IrcAdapter` | `prototype/` | `TEST-FUNC-012`, `TEST-FUNC-013`, `TEST-FUNC-023` | `cycle-002/07-validation/validation.report.md` | validado |
| `REQ-016` | Usuario, 2026-08-24; `Q-002-010` a `Q-002-016` | `cycle-002` | `CDU-006`, `FLOW-008` | herramienta `Canales`, carga `.txt`, reinicio y distincion automatico/manual | `ENT-002`, `ENT-004`, `ENT-006`, `ENT-009`, `ENT-010` | Catalogo local e importacion | `prototype/` | `TEST-FUNC-014` a `TEST-FUNC-018`, `TEST-QUAL-011` | `cycle-002/07-validation/validation.report.md` | validado |
| `RNF-006` | `vision.cycle.2.md`: `CC-002-002`, `RN-002-006` | `cycle-002` | `CDU-005` a `CDU-007` | zona de herramientas integrada con chat | `ENT-006`, `ENT-008` | `main.ts`, `render.ts` | `prototype/` | `TEST-QUAL-012` | `UIFIX-032`, `UIFIX-033` | validado |
| `RES-008`, `RES-009` | `vision.cycle.2.md`: `RN-002-001` a `RN-002-003` | `cycle-002` | `CDU-005`, `FLOW-006`, `FLOW-007` | herramienta `Canales` | `ENT-002`, `ENT-009` | Catalogo cliente y `IrcAdapter` | `prototype/` | `TEST-FUNC-012`, `TEST-FUNC-013`, POC `LIST` | `cycle-002/07-validation/validation.report.md` | validado |
| `RES-010` | `vision.cycle.2.md`: `RN-002-004`, `NC-002-005` | `cycle-002` | `CDU-007`, `FLOW-009` | estado de conexion, herramienta `Canales` | `ENT-006`, `ENT-007` | `SessionController`, `sessionState` | `prototype/` | `TEST-FUNC-022`, `TEST-FUNC-026` | `cycle-002/07-validation/validation.report.md` | validado |
| `RES-011` | `vision.cycle.2.md`: `RN-002-005` | `cycle-002` | `CDU-005` a `CDU-007` | selector de herramientas | `ENT-008` | `main.ts`, `render.ts` | `prototype/` | `TEST-FUNC-021`, `TEST-QUAL-012` | `UIFIX-032`, `UIFIX-033` | validado |
| `RES-012`, `RES-013` | `vision.cycle.2.md`: `RN-002-006`, `RN-002-007` | `cycle-002` | `CDU-007`, `FLOW-009` | vista desconectada, conversacion y herramienta `Canales` | `ENT-001`, `ENT-004`, `ENT-005`, `ENT-006` | `SessionController`, `IrcAdapter`, `render.ts` | `prototype/` | `TEST-FUNC-019`, `TEST-FUNC-020`, `TEST-FUNC-022`, `TEST-FUNC-026` | `cycle-002/07-validation/validation.report.md` | validado |
| `REQ-017` | `vision.cycle.3.md`: `NC-003-001`, `CC-003-001`; bocetos `AR-003-002`, `AR-003-003`; `Q-003-007` | `cycle-003` | `CDU-008`, `FLOW-010` | `xC009`, `xE024`, `xH005` | `ENT-004`, `ENT-006`, `ENT-008`, `ENT-013` | `SRV-001`, `ADR-005` | `main.ts`, `render.ts`, `sessionState.ts` | `TEST-FUNC-029` a `TEST-FUNC-031` | `EVI-001`, `EVI-003`, `EVI-004` | aceptado |
| `REQ-018` | `vision.cycle.3.md`: `NC-003-002`, `NC-003-003`, `CC-003-002`; `Q-003-001`, `Q-003-002`, `Q-003-005` | `cycle-003` | `CDU-008`, `FLOW-010` | `xE013`, `xH005` | `ENT-005`, `ENT-011`, `ENT-013` | `SRV-001`, `SRV-009`, `ADR-005` | `participants/relations.ts`, `main.ts`, `render.ts` | `TEST-FUNC-029` a `TEST-FUNC-031` | `EVI-001`, `EVI-003`, `EVI-004` | aceptado |
| `REQ-019` | `vision.cycle.3.md`: `NC-003-004`, `NC-003-005`, `RN-003-002`; `Q-003-001`, `Q-003-003`, `Q-003-006`; Usuario, 2026-08-25 | `cycle-003` | `CDU-009`, `FLOW-011` | `xH005`, `xE025`, `xE014` | `ENT-005`, `ENT-011`, `ENT-012`, `ENT-013` | `SRV-001`, `SRV-009`, `SRV-010`, `ADR-005`, `ADR-006` | `TEST-FUNC-035` | `07-validation/evidence/task-020-automated.md` | cita acumulativa desde participante | validado |
| `REQ-020` | `vision.cycle.3.md`: `NC-003-003`; `Q-003-004` | `cycle-003` | `CDU-009`, `FLOW-011` | `xH005` | `ENT-005`, `ENT-011`, `ENT-012`, `ENT-013` | `SRV-001`, `SRV-009`, `SRV-010`, `ADR-005`, `ADR-006` | `participants/relations.ts`, `participants/projection.ts` | `TEST-FUNC-032`, `TEST-FUNC-033`, `TEST-FUNC-035` | `EVI-001`, `EVI-003`, `EVI-004` | aceptado |
| `RNF-007` | `vision.cycle.3.md`: `NC-003-001`, `RN-003-003`; `AR-003-003` | `cycle-003` | `CDU-008`, `CDU-009` | `xC006`, `xC009`, `xE024`, `xH005` | `ENT-006`, `ENT-008`, `ENT-013` | `SRV-001`, `SRV-002`, `SRV-010`, `ADR-006` | `render.ts`, `styles.css` | `TEST-QUAL-020` a `TEST-QUAL-022` | `EVI-003`, `EVI-004` | aceptado |
| `RES-014` | `vision.cycle.3.md`: `RN-003-003`; cierre `cycle-002`; Usuario, 2026-08-25 | `cycle-003` | `CDU-008`, `CDU-009` | `xV001`, herramientas, conversacion, `xE025` y compositor | entidades vigentes | `SRV-001`, `SRV-002`, `SRV-003`, `ADR-006` | `TEST-FUNC-030`, `TEST-FUNC-034`, `TEST-FUNC-035` | `07-validation/evidence/task-020-automated.md` | excepciones separadas para `xE030` y `xE025` | validado |
| `RES-015` | `vision.cycle.3.md`: `RN-003-001`, `RN-003-002` | `cycle-003` | `CDU-009`, `FLOW-011` | herramienta `Usuarios`; sin modal privado | `ENT-011`, `ENT-012`, `ENT-013` | `SRV-001`, `SRV-009`, `SRV-010`, `ADR-005`, `ADR-006` | `participants/relations.ts`, `participants/projection.ts` | `TEST-FUNC-032`, `TEST-FUNC-033`, `TEST-FUNC-035` | `EVI-001`, `EVI-003`, `EVI-004` | aceptado |

## Trazabilidad de diseno detallado cycle-003

## Estado final cycle-003

| Requisitos | Implementacion final | Pruebas y evidencia | Estado |
|---|---|---|---|
| `REQ-017`, `REQ-018` | `main.ts`, `render.ts`, `sessionState.ts`, `participants/relations.ts` | `TEST-FUNC-029` a `TEST-FUNC-031`, `EVI-001`, `EVI-003`, `EVI-004` | aceptado |
| `REQ-019`, `REQ-020`, `RES-015` | `participants/relations.ts`, `participants/projection.ts`, `main.ts`, `render.ts` | `TEST-FUNC-032`, `TEST-FUNC-033`, `TEST-FUNC-035`, `EVI-001`, `EVI-003`, `EVI-004` | aceptado |
| `RNF-007`, `RES-014` | `render.ts`, `styles.css`, `ui.components.spec.md` | `TEST-QUAL-020`, `TEST-QUAL-022`, `EVI-003`, `EVI-004` | aceptado |

| Elemento | Requisitos | Componentes detallados | UI | Estado |
|---|---|---|---|---|
| Relaciones locales | `REQ-018` a `REQ-020`, `RES-015` | `SRV-009`, `MOD-015` a `MOD-019`, `FUN-003` | `xH005`, `xC010`, `xC011`, `xE025` a `xE029`, `xE030` | validado |
| Timeline derivado e integracion | `REQ-017`, `REQ-019`, `REQ-020`, `RNF-007`, `RES-014`, `RES-015` | `SRV-010`, `MOD-017` a `MOD-020`, `FUN-003` | `xE024`, `xH005`, `xE013`, `xE030` | validado |

## Trazabilidad de despliegue cycle-003

| Componentes | Unidades | Operacion | Estado |
|---|---|---|---|
| `SRV-001`, `SRV-009`, `SRV-010`, `MOD-015` a `MOD-020` | `DU-001` | `SMOKE-008` a `SMOKE-010`; `OP-008` a `OP-011` | validado |
| `SRV-002`, `SRV-003` | `DU-002`, `DU-003` | Conexion y chat existentes; `OP-010` | validado |

## Trazabilidad de pruebas cycle-003

| Requisitos | Pruebas | Estado |
|---|---|---|
| `REQ-017` a `REQ-020`, `RNF-007`, `RES-014`, `RES-015` | `TEST-FUNC-029` a `TEST-FUNC-035`, `TEST-QUAL-020` a `TEST-QUAL-022`, `TEST-OPS-011` a `TEST-OPS-013` | validado |

## Estado final de cycle-002

| Requisitos | Funcionalidad y UI | Implementacion | Pruebas y evidencia | Estado |
|---|---|---|---|---|
| `REQ-005`, `REQ-006`, `REQ-009`, `REQ-013`, `REQ-014`, `RES-010`, `RES-012`, `RES-013` | `CDU-007`; `xH001`, `xE021`, `xH002`, `xE012`, `xE013` | `SessionController`, `IrcAdapter`, `sessionState`, `main.ts`, `render.ts` | `TEST-FUNC-019`, `TEST-FUNC-020`, `TEST-FUNC-022`, `TEST-FUNC-026`; smoke de cambio de canal | validado |
| `REQ-011`, `REQ-012`, `REQ-015`, `RNF-006`, `RES-008`, `RES-009`, `RES-011` | `CDU-005`; `xC006`, `xC009`, `xE022`, `xE023`, `xH001`, `xH004`, `xE017` a `xE021` | Contratos WebSocket, catálogo cliente y `IrcAdapter` | `TEST-FUNC-012`, `TEST-FUNC-013`, `TEST-FUNC-021`, `TEST-FUNC-023`; POC `LIST`, `UIFIX-032`, `UIFIX-033` | validado |
| `REQ-016` | `CDU-006`; `xC007`, `xC008`, `xE017` a `xE021` | Catálogo local, importación y persistencia por servidor | `TEST-FUNC-014` a `TEST-FUNC-018`, `TEST-QUAL-011` | validado |

## Trazabilidad de preparacion de cycle-003

| Elemento | Origen | Requisito o decision candidata | Dominio | Estado |
|---|---|---|---|---|
| Herramienta `Usuarios` | `AR-003-001` a `AR-003-003` | `REQ-017`, `RNF-007` | `ENT-008`, `ENT-013` | validado |
| Seleccion y lista de participantes | `NC-003-002`, `NC-003-003`, `CC-003-002`; `Q-003-001`, `Q-003-002`, `Q-003-004`, `Q-003-005` | `REQ-018`, `REQ-020` | `ENT-005`, `ENT-011`, `ENT-012`, `ENT-013` | validado |
| Estados de relacion y filtro local | `NC-003-004`, `NC-003-005`, `RN-003-002`; `Q-003-001`, `Q-003-003`, `Q-003-006` | `REQ-019`, `RES-015` | `ENT-005`, `ENT-011`, `ENT-012` | validado |
| Preservacion del incremento | `RN-003-003`, capturas de `cycle-002`, `cycle.review.md` | `RES-014` | Entidades vigentes | validado |
| Conversaciones privadas | Nota fuente y bocetos `AR-004-001`, `AR-004-002` | `DIF-004`; POC previa a un ciclo posterior | No incorporado aun | diferido |

## Trazabilidad de preparacion de cycle-004

| Elemento | Origen | Requisito o decision candidata | Dominio | Estado |
|---|---|---|---|---|
| Envio y recepcion de `PRIVMSG` privado | `DIF-004`, fuente de vision, POC y decisiones del usuario 2026-08-25 | `REQ-021`, `Q-004-006`, `Q-004-007` | `ENT-006`, `ENT-014`, `ENT-015`, `BR-027` | aceptado_con_limitaciones |
| Historiales privados simultaneos y modal | Fuente de vision, bocetos y decisiones del usuario 2026-08-25 | `REQ-022`, `RNF-008`, `RES-016` | `ENT-014`, `ENT-015`, `BR-028` a `BR-030` | aceptado_con_limitaciones |
| Entrada privada no solicitada | Fuente de vision y decision del usuario 2026-08-25 | `REQ-021` | `ENT-011`, `ENT-013`, `ENT-014`, `BR-027` | diferido_por_entorno |
| Regresion de canal y `Usuarios` | Cierres de `cycle-003` | `RNF-008`, `RES-016` | `ENT-005`, `ENT-006`, `ENT-013`, `ENT-014` | aceptado_con_limitaciones |

## Cierre de cycle-004

| Elemento | Requisitos | Evidencias | Estado |
|---|---|---|---|
| Privados, modal y regresion de interfaz | `REQ-021`, `REQ-022`, `RNF-008`, `RES-016` | `cycles/cycle-004/07-validation/evidence.execution.md`, `validation.report.md`, `cycle.review.md` | aceptado_con_limitaciones |
| Entrada sin canal y baneo contextual | `REQ-021`, `REQ-022` | `VAL-LIM-004-001`, `VAL-LIM-004-002` | diferido_por_entorno |

## Trazabilidad de inicio de cycle-003

| Elemento | Alcance formal | Riesgos principales | Estado |
|---|---|---|---|
| `REQ-017` a `REQ-020`, `RNF-007`, `RES-014`, `RES-015` | `cycles/cycle-003/01-scope/cycle.scope.md`, `requirements.delta.md` | `RISK-003-001` a `RISK-003-006` | validado |
| Relaciones locales por servidor y canal | `DEP-003-001`, `DEP-003-002` | `RISK-003-001`, `RISK-003-002`, `RISK-003-004` | validado |
| Interaccion y herramienta `Usuarios` | `DEP-003-003`, `DEP-003-004` | `RISK-003-003`, `RISK-003-005` | validado |
| Flujos heredados y privadas diferidas | `RES-014`, `RES-015`, `DIF-004` | `RISK-003-006` | validado |

## Trazabilidad de reformulacion previa a cycle-002

| Requisito | Cambio | Origen | Dominio afectado | Estado |
|---|---|---|---|---|
| `Q-002-001` | La actualizacion progresiva de `Canales` no es obligatoria; el cliente debe soportarla si el servidor la entrega. | `validation.report.md` | `ENT-009`, `BR-013` | resuelta |
| `REQ-005` | Se amplia de entrada a canal inicial a entrada/cambio de canal durante una sesion conectada, manteniendo un unico canal activo y recuperando la ultima configuracion que alcanzo un canal. | `vision.cycle.2.md`: `NC-002-004`, `CC-002-003`, `CC-002-004`, `RN-002-007`; Usuario, 2026-08-24 | `ENT-004`, `ENT-006`, `BR-014`, `BR-015` | validado |
| `REQ-006` | Se separa estado de conexion con servidor y estado de pertenencia a canal. | `vision.cycle.2.md`: `RN-002-004`, `CA-002-007` | `ENT-006`, `ENT-007`, `BR-014` | validado |
| `REQ-009` | Se agregan errores de obtencion/listado/cambio de canal y fallo de canal inicial con conexion persistente si procede. | `vision.cycle.2.md`: `NC-002-005`, `Q-002-002`, `Q-002-003`; `validation.report.md` | `ENT-007`, `ENT-009`, `BR-010`, `BR-012` | validado |
| `VAL-LIM-001` | Limitacion aceptada incorporada como candidato de validacion: apodo duplicado, mensaje vacio, backend detenido, puerto IRC invalido y conflicto de puertos. | `validation.report.md`, `defects.md`, `acceptance.md`, `backlog.update.md` | n/a | diferido |
| `VAL-LIM-002` | Limitacion aceptada incorporada como candidato de validacion: evidencia separada en Chrome/Chromium y Firefox estables. | `validation.report.md`, `acceptance.md`, `backlog.update.md` | n/a | diferido |

## Trazabilidad funcional de cycle-002

| Requisitos | Casos de uso y flujos | Artefactos | Estado |
|---|---|---|---|
| `REQ-006`, `REQ-009`, `REQ-011`, `REQ-012`, `REQ-015`, `RNF-006`, `RES-008`, `RES-009`, `RES-011` | `CDU-005`, `FLOW-006`, `FLOW-007` | `cycles/cycle-002/02-functional/functional.spec.md`, `cycles/cycle-002/02-functional/use-cases/cdu-005-consultar-canales-automaticos.spec.md` | validado |
| `REQ-006`, `REQ-009`, `REQ-011`, `REQ-012`, `REQ-016`, `RNF-006`, `RES-008`, `RES-011` | `CDU-006`, `FLOW-008` | `cycles/cycle-002/02-functional/functional.spec.md`, `cycles/cycle-002/02-functional/use-cases/cdu-006-importar-canales-manuales.spec.md` | validado |
| `REQ-005`, `REQ-006`, `REQ-009`, `REQ-012` a `REQ-014`, `REQ-016`, `RES-010`, `RES-012`, `RES-013` | `CDU-007`, `FLOW-006`, `FLOW-009` | `cycles/cycle-002/02-functional/functional.spec.md`, `cycles/cycle-002/02-functional/use-cases/cdu-007-gestionar-canal-activo.spec.md` | validado |

## Trazabilidad de decisiones

| Decision | Requisitos afectados | Artefactos afectados | Consecuencias | Estado |
|---|---|---|---|---|
| `ADR-001` | `REQ-002`, `REQ-007`, `REQ-008`, `REQ-009`, `RNF-003`, `RNF-005`, `RES-003`, `RES-006`, `RES-007` | `cycles/cycle-001/03-design/decision.record.md`, arquitectura, despliegue, pruebas | Backend Node.js con WebSocket hacia navegador, `irc-framework` para conexion IRC desde backend e InspIRCd en Docker con TLS local. | formalizada_validada |
| `ADR-002` | `REQ-001` a `REQ-010`, `RNF-001` a `RNF-005`, `RES-001` a `RES-007` | `cycles/cycle-001/03-design/decision.record.md`, `cycles/cycle-001/06-implementation/implementation.plan.md`, prototipo | Monorepo Node/TypeScript con cliente Vite, backend `ws`, contratos compartidos y Docker Compose local. | formalizada_validada |
| `Q-002-010`, `Q-002-011` | `REQ-016`, `DIF-007` | `requirements.spec.md`, `requirements.backlog.md`, `entities.domain.spec.md`, alcance y trazabilidad de `cycle-002` | El fichero es `.txt` con un canal por linea; las listas manuales se conservan por servidor entre sesiones y se reinician manualmente. | resuelta |
| `Q-002-012` a `Q-002-016` | `REQ-012`, `REQ-015`, `REQ-016` | `requirements.spec.md`, `entities.domain.spec.md`, `cycle.scope.md` | Omitir entradas no importables e informar; combinar origenes en una entrada; agregar cargas posteriores; refrescar solo automaticos; aceptar prefijos IRC estandar. | resuelta |
| `Q-003-001` a `Q-003-007` | `REQ-017` a `REQ-020`, `RES-014` | `vision.cycle.3.md`, requisitos, backlog, dominio y preparacion de trazabilidad | Persistencia por servidor/canal; pulsacion solo agrega; baneo oculta historicos/futuros; eliminar restaura; identidad minima; favorito solo visual; herramienta habilitada con canal activo. | validada |

## Trazabilidad de arquitectura

| Elemento arquitectonico | Requisitos relacionados | Artefacto | Estado |
|---|---|---|---|
| Frontera y capacidades del sistema | `REQ-001` a `REQ-010`, `RNF-001` a `RNF-005`, `RES-001` a `RES-007` | `cycles/cycle-001/03-design/architecture/components.system.spec.md` | validado |
| Dominios de responsabilidad | `REQ-001` a `REQ-010`, `RNF-001` a `RNF-005`, `RES-001` a `RES-007` | `cycles/cycle-001/03-design/architecture/components.domains.spec.md` | validado |
| Servicios y contratos | `REQ-001` a `REQ-010`, `RNF-001` a `RNF-005`, `RES-001` a `RES-007` | `cycles/cycle-001/03-design/architecture/components.services.spec.md` | validado |
| `ADR-001` | `REQ-002`, `REQ-007`, `REQ-008`, `REQ-009`, `RNF-003`, `RNF-005`, `RES-003`, `RES-006`, `RES-007` | `cycles/cycle-001/03-design/decision.record.md` | validado |
| Arquitectura `cycle-002` | `REQ-005`, `REQ-006`, `REQ-009`, `REQ-011` a `REQ-016`, `RNF-006`, `RES-008` a `RES-013` | `cycles/cycle-002/03-design/architecture/components.system.spec.md`, `components.domains.spec.md`, `components.services.spec.md` | validado |
| `ADR-003` | `REQ-016`, `DIF-007` | `cycles/cycle-002/03-design/decision.record.md` | validado |
| `ADR-004` | `REQ-009`, `REQ-012`, `REQ-015`, `REQ-016`, `RES-008`, `RES-009` | `cycles/cycle-002/03-design/decision.record.md` | validado |

## Trazabilidad de diseno detallado

| Elemento detallado | Requisitos relacionados | Casos de uso | Artefacto | Estado |
|---|---|---|---|---|
| Interno `SRV-001` Cliente web IRC | `REQ-001`, `REQ-006`, `REQ-007`, `REQ-008`, `REQ-009`, `REQ-010`, `RNF-001`, `RNF-002`, `RNF-005` | `CDU-001` a `CDU-004` | `cycles/cycle-001/03-design/internal/srv-001-cliente-web-irc.spec.md` | validado |
| Interno `SRV-002` API WebSocket de sesion | `REQ-002`, `REQ-003`, `REQ-005`, `REQ-006`, `REQ-009`, `REQ-010`, `RNF-005` | `CDU-001` a `CDU-004` | `cycles/cycle-001/03-design/internal/srv-002-api-websocket-sesion.spec.md` | validado |
| Interno `SRV-003` Adaptador IRC | `REQ-002`, `REQ-004`, `REQ-005`, `REQ-007`, `REQ-008`, `REQ-009`, `RNF-003`, `RES-003`, `RES-006` | `CDU-001` a `CDU-004` | `cycles/cycle-001/03-design/internal/srv-003-adaptador-irc.spec.md` | validado |
| Interno `SRV-004` Politicas de validacion y configuracion | `REQ-001`, `REQ-009`, `REQ-010`, `RNF-003`, `RES-006`, `RES-007` | `CDU-001`, `CDU-003`, `CDU-004` | `cycles/cycle-001/03-design/internal/srv-004-politicas-validacion-configuracion.spec.md` | validado |
| Modulos frontend/backend | `REQ-001` a `REQ-010`, `RNF-001` a `RNF-005`, `RES-001` a `RES-007` | `CDU-001` a `CDU-004` | `cycles/cycle-001/03-design/implementation/module-web-backend.spec.md` | validado |
| Contratos de sesion y comunicacion | `REQ-001` a `REQ-010`, `RNF-003`, `RNF-005`, `RES-003`, `RES-006` | `CDU-001` a `CDU-004` | `cycles/cycle-001/03-design/implementation/class-session-contracts.spec.md` | validado |
| Funciones criticas de sesion IRC | `REQ-001`, `REQ-003`, `REQ-005`, `REQ-006`, `REQ-008`, `REQ-009`, `RNF-003`, `RNF-005` | `CDU-001` a `CDU-004` | `cycles/cycle-001/03-design/implementation/function-critical-behavior.spec.md` | validado |
| UI `xV001` Consola IRC web | `REQ-001` a `REQ-010`, `RNF-001`, `RNF-002`, `RNF-005` | `CDU-001` a `CDU-004` | `cycles/cycle-001/03-design/ui/ui.components.spec.md` | validado |
| Catalogo de canales `SRV-006` | `REQ-009`, `REQ-012`, `REQ-015`, `REQ-016`, `RES-008`, `RES-009` | `CDU-005`, `CDU-006` | `cycles/cycle-002/03-design/internal/srv-006-catalogo-canales.spec.md` | validado |
| Modulos y contratos Canales | `REQ-005`, `REQ-009`, `REQ-012` a `REQ-016` | `CDU-005` a `CDU-007` | `cycles/cycle-002/03-design/implementation/module-channel-feature.spec.md`, `class-channel-contracts.spec.md`, `function-channel-behavior.spec.md` | validado |
| UI Canales | `REQ-006`, `REQ-009`, `REQ-011` a `REQ-016`, `RNF-006` | `CDU-005` a `CDU-007` | `cycles/cycle-002/03-design/ui/ui.components.spec.md` | validado |
| Despliegue Canales | `REQ-009`, `REQ-012` a `REQ-016`, `RNF-003`, `RNF-006` | `CDU-005` a `CDU-007` | `cycles/cycle-002/04-deploy/deploy.units.spec.md`, `deploy.optional.spec.md` | validado |
| Pruebas Canales | `REQ-005`, `REQ-006`, `REQ-009`, `REQ-012` a `REQ-016`, `RNF-005`, `RNF-006` | `CDU-005` a `CDU-007` | `cycles/cycle-002/05-tests/test.plan.md`, `test.*.spec.md` | validado |
| Plan Canales | `REQ-009`, `REQ-012` a `REQ-016` | `CDU-005` a `CDU-007` | `cycles/cycle-002/06-implementation/implementation.plan.md` | validado |

## Trazabilidad de despliegue

| Elemento de despliegue | Requisitos relacionados | Servicios o componentes | Artefacto | Estado |
|---|---|---|---|---|
| `DU-001` Cliente web local | `REQ-001`, `REQ-006`, `REQ-007`, `REQ-008`, `REQ-009`, `RNF-001`, `RNF-002`, `RNF-005`, `RES-001`, `RES-004` | `SRV-001`, `MOD-001` a `MOD-004`, `xV001` | `cycles/cycle-001/04-deploy/deploy.units.spec.md` | validado |
| `DU-002` Backend WebSocket-IRC | `REQ-002`, `REQ-003`, `REQ-005`, `REQ-006`, `REQ-008`, `REQ-009`, `REQ-010`, `RNF-003`, `RNF-005`, `RES-003`, `RES-005`, `RES-007` | `SRV-002`, `SRV-003`, `SRV-004`, `MOD-005` a `MOD-009` | `cycles/cycle-001/04-deploy/deploy.units.spec.md` | validado |
| `DU-003` Servidor IRC local InspIRCd | `REQ-002`, `REQ-004`, `REQ-005`, `REQ-007`, `REQ-008`, `RNF-003`, `RES-006` | `SRV-005` | `cycles/cycle-001/04-deploy/deploy.units.spec.md` | validado |
| Entorno y plataforma local | `RNF-001`, `RNF-003`, `RES-001`, `RES-006`, `RES-007` | `ENV-001`, `ENV-002`, `INF-001` a `INF-003`, `PLT-001` a `PLT-004` | `cycles/cycle-001/04-deploy/deploy.optional.spec.md` | validado |
| Restricciones operativas | `REQ-010`, `RNF-003`, `RES-005`, `RES-006`, `RES-007` | `OP-001` a `OP-004` | `cycles/cycle-001/04-deploy/deploy.optional.spec.md` | validado |

## Trazabilidad de pruebas planificadas

| Artefacto | Cobertura | Estado |
|---|---|---|
| `cycles/cycle-001/05-tests/test.plan.md` | Estrategia, alcance, entrada/salida y criterios de aceptacion de pruebas. | validado |
| `cycles/cycle-001/05-tests/test.functional.spec.md` | `TEST-FUNC-001` a `TEST-FUNC-011`; flujos principales, errores e integracion WebSocket-IRC. | validado |
| `cycles/cycle-001/05-tests/test.quality.spec.md` | `TEST-QUAL-001` a `TEST-QUAL-007`; navegadores, usabilidad, seguridad, TLS, tiempo real y mantenibilidad. | validado |
| `cycles/cycle-001/05-tests/test.operational.spec.md` | `TEST-OPS-001` a `TEST-OPS-007`; instalacion, despliegue local, smoke, recovery y fallos operativos. | validado |
| `cycles/cycle-001/03-design/ui/ui.components.spec.md` | Pruebas asociadas a `xV001`, `xC`, `xE` y `xH`. | validado |

## Trazabilidad de implementacion planificada

| Tarea | Requisitos principales | Componentes tecnicos | Componentes UI | Pruebas asociadas | Estado |
|---|---|---|---|---|---|
| `TASK-001` | `RNF-001`, `RNF-004`, `RES-001`, `RES-007` | `MOD-001` a `MOD-009`, `DU-001`, `DU-002`, `ADR-002` | n/a | `TEST-OPS-001`, `TEST-QUAL-006`, `TEST-OPS-007` | validado |
| `TASK-002` | `REQ-002`, `REQ-007`, `REQ-008`, `RNF-005` | `CLS-001` a `CLS-005`, `CLS-009`, `MOD-009` | n/a | `TEST-FUNC-002`, `TEST-FUNC-006`, `TEST-FUNC-007`, `TEST-QUAL-005` | validado |
| `TASK-003` | `REQ-002`, `REQ-003`, `REQ-006`, `REQ-009`, `RNF-005`, `RES-003` | `SRV-002`, `CLS-006`, `MOD-005`, `MOD-006` | `xE002`, `xE010` | `TEST-FUNC-002`, `TEST-FUNC-009`, `TEST-FUNC-010`, `TEST-OPS-005` | validado |
| `TASK-004` | `REQ-001`, `REQ-004`, `REQ-005`, `REQ-008`, `REQ-009`, `REQ-010`, `RNF-003` | `SRV-004`, `MOD-008`, `FUN-001` | `xC002`, `xE004` a `xE011`, `xE014`, `xE015` | `TEST-FUNC-001`, `TEST-FUNC-003`, `TEST-FUNC-005`, `TEST-FUNC-008`, `TEST-FUNC-011`, `TEST-QUAL-007` | validado |
| `TASK-005` | `REQ-002`, `REQ-003`, `REQ-005`, `REQ-007`, `REQ-008`, `REQ-009`, `RNF-003`, `RNF-005`, `RES-006` | `SRV-003`, `CLS-007`, `CLS-008`, `MOD-007` | `xE002`, `xE012`, `xE013` | `TEST-FUNC-002`, `TEST-FUNC-004`, `TEST-FUNC-006`, `TEST-FUNC-007`, `TEST-FUNC-009`, `TEST-OPS-003` | validado |
| `TASK-006` | `REQ-001` a `REQ-010`, `RNF-001`, `RNF-002`, `RNF-005` | `SRV-001`, `MOD-001` a `MOD-004` | `xV001`, `xC001` a `xC005`, `xE001` a `xE015`, `xH001` a `xH003` | `TEST-FUNC-001` a `TEST-FUNC-011`, `TEST-QUAL-001`, `TEST-QUAL-002`, `TEST-QUAL-005` | validado |
| `TASK-007` | `REQ-002`, `RNF-003`, `RES-006` | `DU-003`, `SRV-005`, `OP-003` | n/a | `TEST-OPS-002`, `TEST-OPS-003`, `TEST-QUAL-004` | validado |
| `TASK-008` | `REQ-001` a `REQ-010`, `RNF-001` a `RNF-005`, `RES-001`, `RES-006`, `RES-007` | pruebas, scripts, runbooks | `xV001`, `xH001`, `xH002`, `xH003` | `TEST-FUNC-001` a `TEST-FUNC-011`, `TEST-QUAL-001` a `TEST-QUAL-007`, `TEST-OPS-001` a `TEST-OPS-007` | validado |
| `TASK-009` | `REQ-010`, `RNF-002`, `RNF-003`, `RES-004`, `RES-005`, `RES-007` | documentacion tecnica y operativa | n/a | `TEST-OPS-001`, `TEST-OPS-004`, `TEST-QUAL-003`, `TEST-QUAL-006` | validado |

## Trazabilidad de implementacion ejecutada

| Tarea | Archivos o componentes implementados | Verificacion | Estado |
|---|---|---|---|
| `TASK-001` | `prototype/package.json`, `prototype/package-lock.json`, `prototype/client/`, `prototype/server/`, `prototype/shared/`, `prototype/tsconfig.base.json` | `npm install`, `npm run typecheck`, `npm run build` | implementado_validado |
| `TASK-002` | `prototype/shared/protocol.ts`, `prototype/shared/protocol.js`, `prototype/docs/README.md` | `npm run typecheck`, `npm run build` | implementado_validado |
| `TASK-003` | `prototype/server/src/server/main.ts`, `prototype/server/src/session/SessionController.ts` | `npm run typecheck`, `npm run build`, `npm run smoke` | implementado_validado |
| `TASK-004` | `prototype/server/src/validation/connectionValidation.ts`, `prototype/client/src/state/sessionState.ts` | `npm run typecheck`, `npm run test:unit` | implementado_validado |
| `TASK-005` | `prototype/server/src/irc/IrcAdapter.ts`, `prototype/server/src/irc/irc-framework.d.ts` | `npm run typecheck`, `npm run build` | implementado_validado |
| `TASK-006` | `prototype/client/src/app/main.ts`, `prototype/client/src/app/styles.css`, `prototype/client/src/ui/render.ts`, `prototype/client/src/ws/sessionSocket.ts`, `prototype/client/src/state/sessionState.ts` | `npm run typecheck`, `npm run build` | implementado_validado |
| `TASK-007` | `prototype/deploy/docker-compose.yml`, `prototype/deploy/inspircd/`, `prototype/scripts/smoke-e2e.mjs` | `docker compose -f deploy/docker-compose.yml config`, `npm run ircd:up`, `npm run smoke:e2e` | implementado_validado |
| `TASK-008` | `prototype/tests/validation.test.mjs`, `prototype/scripts/smoke.mjs`, `prototype/scripts/smoke-e2e.mjs`, `prototype/runbooks/README.md` | `npm run test:unit`, `npm run smoke`, `npm run smoke:e2e` | implementado_validado |
| `TASK-009` | `prototype/README.md`, `prototype/docs/README.md`, `prototype/runbooks/README.md`, `prototype/config/README.md`, `prototype/scripts/README.md`, `prototype/tests/README.md`, `prototype/deploy/README.md` | Revision documental y comandos verificados | implementado_validado |

## Cobertura de pruebas

| Requisito | Pruebas asociadas | Resultado ultimo | Cobertura suficiente | Observaciones |
|---|---|---|---|---|
| `REQ-001` | `TEST-FUNC-001`, `TEST-QUAL-003` | OK manual, `EVI-004` | Si | Captura de parametros y ausencia de cuentas propias verificadas manualmente. |
| `REQ-002` | `TEST-FUNC-002`, `TEST-FUNC-011`, `TEST-OPS-003` | OK local/remoto, `EVI-002`, `EVI-003` | Si, con limitacion en pruebas negativas | Conexion IRC local via backend y conexion remota OFTC verificadas. |
| `REQ-003` | `TEST-FUNC-009`, `TEST-OPS-005` | OK, `EVI-002` | Si | Desconexion controlada confirmada por evento `desconectado`. |
| `REQ-004` | `TEST-FUNC-002`, `TEST-FUNC-003` | OK parcial, `EVI-002`, `EVI-004` | Si, con limitacion | Apodo aceptado; falta prueba formal de apodo duplicado. |
| `REQ-005` | `TEST-FUNC-004`, `TEST-FUNC-005` | OK, `EVI-002`, `EVI-004` | Si | Entrada a canal `#test` y canal publico confirmadas. |
| `REQ-006` | `TEST-FUNC-002`, `TEST-FUNC-004`, `TEST-FUNC-009`, `TEST-FUNC-010`, `TEST-QUAL-002` | OK parcial, `EVI-002`, `EVI-004`, `EVI-005` | Si, con limitacion | Estados principales confirmados; falta prueba formal de backend detenido. |
| `REQ-007` | `TEST-FUNC-007`, `TEST-QUAL-005` | OK remoto/manual, `EVI-003`, `EVI-004` | Si | Recepcion de mensajes sin recarga confirmada en IRC publico. |
| `REQ-008` | `TEST-FUNC-006`, `TEST-FUNC-008`, `TEST-QUAL-005` | OK envio valido, `EVI-002`, `EVI-003`, `EVI-004` | Si, con limitacion | Envio valido confirmado; falta prueba formal de mensaje vacio. |
| `REQ-009` | `TEST-FUNC-003`, `TEST-FUNC-008`, `TEST-FUNC-010`, `TEST-FUNC-011`, `TEST-QUAL-007` | OK parcial, `EVI-005` | Si, con limitacion | Avisos IRC visibles; faltan pruebas negativas sistematicas. |
| `REQ-010` | `TEST-FUNC-001`, `TEST-QUAL-003` | OK manual/revision, `EVI-001`, `EVI-004` | Si | Sin registro, login ni credenciales. |
| `RNF-001` | `TEST-QUAL-001` | Parcial, `EVI-004` | Si, con limitacion | Falta evidencia separada Chrome/Firefox. |
| `RNF-002` | `TEST-QUAL-002`, `TEST-QUAL-007` | OK manual/UI, `EVI-004`, `EVI-005` | Si | Usabilidad ajustada con feedback real. |
| `RNF-003` | `TEST-FUNC-001`, `TEST-FUNC-002`, `TEST-QUAL-003`, `TEST-QUAL-004`, `TEST-QUAL-007` | OK parcial, `EVI-001`, `EVI-002`, `EVI-005` | Si, con limitacion | Seguridad MVP y TLS local; faltan negativas sistematicas. |
| `RNF-004` | `TEST-QUAL-006` | OK revision/automatizado, `EVI-001`, `EVI-005` | Si | Separacion modular validada. |
| `RNF-005` | `TEST-FUNC-006`, `TEST-FUNC-007`, `TEST-QUAL-005` | OK local/remoto/manual, `EVI-002`, `EVI-003`, `EVI-004` | Si | Actualizacion por WebSocket sin recarga confirmada. |
| `RES-001` | `TEST-QUAL-001` | Parcial, `EVI-004` | Si, con limitacion | Falta evidencia separada por navegador. |
| `RES-002` | `TEST-FUNC-004`, `TEST-FUNC-005` | OK, `EVI-002`, `EVI-004` | Si | Un canal activo en MVP confirmado. |
| `RES-003` | `TEST-FUNC-002`, `TEST-OPS-003` | OK, `EVI-001`, `EVI-002`, `EVI-003` | Si | Backend puente WebSocket-IRC validado local y remotamente. |
| `RES-004` | `TEST-QUAL-001`, `TEST-QUAL-003` | OK, `EVI-001`, `EVI-004` | Si | Solo cliente web confirmado. |
| `RES-005` | `TEST-FUNC-001`, `TEST-QUAL-003` | OK, `EVI-001`, `EVI-004` | Si | Sin cuentas propias. |
| `RES-006` | `TEST-FUNC-002`, `TEST-QUAL-004`, `TEST-OPS-002`, `TEST-OPS-003` | OK, `EVI-002` | Si | InspIRCd local saludable con TLS en `6697`. |
| `RES-007` | `TEST-QUAL-006`, `TEST-OPS-004`, `TEST-OPS-006` | OK parcial, `EVI-001`, `EVI-005` | Si, con limitacion | Restricciones documentadas; falta prueba formal de fallo operacional. |

## Trazabilidad de validacion

| Evidencia | Pruebas cubiertas | Artefacto | Estado |
|---|---|---|---|
| `EVI-001` | Automatizadas base y revision tecnica | `cycles/cycle-001/07-validation/evidences/reports/validation-automated-2026-08-10.md` | generada |
| `EVI-002` | Smoke E2E local IRC TLS | `cycles/cycle-001/07-validation/evidences/reports/validation-automated-2026-08-10.md` | generada |
| `EVI-003` | Validacion remota OFTC | `cycles/cycle-001/07-validation/evidences/reports/validation-remote-oftc-2026-08-10.md` | generada |
| `EVI-004` | Demostracion manual de usuario | `project/process.state.md` | registrada |
| `EVI-005` | Correcciones de implementacion/UI | `cycles/cycle-001/06-implementation/implementation.delta.md` | registrada |
| Informe de validacion | Resultados, incidencias y decision validada | `cycles/cycle-001/07-validation/validation.report.md` | validado |
| Cierre y ajuste de interfaz | Validacion final de UI y acciones futuras | `cycles/cycle-001/08-close/cycle.review.md`, `cycles/cycle-001/08-close/backlog.update.md`, `cycles/cycle-001/08-close/synchronization.report.md`, `cycles/cycle-001/03-design/ui/ui.components.spec.md` | validado |

## Elementos sin trazabilidad

| Elemento | Tipo | Problema | Accion necesaria |
|---|---|---|---|
| ninguno | - | No se detectan archivos de implementacion sin trazabilidad en este paso. | Revisar durante ejecucion de pruebas y validacion. |

## Criterios de validacion

- No existen requisitos importantes sin prueba asociada al cerrar un ciclo.
- No existen componentes implementados sin justificacion funcional o tecnica.
- No existen elementos de interfaz relevantes sin requisito, caso de uso, decision de diseno, tarea o prueba asociada.
- Las evidencias permiten comprobar el estado real del incremento.
