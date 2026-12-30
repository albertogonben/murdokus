# F3-T03 · Evidencia DEV · 26/12/2026

Rama `f3`, base aprobada `40eb957`, Windows y Godot `4.8.stable.official.6b1d9928d`. Fixture sintético manual `FIX-003`, esquema de fixture 2, catálogo 1 y reglas públicas 1.

Se ejecutó `./tests/check.ps1 -Godot $g` con el binario de consola indicado en el [README](../../../../README.md). La suite incluyó importación, arranque ES/EN, control negativo de F3-T01 con código 1 y los siguientes resultados.

| Control | Resultado |
| --- | --- |
| Contratos F3-T02 | 41 comprobaciones, código 0, 267 ms |
| Núcleo espacial F3-T03 | 34 comprobaciones, código 0, 273 ms |
| Manifiesto F2 | 19 coincidencias |

Código 0 esperado para cada caso positivo. Los casos negativos comprueban código de diagnóstico y ubicación del error en el fixture, o el motivo público de rechazo en la hipótesis. Las distancias esperadas se fijaron sobre el grafo sintético. Entre A1 y A2, el acceso directo está cerrado, el desvío mínimo mide 3 y el recorrido de prueba con una vuelta mide 5. Se comprobaron obstáculos, casillas de paso, conexiones dirigidas, casillas aisladas y borradores. Dos colocaciones distintas satisfacen las mismas reglas públicas. El fixture v1 de F3-T02 también se cargó.

El ensayo local no certifica el plano de MIS-001 ni demuestra unicidad. Queda pendiente el QA independiente de fase.
