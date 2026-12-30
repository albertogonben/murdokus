# Arquitectura del videojuego

> Baseline oficial F2-RET · aprobada por el propietario el 30/12/2026 · revisión documental del 27/12/2026; se conserva la procedencia de las versiones originales. No autoriza F3.

**Versión:** 0.2 · F2-T04.1 · 25/12/2026  
**Estado:** diseño ratificado en retrospectiva; baseline oficial F2-RET aprobada el 30/12/2026. No implementado.
**Fuentes:** GDD v0.5 (F2-RET); REGLAS_FUNCIONALES.md v0.3 (F2-RET); expediente MIS-001 v0.2; ratificación OBS-001–004 al cierre de F2-T03.

## 1. Alcance y decisiones

Godot 4 y GDScript tipado; monolito modular local, 2D, Windows/Steam y Android, ES/EN. No backend, red obligatoria, IA generativa en ejecución, microservicios ni dependencia de SDK comercial para jugar. La versión menor de Godot se fijará tras verificar exportaciones de ambas plataformas. La arquitectura es propuesta; F2-T05 concretará datos y F2-T06 algoritmos. Los requisitos RF prevalecen; cualquier cambio funcional requiere aprobación.

| ADR | Decisión propuesta | Motivo / alternativa descartada inicialmente |
|---|---|---|
| ADR-01 | Núcleo GDScript sin SceneTree | Pruebas headless y portabilidad; evitar lógica en escenas |
| ADR-02 | Servicios de aplicación coordinan módulos | Evitar llamadas mutuas entre motores y bus global |
| ADR-03 | Verdad histórica sellada y proyecciones públicas | Evitar oráculos de solución; no equivale a protección antitrampas |
| ADR-04 | Generación por restricciones y validación independiente | Evitar sorteo libre y reparación arbitraria de historia |
| ADR-05 | Contenido declarativo JSON validado | Facilitar misiones y localización; Resources solo para presentación inicialmente |
| ADR-06 | Semillas y versiones explícitas, subflujos aleatorios | Reproducibilidad y aislamiento de cambios |
| ADR-07 | Guardado local de instantáneas verificadas | Recuperación sin servidor; no depender solo de regenerar semilla |
| ADR-08 | Interfaz adaptativa con lógica común | Evitar dos juegos divergentes |
| ADR-09 | Solver público separado de evaluador privado | Ayudas sin verdad oculta |
| ADR-10 | Procesamiento costoso incremental o worker aislado | Mantener UI receptiva; elegir tras medir |

## 2. Capas y dependencias

```mermaid
flowchart TD
 UI[Presentación Godot] --> APP[Servicios de aplicación]
 APP --> PORT[Contratos y DTO]
 APP --> CORE[Núcleo de dominio]
 CORE --> PORT
 INF[Adaptadores locales] --> PORT
 BOOT[Composición de dependencias] --> UI
 BOOT --> APP
 BOOT --> INF
 BOOT --> CORE
```

Las flechas representan dependencias de código. La raíz de composición instancia adaptadores e inyecta contratos; el núcleo no importa UI, archivos, Steam, Android ni servicios de aplicación. GDScript no proporciona interfaces formales equivalentes a Java: contratos mediante clases base tipadas, métodos explícitos y pruebas de contrato. Usar RefCounted para objetos lógicos; evitar ciclos de referencias. Autoload limitado a composición y ciclo de vida, no almacén global de verdad. Señales de UI para notificaciones de proyecciones, nunca como mecanismo de reglas del dominio.

## 3. Módulos y responsabilidades

