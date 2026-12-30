# F3-QA · Android físico pendiente

> Protocolo histórico de F3. [DEC-QA-001](../../DEC-QA-001.md) traslada la validación física a F10 sobre el paquete pertinente de esa fase. El [protocolo complementario en emulador](ANDROID_EMULATOR.md) gobierna F3-QA.

**Estado a 30/12/2026: prueba física sin ejecutar.** Durante F3-R06 el propietario confirmó que no tenía un teléfono disponible. En F3-QA se volvió a consultar ADB 35.0.2 con `adb -P 15037 devices -l`. El comando terminó con código 0 y devolvió cero dispositivos. Por tanto, quedaron pendientes instalación, tacto y ergonomía, y guardado y reanudación tras suspender en un teléfono.

## Paquete de prueba

APK reutilizado de F3-R06, asociado a la candidata congelada de F3-QA mediante cotejo de las fuentes y recursos. SHA-256 `967f84a6b904ad9c7595c23cf59cfd29d738688b1882cac0164f2761324aab86`, paquete `org.example.murdokus.r06`, SDK mínimo 24, ABI `arm64-v8a` y `x86_64`. Firma de depuración v2 y v3 verificada. El manifiesto declara orientación horizontal. [APK local](../../../../build/f3-r06-dev/murdokus-r06-debug.apk) · [Registro de integridad](../../../../build/f3-qa/integrity.log)

## Protocolo pendiente

1. Identificar un teléfono Android autorizado con depuración USB y registrar modelo, versión, orientación y versión de Godot. Verificar de nuevo el SHA-256 del APK antes de instalar. Instalar y arrancar en horizontal sin reutilizar datos de otro paquete.
2. Desplazar el tablero 9×9 y alcanzar I9 por toque. Colocar y retirar sospechosos y la ficha opcional de víctima. Verificar una infracción pública de fila o columna, el estado hipotético y que ocho fichas exigidas completan el borrador con o sin la ficha de víctima.
3. En AC-01, desplazar, girar y revelar un soporte. En AC-02, seleccionar diferencias reales y usar zoom. En AC-05, sombrear con gesto y comprobar la selección de región como alternativa. Dejar progreso parcial antes de reanudar y comprobar que el resultado aparece una vez.
4. Cambiar entre ES y EN. Guardar con el tablero y los instrumentos iniciados. Enviar la aplicación a segundo plano, volver y probar el relanzamiento. Verificar idioma, vista, momento, posiciones, notas y progreso instrumental. Registrar tiempos, capturas, problemas y resultado por paso con el mismo APK.

La verificación del manifiesto Android y la interacción simulada en Windows son evidencias separadas. [Dictamen](README.md)
