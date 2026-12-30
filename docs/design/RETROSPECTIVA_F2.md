# Murdoku — Acta de cierre y consolidación de la retrospectiva F2
Fecha de retrospectiva: 27/12/2026 · cierre y aprobación oficial: 30/12/2026 · baseline F2-RET

## 1. Alcance y estado
El propietario ratificó los 14 bloques de retrospectiva, con los cambios expresos siguientes, y eligió DEC-RET-001 A, DEC-RET-002 B y DEC-RET-003 A sin observaciones. F2-T10 estaba cerrada y aprobada; se conserva su ZIP original y la candidata de retrospectiva; se publica una copia oficial con los mismos requisitos. Esta revisión no equivale a autorización F3. No se crea repositorio, código de juego, arte, fixtures ni pruebas ejecutadas. La viabilidad de las mecánicas sigue pendiente de prototipado.

## 2. Registro de bloques
| Bloque | Resultado | Alcance |
|---|---|---|
| 1 | Ratificado | Identidad, historia primero, verdad inmutable, rejugabilidad, modelo comercial |
| 2 | Ratificado con cambios | RET-001/002 y DEC-RET-001: 9×9, paredes en aristas, exclusividad y víctima opcional |
| 3 | Ratificado y aclarado | Cronología, intervalos, bidireccionalidad, sin estados ocultos, relojes y acceso; pruebas variadas |
| 4 | Ratificado con cambio | RET-003: conocimiento recíproco de presencia en habitación |
| 5 | Ratificado | Personalidad, rangos, Utility AI y conocimiento limitado |
| 6 | Ratificado | Relaciones, intereses y secretos, OBS-003 |
| 7 | Ratificado | Investigación, estilos, testimonios, contradicciones, confesiones y costes |
| 8 | Ratificado y aclarado | RET-004: acertijos originales, dinámicos y digitales; opción B de obligatoriedad |
| 9 | Ratificado | Cartas, activación, visibilidad, efectos, historial y rutas |
| 10 | Ratificado con optimización | OPT-001 / DEC-RET-003 A |
| 11 | Ratificado con cambio | RET-005 / DEC-RET-002 B: respaldo automático, sin redacción ni selección manual |
| 12 | Ratificado | Dificultad, ayudas, puntuación provisional y pruebas humanas |
| 13 | Ratificado con cambio | RET-006: eliminar economía ficticia; conservar carrera |
| 14 | Ratificado | MIS-001, reparto, escenario, crimen y primera historia manual |

## 3. Decisiones operativas y trazabilidad
| ID | Decisión aprobada | Criterio de aceptación futuro | Fase |
|---|---|---|---|
| RET-001 / DEC-RET-001 A | Cuadrícula inicial 9×9, 81 casillas potenciales; ocho sospechosos obligatorios, víctima opcional y retirable en cualquier tablero, con exclusividad pública por casilla, fila y columna. Conservar hipótesis vivo/fallecido/desconocido. | Conflicto público rechazado, ficha retirada sin penalización ni bloqueo, completitud solo ocho sospechosos; no revelar ocupación/vida real. Factibilidad de representación y unicidad de posiciones obligatorias. | F3/F5 |
| RET-002 | Paredes como límites entre celdas, no consumen filas, columnas ni casillas; aristas impasables. Mobiliario puede impedir ocupación. | Grafo correcto, conectar por puertas y probar BFS frente a ruta conocida. | F3 |
| RET-003 | Compartir habitación en un estado implica conocimiento recíproco de presencia; no garantiza observar actividades, recordar detalles ni declarar la verdad. Víctima fallecida no genera observaciones nuevas, como ya establecía F2. | Caso misma habitación con obstáculo: presencia conocida por personajes vivos; detalles no inferidos; no filtrar muerte mediante UI. | F4/F6 |
| RET-004 | Acertijos exclusivamente digitales y originales, con ratón/tacto; resultados instrumentales inmediatos; opción B: algunos pueden aportar evidencias esenciales, pero no bloquean presentación del veredicto; rutas viables. Sin cantidad fija. | Resolver superposición, comparación y presión digitales, sin material físico; persistir progreso y no bloquear veredicto por omisión de acertijo. | F3/F5 |
| RET-005 / DEC-RET-002 B | Veredicto mantiene culpable, motivo, lugar, método, momento; desconocido/no acusar permitido. Sin explicación redactada ni selección manual obligatoria de evidencias. Evaluar respaldo con evidencias descubiertas en snapshot al confirmar; composición de exposición por plantillas; privacidad mantenida. | Mismas conclusiones con evidencias suficientes/insuficientes deben producir evaluación distinta; no consultar fiabilidad privada, no revelar antes de confirmar. | F4/F5 |
| RET-006 | Eliminar honorarios, saldo, compras y economía ficticia; conservar reputación, puntuación, estadísticas, historial y selección de encargos. | Perfil sin campos de saldo/fee; resultado idempotente y progreso persistente sin dinero. | F8 |
| OPT-001 / DEC-RET-003 A | Validación progresiva, precondiciones y filtros demostrables, retroceso selectivo, diagnóstico de rechazos por semilla/configuración/versiones. | Comparar con referencia sin filtros; no perder soluciones válidas; cachear solo incompatibilidad demostrada y clave íntegra coincidente; timeout/agotamiento indeterminado. Semilla explícita reproducible, validación independiente y fallback explícito. | F7 (contratos mínimos previos cuando proceda) |

