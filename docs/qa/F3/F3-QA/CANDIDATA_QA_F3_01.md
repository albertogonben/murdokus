# QA-F3-01 · Corrección DEV y candidata para revisión independiente

**Lista para QA independiente.** El [dictamen complementario anterior](DICTAMEN_COMPLEMENTARIO.md) conserva su validez para el APK R06 original. F3 sigue pendiente de revisión independiente y F4 permanece bloqueada.

## Comportamiento corregido

Antes de abrir la ranura de destino para escritura, el almacén comprueba su integridad y versión. Si contiene un formato futuro, el guardado manual o por suspensión devuelve el estado habitual de error y conserva sus bytes. Cuando la otra ranura contiene la última instantánea v1 aceptada, también la conserva como punto de recuperación. Los cambios de sesión siguen disponibles en memoria. El lector continúa admitiendo v1 y la recuperación desde la ranura anterior cuando la más reciente está truncada o contiene un borrador inválido. El código protege versiones futuras del sobre de guardado y deja las migraciones completas para sus fases previstas.

## Identidad de entrega

Rama `f3`, base Git `19b716a9f66daf8df3143811e9180fb822c6cfbf`. La candidata de 205 archivos deriva del árbol de ese commit con dos archivos superpuestos: el almacén de guardados y su prueba de integración. Los cambios locales concurrentes y la documentación de esta entrega quedan fuera de la instantánea. El perfil de exportación conserva los ajustes de depuración R06 en una copia separada.

| Artefacto | SHA-256 |
| --- | --- |
| [Manifiesto de 205 archivos](../../../../build/f3-qa-fix/CANDIDATE.sha256) | `2BF0A1D3C13C6952B101C43BD1A41EBF2B72CC1755717782F2FBF0D0D29D3D33` |
| [ZIP de fuentes](../../../../build/f3-qa-fix/murdokus-qa-f3-01-source.zip) | `8A180A50129B62FACF8A9A7F9E4BCE9BA0961DCF90087A0DCD84AA1B8B366F18` |
| [APK Android de depuración](../../../../build/f3-qa-fix/murdokus-qa-f3-01-debug.apk) | `776B68AA37C74DBD8B8B8FF5400C956C05C400705A43F94B23503C2F6645213E` |

Verificados los 205 archivos de la copia y el ZIP, y las fuentes de ejecución de la copia de exportación. El APK mantiene `org.example.murdokus.r06`, SDK mínimo 24, ABI arm64-v8a y x86_64, firma v2/v3 y orientación horizontal. Distinguir ambos APK por SHA-256. [Parche](../../../../build/f3-qa-fix/QA-F3-01.patch) · [Firma](../../../../build/f3-qa-fix/apksigner.log) · [Metadatos](../../../../build/f3-qa-fix/apk-metadata.log)

## Verificación DEV y entrega a QA

- Suite `pwsh -NoProfile -File tests/check.ps1 -Godot <Godot-console>` sobre copia de los bytes congelados, con APPDATA y LOCALAPPDATA aislados. Windows 10.0.26300, Godot `4.8.stable.official.6b1d9928d`, fixtures estáticos. Pasaron 617 comprobaciones F3 y F2-RET 21/21. La integración completó 36 comprobaciones en 654 ms, seis nuevas para formato futuro aislado y mixto, guardado manual y suspensión, recuperación v1 y preservación byte a byte. [Registro](../../../../build/f3-qa-fix/check.log)
- Control negativo con el almacén original y la nueva prueba en otra copia. Terminó con código 1 y detectó tres incumplimientos de protección. [Registro](../../../../build/f3-qa-fix/control-negativo.log)
- Para QA independiente, cotejar el nuevo APK e instalarlo en un AVD limpio. Reutilizar la [reproducción Android anterior](DICTAMEN_COMPLEMENTARIO.md#qa-f3-01--bloqueante-por-pérdida-de-progreso) con un guardado sintético íntegro. Comprobar que la ranura futura no se carga ni cambia al intentar guardar, que se indica el fallo y que un perfil mixto conserva ambas ranuras. Repetir el guardado v1, suspensión, relanzamiento y recuperación con ambas ranuras compatibles. Seleccionar el resto de la regresión según [DEC-QA-001](../../DEC-QA-001.md). La validación funcional del nuevo APK en emulador queda pendiente para ese QA.

Una sesión DEV. Tiempo humano y consumo de créditos sin medición. Entrega local sin commit ni publicación.
