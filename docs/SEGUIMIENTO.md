# Seguimiento

## F3-T01 · 26/12/2026 · Aprobada por el propietario

- Entrada del propietario con F2 aprobada y autorización exclusiva de infraestructura. Referencias en docs/design (LEEME, REVISION_F2, PLAN_TECNICO, ARQUITECTURA y ESTRATEGIA_QA).
- Base F2 en main `9790f50`. Rama `f3`. Commit local autorizado e identificado por `chore(F3-T01): preparar proyecto Godot 4.8, pruebas headless, CI y roles Codex`. Para consultar su SHA, ejecutar `git log -1 --format=%H --fixed-strings --grep="chore(F3-T01):" f3`.
- Cambios en configuración Git, project.godot, export_presets.cfg, src, content, assets, tests, .github/workflows, .agents/skills, README.md, AGENTS.md y documentación operativa en docs. F2 intacta.
- [Evidencia DEV y reintentos](qa/F3/F3-T01/README.md). Arranque, control negativo, exportaciones y validación local correctos. Pendientes ejecución remota de CI y prueba Android real. Sin aceptación de fase.
- Una sesión de trabajo. Tiempo humano y consumo de créditos sin medición disponible. Sin servicios contratados.
- La dependencia F3-T02 se autorizó por separado.

## F3-T02 · 26/12/2026 · Aprobada por el propietario

- Autorización exclusiva para contratos mínimos, catálogo y fixture público. Base `cad0f5c` en `f3`. Referencias aprobadas en PLAN_TECNICO, ARQUITECTURA, MODELO_DATOS y el expediente de MIS-001.
- [Contratos públicos](CONTRATOS_F3_T02.md) implementados en src/domain/contracts y src/infrastructure/content. Catálogo ES/EN bajo content/missions/MIS-001 y fixture sintético bajo tests/fixtures.
- Suite de contratos integrada en tests/check.ps1. [Evidencia DEV](qa/F3/F3-T02/README.md) con 41 comprobaciones, verificación de empaquetado y F2 intacta. QA independiente de fase pendiente.
- Una sesión de trabajo. Tiempo humano y consumo de créditos sin medición disponible.
- Aprobación y commit local autorizados el 26/12/2026. Commit en `f3` identificado por `feat(F3-T02): añadir contratos mínimos, catálogo y fixture público`.
- La dependencia F3-T03 se autorizó por separado.

## F3-T03 · 30/12/2026 · Aprobada por el propietario

- Autorización exclusiva para grafo, obstáculos, BFS y reglas públicas. Base `40eb957` en `f3`. Referencias en PLAN_TECNICO, MODELO_DATOS §§3 y 7, MOTORES §4 y RF-ESP-002–005 y 011–013.
- [Contratos espaciales](CONTRATOS_ESPACIALES.md) en src/domain/spatial. Lector ampliado para aristas en el fixture sintético v2 con compatibilidad v1.
- [Evidencia DEV](qa/F3/F3-T03/README.md) del 26/12/2026 con 34 comprobaciones nuevas, regresión F3-T01/F3-T02 y manifiesto F2 intacto. QA independiente de fase pendiente.
- Una sesión de implementación. Tiempo humano y consumo de créditos sin medición disponible.
- Aprobación y commit local autorizados el 30/12/2026. Commit en `f3` identificado por `feat(F3-T03): implementar grafo, BFS y reglas públicas`.
- La dependencia F3-T04 se autorizó por separado.

## F3-T04 · 30/12/2026 · Aprobada por el propietario

- Autorización exclusiva para CSP espacial conjunto y unicidad. Base revisada `c1e0481` en `f3`. Referencias en PLAN_TECNICO, ARQUITECTURA §7, MOTORES §§4 y 8, RF-ESP-014 y ESTRATEGIA_QA §4.
- [Contrato del CSP espacial](CONTRATO_CSP_ESPACIAL.md) y núcleo en src/domain/deduction, con reglas públicas y grafo de F3-T03. Resuelve los estados conjuntamente y cuenta proyecciones distintas sobre los tableros incluidos.
- [Evidencia DEV](qa/F3/F3-T04/README.md) con 238 comprobaciones, comparación con el enumerador exhaustivo, límites de búsqueda, regresiones F3-T01 a F3-T03 y 19 coincidencias en el manifiesto F2. La evidencia cubre el fixture sintético en Windows. QA independiente de fase pendiente.
- Una sesión de implementación. Tiempo humano y consumo de créditos sin medición disponible.
- Aprobación y commit local autorizados el 30/12/2026. Commit en `f3` identificado por `feat(F3-T04): implementar CSP espacial conjunto y unicidad`.
- La dependencia F3-T05 se autorizó por separado.

## F3-T05 · 30/12/2026 · Aprobada por el propietario

- Autorización exclusiva para tablero provisional y proyección pública. Rama `f3`, base revisada `0f6da94`. Referencias en PLAN_TECNICO, ARQUITECTURA §7, MODELO_DATOS §7, RF-ESP-010–013 y DIRECCION_ARTISTICA_UX.
- La escena inicial abre dos momentos sintéticos localizados en ES/EN. Permite colocar y retirar fichas, anotar casillas, cambiar de momento y deshacer o rehacer en el borrador activo. Los avisos y la completitud se derivan de las reglas públicas.
- [Evidencia DEV](qa/F3/F3-T05/README.md) con 15 comprobaciones, regresiones previas, manifiesto F2 y verificación de paquetes Windows y Android. Borradores en memoria. QA independiente de fase pendiente.
- Una sesión de implementación. Tiempo humano y consumo de créditos sin medición disponible.
- Aprobación y commit local autorizados el 30/12/2026. Commit en `f3` identificado por `feat(F3-T05): añadir tablero provisional y proyección pública`.
- La dependencia F3-T06 se autorizó por separado.

## F3-T06 · 30/12/2026 · Aprobada por el propietario

- Autorización exclusiva para AC-01 superposición. Rama `f3`, base revisada `9bd7fc0`. Referencias en PLAN_TECNICO, ACERTIJOS_DINAMICOS, MOTORES §6 y MODELO_DATOS §8.
- Sesión de superposición con dos soportes sintéticos ES/EN, marcas, ventanas, giro y arrastre. Alternativa por botones y lectura instrumental tras comprobar la transformación. Tolerancia provisional de 150 unidades normalizadas.
- [Evidencia DEV](qa/F3/F3-T06/README.md) con 45 comprobaciones, regresiones previas y manifiesto F2. La restauración se verifica en memoria y el tacto mediante eventos de prueba. QA independiente de fase pendiente.
- Una sesión de implementación. Tiempo humano y consumo de créditos sin medición disponible.
- Aprobación y commit local autorizados el 30/12/2026. Commit en `f3` identificado por `feat(F3-T06): implementar AC-01 superposición`.
- La dependencia F3-T07 se autorizó por separado.

## F3-T07 · 30/12/2026 · Aprobada por el propietario

- Autorización exclusiva para AC-02 comparación. Rama `f3`, base revisada `1209b2a`. Referencias en PLAN_TECNICO, ACERTIJOS_DINAMICOS, MOTORES §6 y MODELO_DATOS §8.
- Dos versiones sintéticas ES/EN con selección por campo y zoom compartido. El dominio distingue cambios semánticos de cambios de orden y formato. La confirmación entrega observaciones instrumentales.
- [Evidencia DEV](qa/F3/F3-T07/README.md) con 38 comprobaciones, regresiones previas y manifiesto F2. La restauración se verifica en memoria y la vista mediante señales de controles. QA independiente de fase pendiente.
- Una sesión de implementación. Tiempo humano y consumo de créditos sin medición disponible.
- Aprobación y commit local autorizados el 30/12/2026. Commit en `f3` identificado por `feat(F3-T07): implementar AC-02 comparación`.
- La dependencia F3-T08 se autorizó por separado.