| Módulo | Entrada | Salida | Dependencia lógica / RF |
|---|---|---|---|
| ContentCatalog | Paquetes de misión, idioma, versiones | Definiciones validadas | RF-GEN-003, RF-APP-005 |
| RandomContext | Semilla, versión, etiqueta de flujo | Secuencia determinista | RF-GEN-007–008 |
| Personality | Identidad, base, márgenes | Rasgos efectivos estables | RF-PER |
| Relationships | Vínculos, estado, evento | Grafo dirigido y cambios | RF-PER |
| InterestsSecrets | Contexto, rasgos, relaciones | Intereses, secretos, participantes y conocedores | RF-SEC, OBS-003 |
| NarrativePlanner | Definición, contexto, restricciones | Candidato causal de historia | RF-GEN-001–006 |
| SpatialTemporal | Plano, actividades, restricciones | Estados, posiciones, rutas relevantes | RF-TEM-002–004, RF-ESP-001–009 |
| PerceptionKnowledge | Eventos, visibilidad, estado cognitivo | Percepciones, recuerdos, creencias | RF-PIS, RF-PER |
| EvidenceCompiler | Historia candidata, percepciones, plantillas | Evidencias y proposiciones con procedencia | RF-PIS |
| DecisionPolicy | Contexto individual autorizado, opciones | Acción elegida y motivo interno | RF-PER, RF-DLG |
| Dialogue | Pregunta, estrategia, conocimiento NPC | Declaración y efectos propuestos | RF-DLG |
| EventCards | Estado de investigación, condiciones | Carta elegible y efectos propuestos | RF-SEC, RF-GEN-011 |
| Deduction | Reglas públicas y proposiciones justificadas | Soluciones, explicaciones, contradicciones | RF-ESP-014–017 |
| CaseValidator | Candidato, modelo de investigación | Informe de validez y testigos de solución | RF-VAL-001–003 |
| Investigation | Comando, estado actual, servicios | Nueva revisión de sesión y proyección | RF-TEM-005–008 |
| Verdict | Hipótesis confirmadas, evidencias, verdad sellada | Resolución, puntuación, revelación | RF-VER-001–011 |
| Career | Resultado confirmado, historial | Estadísticas, reputación, encargos | RF-VER-012–014 |
| Persistence | Instantánea versionada | Guardado/carga/recuperación | RF-APP-006 |

Los módulos no son procesos independientes. Las dependencias entre operaciones se resuelven mediante coordinadores y valores de entrada/salida; no se permite que Dialogue llame a Investigation ni que Deduction consulte NarrativePlanner. Los módulos de personalidad y relaciones no conocen el culpable salvo información que un personaje realmente posea en su contexto individual.

## 4. Generación inicial

```mermaid
flowchart TD
 A[Definición y semilla] --> B[Personalidades y relaciones]
 B --> C[Intereses y secretos]
 C --> D[Plan narrativo candidato]
 D --> E[Asignación espacial y temporal]
 E --> F[Percepción y evidencias]
 F --> P[Selección e instanciación de acertijos]
 P --> G[Validación independiente]
 G -->|válido| H[Historia sellada + sesión inicial]
 G -->|inválido| I[Coordinador de reintentos]
 E -->|incompatible| I
 I -->|presupuesto disponible| D
 I -->|agotado| J[Caso alternativo validado o error]
```

El coordinador controla búsqueda y retroceso: puede regenerar contexto si el conflicto no se resuelve en planificación; no modifica un caso aceptado. El plan narrativo contiene anclas, actividades, causas, participantes y restricciones de lugar/tiempo; el asignador devuelve soluciones compatibles o diagnóstico, nunca inventa motivos. Los candidatos descartados no llegan a la UI. La primera historia manual usa el mismo contrato de candidato y el mismo validador. No se fija culpable de MIS-001 en F2.

Validación por etapas: esquema y referencias; coherencia causal y motivaciones; geometría, accesos, posiciones y transiciones; procedencia de evidencias; unicidad espacial de las reconstrucciones exigidas y validación conjunta; identificación criminal; alcanzabilidad de pistas y tableros; revisión de filtraciones. Un fallo devuelve códigos diagnósticos y semilla. Los límites de búsqueda son configurables y distintos del contador de investigación. Si se usa alternativa, registrar semilla solicitada y efectiva; no presentar el caso alternativo como reproducción de la semilla original. Para semilla explícita, preferir error reproducible si no puede generarse el caso correspondiente. Política final de fallback pendiente de ratificación técnica.

## 5. Fronteras de información

