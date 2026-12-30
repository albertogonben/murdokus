# Estrategia de QA — F2-T08

> Baseline oficial F2-RET · aprobada por el propietario el 30/12/2026 · revisión documental del 27/12/2026; se conserva la procedencia de las versiones originales. No autoriza F3.
Versión 0.2 · 25/12/2026 · Aprobada por el propietario (QA-D01 a QA-D10)

## 1. Alcance y referencias
GDD v0.5 (F2-RET), RF v0.3 (F2-RET), MIS-001 v0.2, arquitectura v0.2, modelo de datos v0.1, motores v0.2, acertijos dinámicos v0.1 y dirección artística v0.2. QA independiente de DEV. GAME DESIGN define intención y aceptación; TECH define contratos y presupuestos; DEV aporta candidata y evidencias; QA verifica sin modificar candidata. El propietario acepta la experiencia completa. No se han ejecutado pruebas.

## 2. Niveles y oráculos
Unitarias headless para reglas puras, contratos y serialización; integración para coordinación y transacciones; pruebas de propiedades y metamórficas para generación; regresión con semillas y fixtures manuales; E2E para investigación y carrera; pruebas humanas para narrativa y UX. Los resultados esperados se fijan antes de consultar conclusiones DEV. El validador de producción no puede ser el único oráculo de QA: usar fixtures construidos a mano, enumeración exhaustiva en dominios pequeños y comprobadores independientes. Un timeout es indeterminado, nunca éxito.

## 3. Matriz mínima de cobertura
| ID | Área | Prueba y resultado esperado |
|---|---|---|
| QA-01 | Historia | Cronología causal, un crimen y un culpable; motivación, oportunidad y método compatibles. Rechazar contradicciones objetivas. |
| QA-02 | Espacio | Filas/columnas, obstáculos, ocupación, BFS, intervalos y recorridos reales; rechazar posiciones imposibles. |
| QA-03 | Deducción | Solver con evidencias obtenibles y reglas públicas; exactamente una solución espacial de tableros incluidos y una resolución criminal justificada. Probar ambigüedad y ausencia de solución. |
| QA-04 | Conocimiento | Cada afirmación tiene origen y momento; NPC no conoce hechos inaccesibles. Mentira, error y rumor distinguibles mediante evidencias obtenibles, no etiquetas privadas. |
| QA-05 | Personalidad | Rasgos dentro de límites, relaciones dirigidas, máximo dos participaciones directas en secretos, conocimiento indirecto sin ese límite. |
| QA-06 | Diálogo | Repetición sin reroll; cambio de respuesta con causa; costes y límites de sesión; ninguna acción rechazada consume recursos. |
| QA-07 | Cartas | Condiciones y efectos válidos, no repetición, no alteración del pasado ni nuevos crímenes, conservación de rutas esenciales frente a efectos automáticos. |
| QA-08 | Acertijos | AC-01, AC-02, AC-05: solución válida, artefactos compatibles, progreso reanudable, resultado idempotente, ratón/tacto, ES/EN. |
| QA-09 | Acceso | AND/OR con rutas reales, no ciclos bloqueantes, todos los tableros accesibles sin acertar hipótesis. |
| QA-10 | Privacidad | Dos historias con proyección pública equivalente no se distinguen por UI, errores, orden, ayudas o metadatos. |
| QA-11 | Veredicto | Tablero completo incorrecto permite confirmar; secundarios opcionales; conclusión parcial; puntuación separada de resolución; eficiencia cero ante acusación infundada. |
| QA-12 | Persistencia | Guardado interrumpido, corrupción, recuperación, versión futura, migración sobre copia, múltiples partidas y carrera idempotente. |
| QA-13 | Determinismo | Misma semilla y versiones, misma historia canónica en plataformas; historial no altera semilla explícita; fallback trazable. |
| QA-14 | UX | Contraste, texto ampliado, foco, alternativas a gestos, navegación sin coste, retorno, confidencialidad, ES/EN y Android horizontal. |
| QA-15 | Rendimiento | Medir generación, diálogo, tablero, memoria y FPS en equipos declarados; offline real. |
| QA-16 | Comercial | Licencias, instalación, suspensión, actualización, recuperación, revisión humana y ausencia de bloqueantes. |

## 4. Validación procedural
Cada candidato pasa controles estructurales, causales, espaciales, de procedencia, instrumental y accesibilidad antes de sellarse. El comprobador deductivo recibe únicamente reglas públicas y afirmaciones que pueden obtenerse y justificarse. La verdad privada se usa por separado para verificar procedencia y coincidencia final, no para eliminar alternativas del solver. Registrar cero, una, varias o indeterminadas soluciones. Rechazar cualquier resultado distinto de una solución demostrada. Para el crimen, enumerar alternativas plausibles según dominio y evidencias; no asumir que el culpable generado es el único. Verificar que la justificación no depende de secretos inaccesibles ni de considerar toda declaración verdadera.

## 5. Rutas y estados dinámicos
Modelar condiciones AND/OR y efectos de cartas, conversaciones y herramientas. Comprobar alcance desde estado inicial y después de transiciones automáticas relevantes. Una unión de rutas individualmente alcanzables no demuestra que puedan coexistir: buscar una trayectoria conjunta compatible. Usar abstracción finita conservadora y exploración acotada; si no se demuestra acceso, no certificar. Distinguir bloqueo causado por sistema de pérdida deliberada por decisiones del jugador; esta última debe ser comprensible y permitir veredicto parcial cuando proceda. No desbloquear por acierto de hipótesis privadas.