## F3-T08 · 30/12/2026 · Aprobada por el propietario

- Autorización exclusiva para AC-05 impresiones. Rama `f3`, base revisada `e8d6346`. Referencias en PLAN_TECNICO, ACERTIJOS_DINAMICOS, ARQUITECTURA ADR-11, MOTORES §6 y MODELO_DATOS §8.
- Bloc sintético ES/EN con cobertura discreta por arrastre o selección de zona. Umbral provisional del 85 % por zona con marcas, lectura instrumental única y pausa con reanudación. Los datos de lectura aparecen en la proyección al alcanzar el umbral.
- [Evidencia DEV](qa/F3/F3-T08/README.md) con 44 comprobaciones, regresiones previas y manifiesto F2. La restauración se verifica en memoria y la interacción con eventos de Godot. QA independiente de fase pendiente.
- Una sesión de implementación. Tiempo humano y consumo de créditos sin medición disponible.
- Aprobación y commit local autorizados el 30/12/2026. Commit en `f3` identificado por `feat(F3-T08): implementar AC-05 impresiones`.
- La dependencia F3-T09 se autorizó por separado.

## F3-T09 · 30/12/2026 · Aprobada por el propietario

- Autorización exclusiva para integración mínima y prueba Android. Rama `f3`, base revisada `bdd0c9a`. Referencias en PLAN_TECNICO, ARQUITECTURA §§9 y 13 y consolidación F2-T04.1, DIRECCION_ARTISTICA_UX y REVISION_F2.
- Navegación compartida entre tablero y AC-01, AC-02 y AC-05, cambio ES/EN y guardado local parcial, manual y al suspender. Ajuste del tablero en horizontal a partir de la primera inspección Android.
- [Evidencia DEV](qa/F3/F3-T09/README.md) con 12 comprobaciones nuevas, regresiones previas, 19 coincidencias del manifiesto F2 y prueba Android 16 sin Wi-Fi ni datos. Registra APK, arranque, memoria, resultados de interacción y restauración en el emulador.
- Una sesión de implementación. Tiempo humano y consumo de créditos sin medición disponible.
- Aprobación y commit local autorizados el 30/12/2026. Commit en `f3` identificado por `feat(F3-T09): integrar prototipos y validar Android`.
- La prueba en teléfono físico queda pendiente. ADB solo detectó el emulador durante la validación DEV. El QA independiente de fase requiere autorización propia.

## Revisión TECH de alineación F3/F2-RET · 30/12/2026

- Alcance: revisión documental y estática de la candidata `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4` en `f3` (base común con `main`: `b1d3ed9`; árbol limpio al comenzar). No es QA independiente ni autorización de corrección, cambio de baseline, desarrollo o avance a F4.
- Fuentes: `docs/design/REVISION_F2.md`, `PLAN_TECNICO.md`, `DIRECCION_ARTISTICA_UX.md`, contratos y evidencias DEV, y el acta oficial `ACTA_CIERRE_F2_RETROSPECTIVA.md` y `TRASPASO_CODEX_F3.md` de 30/12/2026. Estos últimos confirman que F2-RET sustituye la baseline anterior. El ZIP oficial no se ha materializado ni se ha verificado su manifiesto en el repositorio; `docs/design/` conserva F2-T10.
- F3-T01 a T09 constan aprobadas individualmente. Se reutilizan las evidencias de las 467 comprobaciones DEV de T02–T09, sin repetirlas. No se encontró dictamen independiente F3-QA. El teléfono físico sigue pendiente. Los manifiestos comprobados en DEV corresponden a F2 anterior.
- RET-001 (brecha): `content/prototypes/board-0.json` y `board-1.json` son fixtures 3×3 con dos sospechosos; `src/domain/spatial/public_board_rules.gd` rechaza IDs ajenos a los sospechosos y `src/application/investigation/board_draft.gd` no representa víctima opcional ni su estado hipotético. El CSP ya cuenta proyecciones de tableros incluidos y distingue cero/una/varias/indeterminada, pero no queda acreditada la viabilidad de 9×9 con ocho sospechosos y víctima opcional.
- RET-002 (parcialmente cubierto): grafo y BFS de aristas dirigidas, ocupabilidad y transitabilidad diferenciadas; falta evidenciar escala candidata, paredes y puertas en el plano 9×9 y su representación pública. RET-004: tres acertijos digitales integrados, con guardado parcial y ensayo en emulador; falta comprobación a escala y tacto físico. La obligación de no bloquear el veredicto se comprueba en F5, no en este prototipo.
- RET-003/005/006 y OPT-001: trasladar los criterios aprobados a F4/F6 (presencia), F4/F5 (respaldo automático del veredicto), F8 (carrera sin economía) y F7 (filtros y registro versionado), respectivamente; no adelantar su implementación. El orden de fases y las 42 unidades originales permanecen vigentes según el acta.
- Propuesta pendiente de aprobación: incorporar y verificar F2-RET; adaptar contratos y reglas públicas; construir fixture/plano candidato 9×9 y validar CSP conjunto; adaptar tablero visual provisional y persistencia; verificar regresión integrada y dispositivo físico; identificar una nueva candidata y someterla a QA independiente. En paralelo solo tras autorización, plantear diseño visual provisional (murdoku, habitación/escenario, mesa, interrogatorio, expediente, resolución y despacho), PC/Android horizontal. El arte definitivo se mantiene en F9.
- Criterio observable propuesto: trazabilidad F2-RET, prueba de ocho fichas obligatorias y víctima opcional retirable sin fuga de verdad, aristas/BFS y unicidad conjunta a escala, tres acertijos reanudables, ergonomía y regresión sobre nueva candidata. QA fija sus propias expectativas; TECH no emite APTO/NO APTO.
- Evidencia reproducible de esta revisión: `git status -sb`, `git branch -vv`, `git rev-parse HEAD`, `git merge-base main f3`, `git diff --stat main..f3 -- docs/design`; lectura de los fixtures anteriores, reglas públicas, borrador, evidencia T04/T05/T09 y captura `qa/F3/F3-T09/tablero-restaurado.png`. Captura de UI funcional gris 3×3, no diseño de producto final. Sin ejecución de pruebas nuevas, sin cambios de código ni de diseño normativo; esta entrada de seguimiento es el único cambio.

## Aprobación de hoja de ruta previa a F4 · 30/12/2026

- El propietario aprueba seguir la secuencia propuesta: actualización documental F2-RET, reconciliación técnica de F3 y diseño conceptual temprano, QA independiente de F3 y, solo tras cierre aceptado, F4.
- Se incorpora el [plan operativo de reconciliación y diseño conceptual](PLAN_RECONCILIACION_F3.md), con F3-R01–R06, F3-V01–V08, dependencias, criterios observables y trazabilidad de la retrospectiva. Las 42 unidades del plan normativo original y las aprobaciones F3-T01–T09 se preservan; las unidades adicionales no sustituyen tareas anteriores. Las dos líneas pueden avanzar tras R01 con autorizaciones individuales; el diseño conceptual se revisará antes de cerrar F3 y el arte definitivo sigue en F9.
- Primera tarea: F3-R01, incorporación y verificación de la baseline oficial. Se prepara el encargo de Codex; esta sesión no ejecuta la importación ni autoriza automáticamente tareas R02 en adelante. Pendiente localizar/materializar el ZIP oficial y verificar su manifiesto. `docs/design/` no se altera en este registro de planificación.
- Referencia de trabajo: rama `f3`, HEAD `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`, ocho commits locales por delante de `origin/f3`; se conserva la modificación previa de esta revisión TECH. Se enlaza el plan operativo desde `docs/CODEX.md` y `README.md`. `git status -sb`, `git branch -vv`, `git rev-parse HEAD` y revisión del diff como evidencia. Sin pruebas de juego nuevas, sin código, sin imágenes, sin commit, push ni PR. F3-QA y F4 continúan pendientes.

  ## F3-R01 · 30/12/2026 · Pendiente de revisión y aprobación del propietario