| Modelo | Contenido | Consumidores autorizados |
|---|---|---|
| MissionDefinition | Reparto, plano base, reglas, plantillas | Generador, UI mediante catálogo público |
| HistoricalTruth | Crimen, estados reales, hechos, víctima, causas | Generador/validador; evaluador final; servicios de percepción con alcance limitado |
| CharacterKnowledge | Percepciones, recuerdos, creencias, procedencia individual | Política y diálogo del personaje correspondiente |
| InvestigationState | Relaciones actuales, cartas, accesos, contador, historial de acciones | Coordinador y módulos con vistas acotadas |
| PlayerKnowledge | Evidencias descubiertas, testimonios, temas y tableros disponibles | UI, ayudas y solver público |
| PlayerHypotheses | Fichas, descartes, notas, víctima opcional, conclusiones | UI y evaluación al confirmar |
| RevealProjection | Comparación objetiva, secretos y epílogo | UI exclusivamente tras confirmación |

Sellar verdad mediante copia controlada, API de lectura y hash canónico de diagnóstico; GDScript no garantiza inmutabilidad profunda de Dictionary/Array. No devolver referencias mutables internas. El repositorio de verdad no se inyecta en vistas ni ayudas. La UI recibe DTO explícitos, no serializaciones de sesión completa. Separar logs privados de mensajes de producción; no incluir solución en nombres de assets, textos de error, accesibilidad, orden de opciones ni avisos. Un juego offline no puede impedir que un usuario inspeccione archivos: la garantía es ausencia de filtraciones en el flujo normal, no DRM.

La víctima tiene posición y estado reales internos; su registro público es idéntico en todos los estados y admite desconocido. La ficha hipotética opcional comparte reglas públicas de exclusividad de casilla, fila y columna; puede retirarse. Las restricciones públicas nunca consultan su ocupación real. Un NPC fallecido no ejecuta acciones posteriores; no inferir momento de muerte mediante cambios en el tablero público. RF-ESP-013, RF-MIS-006.

## 6. Investigación y transacciones

```mermaid
sequenceDiagram
 participant U as UI
 participant A as InvestigationService
 participant P as Política/diálogo/cartas
 participant S as Estado de sesión
 U->>A: comando + revisión esperada + ID
 A->>S: validar disponibilidad pública
 A->>P: contexto acotado y acción
 P-->>A: efectos propuestos
 A->>A: validar invariantes y aplicar a candidato
 A->>S: confirmar nueva revisión
 A-->>U: proyección pública + resultado
```

Comandos propuestos: UnlockBoard, Inspect, StartInterview, AskQuestion, PresentEvidence, CompareStatements, ChooseCardOption, SetHypothesis, RequestHint, PrepareVerdict, ConfirmVerdict, SaveGame. Separar consultas de comandos. Cada comando mutante tiene identificador, revisión esperada y resultado; evitar duplicados por doble toque o reintento. Aplicar efectos de forma atómica a estado candidato, validar y publicar; no consumir coste si acción rechazada. Una sesión de entrevista contabiliza coste una vez, con intervenciones limitadas configurables; nuevas sesiones posibles. Costes de inspección y contraste externo configurables; lectura, navegación, hipótesis, comparación interna y ayudas gratuitos. No hay presupuesto máximo, prórroga ni cierre por tiempo. El reloj histórico no avanza durante investigación; el contador ordena acciones presentes y mide eficiencia. El tiempo real solo telemetría local opcional. No simular eventos por esperar en menú.

Las cartas son plantillas contextuales con instancia única, condición, visibilidad, opciones y efectos tipados. No ejecutar código arbitrario desde contenido. Aplicar efectos solo a presente/conocimiento; comprobar no nuevos delitos ni mutación histórica. Proteger acceso esencial: diseñar rutas alternativas o una vía de recuperación antes de aceptar efectos irreversibles. No basta con demostrar una única ruta inicial si una carta obligatoria puede destruirla. La comprobación de accesibilidad debe distinguir decisiones voluntarias del jugador y bloqueos inevitables del sistema. El mecanismo concreto de prueba de alcanzabilidad queda en T06/T08.

## 7. Deducción y validación

Tres operaciones separadas:

