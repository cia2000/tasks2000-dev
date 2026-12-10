# Ciclo [N]: flujos de interacción

| Campo | Valor |
|---|---|
| Estado | [Propuesto / revisado; indicad si se ha evaluado] |
| Fuentes | [Enlaces al alcance, escenario y modelo funcional] |

Estos flujos describen acciones del actor y respuestas esperadas del sistema. No presuponen pantallas, componentes ni tecnología, salvo decisiones ya justificadas y documentadas.

## F[N]-01 · [Nombre del flujo]

**Objetivo:** [qué quiere conseguir el actor].

**Actor:** [rol].

**Condiciones iniciales:** [situación necesaria antes de empezar].

| Paso | Actor | Sistema |
|---|---|---|
| 1 | [Acción] | [Respuesta o información disponible] |
| 2 | [Acción] | [Respuesta y cambio observable] |

**Resultado esperado:** [qué queda conseguido o en qué estado termina].

**Alternativas y errores:**

- **[Condición]:** [respuesta esperada y resultado].
- **[Condición]:** [respuesta esperada y resultado].

**Trazabilidad:** [IDs y enlaces a casos de uso, requisitos y criterios del ciclo].

### Diagrama de secuencia

```mermaid
sequenceDiagram
    actor Actor
    participant Sistema as Sistema analizado
    Actor->>Sistema: [Acción o solicitud]
    alt [Condición de éxito]
        Sistema-->>Actor: [Respuesta y resultado]
    else [Condición alternativa o error]
        Sistema-->>Actor: [Respuesta alternativa]
    end
```

Adaptad los mensajes y alternativas al flujo y añadid un diagrama para cada uno. Representad únicamente participantes y comportamientos justificados, sin anticipar arquitectura.

## F[N]-02 · [Nombre del flujo]

[Repetid la estructura para los recorridos que necesiten detalle. No es obligatorio crear un flujo separado por cada caso de uso si ello duplica información sin aportar claridad.]

## Cuestiones pendientes

- [Duda que deba resolverse en diseño o evaluación].
- [Supuesto que deba contrastarse].
