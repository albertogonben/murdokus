# F3-R01 · Reconciliación documental F2-RET

**30/12/2026 · Ejecución TECH completada, pendiente de revisión y aprobación del propietario.**

Autorización exclusiva para incorporar la baseline y contrastarla con el plan operativo en `f3`. La entrada es el paquete oficial aprobado y el árbol local de la candidata histórica `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. La entrega se comprueba por identidad de archivos, trazabilidad de decisiones y revisión del alcance en Git.

## Base, procedencia e inventario

- `f3` estaba ocho commits por delante de `origin/f3` (`cad0f5c`). Base común con `main` en `b1d3ed9cbb627d9e90bd64f03d824d685f1edcfd`. El estado inicial mostraba `README.md`, `docs/CODEX.md` y `docs/SEGUIMIENTO.md` modificados y `docs/PLAN_RECONCILIACION_F3.md` sin rastrear. Los tres archivos de operativa y planificación se conservaron byte a byte. El seguimiento conserva sus bytes anteriores y añade una entrada al final.
- Se descargó `F2_BASELINE_RETROSPECTIVA_OFICIAL.zip` desde el enlace de Biblioteca aportado por el propietario. Tamaño observado de 103 750 bytes. SHA-256 del ZIP oficial `997aaaa00725f015b23a15b27aa4e97e103ec2350c3a69f55e694a81a87e3ad4`. SHA-256 del manifiesto incluido `64efa0b5f14be35b33c73dee8243053a6717702f5502a5bab68ccf30e4c650a5`.
- Se descargaron también `ACTA_CIERRE_F2_RETROSPECTIVA.md` y `TRASPASO_CODEX_F3.md` desde Biblioteca. Coinciden con `RETROSPECTIVA_F2.md` (`50a16a685e70280df448c50d2d59c9d4faab24f386e39947d046ac706b32ea12`) y `TRASPASO_CODEX_F3.md` (`bd8f33a55a3d1235dd1c143692cfa459ea3b2e421b1be7ea2fef1fc1bcde16b3`) del ZIP, respectivamente. El SHA-256 `e89457bc704263b5c52ea1914ed5a12b34bcadbb267cd00fcc47c08db82a5dda` del acta identifica la candidata documental aprobada el 30/12.
- F2-T10 pasó 19/19 comprobaciones antes de la sustitución. Se reemplazaron los 19 Markdown anteriores y el manifiesto con los bytes oficiales. Se añadieron `RETROSPECTIVA_F2.md` y `TRASPASO_CODEX_F3.md`. El manifiesto de F2-RET verifica 21 Markdown y el inventario de destino coincide con los 22 archivos del ZIP contando el manifiesto. Git conserva F2-T10 en la base indicada.
- La precedencia se aplica según el acta de retrospectiva, GDD v0.5 y reglas funcionales v0.3, expediente MIS-001 y documentación técnica y de planificación F2-RET. `REVISION_F2.md` conserva la reconciliación histórica y remite expresamente a la retrospectiva para la interpretación vigente. [Entrada oficial](../../../design/LEEME.md) · [Acta](../../../design/RETROSPECTIVA_F2.md) · [Traspaso](../../../design/TRASPASO_CODEX_F3.md)

## Diferencias y alcance por fase

| Decisión | Diferencia frente a F2-T10 | Aplicación aprobada |
| --- | --- | --- |
| RET-001 / DEC-RET-001 A | De 8×8 a 9×9 inicial revisable. La víctima pasa del registro opcional a una ficha hipotética explícita, retirable, con estado vivo/fallecido/desconocido y la misma exclusividad pública por casilla, fila y columna. La completitud y la unicidad obligatoria se calculan sobre los ocho sospechosos. | R02–R05 y QAR-01. R03/R04 deben demostrar que varias configuraciones legales admiten una hipótesis de víctima coherente. F4 verifica su realización narrativa cuando proceda y F5 comprueba la confirmación y la ausencia de filtraciones. [RF-ESP-011–014](../../../design/REGLAS_FUNCIONALES.md#espacio-y-deducción) · [Escenario](../../../design/MIS-001/ESCENARIO.md) |
| RET-002 | Paredes en aristas impasables sin consumir casillas. Puertas y obstáculos afectan al grafo, con ocupabilidad y transitabilidad diferenciadas. La estimación anterior de 67 posiciones carece de valor como plano aprobado. | R03–R04 y QAR-02. Verificar 81 casillas potenciales, BFS frente a rutas conocidas y restricciones temporales en ambos sentidos. F4 justifica los recorridos históricos y las posiciones en la historia manual. [Arquitectura §7](../../../design/ARQUITECTURA.md#7-deducción-y-validación) · [Motores](../../../design/MOTORES.md) |
| RET-003 | Compartir habitación implica conocimiento recíproco de presencia entre quienes pueden percibirlo. La observación de actividad, la memoria y la declaración mantienen sus condiciones propias. La víctima fallecida no genera observaciones nuevas. | QAR-03 en la realización manual F4 y la simulación F6. V05 puede reflejar la separación entre presencia, observación y testimonio en la composición. [Acta §3](../../../design/RETROSPECTIVA_F2.md#3-decisiones-operativas-y-trazabilidad) |
| RET-004 | Se explicita que las herramientas y los acertijos son íntegramente digitales, con ratón o tacto. Se ratifica la opción B. Pueden aportar evidencia esencial y el veredicto sigue siendo presentable si se omiten. | R06 y V04 para AC-01, AC-02 y AC-05, resultado instrumental y reanudación. QAR-04 comprueba en F3 la interacción digital y en F5 la confirmación y las rutas viables. [Acertijos dinámicos](../../../design/ACERTIJOS_DINAMICOS.md) |
| RET-005 / DEC-RET-002 B | El respaldo se calcula al confirmar a partir de la instantánea de evidencias descubiertas. Se eliminan la redacción y la selección probatoria obligatorias. Se conservan los cinco campos, desconocido/no acusar, la exposición por plantillas, la privacidad y los pesos provisionales MOT-08. | V08 refleja el flujo. F4 aporta ejemplos suficientes e insuficientes para iguales conclusiones. F5 integra evaluación, privacidad y revelación, con QAR-05. [Modelo de datos](../../../design/MODELO_DATOS.md) · [Dirección artística y UX](../../../design/DIRECCION_ARTISTICA_UX.md) |
| RET-006 | Se retiran saldo, honorarios y compras. La carrera conserva selección de encargos, historial, puntuación, reputación y estadísticas. | V07 refleja el perfil. F8 verifica la persistencia sin dinero y la aplicación idempotente por ID de resultado con QAR-06. [Plan técnico, F8-T01](../../../design/PLAN_TECNICO.md#2-secuencia-y-unidades-de-trabajo) |
| OPT-001 / DEC-RET-003 A | Filtros previos demostrables, retroceso con diagnóstico y rechazo reutilizable solo con incompatibilidad demostrada y clave íntegra coincidente de semilla, configuración y versiones de contenido, generador y PRNG. El agotamiento de presupuesto es indeterminado. | R04 mide límites del CSP. F7 contrasta con referencia sin filtros y verifica semilla explícita, validador independiente y fallback trazable con QAR-07. [RF-GEN-013](../../../design/REGLAS_FUNCIONALES.md) · [Motores](../../../design/MOTORES.md) |

El expediente ratifica 6–10 murdokus como referencia revisable de MIS-001, con 48–80 posiciones obligatorias y la víctima fuera de ese cómputo. Puede haber estados documentados sin tablero. La deducción esencial debe poder justificarse sin recurrir a estados ocultos. La misión, el reparto, las relaciones y los secretos mantienen su contenido de diseño. Se conservan Godot 4/GDScript, Windows y Android horizontal, ES/EN y ejecución local. [Misión](../../../design/MIS-001/MISION.md) · [Acta §§3–4](../../../design/RETROSPECTIVA_F2.md#3-decisiones-operativas-y-trazabilidad)

La frontera técnica aplicable está en Arquitectura §§5 y 7. Las reglas públicas y el CSP dependen de reglas, grafo y conocimiento público. La UI recibe proyecciones explícitas e hipótesis. La validación independiente comprueba la unicidad y la procedencia sin usar verdad interna para reducir los dominios públicos. La comparación con la verdad sellada y la revelación pertenecen a los consumidores autorizados. [Arquitectura](../../../design/ARQUITECTURA.md)

## Contraste del plan operativo y puntos pendientes

- El plan normativo v0.3 conserva los mismos 42 IDs y su orden. Cambian nueve filas, F3-T01, T03, T05, T06, F5-T05, F6-T02, F7-T02, F7-T06 y F8-T01. R01 es la primera unidad de reconciliación en la sección 2 del suplemento aprobado. Las seis unidades R y las ocho V se añaden antes de F3-QA. Las aprobaciones históricas T01–T09 permanecen asociadas a `c0bc37b`. [Plan normativo](../../../design/PLAN_TECNICO.md) · [Plan operativo](../../../PLAN_RECONCILIACION_F3.md)
- R02–R05 cubren la brecha con los fixtures de dos sospechosos y 3×3 de `content/prototypes/board-0.json` y `board-1.json`. `public_board_rules.gd` rechaza IDs fuera del reparto obligatorio y `board_draft.gd` carece de estado hipotético de víctima. R03–R04 deben evidenciar varias configuraciones de ocho fichas que permitan la hipótesis opcional. R04 conserva el criterio de unicidad de la proyección obligatoria y el contraste independiente a escala. El plano narrativo de MIS-001 corresponde a F4. [Escenario y validación de MIS-001](../../../design/MIS-001/VALIDACION.md)
- VM-03 agrupa distancias, transiciones y presencia bajo F3/F4. El acta y el plan operativo ubican la componente espacial en R03–R04, la comprobación narrativa de presencia en F4 y la simulación en F6. VM-06 también agrupa dos alcances. La unicidad espacial se comprueba en F3 y la prueba criminal independiente corresponde a F4. RET-004 se divide entre la interacción instrumental de R06 y el cierre jugable de F5. Estos cruces tienen destino en las fuentes aprobadas. [Acta §3](../../../design/RETROSPECTIVA_F2.md#3-decisiones-operativas-y-trazabilidad) · [Plan operativo §4](../../../PLAN_RECONCILIACION_F3.md#4-trazabilidad-de-decisiones-hacia-fases-posteriores)
- La línea visual toma como base ART-03, ART-05, ART-06, ART-09 y ART-10. V02/V03 dependen de la geometría candidata R03. V02 debe representar paredes en aristas, ficha opcional y estado hipotético, con legibilidad en PC y Android horizontal. V04, V07 y V08 trasladan las herramientas digitales, la carrera y el veredicto revisados. La revisión de conceptos precede al cierre de F3. F9 conserva la producción definitiva. [Dirección artística y UX](../../../design/DIRECCION_ARTISTICA_UX.md) · [Plan operativo §3](../../../PLAN_RECONCILIACION_F3.md#3-diseño-conceptual-temprano-línea-f3-v)
- El traspaso oficial registra el estado al cierre F2, con F3-T01 pendiente y una primera previsión de F3-QA tras T09. El plan operativo posterior fija la nueva candidata tras reconciliación y revisión conceptual. Sus menciones al ZIP pendiente, las copias F2-T10 y la autorización pendiente de R01 describen el punto de partida. El resultado actual queda registrado aquí y en seguimiento.
- **Conflictos normativos sin resolver:** ninguno detectado en el alcance revisado. **Dependencias pendientes:** R06 necesita un teléfono Android para validar ergonomía y tacto físico. T09 solo aporta evidencia en emulador. La revisión visual del propietario y el QA independiente sobre la nueva candidata siguen siendo puertas distintas antes del cierre de F3. La identificación de esa candidata y cualquier paso hacia F4 requieren sus autorizaciones. [Evidencia histórica T09](../F3-T09/README.md) · [Plan operativo §5](../../../PLAN_RECONCILIACION_F3.md#5-puerta-de-cierre-y-transición-a-f4)

## Evidencia reproducible

Windows 10.0.26300, PowerShell 7.7.0 y Git 2.52.0.windows.1. Una sesión TECH. Copia por bytes y comprobaciones inmediatas de destino en 561 ms tras un reintento de copia. Tiempo humano y consumo de créditos sin medición. La copia inicial por `Copy-Item` falló al trasladar atributos de cifrado del temporal. La escritura de bytes completó la incorporación y las comprobaciones siguientes.

Revisar el ZIP y su inventario antes de descomprimirlo fuera del repositorio. Los resultados esperados para el ZIP y el manifiesto son las huellas consignadas arriba. Para la fuente y el destino se esperan 21 coincidencias y 22 archivos en el inventario.

```powershell
git status -sb
git branch -vv
git rev-parse HEAD
git merge-base main f3
git rev-list --left-right --count origin/f3...HEAD