- Autorización exclusiva para incorporar y reconciliar F2-RET. Rama `f3`, base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. Los cambios locales previos de README, CODEX, seguimiento y plan aprobado se conservaron.
- El ZIP oficial aportado desde Biblioteca dio SHA-256 `997aaaa00725f015b23a15b27aa4e97e103ec2350c3a69f55e694a81a87e3ad4`. Se verificaron 21/21 documentos antes y después de la incorporación. El inventario de 22 archivos incluye el manifiesto original. Las copias independientes del acta y del traspaso coinciden con sus equivalentes en el ZIP. [Entrada oficial F2-RET](design/LEEME.md) · [Evidencia TECH](qa/F3/F3-R01/README.md)
- El contraste conserva el orden de las 42 unidades normativas y sitúa los criterios F2-RET en las tareas del plan aprobado. Las comprobaciones espaciales de VM-03/VM-06 corresponden a F3. La presencia narrativa y la prueba criminal corresponden a F4, con simulación de presencia en F6. No se detectaron conflictos normativos sin resolver. Sigue pendiente la validación con teléfono físico en R06 y la revisión visual antes del QA independiente de la nueva candidata.
- Cambios acotados a las copias oficiales en `docs/design/`, esta entrada y la evidencia de R01. El verificador documental existente devuelve `F2 OK (21)`. No se ejecutaron pruebas de juego ni se emitió dictamen QA. Sin cambios de código o contratos ejecutables y sin commit, push ni PR.
- Una sesión TECH. Copia por bytes y comprobación inmediata de destino en 561 ms tras un reintento. Tiempo humano y consumo de créditos sin medición. La dependencia siguiente es F3-R02, previa aprobación de R01 y autorización propia.

## F3-R02 · 30/12/2026 · Pendiente de revisión y aprobación del propietario

- El propietario aprueba F3-R01 y autoriza exclusivamente F3-R02 en `f3`. Base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4` con F2-RET aprobada en el árbol local. Se conservaron los cambios previos.
- Identidad de víctima desde el catálogo público, hipótesis opcional de ubicación y vida y exclusividad compartida. Las fichas obligatorias siguen determinando la completitud. El borrador admite edición, retirada, deshacer/rehacer y restauración compatible. [Contrato espacial](CONTRATOS_ESPACIALES.md#víctima-opcional--f3-r02)
- Suite headless exitosa con 497 comprobaciones de T02–T09, incluidas 30 nuevas de contrato y borrador. Manifiesto F2-RET 21/21. Una sesión DEV, 8,735 s de suite, tiempo humano y consumo de créditos sin medición. [Evidencia DEV](qa/F3/F3-R02/README.md)
- Entrega local sobre la misma base, sin commit, push ni PR. El plano 9×9 corresponde a F3-R03 y requiere revisión de R02 y autorización propia. QA independiente de fase pendiente.

## F3-R03 · 30/12/2026 · Pendiente de revisión y aprobación del propietario

- El propietario aprueba F3-R02 y autoriza exclusivamente F3-R03 en `f3`. Base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4` con R01 y R02 aprobadas en el árbol local. Se conservaron los cambios previos.
- Plano candidato MIS-001 con 81 casillas, ocho zonas, paredes modeladas en aristas y ocho puertas bidireccionales. Fixture público v3, con 79 casillas transitables y 78 ocupables. Las versiones anteriores siguen admitidas. [Fixture](../tests/fixtures/mis001_candidate_9x9.json) · [Plano y evidencia DEV](qa/F3/F3-R03/README.md)
- Suite headless exitosa con 534 comprobaciones de T02–T09, incluidas 37 nuevas de plano, aristas, BFS y colocaciones. Manifiesto F2-RET 21/21. Una sesión DEV, 8,242 s de suite, tiempo humano y consumo de créditos sin medición.
- Entrega local sobre la misma base, sin commit, push ni PR. Las configuraciones de prueba acreditan representación espacial. La viabilidad del CSP conjunto a esa escala queda en F3-R04, previa revisión de R03 y autorización propia. La realización narrativa de MIS-001 sigue en F4.

## F3-R04 · 30/12/2026 · Pendiente de revisión y aprobación del propietario

- El propietario aprueba F3-R03 y autoriza exclusivamente F3-R04 en `f3`. Base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4` con R01–R03 aprobadas en el árbol local. Se conservaron los cambios previos.
- CSP conjunto sobre el fixture 9×9, con filtrado por filas y columnas fijadas y reutilización del BFS por origen e instantánea pública. La proyección cuenta únicamente posiciones de sospechosos en tableros incluidos. [Contrato del CSP](CONTRATO_CSP_ESPACIAL.md#escala-99--f3-r04)
- Contraste independiente en conjuntos de 6, 8 y 10 tableros con cero, una, varias o resultado indeterminado. La suite headless pasó 593 comprobaciones, 59 nuevas de R04, y verificó F2-RET 21/21. Una sesión DEV, 14,584 s de suite, tiempo humano y consumo de créditos sin medición. [Evidencia DEV y mediciones](qa/F3/F3-R04/README.md)
- Entrega local sobre la misma base, sin commit, push ni PR. Las mediciones corresponden a casos sintéticos espaciales. La integración con tablero, proyección pública y persistencia queda en F3-R05, previa revisión de R04 y autorización propia.

## F3-R05 · 30/12/2026 · Pendiente de revisión y aprobación del propietario

- El propietario aprueba F3-R04 y autoriza exclusivamente F3-R05 en `f3`. Base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4` con R01–R04 aprobadas en el árbol local. Se conservaron los cambios previos.
- Tablero provisional 9×9 en la entrada habitual, dos momentos sintéticos, ocho sospechosos y ficha opcional V. Proyección pública de zonas, paredes, puertas y anotaciones. Edición y avisos en ES/EN, sin consulta a la verdad histórica. [Evidencia DEV](qa/F3/F3-R05/README.md)
- El perfil 9×9 guarda hipótesis, notas confirmadas, avance instrumental y momento activo en dos ranuras. Importa el avance compatible de los acertijos de 3×3 sin modificar sus archivos. Las posiciones y notas 3×3 permanecen en el perfil original.
- Suite headless exitosa con 611 comprobaciones, incluidas 18 nuevas. Manifiesto F2-RET 21/21. Una sesión DEV, 7,869 s de suite, tiempo humano y consumo de créditos sin medición. Ratón y tacto simulados en Godot a 960×450.
- Entrega local sobre la misma base, sin commit, push ni PR. La validación en teléfono real y la regresión de la nueva candidata quedan en F3-R06, previa revisión de R05 y autorización propia.

## F3-R06 · 30/12/2026 · Pendiente de validación en teléfono físico

