# F3-QA · Protocolo complementario Android Emulator y ADB

**Ejecutado por QA independiente con cobertura parcial.** [Resultados y dictamen](DICTAMEN_COMPLEMENTARIO.md). Aplicar [DEC-QA-001](../../DEC-QA-001.md), QA-08/12/14 y los contratos F2-RET en el alcance de F3. Fijar primero los resultados esperados y las acciones concretas del recorrido con los fixtures y contratos.

## Identidad y reutilización

- Candidata reconciliada congelada de 199 archivos, sobre base Git `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. SHA-256 de su manifiesto `B5B67DA7A065799D02A37F062F746311C00D6E3C76912B1E1C456C3C62D8EC74`. Distinguir esta copia del HEAD actual. [Manifiesto](CANDIDATE.sha256)
- Usar `build/f3-r06-dev/murdokus-r06-debug.apk` con SHA-256 `967f84a6b904ad9c7595c23cf59cfd29d738688b1882cac0164f2761324aab86`, paquete `org.example.murdokus.r06`, SDK mínimo 24, ABI x86_64 y arm64-v8a, firma v2/v3 y orientación horizontal. Calcular la huella antes de instalar. El cotejo local con `pwsh -NoProfile -File build/f3-qa/integrity.ps1` confirmó 199/199 archivos, F2-RET 21/21 contra el ZIP y el destino congelado, ZIP R06 157/157, 53/53 fuentes de ejecución y 6/6 recursos públicos empaquetados. [Registro previo](../../../../build/f3-qa/integrity.log)
- Reutilizar la regresión headless independiente de 611 comprobaciones y los contrastes de plano/CSP, instrumentos y persistencia cuando QA pueda ligar cada registro a esta identidad, verificar su cobertura y consultar su resultado. Registrar por caso qué se reutiliza y de dónde procede. La prueba Android de T09 corresponde a una versión anterior y sirve como antecedente. Ejecutar aquí los pasos Android sobre R06; repetir otras comprobaciones solo ante brecha de cobertura, identidad dudosa o discrepancia. Tratar un artefacto ausente o distinto como evidencia pendiente y registrar el bloqueo. [Informe técnico previo](INFORME-TECNICO.md)

## Entorno e instalación

Usar un AVD dedicado con ABI compatible. Tomar Android 16/API 36 como perfil principal si está disponible y añadir un perfil horizontal compacto para la comprobación de legibilidad. Registrar AVD, imagen/API, ABI, resolución, densidad, escala de fuente, versión de Android Emulator y ADB, host y fecha. Arrancar en frío con un perfil limpio. Aislar el AVD de dispositivos ajenos y seleccionar su serial en cada comando. Si se usa un servidor ADB alternativo, aplicar `-P <puerto>` antes de `-s` en todos los comandos.

```powershell
$apk = 'build/f3-r06-dev/murdokus-r06-debug.apk'
$pkg = 'org.example.murdokus.r06'
Get-FileHash -LiteralPath $apk -Algorithm SHA256
adb version
adb devices -l
$serial = '<serial del emulador dedicado>'
adb -s $serial shell getprop sys.boot_completed
adb -s $serial shell getprop ro.build.version.sdk
adb -s $serial shell getprop ro.product.cpu.abi
adb -s $serial shell wm size
adb -s $serial shell wm density
adb -s $serial install $apk
adb -s $serial shell pm path $pkg
adb -s $serial shell cmd package resolve-activity --brief $pkg
$activity = '<componente resuelto paquete/actividad>'
adb -s $serial shell am start -W -n $activity
```

Antes de instalar, comparar la huella con la esperada, comprobar `sys.boot_completed=1` y confirmar que el AVD está en estado `device`. Esperar `Success` en la instalación, `Status: ok` en el arranque y una pantalla interactiva horizontal, sin cierre ni ANR durante la prueba. Si hay una instalación anterior, usar un AVD de prueba limpio para evitar heredar datos.

## Recorridos y criterios observables

| Caso | Acciones y resultado esperado |
| --- | --- |
| Tablero 9×9 y tacto simulado | Contar nueve filas y nueve columnas. Desplazar y alcanzar I9; colocar y retirar fichas tocando los controles y las celdas. Contrastar ocho fichas obligatorias y la víctima opcional, con cambio de estado hipotético y completitud idéntica con y sin ella. Provocar un conflicto de regla pública y comprobar el aviso sin revelar solución. Añadir nota, cambiar momento y probar deshacer/rehacer. |
| AC-01 · Superposición | Desplazar y girar los soportes. Probar una alineación errónea y una válida; comprobar que la lectura permanece oculta hasta la alineación válida. Cambiar de vista con avance parcial y comprobar su recuperación. |
| AC-02 · Comparación | Usar zoom y marcar una diferencia real y una zona sin diferencia. Comprobar la distinción entre ambas y que solo se emite el resultado previsto al completar. Retomar una comparación parcial. |
| AC-05 · Impresiones | Sombrear con un gesto y verificar cobertura parcial. Probar la selección de región como alternativa al gesto y el resultado al alcanzar el umbral. Retomar el sombreado parcial y verificar que resolver de nuevo no duplica el resultado. |
| Guardado y reanudación | Anotar idioma, vista, momento, posiciones, notas y progreso parcial de los tres instrumentos. Guardar manualmente, volver a iniciar y cotejar. Hacer un segundo cambio sin guardado manual, enviar a segundo plano con HOME y volver. Después de una suspensión observada, detener el proceso con `adb -s $serial shell am force-stop $pkg`, relanzar y verificar por separado la recuperación desde disco. Registrar cualquier diferencia entre retorno al proceso vivo y relanzamiento. |
| ES/EN | Cambiar en ambos sentidos, comprobar navegación, tablero, avisos e instrumentos en ambos idiomas, registrar claves sin traducir o recortes y comprobar la persistencia del idioma al relanzar. |
| Sin conexión | En el AVD dedicado desactivar Wi-Fi y datos con los controles de Android o con `adb shell svc wifi disable` y `adb shell svc data disable` usando el serial. Comprobar en ajustes y con `dumpsys connectivity` que no queda red activa con internet, incluida una posible conexión virtual. En ese estado, arrancar en frío, operar el tablero y los instrumentos y comprobar guardado y relanzamiento. Restaurar los ajustes previos al terminar. Si la desconexión no puede acreditarse, marcar el caso pendiente. |
| Horizontal y legibilidad | En los perfiles principal y compacto, capturar tablero, barra de navegación y cada instrumento en ES/EN. Revisar recortes, solapamientos, acceso por desplazamiento, lectura de etiquetas y estado de controles. Registrar tamaño útil y cualquier elemento inaccesible. F9 conserva la validación visual y adaptativa completa. |

Usar la ventana del emulador para gestos o `adb -s $serial shell input tap <x> <y>`, `input swipe <x1> <y1> <x2> <y2> <ms>` e `input keyevent KEYCODE_HOME`. Registrar método y coordenadas cuando se use ADB. Para capturas, ejecutar `adb -s $serial shell screencap -p /sdcard/f3-qa.png` y luego `adb -s $serial pull /sdcard/f3-qa.png <destino>`. Guardar la salida relevante de arranque, `logcat` y conectividad. Las pruebas de emulador cubren entrada simulada y ciclo de vida observado. La ergonomía y el comportamiento en teléfonos corresponden a F10.

## Evidencia y cierre

Por caso, registrar identidad, entorno, pasos, esperado, observado, resultado, duración y vínculo a captura o registro saneado. Guardar los resultados fuera de la candidata, en el expediente de QA. Señalar limitaciones y cualquier caso incumplido o con evidencia insuficiente.

Conservar **QA-F3-01** abierto, su reproducción y su severidad de compatibilidad por pérdida potencial de progreso. Correlacionar la ranura sintética v2 sobrescrita por el esquema v1 con los contratos y la puerta F3. QA independiente debe decidir y justificar expresamente si el tratamiento actual impide el cierre, considerando la protección de versiones futuras y la trazabilidad F5-T06/F8-T02. Una reproducción adicional, cuando sea necesaria, usará un perfil aislado con datos sintéticos. [Hallazgo original](README.md#hallazgo-qa-f3-01--ranura-de-formato-futuro)
