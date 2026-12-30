# Murdoku — Traspaso de F2 a Codex (F3 pendiente de autorización)
30/12/2026 · baseline oficial F2-RET · estado de entrega: preparado, no ejecutado

## 1. Contexto y fuente autorizada
El propietario ha aprobado expresamente F2_BASELINE_RETROSPECTIVA_CANDIDATA.zip. Usar desde ahora el paquete F2_BASELINE_RETROSPECTIVA_OFICIAL.zip: contiene esa misma especificación con estado de aprobación actualizado. El acta RETROSPECTIVA_F2.md conserva la decisión exacta y la huella de la candidata. Antes de trabajar, comprobar MANIFIESTO.sha256 desde la raíz descomprimida, por ejemplo con `sha256sum -c MANIFIESTO.sha256`. En Windows PowerShell, usar Get-FileHash -Algorithm SHA256 y comparar cada entrada. No asumir que Codex dispone del ZIP, del repositorio o del equipo local: el propietario deberá aportar la ubicación de la baseline y, si ya existe un repositorio, su ruta.

Fuente normativa operativa por este orden: acta de retrospectiva aprobada, GDD v0.5 + REGLAS_FUNCIONALES v0.3 (ambos F2-RET), expediente MIS-001 y contratos técnicos y plan v0.3 F2-RET. REVISION_F2.md conserva trazabilidad histórica; no usar diseño anterior de 8×8.

## 2. Estado y alcance
- F0–F2: cerradas. Retrospectiva: 14/14 bloques ratificados, DEC-RET-001 A, DEC-RET-002 B, DEC-RET-003 A.
- F3-T01: **pendiente de autorización expresa independiente**. No se ha iniciado.
- 42 unidades del plan F3–F10, con QA independiente de fase adicional.
- Tecnología: Godot 4 + GDScript tipado; lógica local, Windows/Steam y Android horizontal, español/inglés, sin backend obligatorio ni IA generativa en ejecución.
- Primer hito: F3 prueba de viabilidad del solver y tres acertijos digitales; F4 historia manual completa; F5 primera investigación integrada; F6 simulación; F7 generación procedural. No adelantar F4/F7 a F3.

## 3. Reglas de diseño imprescindibles para Codex
1. Historia primero; verdad histórica inmutable; ningún nuevo delito durante la investigación.
2. Cuadrícula inicial 9×9, ocho fichas obligatorias y víctima opcional retirable, con exclusividad pública por casilla/fila/columna; completitud no significa acierto. Paredes en aristas, no consumen casillas; desplazamiento ortogonal y distancias transitables.
3. Entre 6–10 murdokus como referencia inicial revisable de MIS-001; un estado por murdoku, otros estados documentados permitidos, ningún estado oculto imprescindible; unicidad global de posiciones obligatorias y deducción criminal independiente.
4. Si personajes vivos coinciden en habitación, conocen la presencia recíproca; no implica observar actividades ni sinceridad.
5. Investigación/interrogatorios, murdokus, acertijos digitales originales, cartas y evidencias con procedencia. Acertijos secundarios no bloquean veredicto; pueden aportar evidencias esenciales.
6. No revelar acierto de posiciones, fiabilidad privada, culpabilidad ni estado real de víctima antes de confirmar. Confirmación instrumental de acertijos sí permitida.
7. Veredicto seleccionable: culpable, motivo, lugar, método, momento; comprobación automática del respaldo con evidencias descubiertas; sin explicación escrita ni selección manual obligatoria. Puntuación provisional 40/25/15/10/5/5, separada del desenlace.
8. Carrera con puntuación, reputación y estadísticas; sin dinero. Optimización procedural por precondiciones, registro versionado de rechazos demostrables, validación independiente final y semillas reproducibles. No adelantar implementación integral.

## 4. F3 — estructura de trabajo pendiente
| Unidad | Entregable | Dependencias |
|---|---|---|
| F3-T01 | Repositorio/entorno, versión Godot fijada, estructura, AGENTS y CI headless | Baseline aceptada + autorización expresa |
| F3-T02 | Contratos mínimos, catálogo y fixture público | T01 |
| F3-T03 | Grafo, obstáculos, BFS y reglas públicas | T02 |
| F3-T04 | CSP espacial conjunto y unicidad | T03 |
| F3-T05 | Tablero provisional y proyección pública | T04 |
| F3-T06 | AC-01 superposición digital | T02 |
| F3-T07 | AC-02 comparación digital | T02 |
| F3-T08 | AC-05 impresiones/revelación por presión digital | T02 |
| F3-T09 | Integración mínima y prueba Android | T05–T08 |
| F3-QA | Revisión independiente de la candidata F3 | T01–T09 cerradas |

Los criterios detallados de cada unidad están en PLAN_TECNICO.md. No se autoriza ninguna unidad mediante este documento. Mantener cada tarea acotada, evidencia reproducible y pruebas headless preferentes; evitar consumo innecesario de contexto y navegador, usar dispositivo real cuando proceda. No fijar viabilidad, rendimiento, plazos ni costes sin mediciones.

## 5. Prompt preparado para uso futuro — NO ENVIAR NI EJECUTAR TODAVÍA
Copiar solo cuando el propietario decida autorizar explícitamente F3-T01. No presupone skills, rutas ni repositorio existentes.

> Murdoku · F3-T01 · Preparación de infraestructura de prototipo
>
> Autorizo exclusivamente F3-T01, según la baseline oficial F2-RET aprobada el 30/12/2026. Revisa el ZIP F2_BASELINE_RETROSPECTIVA_OFICIAL.zip y su manifiesto SHA-256, el acta RETROSPECTIVA_F2.md, GDD.md, REGLAS_FUNCIONALES.md, ARQUITECTURA.md, MODELO_DATOS.md, PLAN_TECNICO.md y ESTRATEGIA_QA.md. Comprueba el estado del entorno y del repositorio si existe; si no está accesible, solicita la ruta y las decisiones necesarias antes de operar. Conserva cambios ajenos. Cumple las instrucciones AGENTS.md que existan y las reglas del proyecto.
>
> Limita el alcance a F3-T01: preparar estructura y documentación base del proyecto Godot 4/GDScript, fijar la versión menor y herramientas requeridas con justificación, establecer AGENTS.md/guía de trabajo y seguimiento, y preconfigurar CI headless y una prueba de arranque reproducible, conforme al plan aprobado. Diseña los límites de módulos sin implementar los contratos ni la lógica de F3-T02 en adelante. Si decisiones de infraestructura requieren aprobación, preséntalas y detén la acción afectada. No fijes rutas privadas, credenciales ni datos del crimen. No generes arte definitivo, solver, historia, simulación ni generación procedural.
>
> Al finalizar, informa de archivos, versión, comandos, resultados reales, limitaciones, estado y evidencia reproducible, y solicita autorización separada para F3-T02. No continuar automáticamente con la siguiente tarea ni integrar una rama sin las aprobaciones previstas.

## 6. Hito de entrega y riesgos abiertos
Este traspaso es preparación documental, no ejecución. F3 debe verificar factibilidad de tablero 9×9 y ficha opcional sin filtraciones, CSP conjunto, aristas y BFS, tres prototipos instrumentales digitales y ergonomía táctil; conservar valores y fórmulas provisionales hasta pruebas. No se ha creado ni inspeccionado repositorio, instalado Godot, generado arte, ejecutado CI ni realizado pruebas de juego durante este cierre.
