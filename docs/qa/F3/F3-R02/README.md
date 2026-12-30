# F3-R02 · Evidencia DEV · 30/12/2026

Rama `f3`, base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. R01 aprobada por el propietario con su baseline F2-RET en el árbol local. Autorización exclusiva para contratos y reglas públicas de víctima opcional. Referencias [RET-001 / DEC-RET-001 A](../../../design/RETROSPECTIVA_F2.md#3-decisiones-operativas-y-trazabilidad), [RF-ESP-011–014](../../../design/REGLAS_FUNCIONALES.md#espacio-y-deducción), [Modelo de datos §7](../../../design/MODELO_DATOS.md) y [fila F3-R02](../../../PLAN_RECONCILIACION_F3.md#2-reconciliación-técnica).

## Resultado

| Comprobación | Resultado observado |
| --- | --- |
| Identidad pública | Se obtiene del catálogo de misión y está disponible con la misma identidad en los dos momentos. Queda fuera de las fichas obligatorias. Los campos de vida y ubicación reales se rechazan al cargar el fixture. |
| Ubicación y vida hipotéticas | La ficha opcional admite colocación y retirada. Admite vivo, fallecido y desconocido con o sin ubicación. La colocación inicial usa desconocido. La retirada conserva la hipótesis de vida. |
| Exclusividad, completitud y unicidad | Conflictos públicos por casilla, fila, columna y ocupabilidad, además de casilla desconocida. Los rechazos conservan el borrador. La víctima no completa un tablero incompleto ni se exige para completarlo. El CSP sigue recibiendo el mapa de sospechosos y conserva sus 238 comprobaciones. |
| Historial y restauración | Deshacer y rehacer la retirada, aislar hipótesis entre momentos y separar las copias de la proyección. Restaurar instantáneas con y sin ubicación y con el formato anterior. Rechazar estados, campos y ubicaciones inválidos sin sustituir el borrador. |

Referencias ejecutables en `src/domain/contracts/public_board_fixture.gd`, `src/domain/spatial/public_board_rules.gd` y `src/application/investigation/board_draft.gd`. El contrato de hipótesis es aditivo y reutiliza `victim_ref` de los fixtures v1/v2. [Contrato documentado](../../../CONTRATOS_ESPACIALES.md#víctima-opcional--f3-r02)

## Reproducción

Windows 10.0.26300, PowerShell 7.7.0, Git 2.52.0.windows.1 y Godot `4.8.stable.official.6b1d9928d`. Fixtures públicos sintéticos existentes v1/v2, dos momentos de la muestra 3×3 y ES/EN. Sin semillas.

```powershell
$g = 'D:/Descargas/Godot_v4.8-stable_win64.exe/Godot_v4.8-stable_win64_console.exe'
$env:APPDATA = Join-Path (Get-Location) 'build/f3-r02-dev/appdata'
$env:LOCALAPPDATA = Join-Path (Get-Location) 'build/f3-r02-dev/localappdata'
New-Item -ItemType Directory -Force $env:APPDATA, $env:LOCALAPPDATA | Out-Null
./tests/check.ps1 -Godot $g
```

Resultado de la suite completa en 8,735 s. Los contratos dieron `PASS F3-T02 (44)` en 278 ms y la regresión del borrador dio `PASS F3-T05 (42)` en 293 ms. Son 30 comprobaciones adicionales frente a T09. Las ocho suites T02–T09 suman 497 comprobaciones. Arranque ES/EN, control negativo esperado con código 1 y `F2 OK (21)`.

Validación DEV de contratos y borrador. El mapa 9×9, el CSP a escala, la interacción visual de la ficha y la validación en teléfono real corresponden a las tareas posteriores aprobadas en el plan. El QA independiente requiere una candidata posterior. La entrega queda en el árbol de trabajo para revisión del propietario. [Seguimiento](../../../SEGUIMIENTO.md)
