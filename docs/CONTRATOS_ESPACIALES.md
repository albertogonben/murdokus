# Contratos espaciales de F3-T03

El núcleo en `src/domain/spatial/` consume exclusivamente el fixture público validado. La prueba usa un escenario sintético y no define el plano de MIS-001.

## Escenario y recorridos

El fixture v2 requiere `scenario.edges[]` con `from_cell`, `to_cell` y `traversal_allowed`. Cada arista une casillas transitables vecinas por lado y se declara una vez por sentido. Para permitir el paso en ambos sentidos se declaran ambas aristas. Una arista con paso deshabilitado o ausente no permite tránsito. El lector conserva la compatibilidad con v1, cuyos escenarios carecen de aristas y mantienen las casillas transitables como vértices aislados. El catálogo y las reglas públicas mantienen sus versiones.

El fixture v3 de F3-R03 declara `scenario.room_ids[]` con identificadores de zona únicos y `room_id` en cada casilla. Las aristas añaden `boundary_kind` con valores `open`, `wall` o `door`. Una arista abierta permite el paso, una de pared lo impide y una puerta usa el valor explícito de `traversal_allowed`. Las aristas declaradas en sentidos opuestos comparten tipo. El grafo consume la misma bandera de paso de v2. Los fixtures v1 y v2 conservan sus esquemas y semántica. [Plano candidato y evidencia](qa/F3/F3-R03/README.md)

`SpatialGraph` ofrece `distances_from(origin)` con los destinos alcanzables y su número mínimo de pasos, incluido el origen a distancia cero. `shortest_distance(origin, destination)` devuelve `UNREACHABLE (-1)` si los extremos son inválidos o no hay conexión. El BFS cuenta un paso por arista permitida. Una casilla transitable puede formar parte del recorrido aunque no admita fichas.

`route_length(route)` comprueba cada paso dirigido del recorrido suministrado y cuenta sus pasos, incluidas las vueltas. Un recorrido vacío, sobre un obstáculo o con un salto inválido devuelve `UNREACHABLE`. Esta longitud representa el recorrido suministrado, cuya procedencia histórica compete a otros módulos.

## Colocación pública

`PublicBoardRules.assess(assignments)` recibe un mapa de ID de sospechoso a ID de casilla. Valida el reparto, la ocupabilidad y la exclusividad por casilla, fila y columna. El resultado distingue un borrador válido de un tablero completo mediante `is_valid()` e `is_complete()`. Expone las fichas pendientes de un borrador válido o el primer motivo de rechazo, con los ID de las fichas implicadas si procede.

La evaluación utiliza solo casillas y fichas públicas. La conectividad entre fichas no interviene en la colocación. La completitud expresa conformidad con las reglas públicas.

## Víctima opcional · F3-R02

`PublicBoardFixture.victim_id()` obtiene la identidad de `victim_ref` en la misión validada. Los fixtures v1 y v2 usan el mismo dato. La identidad vive fuera de `suspect_ids`.

`PublicBoardRules.assess(assignments, victim_hypothesis)` admite como segundo argumento un mapa vacío o un mapa con `life_status` (`alive`, `dead`, `unknown`) y `location_cell_id` opcional. Al colocar la ficha se aplican los mismos conflictos de ocupabilidad, casilla, fila y columna que a las fichas obligatorias. `missing_suspect_ids` solo enumera sospechosos. Los consumidores que omiten el argumento, incluido el CSP espacial, mantienen su contrato. Los datos históricos quedan fuera de la evaluación.

`BoardDraft` expone en su vista la identidad pública `victim` y la edición `victim_hypothesis`. `place_victim(cell)` usa `unknown` como estado inicial, `remove_victim()` borra la ubicación y conserva el estado hipotético, y `set_victim_life_status(status)` admite editarlo con o sin ficha colocada. Colocación, retirada y estado participan del historial de deshacer y rehacer. `progress()` incluye la hipótesis cuando existe, y `restore()` admite instantáneas anteriores sin este campo. Una restauración con hipótesis inválida se rechaza antes de sustituir el borrador activo.

```powershell
& $g --headless --script tests/unit/spatial_test.gd
```

[README](../README.md) indica cómo definir `$g` y ejecutar toda la suite. El CSP, la comprobación de unicidad y la interfaz quedan para sus tareas correspondientes.