1. PublicBoardRules: valida casillas, filas, columnas y fichas; nunca compara con solución. Completo no significa correcto.
2. PublicDeduction: CSP sobre reglas públicas y evidencias descubiertas; una declaración es una proposición atribuida, no un hecho automáticamente verdadero. Las ayudas explican pasos justificados o indican insuficiencia, sin revelar datos privados.
3. IndependentCaseValidator: usa un modelo de observaciones alcanzables y explicaciones alternativas de testimonios. No introduce etiquetas ocultas de fiabilidad como premisas. Debe encontrar una cadena justificable y descartar una segunda reconstrucción espacial o una alternativa criminal compatible; comparar resultado con verdad solo después de resolver. El validador puede inspeccionar verdad para verificar procedencia, no para reducir artificialmente dominios del solver público.

CSP inicial: variable (estado, sospechoso), dominio de casillas públicas, restricciones de exclusividad, habitación, actividad y transiciones. BFS sobre grafo ortogonal de accesos para distancia mínima; recorrido documentado es otra magnitud. No usar adyacencia directa entre sospechosos. No crear estados intermedios ocultos necesarios para deducir. El crimen exige razonamiento causal y material adicional a posiciones; un CSP espacial único no demuestra culpabilidad. La formalización de alternativas de crimen y de fiabilidad es un riesgo abierto de T06, no un algoritmo ya validado. Limitar búsqueda y rechazar candidatos cuya unicidad no pueda demostrarse; timeout no equivale a solución única.

## 8. Personajes y secretos

Separar identidad, rasgos efectivos iniciales (12, rango 0–100, margen máximo inicial ±25 salvo menor configurado), contexto y estado dinámico. Relaciones dirigidas con siete dimensiones; no confundir rasgos estables con emociones cambiantes. Utility AI propuesta: filtrar acciones factibles y puntuar según metas, rasgos, conocimiento, relaciones y emoción; desempate determinista. No usar culpabilidad como atributo de personalidad. Las declaraciones se generan desde plantillas y memoria individual; cambios requieren causa registrada. La repetición de pregunta no vuelve a sortear la verdad.

Secretos: 0–2 participaciones directas por personaje; 4–8 secretos distintos por partida MIS-001 como configuración aprobada; conocedores sin límite numérico de dos, pero con procedencia causal obligatoria. Modelar participantes y conocedores como relaciones distintas, con conocimiento parcial y fechas. Un secreto compartido cuenta una vez en el total y una participación para cada implicado. Esta última convención es propuesta técnica de conteo. No inferir culpabilidad por cantidad de secretos.

## 9. Semillas, versiones y contenido

Identidad de caso: mission_id, content_version, generator_version, seed, configuración efectiva y versión de esquema. Separar versión de algoritmo aleatorio. Propuesta: PRNG explícito con aritmética entera acotada y vectores de prueba; no depender del RNG global ni de orden de iteración de diccionarios. Ordenar IDs, fijar desempates, evitar floats sensibles a plataforma para decisiones críticas o cuantizar. Subflujos por etiqueta estable (personalidad, relaciones, planificación, espacio, evidencias, cartas). Investigación usa estado de RNG persistido; misma historia inicial no implica mismo desenlace con decisiones diferentes. Historial de carrera solo selecciona nuevas semillas, no altera una explícita. Si reputación afecta percepción inicial, incluir el contexto efectivo en configuración de sesión, sin cambiar historia histórica. Probar igualdad de representación canónica Windows/Android.

Contenido JSON UTF-8 con IDs estables, referencias validadas, esquema versionado, plantillas ES/EN por clave, restricciones declarativas permitidas. No scripts ejecutables en paquetes. Recursos Godot para imágenes, fuentes, escenas y audio; el texto localizado no participa en deducción. La proposición formal es independiente de su redacción; pruebas de traducción deben conservar significado. Separar contenido de autoría y exportación pública de catálogo; los datos privados siguen siendo locales en el ejecutable.

## 10. Persistencia y recuperación

Adaptador user://, múltiples partidas y perfil de carrera. Instantánea incluye historia sellada, versiones, configuración, estado de investigación, conocimiento, hipótesis, cartas, contador, RNG y resultado si existe. Guardado manual y automático; no reconstruir únicamente desde semilla porque versiones y decisiones pueden cambiar. Propuesta de protocolo: escribir candidato temporal en mismo directorio, cerrar, releer y validar esquema/hash, conservar última copia válida, promover candidato, verificar; ante fallo conservar estado en memoria y mostrar error. No asumir atomicidad universal de renombrado ni durabilidad física: probar interrupciones en ambas plataformas. Recuperar copia válida anterior; no sobrescribir datos de versión futura desconocida. Migraciones explícitas y probadas sobre copia. Guardado automático tras transacciones relevantes y al suspender Android como mejor esfuerzo; no confiar exclusivamente en callback de cierre.