- El propietario aprueba F3-R05 y autoriza exclusivamente F3-R06 en `f3`. Base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. Candidata DEV congelada con 157 archivos. SHA-256 del inventario `5c167c69c3262f898404f4c50f96097567d8d330c629e8a916a8e3da1df82890`. [Evidencia e identificación de la candidata](qa/F3/F3-R06/README.md)
- Regresión headless sobre la copia congelada con 611 comprobaciones en 8,612 s, incluida presentación a 960×450, reanudación del tablero y los tres instrumentos y manifiesto F2-RET 21/21. Una sesión DEV. Tiempo humano y consumo de créditos sin medición.
- APK Android de depuración firmado, arm64-v8a y x86_64, con orientación horizontal declarada. Se aplicó el icono provisional de la plantilla solo en la copia de exportación. SHA-256 del APK `967f84a6b904ad9c7595c23cf59cfd29d738688b1882cac0164f2761324aab86`.
- ADB no detectó un teléfono y el propietario confirmó que no había uno disponible. Instalación, tacto y ergonomía, y guardado y reanudación tras suspender en teléfono físico pendientes. La entrega DEV queda como cambios locales, sin commit, push ni PR. QA independiente sin iniciar.

## F3-V01 · 30/12/2026 · Pendiente de revisión y aprobación del propietario

- El propietario aprueba la entrega DEV de F3-R06 con la prueba física pendiente y autoriza exclusivamente F3-V01 en `f3`. Base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. Referencias GDD §§1–3, ART-01, ART-10 y la fila V01 del plan operativo.
- Propuesta de expediente contemporáneo al anochecer, con tinta para operar y papel para leer. Conserva los seis tonos de ART-01 y propone Source Serif 4 y Source Sans 3, jerarquía, iconos bilingües, estados públicos y escalas iniciales para PC y Android horizontal. [Propuesta](visual/F3/F3-V01/README.md) · [Muestrario](visual/F3/F3-V01/muestrario.html)
- Se calcularon contrastes de los pares de color y se comprobó el muestrario en Chrome. Una sesión de diseño, tiempo humano y consumo de créditos sin medición. La comprobación de tipografía en el juego y la ergonomía en teléfono quedan pendientes. [Evidencia](qa/F3/F3-V01/README.md)
- Entrega documental y conceptual local, sin commit, push ni PR. La candidata DEV y F2-RET conservan sus fuentes. La composición del Murdoku corresponde a F3-V02, tras revisión de V01 y autorización propia.

## F3-V02 · 30/12/2026 · Pendiente de revisión y aprobación del propietario

- El propietario aprueba F3-V01 y autoriza exclusivamente F3-V02 en `f3`. Base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. Entradas aprobadas: identidad V01, geometría candidata R03 y F2-RET.
- Mockup del tablero 9×9 para PC y Android horizontal, con cronología, ocho fichas obligatorias, víctima opcional, zonas, fronteras, expediente, pistas y notas. En Android se conserva el tablero al cambiar de panel y se ofrecen ampliación y selección de fila y columna. [Mockup y guía](visual/F3/F3-V02/README.md)
- Revisión visual a 1280×720 y 960×450 y 24 comprobaciones de navegación, edición y geometría en navegador. La ergonomía física permanece pendiente. Una sesión de diseño, tiempo humano y consumo de créditos sin medición. [Evidencia](qa/F3/F3-V02/README.md)
- Entrega conceptual local, sin commit, push ni PR. La candidata DEV y las fuentes de F2-RET conservan su contenido. F3-V03 requiere revisión de V02 y autorización propia.

## F3-V03 · 30/12/2026 · Pendiente de revisión y aprobación del propietario

- El propietario aprueba F3-V02 y autoriza exclusivamente F3-V03 en `f3`. Base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. Referencias: V01, V02, geometría candidata R03 y F2-RET.
- Mockup del plano de Finca Valdés y sus ocho vistas ambientales provisionales para PC y Android horizontal. Conserva la cuadrícula, la orientación, las fronteras y puertas de R03. Incluye navegación por plano y lista, conexiones directas y 16 puntos de inspección con selección equivalente. [Mockup y guía](visual/F3/F3-V03/README.md)
- Revisión visual a 1280×720 y 960×450, 28 comprobaciones de navegador y comparación del plano con el fixture. Una sesión de diseño, tiempo humano y consumo de créditos sin medición. La ergonomía física permanece pendiente. [Evidencia](qa/F3/F3-V03/README.md)
- Entrega conceptual local, sin commit, push ni PR. La candidata DEV y las fuentes normativas conservan su contenido. F3-V04 requiere revisión de V03 y autorización propia.

## F3-V04 · 30/12/2026 · Pendiente de revisión y aprobación del propietario

- El propietario aprueba F3-V03 y autoriza exclusivamente F3-V04 en `f3`. Base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. Referencias: identidad V01, ART-06, RET-004 y contratos conceptuales AC-01, AC-02 y AC-05.
- Mockup de la mesa compartida para PC y Android horizontal, con inventario conocido, superposición con dos soportes, comparación de versiones y sombreado virtual. Incluye pausa y reanudación en memoria, resultado instrumental y procedencia. [Mockup y guía](visual/F3/F3-V04/README.md)
- Revisión visual a 1280×720 y 960×450. Pasaron 23 comprobaciones de navegador en cada formato, con alternativas por botones y gestos de puntero simulados. Una sesión de diseño, tiempo humano y consumo de créditos sin medición. [Evidencia](qa/F3/F3-V04/README.md)
- Entrega conceptual local, sin commit, push ni PR. La candidata DEV y F2-RET conservan sus fuentes. La integración y la ergonomía física no se evaluaron en este mockup. F3-V05 requiere revisión de V04 y autorización propia.

## F3-V05 · 30/12/2026 · Pendiente de revisión y aprobación del propietario

- El propietario aprueba F3-V04 y autoriza exclusivamente F3-V05 en `f3`. Base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. Referencias: identidad V01, ART-04, ART-07, RET-003 y RF-DLG-001–010.
- Mockup de interrogatorio para PC y Android horizontal. Dos interlocutores de muestra, cinco estados expresivos en un visor independiente, nombre y rol visibles, coste de sesión, temas, estrategias y evidencia atribuida. El historial distingue declaración, resumen, nota y evidencia presentada. [Mockup y guía](visual/F3/F3-V05/README.md)
- Revisión visual a 1280×720 y 960×450. Pasaron 30 comprobaciones de navegador en cada formato. Una sesión de diseño, tiempo humano y consumo de créditos sin medición. Las expresiones y la ergonomía en teléfono quedan pendientes de validación humana y física. [Evidencia](qa/F3/F3-V05/README.md)
- Entrega conceptual local, sin commit, push ni PR. La candidata DEV y F2-RET conservan sus fuentes. F3-V06 requiere revisión de V05 y autorización propia.

### F3-V05 · Revisión de retratos · 30/12/2026

- Autorización expresa para dos retratos conceptuales semirrealistas e integración exclusiva en el mockup de V05. Los PNG de Beatriz Molina y Gabriel Torres sustituyen los bustos geométricos en el panel de entrevista para PC y Android horizontal. El visor conserva cinco esquemas de expresión junto al retrato base neutro. [Mockup](visual/F3/F3-V05/README.md) · [Archivos, prompts y evidencia](qa/F3/F3-V05/RETRATOS.md)
- Revisión visual a 1280×720 y 960×450 y 32 comprobaciones de navegador por formato. Carga de ambos PNG comprobada. La regresión Godot mantiene 611 comprobaciones y F2-RET 21/21. Los retratos ilustrados por expresión y la validación en teléfono siguen pendientes.
- Entrega local sobre `c0bc37b`, sin commit, push ni PR. Revisión del propietario pendiente. F3-V06 sin iniciar.

