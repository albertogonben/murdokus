# Plan técnico de desarrollo — F2-T09

> Baseline oficial F2-RET · aprobada por el propietario el 30/12/2026 · revisión documental del 27/12/2026; se conserva la procedencia de las versiones originales. No autoriza F3.
Versión 0.3 · 27/12/2026 · PT-01 a PT-10 ratificados, ajustes RET

## 1. Base y alcance
F2-T01 a T08 aprobadas. Referencias: GDD v0.5 (F2-RET), reglas v0.3 (F2-RET), MIS-001 v0.2, arquitectura v0.2, acertijos dinámicos v0.1, modelo de datos v0.1, motores v0.2, dirección artística v0.2 y QA v0.2. F2-T10 se cerró por aprobación del propietario. La retrospectiva fue cerrada y la baseline F2-RET aprobada el 30/12/2026; no comenzar código hasta autorización expresa separada de F3-T01. No se ha creado repositorio ni ejecutado pruebas en esta tarea. Godot 4, GDScript tipado, Windows/Steam y Android horizontal, ES/EN, offline. Sin backend ni IA generativa en ejecución.

## 2. Secuencia y unidades de trabajo
Cada fila es una unidad candidata, divisible por TECH si su alcance supera una sesión razonable. Las dependencias se expresan por orden dentro de cada fase salvo ramas explícitas. Cada fase requiere QA independiente sobre candidata identificada; no confundir cierre de tarea con aceptación de fase.

| ID | Entregable | Dependencia | Aceptación mínima |
|---|---|---|---|
| F3-T01 | Repositorio, versión Godot fijada, estructura, AGENTS, CI headless | Baseline F2-RET aceptada + autorización expresa | Arranque y prueba reproducibles, sin secretos |
| F3-T02 | Contratos mínimos, catálogo y fixture público | T01 | IDs, esquema, carga y errores verificables |
| F3-T03 | Grafo, obstáculos, BFS y reglas públicas | T02 | 9×9, paredes en aristas, casos frontera y distancias verificadas |
| F3-T04 | CSP espacial conjunto y unicidad | T03 | Cero/una/varias/indeterminada; comparación con enumerador independiente |
| F3-T05 | Tablero provisional y proyección pública | T04 | Colocación/retirada de ocho sospechosos y víctima opcional con exclusividad pública; anotación y cambio de momento sin fuga |
| F3-T06 | AC-01 superposición | T02 | Revelación instrumental íntegramente digital, tolerancias, ratón/tacto |
| F3-T07 | AC-02 comparación | T02 | Diferencias semánticas y zoom |
| F3-T08 | AC-05 impresiones | T02 | Cobertura y alternativa accesible |
| F3-T09 | Integración mínima y prueba Android | T05–T08 | Prototipos ejecutables, ES/EN de prueba, métricas |
| F4-T01 | Historia manual MIS-001 y cronología | F3 QA | Crimen, motivos, secretos y causalidad documentados |
| F4-T02 | Realización espacial y evidencias | T01 | Plano viable, tableros únicos, procedencia |
| F4-T03 | Artefactos, diálogos y rutas manuales | T02 | Dependencias conjuntas sin bloqueo automático |
| F4-T04 | Fixture sellado y comprobador criminal | T03 | Alternativas criminales descartadas por evidencia pública |
| F4-T05 | Revisión narrativa y deductiva | T04 | Lectura humana y QA independiente |
| F5-T01 | Coordinador de investigación y comandos | F4 QA | Revisión, idempotencia, costes, proyecciones |
| F5-T02 | Navegación, habitaciones y expediente | T01 | Acceso libre, búsqueda y notas |
| F5-T03 | Entrevistas y cartas manuales | T02 | Temas, condiciones, decisiones y consecuencias |
| F5-T04 | Reconstrucción y mesa de trabajo integradas | T03 | Todos los tableros accesibles; secundarios opcionales |
| F5-T05 | Veredicto, revelación y puntuación | T04 | Parcial/incorrecto/justificado con respaldo automático, sin texto ni selección probatoria obligatoria; privacidad |
| F5-T06 | Guardado local y recuperación | T05 | Manual/auto, fallos y reanudación |
| F5-T07 | Partida completa y pruebas humanas | T06 | Flujo completo y registro de fricción |
| F6-T01 | Rasgos, relaciones e intereses | F5 QA | Límites, asimetría y secretos |
| F6-T02 | Percepción, conocimiento y testimonios | T01 | Presencia recíproca en habitación, procedencia, errores y mentiras causales |
| F6-T03 | Utility AI y diálogo contextual | T02 | Repetición estable, cambios justificados |
| F6-T04 | Cartas dinámicas y protección de rutas | T03 | Efectos tipados y sin alteración histórica |
| F6-T05 | Integración sobre historia manual | T04 | Simulación consistente, sin bloqueo sistémico |
| F7-T01 | PRNG y subflujos versionados | F6 QA | Vectores, determinismo multiplataforma |
| F7-T02 | Gramática narrativa y planificación causal | T01 | Candidatos compatibles, filtros previos demostrables, retroceso acotado |
| F7-T03 | Realización espacial y compilación de pistas | T02 | Solución pública única |
| F7-T04 | Planificación de artefactos y acertijos | T03 | Compatibilidad y dependencias |
| F7-T05 | Validación independiente y sellado | T04 | Rechazo de ambiguos e indeterminados |
| F7-T06 | Orquestación, reintentos y fallback | T05 | Semilla explícita reproducible, diagnóstico/versionado de rechazos, alternativa trazable |
| F7-T07 | Lotes y diversidad | T06 | 100 semillas exploratorias, luego lotes QA hasta 1000 según coste |
| F8-T01 | Despacho, selección de casos y carrera | F7 QA | Perfil sin dinero, puntuación/reputación, resultados idempotentes, historial |
| F8-T02 | Integración y migraciones de partidas | T01 | Múltiples partidas, recuperación y versiones |
| F8-T03 | Accesibilidad, localización y rendimiento | T02 | Windows/Android reales, offline, ES/EN |
| F8-T04 | MVP y pruebas humanas de rejugabilidad | T03 | Candidata completa, métricas y QA |
| F9-T01 | Dirección artística aplicada y activos | F8 QA | Consistencia y licencias registradas |
| F9-T02 | UI adaptativa, audio y pulido | T01 | Sin regresión funcional, accesibilidad |
| F9-T03 | Integración artística y QA | T02 | Rendimiento y legibilidad en dispositivos |
| F10-T01 | Empaquetado y preparación de tiendas | F9 QA | Requisitos vigentes verificados, builds firmados cuando proceda |
| F10-T02 | Validación comercial y aceptación | T01 | Pruebas externas, licencias, precio y decisión de lanzamiento |