$zip = 'D:\Descargas\F2_BASELINE_RETROSPECTIVA_OFICIAL.zip'
Get-FileHash -LiteralPath $zip -Algorithm SHA256
tar -tvf $zip
$source = Join-Path ([IO.Path]::GetTempPath()) ('murdokus-f3-r01-' + [guid]::NewGuid())
[IO.Compression.ZipFile]::ExtractToDirectory($zip, $source)

foreach ($directory in @($source, (Resolve-Path docs/design).Path)) {
    Push-Location -LiteralPath $directory
    try {
        $expectedManifest = '64EFA0B5F14BE35B33C73DEE8243053A6717702F5502A5BAB68CCF30E4C650A5'
        if ((Get-FileHash -LiteralPath MANIFIESTO.sha256 -Algorithm SHA256).Hash -cne $expectedManifest) {
            throw 'El manifiesto difiere del original'
        }
        $manifest = Get-Content -LiteralPath MANIFIESTO.sha256
        $expectedPaths = foreach ($line in $manifest) {
            if ($line -cnotmatch '^([a-f0-9]{64})  ((?:MIS-001/)?[A-Z0-9_]+\.md)$') {
                throw "Entrada de manifiesto inválida: $line"
            }
            $expectedHash, $path = $Matches[1], $Matches[2]
            if ((Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash -ne $expectedHash) {
                throw "SHA-256 incorrecto: $path"
            }
            $path
        }
        $expectedPaths += 'MANIFIESTO.sha256'
        $files = @(rg --files --hidden --no-ignore | ForEach-Object { $_ -replace '\\', '/' })
        if (Compare-Object $expectedPaths $files -CaseSensitive) {
            throw 'Inventario distinto del manifiesto'
        }
        "F2-RET OK ($($manifest.Count) documentos, $($files.Count) archivos)"
    } finally {
        Pop-Location
    }
}

git diff --stat c0bc37b -- docs/design
git ls-files --others --exclude-standard -- docs/design
git diff --exit-code c0bc37b -- src content tests .github project.godot export_presets.cfg
git diff --check c0bc37b -- docs/design
```

Resultado observado en origen y destino, 21/21 coincidencias y los mismos 22 archivos. El bloque de manifiesto de `tests/check.ps1` lee el número de entradas y devuelve `F2 OK (21)` en el destino. Puede verificar F2-RET con el formato presente sin adaptación. Se ejecutó solo ese bloque documental. La comparación Git de alcance confirma que los cambios de esta tarea se limitan a `docs/design/`, esta evidencia y la entrada de seguimiento. `git diff --check` señala dos finales de línea Markdown con doble espacio en los encabezados de `GDD.md` y `REGLAS_FUNCIONALES.md`, presentes en el ZIP e incluidos en sus huellas.

El estado permanece en revisión documental TECH sobre `c0bc37b` con cambios locales. Las pruebas de juego, el teléfono físico, el diseño conceptual y el QA independiente quedan pendientes para sus tareas respectivas. F3-R02 requiere aprobación de R01 y autorización propia. [Seguimiento](../../../SEGUIMIENTO.md)