### Interpretaciones de consolidación
- Los 6–10 murdokus de MIS-001 son una referencia revisable ratificada en bloques 3, 12 y 14. Se mantiene la decisión anterior F2-T04.1 que distingue estado histórico de prueba: cada murdoku representa un estado, puede haber estados documentados sin murdoku, y no se permiten estados ocultos necesarios para deducir. Otras pruebas no tienen cuota fija. La cifra de 48–80 posiciones obligatorias es derivada de ocho fichas por 6–10 tableros; no incluye la víctima.
- Exclusividad de la víctima aplica a **hipótesis pública**; no se consulta ocupación real para avisos, disponibilidad, puntuación o completitud. El registro privado permanece separado. F3 y F4 deben verificar que la colocación correcta opcional es representable de forma coherente cuando se requiera, no imponer comportamiento arbitrario. La viabilidad del diseño es aún una incógnita.
- La presencia compartida es conocimiento de quienes pueden percibirlo; un fallecido no observa ni actúa. La observación de lo que hace otra persona sigue diferenciada de su mera presencia.
- Se preservan rúbrica provisional MOT-08 (40/25/15/10/5/5), desenlaces y confidencialidad. Respaldo automático no es acierto por casualidad; la suficiencia exacta sigue pendiente de ejemplos F4 y calibración F5. La composición narrativa no usa IA generativa.
- El registro de semillas no constituye lista negra global: clave incluye semilla, configuración y versiones de contenido/generador/PRNG. Un cambio de contexto invalida la reutilización; fallos por presupuesto no son imposibilidad. No se garantiza una tasa de éxito, ni se promete un algoritmo definitivo.

## 4. Impacto documental
| Documento | Actualización |
|---|---|
| GDD / reglas funcionales | Reglas normativas, 9×9, víctima, presencia, acertijos, veredicto, carrera, RF-GEN-013 |
| MIS-001 (misión, escenario, historia referencia, generación y validación) | Contexto intacto, dimensión, hipótesis opcional, pruebas futuras, referencias de dificultad y prefiltrado |
| Arquitectura / modelo de datos | Aristas de pared; hipótesis de víctima; snapshot de evidencias y soporte calculado; perfil sin saldo/fee; contrato inicial de diagnóstico |
| Motores | Previo a generación, all-different opcional, conocimiento de presencia, evaluación y exposición automática |
| Acertijos dinámicos / UX | Exclusivamente digital; víctima opcional; veredicto simplificado; carrera sin economía |
| Estrategia QA | Casos QAR-01–07 añadidos, aún no ejecutados |
| Plan técnico | Criterios de tareas existentes actualizados; 42 unidades y QA adicional conservados; F3 sigue bloqueada |
| REVISION_F2.md | Evidencia histórica de reconciliación conservada con advertencia de precedencia |
| LEEME / manifiesto | Instrucciones de lectura, estado y hashes de la candidata |

Identidades, edades, personalidades, relaciones, intereses y secretos no cambian. Las versiones originales se conservan como procedencia en encabezados; la revisión transversal F2-RET identifica la baseline oficial. No se sustituye el ZIP anterior ni los documentos originales registrados por separado.

## 5. Pendientes legítimos
- F3: versión Godot, contratos, plano 9×9, colocación opcional, solver, tres prototipos digitales y tacto/guardado parcial.
- F4: historia manual, viabilidad narrativa de posiciones, evidencias suficientes y prueba criminal independiente. No fijar culpable ahora.
- F5: experiencia completa, dificultad, coste, ayudas, duración, rúbrica exacta y UX de veredicto.
- F6: calibración de personalidad, conocimiento, relaciones y cartas; presencia recíproca.
- F7: PRNG, filtros y registro de rechazos, determinismo, generación conjunta, lotes y tasas medidas.
- F8: carrera sin economía, persistencia, dispositivo mínimo, rendimiento y MVP.
- F9/F10: activos, arte definitivo, pruebas humanas/comerciales, nombre, precio final, tiendas y alcance comercial. Sin fechas ni presupuesto comprometidos.
- Propuesta de presentar cartas al terminar acciones relevantes y no interrumpir acertijos: comprobar UX en F5/F6, no nueva regla obligatoria.

## 6. Puerta de cierre
Aprobación de las decisiones funcionales y técnica conceptual: registrada. Baseline documental F2-RET: aceptada expresamente por el propietario el 30/12/2026. El paquete original y la candidata aprobada continúan como antecedentes históricos. F3-T01 requiere autorización expresa e independiente, todavía no concedida. No hay revisión QA independiente de código ni pruebas de jugabilidad; solo reconciliación documental.

## 7. Aprobación formal
El propietario, 30/12/2026: «Apruebo F2_BASELINE_RETROSPECTIVA_CANDIDATA.zip como nueva baseline documental oficial de Murdoku. Cierra formalmente la retrospectiva y prepara el traspaso actualizado a Codex, sin iniciar F3.»

Candidata aprobada (SHA-256): `e89457bc704263b5c52ea1914ed5a12b34bcadbb267cd00fcc47c08db82a5dda`. Este cierre solo actualiza estado, referencias documentales e instrucciones de traspaso; no reabre ni modifica reglas de juego.
