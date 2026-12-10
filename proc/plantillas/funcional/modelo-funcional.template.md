# [Proyecto]: modelo funcional basado en casos de uso

| Campo | Valor |
|---|---|
| Estado | [Propuesto / revisado; no afirméis implementación o aceptación sin evidencia] |
| Fuentes | [Enlaces al alcance, escenario, flujos, requisitos y dominio] |
| Límite del sistema | [Sistema analizado] |

## Actores

| Actor | Objetivo o relación con el sistema |
|---|---|
| [Rol que interactúa con el sistema] | [Propósito y límites de su intervención] |

Distinguíd los roles de las personas concretas que los representan. Añadid actores externos solo cuando estén justificados por el alcance.

## Catálogo de casos de uso

| ID | Caso de uso | Objetivo del actor | Requisitos y criterios relacionados |
|---|---|---|---|
| CU-[NNN] | [Nombre en infinitivo] | [Resultado que persigue el actor] | [IDs y enlaces] |

[Indicad qué capacidades relevantes quedan fuera del ciclo y si se cubre solo parte de algún requisito.]

## CU-[NNN] · [Nombre]

| Campo | Descripción |
|---|---|
| Actor principal | [Rol] |
| Actores secundarios | [Roles o sistemas externos, si procede] |
| Precondiciones | [Condiciones necesarias antes de comenzar] |
| Disparador | [Situación o acción que inicia el caso] |
| Resultado de éxito | [Estado o resultado observable al finalizar correctamente] |
| Requisitos y criterios | [IDs y enlaces] |

### Escenario principal

1. [El actor realiza una acción].
2. [El sistema responde].
3. [El actor continúa y el sistema alcanza el resultado].

### Alternativas y excepciones

- **A1. [Condición]:** [comportamiento y resultado].
- **A2. [Condición]:** [comportamiento y resultado].

[Repetid la ficha para cada caso. Describid la interacción necesaria, no pantallas ni mecanismos técnicos que aún no se hayan decidido.]

## Condiciones transversales

[Indicad requisitos de calidad, persistencia, seguridad o accesibilidad aplicables al incremento, y sus criterios. Distinguid cumplimiento completo de cobertura parcial.]

## Contraste con el dominio común

[Enlazad el modelo de dominio común e identificad los conceptos utilizados. Registrad discrepancias o decisiones necesarias; no creéis un modelo separado si basta con actualizar el artefacto común.]

## Dudas y decisiones pendientes

- [Cuestión que debe resolverse y su impacto].
- [Referencia a la decisión correspondiente, cuando exista].

## Anexo: diagrama de casos de uso

Representad actores, casos de uso y límite del sistema. Las relaciones entre casos, si se incluyen, deben estar justificadas; no confundáis una secuencia habitual con una relación UML obligatoria.

```mermaid
flowchart LR
    actor["[Actor]"]
    subgraph sistema["[Límite del sistema]"]
        CU01(["[CU-NNN: caso de uso]"])
    end
    actor --- CU01
```

Los nodos ovalados representan casos de uso y las líneas indican participación. Adaptad el diagrama al catálogo real del ciclo.