Confirmación de veredicto crea resultado con ID estable; actualización de carrera idempotente por ID para evitar duplicar puntuación/reputación tras fallo entre guardados. Propuesta: registrar resultado pendiente de aplicación en partida y reconciliar con historial de IDs del perfil al cargar. La repetición voluntaria crea nueva sesión y se distingue por identidad de caso. No prometer éxito de guardado hasta verificación. Detalles de ranuras y migraciones en T05.

## 11. Veredicto y presentación

PrepareVerdict comprueba acceso a todos los tableros incluidos y completitud pública, permite volver a investigar sin coste. ConfirmVerdict admite campos desconocidos y no acusación, sella hipótesis y evidencias, evalúa con verdad privada. Resolución criminal separada de puntuación sobre 100; eficiencia no recompensa acusación infundada. Fórmulas y umbrales pendientes. PublicExposure contiene solo declaraciones autorizadas y pruebas necesarias; si hay conflicto de confidencialidad, presentar decisión explícita antes de confirmar (propuesta UX). PrivateReveal contiene historia completa y no genera conocimiento NPC. Epílogo deriva de efectos públicos y estado final, no de secretos revelados solo al jugador. La UI nunca recibe PrivateReveal antes de confirmación.

## 12. Organización propuesta del repositorio

```text
project.godot
src/
  bootstrap/
  domain/
    narrative/ spatial/ deduction/ characters/ knowledge/
    evidence/ dialogue/ cards/ verdict/ career/
  application/
    generation/ investigation/ queries/ persistence_ports/
  infrastructure/
    content/ storage/ random/ platform/
  presentation/
    screens/ components/ view_models/
content/
  missions/MIS-001/
  localization/es/ en/
assets/
tests/
  unit/ contract/ integration/ fixtures/ regression/ simulation/
docs/
  GDD.md
  REGLAS_FUNCIONALES.md
  ARQUITECTURA.md
  misiones/MIS-001/
```

Estructura orientativa, no carpetas creadas. Los puertos compartidos pueden ubicarse en domain/contracts o application/contracts según responsabilidad en T05; nunca importar adaptadores desde dominio. UI mediante Control/Container, diseño responsive, navegación táctil y ratón/teclado, sin duplicar reglas. Orientación horizontal Android aprobada; ergonomía pendiente de pruebas. Integración Steam/Android aislada detrás de adaptadores opcionales; no introducir SDK hasta fase comercial. Exportaciones tempranas para verificar ciclo de vida y rendimiento.

## 13. Rendimiento y observabilidad

Comenzar síncrono en pruebas headless; generación en UI mediante trabajo incremental o hilo aislado si mediciones lo exigen. Worker recibe copia de datos puros, no toca SceneTree ni recursos mutables compartidos; resultado vuelve al hilo principal. Cancelación y límites de búsqueda sin publicar candidato parcial. Medir tiempos, nodos explorados, descartes por motivo, memoria, diversidad y latencia. Objetivos provisionales GDD: generación <5 s, diálogo <200 ms, cambio tablero <300 ms, 60 FPS; no son SLA ni resultados. Medir Android real. Logs de QA con semilla y diagnósticos privados; producción sin spoilers ni envío externo obligatorio.

## 14. Estrategia de pruebas arquitectónicas

