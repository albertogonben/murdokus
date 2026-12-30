# F3 — Reconciliación F2-RET y diseño conceptual

**Estado:** hoja de ruta aprobada por el propietario el 30/12/2026. Ejecución pendiente de autorización individual; F4 bloqueada.

## 1. Objetivo y fuentes

Completar la viabilidad de F3 contra la última baseline aprobada, plantear y revisar el diseño visual antes de F4 y someter una nueva candidata a QA independiente. No rehacer F3-T01–T09: conservar sus nueve aprobaciones y evidencias DEV, identificadas por la candidata histórica `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4` de `f3`. Las 467 comprobaciones registradas no constituyen QA ni acreditan la nueva escala.

- Fuente normativa: `F2_BASELINE_RETROSPECTIVA_OFICIAL.zip`, aprobado el 30/12/2026; `ACTA_CIERRE_F2_RETROSPECTIVA.md` y `TRASPASO_CODEX_F3.md` documentan el cierre y las decisiones. R01 verificó el ZIP oficial y las 21 entradas de su manifiesto. Consultar la [evidencia de incorporación](qa/F3/F3-R01/README.md). El SHA de la candidata documental aprobada no debe confundirse con el del ZIP oficial.
- Las copias de `docs/design/` corresponden a F2-RET, incorporada en R01. No alterar manualmente `PLAN_TECNICO.md`, la dirección artística, el manifiesto u otras fuentes aprobadas para representar la planificación de este bloque.
- Este documento es un suplemento operativo aprobado al plan de 42 unidades F3–F10, no una revisión de las reglas ni de la arquitectura. Agrega seis unidades de reconciliación y ocho de diseño conceptual antes de QA F3; no renumera unidades originales. Las fases restantes mantienen su orden y QA independiente. Consultar [seguimiento](SEGUIMIENTO.md) y [operativa](CODEX.md).

## 2. Reconciliación técnica

| ID | Entrega | Dependencia | Aceptación observable | Estado |
| --- | --- | --- | --- | --- |
| F3-R01 | Incorporar y verificar baseline oficial F2-RET | T01–T09 y aprobación de hoja de ruta | Manifiesto oficial verificado; copias normativas idénticas a la fuente; trazabilidad de diferencias y conflictos; sin cambios de código | Primera tarea, pendiente de autorización de ejecución |
| F3-R02 | Contratos y reglas públicas de víctima opcional | R01 aprobada | Identidad, colocación y retirada opcionales, estado hipotético vivo/fallecido/desconocido y conflictos públicos sin afectar completitud ni filtrar verdad; regresión de contratos y borrador | Pendiente |
| F3-R03 | Plano candidato 9×9 y fixture público | R02 aprobada | 81 celdas potenciales; zonas, aristas de pared/puerta, ocupabilidad y transitabilidad diferenciadas; ocho fichas obligatorias y víctima opcional representable; BFS contrastado con rutas conocidas | Pendiente |
| F3-R04 | CSP espacial conjunto a escala | R03 aprobada | Cero/una/varias/indeterminada; proyección de posiciones obligatorias única cuando corresponda, restricciones temporales bidireccionales, testigos y contraste independiente; medir nodos, tiempos y límites sobre casos representativos de la referencia 6–10 murdokus, sin historia criminal ni garantía de rendimiento universal | Pendiente |
| F3-R05 | Tablero provisional, proyección pública y persistencia | R04 aprobada | 9×9 y ocho fichas obligatorias con víctima opcional, notas, cambio de momento, deshacer/rehacer, avisos solo por regla pública y restauración de avances; interacción ratón/tacto, ES/EN, sin oráculo de verdad | Pendiente |
| F3-R06 | Integración y regresión de la nueva candidata | R05 aprobada | Tablero y tres acertijos integrados, reanudables y guardados. Regresión headless y evidencia reproducible con candidata identificada. La comprobación Android complementaria se realiza en F3-QA mediante emulador según DEC-QA-001. | Entrega DEV aceptada, comprobación complementaria pendiente |

Los contratos, grafo, CSP, UI, almacenamiento y acertijos existentes se reutilizarán cuando su compatibilidad se demuestre. No se adelanta la prueba criminal de F4, la investigación completa de F5, simulación ni generación procedural. El plano candidato no fija por sí solo la realización narrativa definitiva de MIS-001.

## 3. Diseño conceptual temprano (línea F3-V)

Esta línea comienza después de R01, con autorización propia para cada tarea. Puede avanzar durante la reconciliación técnica con insumos estables; no concede permiso de modificar la candidata simultáneamente. Su objeto son documentos de diseño, mockups y pruebas conceptuales para revisión del propietario, con recursos provisionales y sustituibles, no pantallas de producción. Las imágenes originales y la producción definitiva corresponden a F9, salvo autorización expresa para conceptos. Entregables propuestos bajo `docs/visual/F3/`, fuera de las fuentes normativas de F2. La dirección artística oficial F2-RET prevalece sobre cualquier propuesta.

