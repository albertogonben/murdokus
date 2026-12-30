# F3-T07 · Evidencia DEV · 30/12/2026

Rama `f3`, base aprobada `1209b2af62dfb143922f8c3b60c6dd8eaa24c3b1`, candidata en el árbol de trabajo. Windows NT 10.0.26300, PowerShell 7.7.0 y Godot 4.8.stable.official.6b1d9928d. Fixture sintético `DEMO-AC02-TRANSFER-1` con dos versiones en ES/EN y sin semilla. Los apuntes documentan una salida reprogramada y un punto de entrega reasignado. La referencia y la cantidad se mantienen.

```powershell
$g = 'D:/Descargas/Godot_v4.8-stable_win64.exe/Godot_v4.8-stable_win64_console.exe'
$env:APPDATA = Join-Path (Get-Location) 'build/f3-t07-dev/appdata'
$env:LOCALAPPDATA = Join-Path (Get-Location) 'build/f3-t07-dev/localappdata'
New-Item -ItemType Directory -Force $env:APPDATA, $env:LOCALAPPDATA | Out-Null
New-Item -ItemType File -Force build/.gdignore | Out-Null
./tests/check.ps1 -Godot $g
& $g --path . --language es -- --ac02
```

| Control | Esperado | Observado |
| --- | --- | --- |
| Arranque AC-02 | Código 0 con `--ac02` | Código 0, 287 ms |
| Comparación | Código 0 y marcador de aprobación | `PASS F3-T07 (38)`, 279 ms |
| Regresión F3 | Humo válido, control negativo esperado y suite de tareas anteriores | Contratos 41, espacial 34, CSP 238, tablero 15 y AC-01 45 |
| Manifiesto F2 | 19 coincidencias | `F2 OK (19)` |

El dominio compara valores por ID semántico. La vista conserva el orden y el texto impreso de cada versión, incluida la variación «04» frente a «4». Se comprueban selecciones incompletas y con distractores, cambios sin representación visible, campos duplicados y referencias ausentes. Los valores canónicos quedan en el dominio. La confirmación válida entrega los cambios observados una sola vez. Las instantáneas de prueba restauran selecciones parciales y resultados confirmados.

La prueba de vista usa señales de botones y comprueba la selección sincronizada entre documentos, el zoom compartido y sus límites, y el área mínima inicial de 48 unidades para las filas. Los niveles provisionales son 100, 125, 150 y 175 %. Quedan pendientes el guardado en disco, la inspección visual, la interacción en dispositivo físico y el QA independiente de fase.