| ID | Criterio verificable | RF / fase |
|---|---|---|
| AT-01 | Núcleo ejecutable headless sin instanciar escenas UI | APP-008 / F3 |
| AT-02 | Comprobación de imports sin dependencias inversas ni ciclos entre módulos | APP-008 / F3 |
| AT-03 | Mismo caso canónico en Windows y Android con configuración/versiones iguales | GEN-007, APP-001 / F7 |
| AT-04 | Hash histórico inalterado tras cartas, diálogo y acciones | GEN-002, GEN-011 / F5–F8 |
| AT-05 | Dos verdades compatibles con igual conocimiento público producen iguales avisos y ayudas | ESP-012–017 / F3–F5 |
| AT-06 | Validador rechaza caso ambiguo aunque conozca solución interna | VAL-001–002 / F3–F7 |
| AT-07 | Candidato narrativamente imposible se descarta aunque posiciones sean válidas | ESP-008 / F4–F7 |
| AT-08 | Acceso a pistas y tableros con hipótesis erróneas y sin límite de acciones | TEM-005–008, VAL-003 / F5 |
| AT-09 | Carta no elimina toda vía esencial ni introduce delito | SEC, GEN-011 / F6–F8 |
| AT-10 | Reintento de comando no duplica coste, carta o efecto | TEM-005 / F5 |
| AT-11 | Interrupción en cada etapa de guardado recupera versión válida | APP-006 / F5 |
| AT-12 | Revelación privada no altera conocimiento NPC; carrera no duplica resultado | VER-007–014 / F8 |
| AT-13 | Tercer secreto directo rechazado; tercer secreto conocido permitido con procedencia | OBS-003, SEC / F6 |
| AT-14 | Caso completo sin red y sin servicios generativos | APP-002 / F5–F10 |
| AT-15 | Semilla explícita independiente de historial; fallback identificado | GEN-007–009 / F7 |
| AT-16 | Plantillas ES/EN preservan proposiciones y no filtran solución | APP-005, PIS / F5–F9 |

Los prefijos abreviados de la tabla corresponden a RF- del catálogo. Pruebas propuestas, ninguna ejecutada. QA independiente de DEV en hitos de alto riesgo; GitHub Actions con versión Godot fijada, pruebas headless y exportación de humo cuando existan presets. No exigir infraestructura remota al juego.

## 15. Entrega incremental y responsabilidades

F3: contratos mínimos, plano experimental, CSP público y validador espacial, distancias, pruebas de no filtración. F4: historia manual y validación criminal con evidencias. F5: investigación jugable, UI básica, guardado y veredicto. F6: personalidad, relaciones, conocimiento, diálogo y cartas. F7: generación procedural completa y pruebas masivas. F8: integración y carrera. F9: arte/UI final. F10: validación comercial. No construir todos los módulos en F3. GAME DESIGN define reglas; TECH contratos y decisiones; DEV implementa; QA verifica de forma independiente según riesgo. T05 modelo de datos, T06 algoritmos, T07 UX, T08 QA, T09 plan, T10 revisión integral.

## 16. Riesgos y decisiones pendientes

| Riesgo | Tratamiento / salida requerida |
|---|---|
| Cuadrícula 9×9 con obstáculos y ocho sospechosos | F3 demostrar asignaciones variadas y naturales; revisar geometría si falla |
| Unicidad con testimonios falsos | T06 definir semántica de justificación y alternativas; F4 demostrar caso manual |
| Accesibilidad con acciones ilimitadas y cartas | T06/T08 definir abstracción finita o invariantes de recuperación; no explorar infinitas secuencias literalmente |
| Generación lenta o combinatoria explosiva | Búsqueda acotada, diagnóstico, fallback compatible; medir antes de optimizar |
| Determinismo entre plataformas/versiones | PRNG y serialización canónica, vectores y regresión |
| Filtraciones por proyección, arte o ayudas | Pruebas de indistinguibilidad y revisión de contenido |
| Guardado interrumpido y doble actualización | Protocolo verificable y reconciliación idempotente |
| Complejidad excesiva para proyecto individual | Entregas verticales, contratos mínimos, sin frameworks adicionales hasta necesidad medida |

No se ha creado código, repositorio ni historia validada. No se han probado Godot, exportaciones, solver o rendimiento. Las decisiones ADR son propuestas técnicas sujetas a aprobación. La ratificación OBS-003 es posterior al expediente v0.1 y deberá reflejarse en su próxima revisión y en el catálogo RF; este documento no modifica esos archivos aprobados. Duración cercana a 60 minutos es orientativa; contador ilimitado, no presupuesto. No se fijan pesos de puntuación, fórmulas de personalidad, plano definitivo ni culpable.