## F3-V06 · 30/12/2026 · Pendiente de revisión y aprobación del propietario

- El propietario aprueba F3-V05 con los retratos revisados y autoriza exclusivamente F3-V06 en `f3`. Base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. Referencias: identidad V01, ART-02, ART-08, ART-10, GDD §8 y RF-PIS-001–002 y 008.
- Mockup bilingüe del expediente y la cronología con cinco entradas sintéticas. Incluye lista y detalle, filtros, búsqueda, procedencia, notas, favoritos y conexiones manuales. Se distinguen hechos conocidos, declaraciones e hipótesis y se muestran únicamente momentos asociados a entradas visibles. [Guía y mockup](visual/F3/F3-V06/README.md)
- Revisión en Chrome a 1280×720 y 960×450, con 37 comprobaciones por formato. Una sesión de diseño, sin medición de tiempo humano ni créditos. Persistencia entre sesiones, integración y ergonomía física pendientes. [Evidencia](qa/F3/F3-V06/README.md)
- F2-RET verificada y candidata DEV conservada. Entrega conceptual local, sin commit, push ni PR. F3-V07 requiere autorización propia.

## F3-V08 · 30/12/2026 · Pendiente de revisión y aprobación del propietario

- El propietario aprueba F3-V06 y confirma expresamente F3-V08, veredicto y revelación, conforme al plan operativo. F3-V07 corresponde a despacho y selección de casos. Rama `f3`, base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. Referencias: identidad V01, ART-09–10, RET-005, GDD §11 y RF-VER-001–010.
- Mockup bilingüe con borrador revisable, opciones desconocido y no acusar, completitud pública de tableros y confirmación definitiva. La exposición pública precede a la revelación privada con cronología, comparación 9×9, contradicción, secreto y resultado. Cinco desenlaces de muestra y puntuación ilustrativa desglosada. [Guía y mockup](visual/F3/F3-V08/README.md)
- Revisión en Chrome a 1280×720 y 960×450, con 31 comprobaciones por recorrido en cinco escenarios PC y dos Android. Una sesión de diseño, sin medición de tiempo humano ni créditos. La integración con el juego, la persistencia, la rúbrica y la ergonomía física quedan pendientes. [Evidencia](qa/F3/F3-V08/README.md)
- F2-RET verificada y candidata DEV conservada. Entrega conceptual local sin commit, push ni PR. F3-V07 sigue pendiente de autorización. El QA independiente requiere autorización propia y la puerta de cierre del plan operativo.

## F3-V07 · 30/12/2026 · Pendiente de revisión y aprobación del propietario

- El propietario aprueba F3-V08 y autoriza exclusivamente F3-V07 en `f3`. Base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. Referencias: identidad V01, ART-02, ART-10, RET-006, GDD §12 y RF-VER-012–014.
- Mockup bilingüe de despacho, selección de encargos, reanudación y guardados de muestra, historial y estadísticas. Incluye preparación cancelable y reintento, introducción y orientación, y repetición identificada por semilla con recuento propio. La carrera muestra resultados, reputación y puntuación. [Guía y mockup](visual/F3/F3-V07/README.md)
- Revisión en Chrome a 1280×720 y 960×450 con 34 comprobaciones por formato. Una sesión de diseño, sin medición de tiempo humano ni créditos. Generación, persistencia, progresión y ergonomía física pendientes. [Evidencia](qa/F3/F3-V07/README.md)
- F2-RET verificada y candidata DEV conservada. Entrega conceptual local sin commit, push ni PR. La aprobación visual de V07 y la autorización del QA independiente siguen pendientes según la puerta de cierre.

## F3-QA · 30/12/2026 · Dictamen INDETERMINADO