## 3. Puertas y riesgos
F3 es prueba de viabilidad, no MVP. Si el CSP o los acertijos no funcionan, revisar tamaño, restricciones o interacción antes de F4. F4 exige historia manual con prueba deductiva y ruta conjunta; F5 exige partida completa y feedback humano antes de F6. F6 no necesita generación histórica automática. F7 no acepta casos inválidos ni indeterminados; medir rendimiento y diversidad, no prometer éxito universal. F8 integra carrera y persistencia; F9 produce arte definitivo tras validación de jugabilidad; F10 verifica requisitos comerciales actuales. Aplicar QA v0.2: APTO sin bloqueantes ni mayores, menores con aceptación expresa; NO APTO o INDETERMINADO no autorizan avance. El propietario acepta la experiencia global, no cada commit.

## 4. Flujo de trabajo Codex
TECH prepara fase y contratos, GAME DESIGN interviene en decisiones de experiencia, DEV ejecuta una tarea autorizada, QA revisa candidata de fase sin modificarla. Rama por fase, commits por tarea revisada, PR a main tras QA APTO; integración manual del propietario propuesta. Antes de editar comprobar rama, base y cambios locales, preservar trabajo ajeno. No ampliar alcance, instalar dependencias o modificar reglas sin autorización. Mantener AGENTS.md breve y referencias específicas; docs/CODEX.md, docs/SEGUIMIENTO.md y skills por rol. Cada tarea registra entradas, archivos, pruebas, evidencia, limitaciones, commit y siguiente dependencia. QA fija expectativas antes de leer conclusiones DEV y reutiliza evidencias válidas. No repetir lotes costosos sin motivo. No usar IA para ejecutar pruebas que scripts deterministas pueden realizar. Abrir conversación nueva por fase/rol o tarea cuando contexto crezca; suministrar resumen y referencias, no copiar toda la historia. No asumir acceso al equipo local ni al repositorio hasta configurarlo.

## 5. Control de coste y calendario
No estimar créditos Codex sin mediciones reales. Registrar por tarea tiempo humano, sesiones, consumo disponible observado, reintentos y pruebas. Automatizar pruebas headless y limitar lotes por cambio relevante. Usar razonamiento intensivo en solver, causalidad, persistencia y revisión de arquitectura; tareas rutinarias con configuración más económica cuando esté disponible. No fijar calendario comercial hasta medir F3 y F5. Reestimar al cierre de cada fase. No producir arte definitivo ni contratar servicios antes de justificar necesidad. Fases F3–F10 contienen 42 unidades candidatas de ejecución más revisiones independientes; el número no representa esfuerzo uniforme.

## 6. Fuera de alcance y decisiones pendientes
No desarrollar ahora nuevas misiones, multijugador, backend, doblaje completo, editor comercial ni integración de IA generativa. Nombre comercial, versión menor Godot, dispositivo Android mínimo, licencias concretas, requisitos de tiendas y presupuesto de lanzamiento pendientes. F2-T10 consolida documentos y prepara paquete inicial; F3-T01 crea infraestructura solo tras autorización. Los prototipos gráficos originales aplazados no bloquean F3.

## 7. Decisiones aprobadas
PT-01 secuencia de fases; PT-02 historia manual antes de procedural; PT-03 unidades de trabajo y dependencias; PT-04 rama por fase y commits por tarea; PT-05 QA independiente y PR tras puerta; PT-06 documentación y skills ligeras; PT-07 medición de coste y reestimación; PT-08 arte definitivo tras MVP funcional; PT-09 aceptación humana temprana y global; PT-10 no iniciar código antes de F2-T10 y autorización.

Ratificación expresa sin observaciones. F2-T09 cerrada. F3 requiere cierre de F2-T10 y autorización independiente.


## Actualización por retrospectiva · 27/12/2026
Se conservan 42 unidades y QA independiente; no añadir fase de desarrollo ni adelantar generación completa. OPT-001: contratos pequeños cuando sean necesarios y evaluación integral F7; comparar eficacia y descartes y no fijar tasa de éxito antes de mediciones. F3 permanece no autorizado.
