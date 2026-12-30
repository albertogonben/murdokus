# Contratos espaciales de F3-T03

El núcleo en `src/domain/spatial/` consume exclusivamente el fixture público validado. La prueba usa un escenario sintético y no define el plano de MIS-001.

## Escenario y recorridos

El fixture v2 requiere `scenario.edges[]` con `from_cell`, `to_cell` y `traversal_allowed`. Cada arista une casillas transitables vecinas por lado y se declara una vez por sentido. Para permitir el paso en ambos sentidos se declaran ambas aristas. Una arista con paso deshabilitado o ausente no permite tránsito. El lector conserva la compatibilidad con v1, cuyos escenarios carecen de aristas y mantienen las casillas transitables como vértices aislados. El catálogo y las reglas públicas mantienen sus versiones.

`SpatialGraph` ofrece `distances_from(origin)` con los destinos alcanzables y su número mínimo de pasos, incluido el origen a distancia cero. `shortest_distance(origin, destination)` devuelve `UNREACHABLE (-1)` si los extremos son inválidos o no hay conexión. El BFS cuenta un paso por arista permitida. Una casilla transitable puede formar parte del recorrido aunque no admita fichas.

`route_length(route)` comprueba cada paso dirigido del recorrido suministrado y cuenta sus pasos, incluidas las vueltas. Un recorrido vacío, sobre un obstáculo o con un salto inválido devuelve `UNREACHABLE`. Esta longitud representa el recorrido suministrado, cuya procedencia histórica compete a otros módulos.

## Colocación pública

`PublicBoardRules.assess(assignments)` recibe un mapa de ID de sospechoso a ID de casilla. Valida el reparto, la ocupabilidad y la exclusividad por casilla, fila y columna. El resultado distingue un borrador válido de un tablero completo mediante `is_valid()` e `is_complete()`. Expone las fichas pendientes de un borrador válido o el primer motivo de rechazo, con los ID de las fichas implicadas si procede.

La evaluación carece de entradas para víctima, posiciones reales o evidencias. La conectividad entre fichas no interviene en la colocación. La completitud expresa conformidad con las reglas públicas.

```powershell
& $g --headless --script tests/unit/spatial_test.gd
```

[README](../README.md) indica cómo definir `$g` y ejecutar toda la suite. El CSP, la comprobación de unicidad y la interfaz quedan para sus tareas correspondientes.