## Consolidación F2-T04.1 — decisiones aprobadas
Los estados históricos y las pruebas jugables son conceptos distintos (6–10 murdokus como referencia inicial revisable de MIS-001). Un estado puede tener murdoku, acertijos, ambos o investigación sin prueba independiente. El número de pruebas no es fijo. Los murdokus siguen siendo la mecánica principal de reconstrucción espacial; conservar sus reglas públicas y unicidad de las posiciones exigidas. Toda deducción criminal esencial debe ser demostrable mediante evidencias obtenibles, incluso cuando no se presente un tablero para un estado. No exigir reconstruir posiciones irrelevantes ocultas. Todos los tableros efectivamente incluidos deben estar accesibles y completos según reglas públicas antes de confirmar; los acertijos instrumentales no son una lista obligatoria de tareas: sus resultados esenciales deben ser alcanzables, y se admite veredicto parcial. Esta interpretación de cierre fue ratificada expresamente en F2-T04.1. No validar hipótesis criminales ni posiciones antes del veredicto. Los resultados instrumentales observables sí pueden confirmarse inmediatamente, sin certificar la veracidad de lo revelado. Catálogo y contratos en ACERTIJOS_DINAMICOS.md. Las pruebas no modifican el pasado.

### Extensión arquitectónica propuesta ADR-11
PuzzleCatalog (definiciones versionadas), PuzzlePlanner (selección compatible con hechos), PuzzleInstanceFactory (parámetros deterministas), PuzzleValidator (verificación independiente), PuzzleSession (estado interactivo), EvidenceUnlockCoordinator (efectos idempotentes). El coordinador de aplicación conecta estos módulos con EvidenceCompiler y Deduction; sin llamadas mutuas entre motores. El solver CSP sigue dedicado a restricciones; no se fuerza a resolver manipulaciones gráficas.
Contratos: PuzzleDefinition{id,version,mechanic,parameter_schema,eligibility,interaction_contract}; PuzzleInstance{id,definition_version,source_fact_ids,artifact_ids,parameters,access_conditions,private_solution,output_evidence_ids}; PuzzlePublicView solo artefactos accesibles y acciones permitidas; PuzzleProgress{instance_id,revision,transforms,selections,revealed_regions,status}; PuzzleResult{instance_id,output_ids,event_id}. No exponer private_solution ni source_fact_ids privados en DTO, ayudas o logs. Guardar parámetros, versiones, progreso y efectos aplicados; semilla derivada estable por instancia. Los resultados son evidencias, no hechos certificados.
Validación: referencias, causa histórica, parámetros, solución instrumental alcanzable, ausencia de revelaciones accidentales, consistencia con solver criminal, rutas AND/OR de acceso. Calcular cierre de capacidades desde conocimiento inicial; una dependencia de hipótesis privada no puede exigir exactitud oculta. Revalidar efectos de cartas; rechazar ciclos sin entrada y rutas esenciales inaccesibles. El cierre abstracto es necesario pero no suficiente: comprobar condiciones sociales, alternativas y ejecución real.
UI: superficies 2D con coordenadas normalizadas, tolerancias, ajuste asistido, zoom, selección alternativa sin arrastre; ES/EN con layout validado por idioma. Comandos ApplyPuzzleAction y RevealPuzzleEvidence pasan por transacción de aplicación, sin duplicar evidencias; guardar/restaurar sin recalcular la historia.
F3: tres prototipos aislados y prueba de dependencia cruzada; F4: historia manual con artefactos justificados; F5: integración jugable; F7: generación y validación masiva. No se afirma viabilidad ni rendimiento medidos.


## Actualización por retrospectiva · 27/12/2026
RET-001/002: grafo 9×9 inicial; pared modelada en arista, no como celda. RET-003: conocimiento automático y recíproco de presencia en misma habitación. RET-004: herramientas digitales, interacción local y táctil. RET-005: evaluador recibe snapshot de conclusiones y evidencias efectivamente descubiertas; calcula respaldo y exposición por plantillas sin entrada libre obligatoria ni evidencia seleccionada manualmente. RET-006: perfil no contiene saldo, honorarios ni compras. OPT-001: filtros demostrables previos a motores costosos, retroceso con diagnóstico y registro versionado; determinismo y validador independiente se mantienen.
