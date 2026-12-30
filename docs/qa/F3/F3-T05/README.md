# F3-T05 · Evidencia DEV · 30/12/2026

Rama `f3`, base aprobada `0f6da94b91408f279ce982d6361d7bb4a3214c00`, cambios en el árbol de trabajo. Windows NT 10.0.26300, PowerShell 7.7.0 y Godot 4.8.stable.official.6b1d9928d. Los dos momentos sintéticos usan FIX-003, fixture v2, catálogo v1 y reglas públicas v1. Los borradores se conservan en memoria por momento.

```powershell
$g = 'D:/Descargas/Godot_v4.8-stable_win64.exe/Godot_v4.8-stable_win64_console.exe'
$env:APPDATA = Join-Path (Get-Location) 'build/f3-t05-dev/appdata'
$env:LOCALAPPDATA = Join-Path (Get-Location) 'build/f3-t05-dev/localappdata'
$env:TEMP = Join-Path (Get-Location) 'build/f3-t05-dev/temp'
$env:TMP = $env:TEMP
New-Item -ItemType Directory -Force $env:APPDATA, $env:LOCALAPPDATA, $env:TEMP | Out-Null
New-Item -ItemType File -Force build/.gdignore | Out-Null
./tests/check.ps1 -Godot $g
& $g --headless --export-pack Windows build/f3-t05-dev/verify-Windows.zip
& $g --headless --export-pack Android build/f3-t05-dev/verify-Android.zip
```

| Control | Esperado | Observado |
| --- | --- | --- |
| Arranque ES/EN y humo | Código 0 y mensajes localizados | Ambos arranques y humo correctos. Control negativo con código 1 esperado. |
| Regresión F3-T02 a F3-T04 | Código 0 en las tres tareas | 41, 34 y 238 comprobaciones correctas. |
| Tablero F3-T05 | Código 0 y marcador de aprobación | `PASS F3-T05 (15)`, 276 ms. |
| Manifiesto F2 | 19 coincidencias | `F2 OK (19)`. |
| Paquetes Windows y Android | Código 0, ambos fixtures presentes y exclusión de cachés, pruebas y documentación | ZIP verificados en 2652 y 2474 ms respectivamente. |

La prueba acciona señales de la vista para colocar, retirar y anotar, cambiar de momento y deshacer o rehacer. Comprueba el rechazo de una columna repetida, que dos colocaciones legales distintas muestran el mismo mensaje de completitud y que las notas reaparecen al volver a su momento. La proyección valida su lista de campos y devuelve copias aisladas. También se ensayan dos entradas con soluciones privadas distintas, ambas rechazadas por el contrato de carga.

El primer empaquetado expuso archivos locales de `build/` en el ZIP de prueba y encontró un error de escritura temporal. Se añadió la exclusión de `build/` a ambos presets y se repitió con cachés y temporales aislados. La evidencia corresponde a controles Godot en modo headless y verificación de paquetes. Quedan pendientes la prueba en dispositivo Android, la revisión visual y táctil presencial y el QA independiente de fase.