## 6. Semillas y diversidad
Propuesta inicial: 20 semillas de humo por cambio de generador, 200 en integración programada y 1000 antes de una candidata F7/F8. Ajustar al coste medido; no son garantía estadística universal. Conservar semillas fallidas y casos frontera. Medir intentos, rechazos por motivo, fallbacks, tiempos p50/p95, cobertura de culpables/motivos/métodos, firmas narrativas y secuencias de acertijos. No exigir distribución uniforme si contradice coherencia. Separar semilla solicitada y efectiva. Cero casos inválidos entregados al jugador; la tasa de generación exitosa y diversidad objetivo se calibran en F7. Pruebas metamórficas: cambiar idioma o tamaño de pantalla no cambia historia ni solución; cambiar historial no altera semilla explícita.

## 7. Acertijos y seguridad de información
Fixtures válidos e inválidos por plantilla. AC-01: transformaciones, tolerancias, regiones semánticas ES/EN, alineaciones alternativas; AC-02: diferencias reales, selección incorrecta y zoom; AC-05: cobertura, regiones, alternativa accesible y persistencia. Verificar que texto oculto no aparece en miniaturas, árbol accesible o DTO antes de revelarse. Resultado instrumental no certifica interpretación criminal. Pruebas de repetición y reanudación sin duplicar evidencias. No confundir acciones de revelación sencillas con dificultad deductiva: evaluar comprensión y sorpresa con jugadores.

## 8. Persistencia y transacciones
Inyectar fallo en escritura, cierre, relectura, validación, promoción y verificación. Preservar última copia válida y estado en memoria; no anunciar éxito prematuro. Reintentar comandos con mismo ID, rechazar revisión obsoleta, evitar duplicar costes, cartas y resultados de carrera. Proteger versiones futuras. Probar suspensión Android y recuperación tras cierre abrupto. No asumir atomicidad universal del sistema de archivos.

## 9. Pruebas humanas
F4/F5: propuesta de 3–5 participantes ajenos al diseño para detectar comprensión y fricción; F8/F10 ampliar según presupuesto. Observar sin guiar inicialmente; registrar tiempo activo, bloqueos, ayudas, errores de interfaz, explicaciones del jugador, satisfacción y percepción de repetición en segunda partida. Separar dificultad legítima de falta de información. 60 minutos es referencia, no límite ni criterio automático de fallo. Revisar historias manualmente con rúbrica de causalidad, credibilidad, ritmo, motivación y satisfacción de revelación. Muestras pequeñas son exploratorias, no representativas del mercado.

## 10. Automatización y evidencias
GitHub Actions headless para unitarias, contratos, fixtures y humo; integración programada para lotes de semillas; pruebas de dispositivo real y humanas fuera del runner. Registrar commit, versión Godot, SO/dispositivo, semilla, versiones de contenido/generador/RNG, comando, resultado esperado/real, duración y artefactos. Logs privados de QA separados de builds comerciales. Reutilizar evidencia válida de la misma candidata; justificar repetición. No introducir cambios en revisión independiente.

## 11. Severidad y puertas de calidad
Bloqueante: pérdida de progreso, caso irresoluble por sistema, fuga de solución, cierre imposible o crash que impide jugar. Mayor: incumplimiento funcional relevante, contradicción narrativa material, ruta esencial inaccesible, interacción imprescindible no utilizable. Menor: defecto localizado sin impacto esencial. APTO: sin bloqueantes ni mayores abiertos; menores documentados con aceptación explícita y destino. NO APTO: incumplimiento de puerta; INDETERMINADO: evidencia insuficiente. F3 exige solver y tres prototipos instrumentales; F4 historia manual verificable; F5 investigación completa; F6 simulación consistente; F7 generación validada y métricas; F8 MVP integrado; F9 UX y arte; F10 aceptación comercial. No avanzar por porcentaje de tests verdes si falla una propiedad crítica.

## 12. Decisiones aprobadas
QA-D01 independencia y oráculos separados; QA-D02 validación obligatoria por candidato; QA-D03 prueba conjunta de rutas; QA-D04 lotes de semillas incrementales y regresión; QA-D05 pruebas de no filtración; QA-D06 pruebas de fallo y persistencia; QA-D07 pruebas humanas tempranas; QA-D08 automatización y evidencias trazables; QA-D09 puertas por fase y severidad; QA-D10 métricas provisionales calibradas con prototipos. Aprobadas sin observaciones. F2-T08 cerrada documentalmente. No se ha implementado infraestructura ni probado el juego.


## Actualización por retrospectiva · 27/12/2026
Nuevas expectativas de regresión (no ejecutadas): QAR-01 9×9, ocho fichas requeridas y víctima opcional con conflictos públicos, retirada y sin filtración; QAR-02 aristas de pared sin ocupar celda; QAR-03 presencia recíproca en habitación, sin inferir actividad/sinceridad; QAR-04 acertijos íntegramente digitales y opcionales para confirmar; QAR-05 mismo veredicto con respaldo suficiente/insuficiente según evidencias descubiertas, sin redacción ni selección manual; QAR-06 carrera sin dinero y resultado idempotente; QAR-07 prefiltrado seguro contra referencia sin filtros, determinismo, caché versionada, presupuesto indeterminado y validador independiente. Asignar fases F3/F5/F6/F7/F8 según PLAN_TECNICO; ninguna prueba de juego ejecutada.