- El propietario aprueba F3-V07 y autoriza exclusivamente QA independiente. Quedan registradas por separado las aprobaciones conceptuales V01–V08, incluidos los retratos revisados de V05. Rama `f3`, base Git `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. Candidata reconciliada congelada de 199 archivos, manifiesto SHA-256 `B5B67DA7A065799D02A37F062F746311C00D6E3C76912B1E1C456C3C62D8EC74`. [Identificación y dictamen](qa/F3/F3-QA/README.md)
- F2-RET 21/21 contra el ZIP oficial. Regresión headless de 611 comprobaciones. Contraste independiente con 7.462 comprobaciones espaciales, 15 de guardado y reanudación v1 y 29 instrumentales, sin fallos en esos recorridos. APK R06 verificado y reutilizado. Una sesión QA con contraste técnico separado, sin medición de tiempo humano ni créditos. [Expectativas](qa/F3/F3-QA/EXPECTATIVAS.md) · [Informe técnico](qa/F3/F3-QA/INFORME-TECNICO.md)
- **Android físico pendiente.** ADB devolvió cero dispositivos. Quedan instalación, interacción y ergonomía táctil, suspensión y reanudación en teléfono. La aceptación previa de la entrega DEV no acredita esas pruebas. [Protocolo físico](qa/F3/F3-QA/ANDROID_FISICO.md)
- Hallazgo QA-F3-01. Guardar con el prototipo v1 sobrescribe una ranura sintética v2. Riesgo de pérdida de progreso en compatibilidad futura, registrado para F5-T06/F8-T02. Pasó la recuperación del formato actual de F3. [Reproducción y alcance](qa/F3/F3-QA/README.md#hallazgo-qa-f3-01--ranura-de-formato-futuro)
- La puerta de F3 queda pendiente de la validación física. Sin modificaciones de la candidata, commits, push ni PR. F4 sin iniciar.

### Aceptación del dictamen por el propietario · 30/12/2026

El propietario acepta el dictamen **INDETERMINADO** y confirma que sigue sin disponer de un teléfono Android. F3 queda pendiente de la prueba física en la candidata identificada. F4 permanece bloqueada. [Protocolo físico](qa/F3/F3-QA/ANDROID_FISICO.md)

## Consolidación y respaldo de F3

- El propietario autorizó consolidar el trabajo existente y subir únicamente `f3` al [repositorio oficial](https://github.com/albertogonben/murdokus). Base local de partida `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. Referencia remota de partida `cad0f5c35002ab3116b2c54f5289575312e463c7`.
- El historial conserva T01–T09. La consolidación agrupa F2-RET y R01, los cambios acumulados de R02–R05, la evidencia DEV de R06, los conceptos y evidencias V01–V08, y el expediente de F3-QA. Las aprobaciones siguen registradas en las entradas históricas.
- El [manifiesto QA](qa/F3/F3-QA/CANDIDATE.sha256) identifica la candidata congelada de 199 archivos. Antes de consolidar, solo difería este seguimiento. README y CODEX se actualizan para identificar el repositorio oficial. El manifiesto y los informes QA se conservan. Se reutilizan las pruebas acreditadas y se consulta [GitHub Actions para f3](https://github.com/albertogonben/murdokus/actions?query=branch%3Af3) para el estado del respaldo.
- Sigue vigente el dictamen **INDETERMINADO**. Quedan la prueba en Android físico y el hallazgo QA-F3-01 para F5-T06/F8-T02. F4 permanece bloqueada.

## DEC-QA-001 · Estrategia Android aprobada

- El propietario aprueba el uso de Android Emulator y ADB durante el desarrollo y regresiones selectivas según el alcance de cada fase. F9 mantiene la validación visual y adaptativa. La validación en teléfonos físicos se traslada a F10. [Decisión aprobada](qa/DEC-QA-001.md)
- En la revisión documental sobre `f3` (`19b716a`), el cotejo confirmó la candidata congelada 199/199, el ZIP R06 157/157, el APK acreditado y F2-RET 21/21. Los resultados técnicos previos acreditados se reutilizarán por cobertura. Queda pendiente ejecutar el recorrido complementario en emulador. [Plan operativo](PLAN_RECONCILIACION_F3.md) · [Protocolo](qa/F3/F3-QA/ANDROID_EMULATOR.md) · [Prompt](qa/F3/F3-QA/PROMPT_COMPLEMENTARIO.md)
- Se conserva el dictamen histórico INDETERMINADO. QA independiente debe determinar si el tratamiento de QA-F3-01 impide el cierre de F3. F4 permanece bloqueada. Esta revisión documental no ejecuta las pruebas complementarias ni emite un dictamen.


## F3-QA complementario · 30/12/2026

- El propietario autorizó ejecutar el complemento de DEC-QA-001. QA reutilizó el APK R06 acreditado y los contrastes independientes sobre la candidata congelada de 199 archivos. Se ejecutó el recorrido Android en AVD API 36 x86_64 con ADB y dos perfiles horizontales, con cobertura parcial de variantes.
- **NO APTO. QA-F3-01 bloquea el cierre.** En el APK, el guardado sustituyó una ranura sintética v2 de 1.276 bytes por una v1 de 928 bytes y anunció éxito. La protección del guardado futuro es exigible en la operación de guardado ya entregada en F3. F4 sigue bloqueada. [Evidencia, límites y dictamen](qa/F3/F3-QA/DICTAMEN_COMPLEMENTARIO.md)

## QA-F3-01 · Corrección DEV y nueva candidata

- Se protegió la ranura de formato futuro antes de escribir. Si ocupa el destino, el guardado devuelve error y preserva los bytes de la ranura futura y de la última instantánea v1 aceptada.
- Suite headless satisfactoria con 617 comprobaciones, incluidas seis nuevas de protección de guardados, y F2-RET 21/21. El control negativo con el almacén anterior detectó el fallo.
- Nueva candidata de 205 archivos, con ZIP de fuentes y APK Android firmado, identificada por manifiesto `2BF0A1D3C13C6952B101C43BD1A41EBF2B72CC1755717782F2FBF0D0D29D3D33`. Pendiente QA independiente sobre esa identidad. F4 sigue bloqueada. [Entrega, huellas y evidencias](qa/F3/F3-QA/CANDIDATA_QA_F3_01.md)

## QA-F3-01 · Revisión independiente de la nueva candidata

- **APTO** para la candidata identificada por el manifiesto `2BF0A1D3C13C6952B101C43BD1A41EBF2B72CC1755717782F2FBF0D0D29D3D33`. Android Emulator y ADB confirmaron que el guardado manual y por suspensión preserva los bytes de una ranura futura y de la v1 previa en el caso mixto. QA-F3-01 deja de bloquear el cierre para esta candidata.
- Regresión v1 satisfactoria en Android, con carga de un guardado del APK anterior, alternancia de ranuras, reanudación en frío, recuperación tras truncamiento y escritura posterior. Integración independiente 36/36. Evidencia previa reutilizada según identidad y alcance.
- Pendiente aceptación del propietario. F4 sigue bloqueada según el plan operativo. [Dictamen y evidencias](qa/F3/F3-QA/DICTAMEN_QA_F3_01.md)

## Cierre de F3 aprobado · 30/12/2026

- El propietario acepta el dictamen independiente **APTO** de la candidata QA-F3-01 y aprueba el cierre de F3. El manifiesto de referencia es `2BF0A1D3C13C6952B101C43BD1A41EBF2B72CC1755717782F2FBF0D0D29D3D33`. La revisión verificó la protección de guardados futuros y la regresión v1. [Dictamen](qa/F3/F3-QA/DICTAMEN_QA_F3_01.md)
- El propietario autoriza preparar la PR de `f3` a `main` y se reserva la integración. F4 queda sin iniciar y requiere autorización separada tras integrar la base.

## Integración de F3 verificada · 30/12/2026

- El propietario integró la [PR #1 de f3 a main](https://github.com/albertogonben/murdokus/pull/1). GitHub confirma el merge `d9554723788a92a156be6f745059f125a557a1f9` en `main`.
- El código, las pruebas, F2-RET y el dictamen independiente coinciden con la rama aprobada. F3 queda cerrada e integrada. F4 sigue sin iniciar y requiere autorización separada.

## F4-T01 · Dossier privado de MIS-001

- El propietario aprueba el plan y autoriza exclusivamente F4-T01. Entrega documental sobre la rama local `f4`, base `1c824db`, con F3 aprobada e integrada.
- Dossier privado v0.1 entregado en el espacio de trabajo local, fuera del repositorio. Contiene la historia manual, la cronología, el registro de la víctima, los secretos, la matriz deductiva y las restricciones para el traspaso. Cotejo DEV de ocho estados ordenados, ocho eventos, trece hechos, diez observaciones previstas, cinco deducciones y cuatro secretos dentro del límite de participaciones. Revisión privada del propietario pendiente.
- Regresión reproducible con `./tests/check.ps1 -Godot $g` y la ruta indicada en README. La primera importación encontró un error de escritura de Godot bajo el sandbox. La repetición con acceso autorizado pasó 617 comprobaciones F3, el control negativo esperado, el arranque ES/EN y 21/21 huellas F2-RET. Tiempo humano y consumo de créditos sin medición.
- La viabilidad espacial y la suficiencia de corroboración de las observaciones siguen pendientes de sus tareas respectivas. F4-T02 requiere autorización propia. Sin commit ni publicación.

### Revisión del propietario · dossier v0.2

- Revisados el reparto, la procedencia de la información financiera, la secuencia de comunicación y la dirección del préstamo. El dossier local sustituye la identificación por testimonios directos por una reconstrucción de dos ventanas y siete coartadas espaciales.
- Cotejo documental de los ocho cortes frente a sus ocho filas de trazabilidad y alternativas, los cuatro secretos y su límite de participaciones. La revisión fija controles sin reconstrucción, en conjunto y por omisión de cada tablero. La realización espacial y la prueba deductiva con pistas materializadas siguen pendientes. Cambios exclusivamente documentales; se conserva la evidencia de regresión de la entrega inicial. Sin inicio de F4-T02.

### Revisión del propietario · dossier v0.3

- El dossier propone seis reconstrucciones distribuidas a lo largo de la velada, un diagrama inicial de relaciones ampliable y dos acertijos digitales con rutas alternativas. Introduce escenas y actividades de aniversario, y vincula la contradicción principal a dos reconstrucciones con dependencias en ambos sentidos.
- Cotejo documental de los seis cortes y su matriz, del reparto, de los cuatro secretos y del límite de participaciones. Los controles de variedad, contradicción y unicidad se reservan para la candidata con plano y pistas materializadas. Cambios exclusivamente documentales. F4-T02 sigue sin iniciar.

### Visto bueno del propietario · F4-T01 v0.3

- **APTO para avanzar a F4-T02, con observaciones.** Historia v0.3 aceptada para el traspaso. Los criterios con detalles de la solución constan en el anexo del dossier privado.
- **OBS-01 y OBS-02 · Alta.** F4-T02 prepara los seis controles de omisión y verifica la continuidad de custodia como principal riesgo técnico del 9×9. F4-T04 contrasta las explicaciones alternativas con evidencias públicas. Cada corte debe aportar una deducción relevante y no redundante.
- **OBS-03 · Media-alta.** F4-T02 documenta el punto de vista de la observación parcial. F4-T05 comprueba su credibilidad en lectura de la escena.
- **OBS-04 · Baja.** Se mantienen seis cortes para el prototipo. Si el tramo entre E03 y E04 justifica un séptimo, documentar su aportación y revisar su necesidad.
- **OBS-05 · Media.** F4-T03 presenta los elementos de la celebración sin señalar su importancia probatoria. F4-T05 contrasta esa primera lectura y la experiencia de cruzar reconstrucciones para demostrar contradicciones.
- F4-T02 queda pendiente de autorización expresa de ejecución. Sin inicio de prototipado.

## F4-T02 · Realización espacial de los seis murdokus

- Autorización exclusiva de F4-T02 según F2-RET y dossier privado v0.3. Rama local `f4` sobre `1c824db`. Fixture DEV de seis cortes en el 9×9 de F3-R03 y visor de borradores accesible desde Godot.
- La suite obtuvo una proyección conjunta de 48 posiciones, seis alternativas que reaparecen al omitir su respectivo corte y propagación en ambos sentidos entre los dos cortes críticos. El principal riesgo de custodia queda especificado por accesos, continuidad y controles negativos. El trazado en planta comprueba visibilidad parcial en tres muestras; queda pendiente la lectura visual en escena.
- Regresión reproducible con 617 comprobaciones F3, 77 F4-T02, 13 de visor, control negativo esperado y F2-RET 21/21. El control de omisión se contrastará con las evidencias accesibles definitivas. [Evidencia DEV](qa/F4/F4-T02/README.md)
- F4-T03 requiere autorización propia. Se reservan los diálogos, artefactos definitivos y rutas de acceso para esa tarea. Sin commit ni publicación.

## F4-T03 · Artefactos, diálogos y rutas manuales

- F4-T02 aceptada por el propietario y autorización exclusiva de F4-T03, rama local `f4`, base `1c824db`. Expediente DEV de MIS-001 en castellano con 16 artefactos, 12 diálogos, seis paquetes espaciales, 30 acciones y dos acertijos reutilizados. Registros de custodia como transcripciones temporales consultables.
- La prioridad de custodia queda trazada a las fuentes de salón, comedor, terraza e inventario inicial. Controles de pérdida de fuente y vías accesibles por observaciones, sin cerrar rutas por hipótesis o reacciones opcionales. Se obtienen las 41 observaciones por vías ordinarias sin resolver los acertijos. La declaración y la reacción al contraste quedan atribuidas por separado.
- Resultado DEV con 194 comprobaciones del expediente y 46 del visor, regresiones F3 y F4-T02 y F2-RET 21/21. Pendientes la revisión visual de la escena y la validación criminal con observaciones alcanzables. [Evidencia y visor](qa/F4/F4-T03/README.md)
- F4-T04 requiere autorización propia. Sin inicio del fixture sellado ni del comprobador criminal. Sin commit ni publicación.

## F4-T04 · Identidad fijada y comprobación criminal DEV

- F4-T03 aceptada y autorización exclusiva de F4-T04. Rama local `f4`, base `1c824db`. Identidad de la candidata fijada por manifiesto SHA-256 y verdad de referencia privada conservada fuera del repositorio.
- Las fuentes accesibles determinan las 48 posiciones y un único portador de salida con continuidad de álbumes. La comparación con la referencia privada se realizó después de resolver. El comprobador encuentra al menos dos autorías compatibles y el acta también admite un accidente.
- Se ejecutaron los seis controles de omisión conservando las observaciones accesibles fuera del corte. E02 y E03 conservan aportaciones propias. E01, E04, E05 y E06 son redundantes para sus deducciones de traspaso actuales. La puerta de aceptación devuelve código 2.
- Regresión reproducible con 56 controles públicos F4-T04 y 59 con la copia privada, regresiones previas y F2-RET 21/21. La unicidad criminal y la aportación no redundante de todos los cortes siguen pendientes. [Evidencia y reproducción](qa/F4/F4-T04/README.md)
- F4-T05 sigue sin iniciar. Sin cambios en los artefactos, diálogos ni tableros aprobados, sin commit ni publicación.

### Corrección autorizada · F4-T04 v0.2

- El propietario autoriza corregir exclusivamente los hallazgos de F4-T04. Se vincula el impacto a la secuencia continua del comedor y a la lesión examinada. Se mantienen los seis cortes y los registros de custodia. E01, E04, E05 y E06 recuperan una inferencia propia.
- Candidata v0.2 resellada. Los seis controles de omisión conservan registros, rutas y observaciones externas al corte. La comprobación DEV determina una única solución criminal; los controles de pérdida de secuencia, nexo, gesto y cobertura vuelven a admitir alternativas. La referencia privada se leyó al final y coincide.
- Pasaron 89 controles públicos y 92 con la copia privada, regresiones previas y F2-RET 21/21. [Resultados, contraejemplos y reproducción](qa/F4/F4-T04/README.md)
- Pendientes aceptación del propietario y revisión independiente, incluida la lectura visual en escena. F4-T05 sigue sin iniciar. Sin commit ni publicación.

### Corrección del hallazgo de QA · candidata v0.3

- El dictamen independiente F4-T05 de la v0.2 (NO APTO) identificó dos posiciones de E05 compatibles al distinguir depósito de la copia y permanencia de quien la llevaba. El propietario autoriza corregir exclusivamente ese hallazgo.
- Se añade un retrato sincronizado a las 20:47:00 y la inspección del pavimento. El retrato excluye la terraza para Beatriz. Con el recorrido del original y las posiciones del corte se deducen Beatriz en B7 y Nicolás en C5. La entrega de la copia a las 20:44:24 conserva su procedencia y deja de fijar la posición de Nicolás en E05.
- La candidata v0.3 queda resellada con la misma referencia privada. Se reproduce la segunda solución de QA al retirar el retrato sin perder custodia. La evidencia completa da una proyección espacial, una explicación criminal y seis omisiones con aportación. Pasaron 99 controles públicos y 102 con el cotejo privado, regresiones previas y F2-RET 21/21. [Resultados DEV y sello](qa/F4/F4-T04/README.md)
- Pendiente un nuevo contraste QA sobre v0.3, incluida la lectura visual abierta. Sin commit ni publicación. F5 sigue sin iniciar.

### Animático provisional para revisión visual de F4-T05

- El propietario autoriza un animático de DEV del impacto y la salida, desde la cámara fija y el puesto de Marina. Entrega local externa al repositorio, con reproductor, dos fotogramas y mediciones. Se usan las aristas y referencias de v0.3; alturas, encuadre y siluetas provisionales.
- Chrome con SwiftShader reprodujo ambos tramos. 82 muestras por vista; cero píxeles de la superficie frontal del rostro en el muestreo. El punto de contacto y la cinta resultan visibles en sus muestras respectivas. Queda por realizar la lectura humana independiente.
- Las cuatro fuentes selladas conservan sus huellas, sin cambios de custodia. F5 sigue sin iniciar.

### Revisión del diseño · investigación sin cámaras

- El propietario descarta cámaras y cinemáticas durante la investigación. Para MIS-001 se retiran como fuentes probatorias las grabaciones, sus transcripciones y el retrato sincronizado. Se revisarán también las fotografías usadas como pistas espaciales para que la deducción se sostenga con observaciones presenciales, objetos, documentos y reconstrucciones. Una posible cinemática de revelación queda para valorar al final del diseño.
- El animático y la candidata sellada v0.3 quedan como evidencia histórica de una solución descartada. La siguiente candidata deberá justificar de nuevo el intervalo del crimen, la custodia de los álbumes, las dos posiciones de E05 y las seis aportaciones por omisión. F5 sigue sin iniciar.
- Propuesta de revisión: anclar los acontecimientos con señales del brindis y apuntes de preparación; reconstruir qué fragmento pudo percibir cada testigo desde su posición; contrastar el gesto y el hallazgo con el examen del objeto. Para los álbumes, enlazar recogida, cruces y depósito mediante testigos parciales y registros de servicio. La entrega de un objeto no acreditará la permanencia posterior de la persona que lo lleva. Si quedan intercambios compatibles, revisar la secuencia o la historia antes de sellarla.

### Reescritura sin fuentes audiovisuales · MIS-001 v0.4

- Autorización exclusiva para reescribir MIS-001 y revalidar el caso. La v0.4 reemplaza las fuentes audiovisuales de la v0.3 por declaraciones separadas, observaciones de los vanos, objetos y hojas de servicio. El avisador de E05 es en directo, sin archivo de voz. La superposición usa la plantilla del programa y el croquis de la mesa.
- Candidata resellada. Se confirma el impacto entre los avisos de 20:46 y 20:47, la custodia en los dos accesos, la solución de E05, una proyección conjunta y seis controles de omisión con aportación. Se reintroducen alternativas al retirar observaciones críticas. 51 observaciones son alcanzables sin acertijos.
- Regresión completa y 107 controles públicos DEV, 110 con cotejo posterior de la verdad privada. [Validación v0.4](qa/F4/F4-T04/VALIDACION-V04.md). Dossier privado y expediente de lectura entregados en la carpeta local de revisión. Pendiente el contraste independiente. F5 sigue sin iniciar.

### Corrección narrativa y deductiva · MIS-001 v0.5

- El propietario autoriza la v0.5 sin fuentes audiovisuales y sin iniciar F5. El impacto, la llamada de Marina, la salida y el auxilio inmediato quedan conectados en el mismo tramo. El parte de las 20:48 documenta la atención. Se distinguen presencia conocida, acción observada y atribución del recorrido.
- Se revisan los seis objetivos deductivos, las rutas de biblioteca, Hugo y comisión, los diálogos y la función del avisador. Cinco restricciones de movimiento accesibles enlazan E01–E06. Retirar cada restricción por separado devuelve más de una colocación. Cada omisión de tablero conserva el resto de las observaciones y cambia su deducción.
- Candidata resellada y regresión completa. Una proyección espacial, una explicación criminal y 52 observaciones accesibles sin acertijos. 113 comprobaciones de F4-T04, 116 con cotejo posterior de la verdad privada. [Validación DEV v0.5](qa/F4/F4-T04/VALIDACION-V05.md). Se entregan dossier, expediente y sello en la carpeta privada local de revisión.
- Pendiente contraste independiente de la v0.5. Sin commit ni publicación. F5 sigue sin iniciar.

### Corrección del dictamen de custodia y E02 · MIS-001 v0.6

- El propietario autoriza corregir los hallazgos de F4-T05 de la v0.5 sin cámaras. Las declaraciones de turno cubren ambas direcciones de paso. Hugo aporta continuidad de la persona y el original hasta E4. Se distinguen esa acción y el reconocimiento posterior en el salón.
- E02 atribuye la entrega y lectura de una nota doblada. Su deducción no depende de la visibilidad de la cinta desde puestos vecinos. La nota permite contrastar una afirmación del expediente.
- Candidata resellada. Una proyección de 48 posiciones, una explicación criminal, seis omisiones y cinco enlaces de movimiento. 54 observaciones ordinarias y 134 controles DEV, 137 con cotejo posterior privado. [Validación v0.6](qa/F4/F4-T04/VALIDACION-V06.md). Dossier, expediente y sello quedan en la carpeta local de revisión.
- Pendiente contraste independiente de v0.6. Sin commit ni publicación. F5 sigue sin iniciar.

### Dictamen independiente F4-T05 · MIS-001 v0.6

- **NO APTO.** Rama `f4`, base `1c824db`, manifiesto `6a86d6797e546b73bcfa2cad58090f92fe5a928ec93108841e4442302a919a76`. Se verificaron las cuatro fuentes selladas, las 21 huellas F2-RET y, al final, la huella privada.
- Cerrados los hallazgos de custodia, cruces inadvertidos y E02. Los seis controles de omisión acreditan aportación narrativa o de corroboración. El oráculo independiente obtiene una proyección espacial de 48 posiciones, que pasa a cero cuando se exige también la situación de auxilio que narra el expediente en E06. Hallazgo mayor de coherencia entre el tablero y el parte de las 20:48.
- Evidencia reproducible en la carpeta local `qa-f4-v06`, con oráculo en Node.js 22.15.0 y contraste puntual de Godot 4.8 estable. La visual se comprobó en planta. Tiempo humano, pruebas con participantes y consumo de créditos sin medición. Fuentes selladas intactas. F5 sigue sin iniciar.

### Corrección del corte de auxilio · MIS-001 v0.7

- El propietario autoriza corregir exclusivamente la contradicción de E06. A las 20:48 Marina hace la primera observación desde dentro y Teresa llega a G2 por el lado del comedor. Teresa entra enseguida para auxiliar a Alejandro. El parte y el tablero quedan referidos al mismo instante.
- Nueva candidata sellada con una proyección de 48 posiciones, una explicación criminal y las seis omisiones con aportación. Regresión completa, 138 controles F4-T04 y 141 con cotejo posterior privado. [Validación DEV v0.7](qa/F4/F4-T04/VALIDACION-V07.md)
- Expediente, dossier y sello en la carpeta local `MIS-001-v07-revision`. F4-T05 queda pendiente de autorización. F5 sigue sin iniciar.

### Dictamen independiente F4-T05 · MIS-001 v0.7

- **APTO.** Confirmada la concordancia entre E06 y el parte de auxilio. Una proyección de 48 posiciones, una explicación criminal y seis omisiones con aportación. El control con ambas personas dentro en el instante del corte devuelve cero.
- Evidencia reproducible en la carpeta local `qa-f4-v07`. La revisión se hizo con un oráculo independiente, lectura narrativa y visuales en planta. Fuentes selladas intactas. Pendiente aceptación del propietario. F5 sigue sin iniciar. [Registro QA v0.7](qa/F4/F4-T05/DICTAMEN-V07.md)

## Cierre de F4 · MIS-001 v0.7

- El propietario acepta MIS-001 v0.7 y el dictamen **APTO** de F4-T05. Autoriza el cierre de F4 y la PR de `f4` a `main`, con integración manual a su cargo.
- Fuentes aprobadas identificadas por el manifiesto SHA-256 `3c3d20c5e9f7b6de2c8dd2df743847377ea52f3e1c8a7d78eb58e1cab3cf65a1`. Git conserva los bytes exactos de los fixtures F4. [Validación DEV](qa/F4/F4-T04/VALIDACION-V07.md) · [Dictamen independiente](qa/F4/F4-T05/DICTAMEN-V07.md)
- La rama entrega los fixtures de investigación, los visores DEV, el comprobador y la evidencia apta para el repositorio. La referencia de solución y los resultados privados de QA se conservan en el espacio documental local. F5 sigue sin iniciar.
