# F3-R03 · Plano candidato 9×9 y evidencia DEV

30/12/2026 · `f3` sobre `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. R01 y R02 aprobadas por el propietario en el árbol local. Autorización exclusiva para el plano candidato, fixture público y validación de aristas y BFS. Criterios RET-001/002, QAR-01/02 y VM-02 y componente espacial de VM-03. [Plan operativo](../../../PLAN_RECONCILIACION_F3.md#2-reconciliación-técnica) · [Escenario](../../../design/MIS-001/ESCENARIO.md) · [Validación de MIS-001](../../../design/MIS-001/VALIDACION.md)

## Plano candidato

Coordenadas A–I de norte a sur y 1–9 de oeste a este. Cada bloque de la tabla abarca tres filas por tres columnas. El despacho ocupa dos bloques. Los números Z01–Z08 remiten a las zonas de MIS-001.

| Filas | Columnas 1–3 | Columnas 4–6 | Columnas 7–9 |
| --- | --- | --- | --- |
| A–C | Z08 Jardín | Z07 Terraza | Z02 Despacho |
| D–F | Z01 Biblioteca | Z03 Salón | Z02 Despacho |
| G–I | Z04 Comedor | Z05 Vestíbulo | Z06 Cocina |

| Puerta | Casillas que conecta |
| --- | --- |
| Jardín–Terraza | B3–B4 |
| Terraza–Salón | C5–D5 |
| Biblioteca–Salón | E3–E4 |
| Salón–Despacho | E6–E7 |
| Biblioteca–Comedor | F2–G2 |
| Salón–Vestíbulo | F5–G5 |
| Comedor–Vestíbulo | H3–H4 |
| Vestíbulo–Cocina | H6–H7 |

Los demás contactos entre zonas son paredes en aristas. Dentro de cada zona el paso es ortogonal entre casillas transitables. B2 y H8 representan mobiliario que bloquea tránsito y ocupación. E5 es un paso que admite tránsito sin permanencia. I5 es la referencia candidata de entrada exterior en el vestíbulo. El fixture modela el interior de la cuadrícula.

El fixture `MIS-001-R03` v0.1 incorpora el catálogo público de MIS-001 v0.2. Contiene un tablero sintético de prueba con ocho sospechosos obligatorios y la identidad pública de Alejandro para la ficha opcional. Las asignaciones de prueba se declaran en la suite y sirven como testigos de representabilidad. La historia manual, las posiciones reales y la geometría narrativa definitiva requieren validación en F4. [Fixture v3](../../../../tests/fixtures/mis001_candidate_9x9.json) · [Contrato espacial](../../../CONTRATOS_ESPACIALES.md#escenario-y-recorridos)

## Validación reproducible

Windows 10.0.26300, PowerShell 7.7.0, Git 2.52.0.windows.1 y Godot `4.8.stable.official.6b1d9928d`. Fixture estático sin semilla. El lector comprueba referencias de zona, tipos de arista, compatibilidad del tipo entre sentidos y coherencia de la bandera de paso. El BFS existente usa las aristas transitables.

| Control | Resultado |
| --- | --- |
| Inventario | 81 coordenadas, 8 zonas, 79 casillas transitables, 78 ocupables. 272 aristas dirigidas, con 206 abiertas, 50 de pared y 16 de puerta. |
| Conectividad | Desde un punto de cada zona se alcanza a las 79 casillas transitables. Las ocho parejas de zonas coinciden con la topología conceptual y cada puerta tiene dos sentidos. |
| Pared y rodeo | A3–A4 directo es infranqueable. A3–B3–B4–A4 mide 3 pasos y el BFS devuelve 3 en ambos sentidos. |
| Trayectos y cierre | B3–B4–B5–C5–D5–D6–E6–E7 mide 7 pasos y el BFS devuelve 7. Cerrar C5–D5 en ambos sentidos hace inalcanzable E7 desde B3. E4–E6 mide 2 pasos y atraviesa E5, que rechaza una ficha. |
| Rechazos | Se rechazan referencias de zona desconocidas, tipos de arista inválidos, paredes habilitadas, pasos abiertos incompatibles con su bandera, tipos distintos para una misma frontera y aristas no ortogonales o hacia casillas bloqueadas. |
| Colocación | Dos configuraciones completas de ocho sospechosos admiten una novena ficha opcional, en I9 e I8 respectivamente, sin cambiar la completitud. |

```powershell
$g = 'D:/Descargas/Godot_v4.8-stable_win64.exe/Godot_v4.8-stable_win64_console.exe'
$env:APPDATA = Join-Path (Get-Location) 'build/f3-r03-dev/appdata'
$env:LOCALAPPDATA = Join-Path (Get-Location) 'build/f3-r03-dev/localappdata'
New-Item -ItemType Directory -Force $env:APPDATA, $env:LOCALAPPDATA | Out-Null
./tests/check.ps1 -Godot $g
```

La suite completa terminó con código 0 en 8,242 s. El bloque espacial dio `PASS F3-T03 (71)` en 300 ms, con 37 comprobaciones nuevas. Las suites T02–T09 suman 534 comprobaciones. Arranque ES/EN, control negativo esperado con código 1 y `F2 OK (21)`.

El fixture reside en `tests/fixtures/`, fuera del contenido exportado. La prueba acredita geometría, conectividad y representabilidad de colocaciones. La resolución conjunta, la unicidad y el rendimiento sobre varios tableros a esta escala corresponden a F3-R04. Los prototipos de presentación conservan sus propios fixtures. [Seguimiento](../../../SEGUIMIENTO.md)
