# F3-R06 · Candidata DEV y regresión integrada

> Entrega DEV histórica. [DEC-QA-001](../../DEC-QA-001.md) traslada la validación física a F10 y dispone la [validación complementaria en emulador](../F3-QA/ANDROID_EMULATOR.md) sobre el APK existente si se acredita su identidad.

30/12/2026 · `f3` sobre `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. R01–R05 aprobadas por el propietario sobre el árbol local. Autorización exclusiva para integrar la candidata y validar su regresión y Android físico. [Plan operativo](../../../PLAN_RECONCILIACION_F3.md#2-reconciliación-técnica)

**Estado de entrega:** candidata congelada y regresión headless satisfactoria. Validación con teléfono físico pendiente por falta de dispositivo. Consta como pendiente de aceptación completa de R06.

## Identidad de la candidata

La candidata incorpora los cambios locales aprobados de R01–R05. El SHA de Git identifica la base. El SHA-256 del inventario identifica el contenido probado. El inventario contiene 157 archivos, incluidos los cambios sin rastrear del fixture, la prueba de escala y la documentación de R01–R05. Se obtuvo con `git -c core.quotepath=false ls-files --cached --others --exclude-standard`, orden ordinal de rutas y una línea `SHA-256␠␠ruta` por archivo, en UTF-8 y LF. La evidencia de R06 se escribió después de congelar esa copia.

| Artefacto local | Resultado |
| --- | --- |
| [Inventario](../../../../build/f3-r06-dev/CANDIDATE.sha256) | SHA-256 `5c167c69c3262f898404f4c50f96097567d8d330c629e8a916a8e3da1df82890` |
| [ZIP de la candidata](../../../../build/f3-r06-dev/murdokus-r06-source.zip) | SHA-256 `3a4f343f7fe55467d306c319167cd3b3387dc1673a1d288c51b5c21088537da6`. Los 157 archivos del ZIP coinciden con el inventario, que también va incluido. |
| [Baseline oficial F2-RET](../../../design/LEEME.md) | Manifiesto SHA-256 `64efa0b5f14be35b33c73dee8243053a6717702f5502a5bab68ccf30e4c650a5`, 21/21 documentos comprobados. |

## Regresión de la copia congelada

Windows 10.0.26300, PowerShell 7.7.0, Git 2.52.0.windows.1 y Godot `4.8.stable.official.6b1d9928d`. Fixtures estáticos de MIS-001-R03 v0.1, catálogo v0.2 y acertijos sintéticos existentes. Sin semillas.

```powershell
$root = (Resolve-Path 'build/f3-r06-dev').Path
$g = 'D:/Descargas/Godot_v4.8-stable_win64.exe/Godot_v4.8-stable_win64_console.exe'
$env:APPDATA = Join-Path $root 'check-appdata'
$env:LOCALAPPDATA = Join-Path $root 'check-localappdata'
New-Item -ItemType Directory -Force $env:APPDATA,$env:LOCALAPPDATA | Out-Null
Push-Location (Join-Path $root 'candidate')
try {
    ./tests/check.ps1 -Godot $g
    & $g --headless --script tests/unit/public_deduction_scale_test.gd
} finally {
    Pop-Location
}
```

- Suite completa con código 0, **611 comprobaciones** y 8,612 s. Los arranques ES/EN y las entradas de los tres acertijos funcionaron. El control negativo devolvió el código 1 previsto.
- La integración aportó `PASS F3-T09 (30)` en 554 ms. Ejercitó tablero y los tres instrumentos desde la misma barra, estados guardados y reanudables, guardado manual y por suspensión simulada, recuperación de ranura y localización. A 960×450, los eventos de ratón y tacto simulados alcanzaron la casilla I9 tras desplazar el tablero.
- La repetición de escala dio `PASS F3-R04 (59)`. El caso amplio de 10 tableros encontró dos testigos en 73 nodos y 146,707 ms. La búsqueda limitada a dos nodos con un testigo devolvió `INDETERMINATE`. Los tiempos corresponden a este equipo y a premisas sintéticas.

## Android

El primer intento de exportación produjo un APK firmado y registró que faltaba el icono del proyecto. Se corrigió en la copia de exportación reutilizando el icono provisional incluido en la plantilla Android local. La copia de exportación usa firma de depuración, identificador `org.example.murdokus.r06` para aislar la instalación y ABI arm64-v8a y x86_64. Se conservó la configuración de la candidata congelada.

La exportación final terminó con código 0 y sin errores en 29,933 s. El [APK de depuración](../../../../build/f3-r06-dev/murdokus-r06-debug.apk) tiene 54 822 608 bytes y SHA-256 `967f84a6b904ad9c7595c23cf59cfd29d738688b1882cac0164f2761324aab86`. `apksigner` verificó la firma v2 y v3. `aapt` confirmó ambas ABI y la orientación horizontal declarada en el manifiesto. El fixture 9×9 y las dos traducciones empaquetadas coinciden por SHA-256 con la copia congelada.

Para repetir la exportación, usar la plantilla Android de depuración 4.8.stable y el SDK y JBR locales. Los ajustes descritos están en `build/f3-r06-dev/android-project`. `apksigner` y `aapt` se ejecutaron con las Build Tools 36.1.0.

```powershell
$root = (Resolve-Path 'build/f3-r06-dev').Path
$project = Join-Path $root 'android-project'
$g = 'D:/Descargas/Godot_v4.8-stable_win64.exe/Godot_v4.8-stable_win64_console.exe'
$env:APPDATA = Join-Path $root 'android-appdata'
$env:LOCALAPPDATA = Join-Path $root 'android-localappdata'
$env:TEMP = Join-Path $root 'android-temp'
$env:TMP = $env:TEMP
$apk = Join-Path $root 'murdokus-r06-debug.apk'
& $g --headless --path $project --import
& $g --headless --path $project --export-debug Android $apk
Get-FileHash -LiteralPath $apk -Algorithm SHA256
$tools = 'D:/Users/alber/AppData/Local/Android/Sdk/build-tools/36.1.0'
& 'D:/Program Files/Android/Android Studio/jbr/bin/java.exe' -jar (Join-Path $tools 'lib/apksigner.jar') verify --verbose $apk
& (Join-Path $tools 'aapt.exe') dump xmltree $apk AndroidManifest.xml | Select-String screenOrientation
```

ADB 35.0.2 falló al iniciar en el puerto predeterminado. El servidor local alternativo arrancó y `adb -P 15037 devices -l` devolvió una lista vacía. El propietario confirmó que no tenía un teléfono disponible. Quedan pendientes instalación, arranque en horizontal, tacto y ergonomía, y guardado y reanudación tras suspender en un teléfono físico.

Entrega DEV local, sin dictamen independiente. [Seguimiento](../../../SEGUIMIENTO.md)