| ID | Entrega | Dependencia | Criterio de revisión del propietario | Estado |
| --- | --- | --- | --- | --- |
| F3-V01 | Identidad visual y sistema gráfico conceptual | R01 | Dirección editorial detectivesca, paleta, tipografía, iconos/estados, jerarquía y referencias originales; PC y Android horizontal | Pendiente |
| F3-V02 | Composición del Murdoku 9×9 | V01, R03 para la geometría candidata | Mockup de tablero, cronología, fichas, víctima opcional, pistas, notas y zonas; legibilidad y alternativas táctiles; separar hipótesis de verdad | Pendiente |
| F3-V03 | Plano y exploración de habitaciones | V01, R03 | Plano coherente con la geometría candidata, navegación, vistas ambientales y puntos de inspección accesibles; sin arte definitivo ni evidencia oculta visible | Pendiente |
| F3-V04 | Mesa de investigación y acertijos | V01 | Composición para inventario y los tres instrumentos; interacción, legibilidad, revelación instrumental y reanudación | Pendiente |
| F3-V05 | Interrogatorios y retratos | V01 | Composición, nombre/rol, temas, estrategias y evidencia; emoción no equivale a culpabilidad ni veracidad | Pendiente |
| F3-V06 | Expediente y cronología | V01 | Vistas de lista/detalle, filtros, notas y procedencia; separar testimonios, hechos e hipótesis; no filtrar hechos ocultos | Pendiente |
| F3-V07 | Despacho y selección de casos | V01 | Navegación, continuar, historial, puntuación/reputación y estadísticas; sin economía ficticia | Pendiente |
| F3-V08 | Veredicto y revelación | V01 | Campos seleccionables con desconocido/no acusar; respaldo automático de evidencias descubiertas; privacidad y revelación sin pedir redacción ni selección manual obligatoria | Pendiente |

Prioridad: V01–V04, después V05–V08. Las composiciones son revisables en F4/F5 a la luz de jugabilidad. Presentar versiones PC y Android horizontal para las vistas críticas, sin certificar todavía accesibilidad ni ergonomía. Preparar una revisión visual de conjunto con las decisiones aceptadas y los puntos abiertos; no sustituye QA técnico. F4 empleará arte mínimo para comprensión, F5 integrará la navegación y F9 producirá los activos definitivos después de validar jugabilidad.

## 4. Trazabilidad de decisiones hacia fases posteriores

| Decisión F2-RET | Comprobación ahora | Seguimiento posterior |
| --- | --- | --- |
| RET-001 / DEC-RET-001 A | R02–R05 | F5: completitud, confirmación sin revelar acierto |
| RET-002 | R03–R04 | F4: realización espacial narrativa |
| RET-003 | No implementar en F3 | F4/F6: presencia recíproca conocida, no observación de actividad ni veracidad automática |
| RET-004 | R06 y V04 | F5: acertijos opcionales para confirmar; algunos pueden aportar evidencias esenciales, con rutas viables |
| RET-005 / DEC-RET-002 B | V08, sin motor de veredicto | F4/F5: respaldo automático, suficiencia, snapshot y revelación |
| RET-006 | V07, sin interfaz de producción | F8: carrera sin economía ficticia |
| OPT-001 / DEC-RET-003 A | Solo límites del solver y trazabilidad cuando corresponda | F7: precondiciones demostrables, diagnósticos versionados, reintentos y validación independiente |

## 5. Puerta de cierre y transición a F4

1. R01–R06 revisadas por el propietario; V01–V08 revisadas y decisiones conceptuales aceptadas o explícitamente diferidas con su destino. No exigir acabado artístico de F9.
2. Usar la candidata congelada identificada en el [expediente F3-QA](qa/F3/F3-QA/README.md) y abrir el QA complementario con autorización separada y revisor independiente. Fijar expectativas antes de leer conclusiones DEV, reutilizar la evidencia acreditada, ejecutar las comprobaciones Android pendientes y determinar si QA-F3-01 impide el cierre de F3. Registrar por separado la valoración visual del propietario.
3. Solo QA APTO permite solicitar aceptación de fase. NO APTO o INDETERMINADO mantienen el bloqueo; menores requieren aceptación explícita. Si hay correcciones, nueva candidata identificada y revisión correspondiente.
4. Solo con QA APTO y aceptación del propietario podrá solicitarse autorización para push/PR hacia `main`; integración manual por el propietario. F4-T01 requiere autorización separada y base integrada. No iniciar automáticamente F4.

Aplicar [DEC-QA-001](qa/DEC-QA-001.md) y el [protocolo complementario](qa/F3/F3-QA/ANDROID_EMULATOR.md). La validación en teléfonos físicos pasa a F10. F9 conserva la validación visual y adaptativa.

## 6. Primera tarea y control de cambios

F3-R01 es documental: localizar la fuente oficial, verificar su manifiesto sin regenerarlo, comparar archivos y sustituir solo las copias normativas correspondientes, conservar la baseline anterior recuperable mediante Git y documentar las diferencias y referencias afectadas. No modificar código, fixtures, CI, tests, contratos ejecutables ni producir arte. Si una incoherencia normativa persiste, si falta el ZIP auténtico o falla la huella, detener la parte afectada y consultar al propietario. No deducir contenidos a partir de resúmenes ni usar la candidata anterior como si fuera el ZIP oficial. Verificar de nuevo el manifiesto en el destino y registrar SHA y evidencia en `docs/qa/F3/F3-R01/README.md` y seguimiento; la cantidad de entradas debe ser la del manifiesto oficial, no las 19 históricas. Informar si el verificador de la suite actual necesita adaptación posterior. Sin commit, push ni PR sin autorización según AGENTS.md.
