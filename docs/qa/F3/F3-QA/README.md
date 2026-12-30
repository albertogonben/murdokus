# F3-QA · Dictamen independiente

> **Actualización operativa · DEC-QA-001.** El dictamen del 30/12/2026 se conserva como antecedente. La prueba física se traslada a F10. El APK R06 original recibió **NO APTO** por QA-F3-01. [Dictamen complementario histórico](DICTAMEN_COMPLEMENTARIO.md) La candidata corregida recibió **APTO** en la revisión independiente; queda pendiente la aceptación del propietario. [Dictamen vigente](DICTAMEN_QA_F3_01.md) [Decisión](../../DEC-QA-001.md) · [Protocolo](ANDROID_EMULATOR.md) · [Prompt](PROMPT_COMPLEMENTARIO.md)

**INDETERMINADO · 30/12/2026.** La regresión y los contrastes técnicos ejecutados fueron satisfactorios para el alcance F3 probado. Queda sin evidencia la prueba de la candidata en un teléfono Android. ADB devolvió cero dispositivos. La aceptación anterior de R06 correspondía a su entrega DEV con esa prueba pendiente. F3 sigue pendiente de cierre y F4 permanece bloqueada. [Prueba física pendiente](ANDROID_FISICO.md) · [Puerta del plan](../../../PLAN_RECONCILIACION_F3.md#5-puerta-de-cierre-y-transición-a-f4)

## Identificación y método

El 30/12/2026 el propietario aceptó el dictamen **INDETERMINADO** y confirmó que sigue sin disponer de un teléfono Android. F3 queda pendiente de la prueba física en la candidata identificada. [Registro en seguimiento](../../../SEGUIMIENTO.md)

- Rama `f3`, base Git `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`, por delante de `origin/f3` en ocho commits. La candidata incluye la reconciliación y los mockups locales, con archivos rastreados y sin rastrear. Su identidad es el SHA-256 `B5B67DA7A065799D02A37F062F746311C00D6E3C76912B1E1C456C3C62D8EC74` del manifiesto de 199 archivos. Se ejecutó sobre copias de trabajo y se preservaron los bytes congelados. [Manifiesto de la candidata](CANDIDATE.sha256)
- Las expectativas se fijaron antes de releer las conclusiones de DEV. El contraste espacial y de persistencia estuvo a cargo de un revisor en un contexto separado, con oráculos propios. La validación usó Windows 10.0.26300, PowerShell 7.7.0, Git 2.52.0.windows.1 y Godot `4.8.stable.official.6b1d9928d`. Se usaron fixtures estáticos, MIS-001-R03 v0.1, catálogo v0.2 y pruebas sintéticas. No intervino un generador ni una semilla procedural. [Expectativas](EXPECTATIVAS.md) · [Oráculo técnico](ORACULO-TECNICO.md)

## Resultados

| Comprobación | Resultado |
| --- | --- |
| Identidad y origen | Candidata 199/199. Se verificaron el ZIP oficial y los 21 documentos de F2-RET contra su manifiesto y el destino. Los 157 archivos del ZIP R06 también coincidieron con su manifiesto. En la intersección con QA, 156 archivos conservan sus bytes y el seguimiento incorpora las entradas posteriores. |
| Plano y CSP · QA-02/03/10 | 7.462 comprobaciones del revisor técnico sin fallos. Las 6.561 distancias del plano coinciden con Floyd–Warshall. La pared A3–A4 obliga a un recorrido de 3 y la puerta B3–B4 permite un paso directo de 1. E5 es transitable y no ocupable. El enumerador de referencia concordó con cero, una y varias proyecciones en 6, 8 y 10 tableros. La deducción temporal funciona hacia atrás. El límite sin nodos devolvió indeterminado conforme al contrato. En las variantes de contexto libre se observaron 549 y 563 nodos y menos de 80 ms en este equipo. |
| Hipótesis y persistencia de formato actual · QAR-01, QA-12 parcial | Ocho fichas requeridas, víctima opcional y estado hipotético sin efecto en completitud. Se comprobaron conflictos, retirada y conservación de notas y momento. 15 comprobaciones adicionales de persistencia por UI y archivo, incluida la recuperación de la ranura anterior cuando la más reciente está truncada. |
| Regresión e instrumentos · QA-08 | Suite headless satisfactoria, 611 comprobaciones en 8,53 s. Arranque ES/EN, regresión integrada de los tres instrumentos y control negativo detectado. Un ensayo independiente de AC-01, AC-02 y AC-05 pasó 29/29 en 203 ms. Cubrió ocultación inicial, límites de tolerancia, selección semántica, umbral de cobertura, restauración parcial, alternativa sin arrastre y emisión única del resultado. |
| APK y Android · QA-14 parcial | 53/53 fuentes de ejecución cotejadas con la copia de exportación R06 y 6/6 recursos públicos presentes en el APK. Firma v2/v3, ABI y orientación horizontal verificadas. No se repitió la compilación, pues el paquete y su procedencia pudieron cotejarse. La instalación, ergonomía, interacción y reanudación en teléfono siguen pendientes. |
| Diseño conceptual | V01–V08 constan con entregables y evidencia en la copia congelada. El propietario revisó y aprobó las ocho propuestas, con los retratos revisados de V05. Esas aprobaciones son conceptuales. El respaldo definitivo del veredicto, la carrera persistente y el generador conservan sus fases de validación. |

[Informe técnico independiente](INFORME-TECNICO.md) · [Regresión headless](../../../../build/f3-qa/headless.log) · [Contraste espacial](../../../../build/f3-qa/spatial-run.log) · [Persistencia](../../../../build/f3-qa/spatial-persistence.log) · [Instrumentos](../../../../build/f3-qa/instruments.log) · [ZIP y APK](../../../../build/f3-qa/integrity.log)

## Hallazgo QA-F3-01 · Ranura de formato futuro

En un perfil de prueba aislado, el revisor escribió una ranura sintética con cabecera de versión 2 y 1.172 bytes. La candidata, que admite el esquema 1, no cargó esa ranura. Tras pulsar **Guardar avance**, la sobrescribió con 928 bytes y devolvió el estado `F3_SAVED`. El oráculo de compatibilidad espera conservar la ranura desconocida. El impacto potencial es pérdida del guardado si una versión anterior opera sobre un perfil de una versión posterior.

**Severidad en compatibilidad: bloqueante por pérdida de progreso.** Se reprodujo con el formato futuro sintético. Las pruebas de restauración del esquema 1 de F3 pasaron. El plan sitúa el guardado y la recuperación completos en F5-T06 y la compatibilidad y las migraciones en F8-T02. Se registra como hallazgo abierto para esos alcances. El dictamen de la puerta F3 se mantiene indeterminado por la prueba física pendiente. [Reproducción](../../../../build/f3-qa/spatial-persistence.log) · [Modelo de datos §12](../../../design/MODELO_DATOS.md) · [Plan técnico](../../../design/PLAN_TECNICO.md)

## Reproducción y conservación

Desde la raíz, `pwsh -NoProfile -File build/f3-qa/integrity.ps1` coteja el ZIP oficial, ambos manifiestos, la copia de exportación y el APK. Para la regresión, ejecutar `./tests/check.ps1 -Godot <ruta-al-binario-console-4.8>` en una copia de la candidata con `APPDATA` y `LOCALAPPDATA` de QA aislados. El ensayo independiente de instrumentos usa [instruments.gd](../../../../build/f3-qa/instruments.gd) con `--headless --path <copia> --script instruments.gd`; el archivo de ensayo se agrega solo a la copia. Los registros están en `build/f3-qa/`.

La repetición de la suite se hizo para obtener ejecución independiente en la copia congelada posterior a la línea visual. Se reutilizaron el APK y la prueba documentada de su procedencia. Una sesión de QA con revisión técnica separada, sin medición de tiempo humano ni créditos. Los únicos cambios de entrega son el dictamen, las evidencias de QA y el apunte de seguimiento. Sin commit, push ni PR. F4 queda sin iniciar. [Seguimiento](../../../SEGUIMIENTO.md)
