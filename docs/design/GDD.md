# Game Design Document

> Baseline oficial F2-RET · aprobada por el propietario el 30/12/2026 · revisión documental del 27/12/2026; se conserva la procedencia de las versiones originales. No autoriza F3.

**Proyecto:** videojuego detectivesco (nombre comercial pendiente)  
**Versión:** 0.5 · retrospectiva F2  
**Estado:** diseño ratificado en retrospectiva; baseline oficial F2-RET aprobada el 30/12/2026. No implementado.
**Fecha:** 25 de diciembre de 2026

## 01. Visión y objetivos
Juego detectivesco 2D ilustrado, individual y offline, donde el jugador reconstruye una historia criminal mediante murdokus, acertijos interactivos, interrogatorios y evidencias. La historia precede al puzle: cada posición representa un acontecimiento de una historia coherente. La verdad histórica se genera antes de investigar y permanece inmutable. El jugador no recibe confirmación de sus hipótesis hasta el veredicto.

## 02. Identidad y referencias
Inspiración narrativa: misterios clásicos de Agatha Christie y Poirot, y Puñales por la espalda; grupos de sospechosos reunidos por un contexto común, conflictos, secretos, motivos y revelación final. Referencias mecánicas: EXIT (inspiración, sin copiar pruebas), murdoku, Cluedo, La herencia de la tía Ágata y cartas condicionadas de Dead of Winter. No se adaptarán tramas ni personajes ajenos. Ambientación contemporánea con estética clásica y humor negro moderado. Diferenciación buscada: reconstrucción temporal completa, personajes individualizados, historias variables y consecuencias sociales. La originalidad comercial aún no está validada.

## 03. Público y modelo comercial
Público objetivo: aficionados a la deducción, juegos de mesa y ficción detectivesca. Steam (Windows inicialmente) y Android; español e inglés iniciales; precio objetivo 6,99 €, sin publicidad ni micropagos. Una demo completa es una propuesta comercial pendiente de concretar. Investigación de Google Play aplazada. No se requiere conexión para jugar.

## 04. Bucle principal
Encargo → presentación → investigación → reconstrucción → intervención → nuevas revelaciones → veredicto → epílogo → carrera. Investigación y reconstrucción se intercalan. El jugador selecciona habitaciones, personas y acciones, sin desplazamiento libre de avatar. Reflexión, lectura, anotaciones, comparación y navegación son gratuitas. Las acciones investigadoras incrementan un contador de turnos con costes configurables, utilizado para evaluar la eficiencia final. No hay presupuesto máximo, agotamiento ni prórrogas. El contador puede ordenar sucesos y reacciones sin forzar el cierre. El tiempo histórico, los turnos de investigación y el tiempo real son independientes. No hay cuenta atrás real.

## 05. Misiones
Cada misión define un universo narrativo reutilizable: escenario, reparto, vínculos estructurales, anclas, conflictos posibles y restricciones de generación. La primera historia será manual y servirá de referencia, no limitará las variantes comerciales. Una misma misión puede producir culpables, motivos, métodos, lugares, momentos, secretos, posiciones y testimonios distintos. Las combinaciones incompatibles quedan excluidas. Se priorizan variantes distintas de las ya jugadas, sin exigir distribución uniforme.

### MIS-001 — El último brindis
Celebración privada del trigésimo aniversario de un grupo de distribución alimentaria en Finca Valdés. Alejandro anuncia una decisión importante para la mañana siguiente y aparece muerto antes de terminar la velada. La víctima es siempre Alejandro Valdés; ocho sospechosos, un único culpable, siempre asesinato, premeditado o impulsivo. No hay culpable permanente. El lugar del hallazgo puede diferir del crimen. No se producirán nuevos delitos durante la investigación.

Escenario inicial de una planta: biblioteca, despacho, salón, comedor, vestíbulo, cocina, terraza y jardín. Plano, puertas, casillas funcionales y conexiones definitivas pendientes de pruebas. Las futuras misiones podrán tener varias plantas.

| Personaje | Edad | Identidad y perfil base |
|---|---:|---|
| Alejandro Valdés | 66 | Fundador y presidente; autoritario, inteligente, exigente y orgulloso. Víctima. |
| Adrián Valdés | 36 | Hijo y director comercial; ambicioso, competitivo e impulsivo. |
| Beatriz Molina | 47 | Directora financiera; metódica, reservada y precisa. |
| Gabriel Torres | 64 | Cofundador; orgulloso, calculador y resentido por falta de reconocimiento. |
| Marina Ríos | 33 | Periodista económica; observadora, independiente y curiosa. |
| Teresa Valdés | 61 | Esposa; diplomática, protectora y discreta. |
| Hugo Serrano | 44 | Antiguo responsable de operaciones; directo, desconfiado e impulsivo. |
| Isabel Fuentes | 42 | Abogada; prudente, analítica y responsable. |
| Nicolás Romero | 57 | Empresario y amigo familiar; sociable, persuasivo y adaptable. |

## 06. Murdokus y reconstrucción temporal
- Cuadrícula inicial 9×9, revisable; ocho sospechosos por tablero, uno por casilla, fila y columna. Varias personas pueden compartir habitación. Las paredes son límites entre casillas (no consumen filas, columnas ni casillas); el mobiliario incompatible bloquea la ocupación.
- Entre seis y diez murdokus como referencia inicial, cada uno vinculado a un estado histórico; estados adicionales documentados pueden no tener tablero; intervalos variables según historia. Sin estados intermedios ocultos. Los acontecimientos pueden pertenecer a estados o transiciones, pero ninguna deducción esencial dependerá de posiciones intermedias no documentadas.
- Desplazamiento ortogonal por conexiones transitables, considerando obstáculos y puertas. Se distingue distancia mínima transitable de recorrido real; solo se registran recorridos intermedios narrativamente relevantes.
- Pistas permitidas: habitación, exclusión, objeto, actividad, ocupación, zona, posición fija, distancia exacta/mínima/máxima/rango, dirección, distancia relativa, accesibilidad, transición y recorrido documentado. Sin adyacencia directa entre sospechosos. Una conversación o proximidad narrativa no determina automáticamente casillas.
- Dependencias temporales bidireccionales. Desbloqueo por avance narrativo e investigación, nunca por exactitud. Tableros anteriores editables hasta el veredicto. Completo significa fichas colocadas, no solución correcta.
- Avisos únicamente por infracciones de reglas públicas; no se contrastan hipótesis con la solución oculta. Herramientas: fichas, descartes, notas, comparación temporal, deshacer/rehacer y ayudas (estas dos últimas herramientas de edición se concretarán en UX).
- Alejandro dispone de ficha opcional: si se coloca, respeta exclusividad por casilla, fila y columna junto a los ocho sospechosos. Su estado hipotético vivo/fallecido/desconocido se registra de modo uniforme, sin confirmación ni obligación de colocarla. La ocupación oculta de la víctima no puede filtrar su muerte.
- Todas las posiciones exigidas tendrán solución única global. La identificación del crimen requiere además evidencias, no solo presencia espacial.

## 07. Personajes y simulación social
Tres capas: identidad permanente, contexto de misión y estado dinámico. Doce atributos de personalidad 0–100: ambición, honestidad, prudencia, sociabilidad, observación, memoria, inteligencia, lealtad, empatía, autocontrol, persuasión y curiosidad. Valores efectivos generados al inicio, margen máximo por defecto ±25 respecto a la base, acotado a 0–100; márgenes menores configurables y preferencia por valores próximos a la base. Permanecen estables durante la partida. Emociones, confianza y objetivos sí evolucionan. No existe atributo de culpabilidad.

| Personaje | Amb | Hon | Pru | Soc | Obs | Mem | Int | Lea | Emp | Aut | Per | Cur |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Alejandro |95|55|80|65|80|85|90|65|40|80|90|60|
| Adrián |90|60|35|75|45|60|70|65|50|35|65|65|
| Beatriz |65|80|95|30|90|85|90|70|55|85|55|65|
| Gabriel |85|45|85|50|80|85|85|55|40|85|80|70|
| Marina |70|80|60|75|95|90|85|65|75|75|80|95|
| Teresa |35|75|80|70|80|80|75|95|90|85|85|55|
| Hugo |60|75|25|40|55|65|70|70|55|25|45|60|
| Isabel |65|90|95|45|90|90|95|85|65|95|75|65|
| Nicolás |60|50|55|95|65|55|75|60|80|70|95|80|

Valores base de referencia pendientes de calibración. Relaciones dirigidas y asimétricas: afecto e interés compartido (-100 a 100); confianza, respeto, dependencia, rivalidad y miedo (0–100). Vínculos estructurales y pasado compartido fijos; estado inicial variable dentro de rangos coherentes y evolución causal posterior. Relaciones públicas, privadas, secretas o aparentes, descubiertas progresivamente; números ocultos al jugador. La personalidad influye transversalmente en decisiones, movimientos, percepción, memoria, declaraciones y desenlace. Utility AI, reglas y variabilidad controlada como enfoque técnico inicial; sin omnisciencia ni acciones incompatibles simultáneas. Los fallecidos no actúan.

## 08. Investigación e interrogatorios
Separar realidad, percepción, memoria, interpretación y declaración. Los testimonios pueden ser precisos, incompletos, imprecisos, erróneos, evasivos o deliberadamente falsos; rumores e interpretaciones se distinguen internamente. La fiabilidad real es oculta; el jugador anota su valoración. La personalidad no certifica veracidad.

Preguntas contextuales desbloqueadas por descubrimientos: contexto, ubicación, actividad, observación, desplazamiento, víctima, relaciones, intereses, secretos, evidencias, contradicciones y acusaciones. Estrategias cordial, analítica, empática y confrontativa; efectos dependientes de personalidad, conocimiento, relaciones y emociones. Presentación de documentos y testimonios. Comparación manual de evidencias seleccionadas, sin detección automática global ni certificación de verdad. Historial persistente de declaraciones y compromisos. Repetir preguntas no permite obtener respuestas por azar: solo cambian por causas justificadas. Confesiones verdaderas, parciales o falsas no sustituyen al veredicto.

Pistas espaciales, temporales, de movimiento, relacionales, materiales, documentales, psicológicas y causales. Procedencia registrada; representación narrativa y formal cuando sea inequívoca. Una afirmación falsa no es una restricción verdadera. Pistas esenciales con rutas viables y alternativas cuando sean necesarias; distractores justificados. Expediente central con filtros, anotaciones, favoritos y conexiones temporales. Las evidencias descubiertas permanecen accesibles. Contradicciones esenciales resolubles con evidencias obtenibles.

## 09. Intereses, secretos y cartas
Un interés principal y 1–3 secundarios por personaje, con prioridades dinámicas; intereses públicos, privados y ocultos. 0–2 participaciones directas en secretos por personaje (conocimiento ajeno sin límite numérico, con procedencia causal) y 4–8 distintos por partida, con participantes y conocimiento parcial. Solo los secretos imprescindibles son obligatorios para resolver el crimen. Los secretos históricos se generan antes de investigar y se revelan progresivamente.

Catálogo inicial: irregularidad financiera, deuda, acuerdo clandestino, romance secreto, documento comprometedor, traición profesional, cambio testamentario, fuente periodística, promesa rota, venta empresarial, chantaje y reunión clandestina. Compatibilidad narrativa obligatoria.

Cartas ilustradas de revelación, testimonio, suceso social, complicación y encrucijada. Activación híbrida por avance, descubrimientos, decisiones y simulación; públicas, privadas u ocultas; sin repetir instancias. Referencia inicial 2–4 por seis tableros, revisable. Historial de cartas y expediente de secretos. Pueden alterar conocimiento, relaciones y acontecimientos presentes permitidos; nunca inventar retrospectivamente secretos, cambiar el crimen ni provocar nuevos delitos. Proteger rutas de pistas esenciales: comprobar que las cartas y reacciones no eliminen todas las rutas viables, sin garantizar el éxito ante decisiones equivocadas del jugador (INC-004).

## 10. Generación procedural
Universo escrito manualmente → personalidad efectiva → relaciones → intereses y secretos → conflictos → crimen compatible → cronología y posiciones → evidencias y testimonios → cartas → validación independiente. La generación puede retroceder y ajustar decisiones anteriores antes de iniciar la partida. Restricciones absolutas y preferencias probabilísticas separadas. Motivaciones posibles: beneficio económico, control empresarial, venganza, protección familiar, encubrimiento, traición, supervivencia profesional, chantaje, conflicto sentimental y enfrentamiento impulsivo. No todas las combinaciones son válidas.

Semillas reproducibles y compartibles con misma configuración y versión; la diversidad basada en el historial afecta a la selección de nuevas semillas, no a la reproducción de una semilla explícita (INC-008); la investigación posterior depende de decisiones. Solver independiente mediante satisfacción de restricciones, propagación y búsqueda con retroceso como enfoque inicial. Validar solución espacial única, crimen identificable, contradicciones resolubles y ruta de investigación viable sin depender de un límite de turnos. No usar la verdad oculta como premisa accesible al jugador. Comprobar también dificultad humana y una cadena deductiva basada en evidencias accesibles que permita resolver las contradicciones relevantes sin conocer la fiabilidad oculta (INC-002). La generación satisfará conjuntamente restricciones narrativas y espaciales; descartará configuraciones incompatibles sin forzar conductas arbitrarias (INC-003). Intentos limitados y alternativa previamente validada. Calidad y diversidad narrativa por encima del volumen de combinaciones. No se utiliza IA generativa en ejecución.

## 11. Veredicto y revelación
Cierre exclusivamente voluntario; revisión gratuita antes de confirmar. Todos los tableros incluidos deben tener sus fichas colocadas, correctas o no. El desbloqueo progresivo no dependerá de acertar hipótesis ni de un presupuesto de turnos. Se garantizará una ruta para acceder a todos los tableros antes del veredicto (INC-001). Veredicto: culpable, estado o intervalo temporal, lugar, método, motivación. No se requiere redactar explicaciones ni seleccionar evidencias manualmente; al confirmar, el sistema evalúa automáticamente el respaldo de las evidencias descubiertas. Se permite no acusar y declarar conclusiones desconocidas o no concluyentes, con impacto en la evaluación final (INC-005). La resolución exige culpable correcto y justificación suficiente, independientemente de la puntuación.

Reunión ilustrada de sospechosos y exposición del detective generada por plantillas a partir de las conclusiones seleccionadas, seguida de revelación objetiva completa y privada para el jugador (INC-006). La exposición pública respeta las decisiones de confidencialidad, sin ocultar las pruebas necesarias para justificar una acusación. La revelación privada incluye comparación interactiva de tableros, cronología de víctima, contradicciones, secretos no descubiertos y explicación de las deducciones. Epílogo dinámico según personalidad, relaciones, secretos y decisiones. Bloques narrativos preescritos, sin IA generativa.

Desenlaces: resolución completa, parcial, acusación insuficiente, acusación errónea y caso sin resolver. Evaluación multidimensional sobre 100. Base provisional aprobada MOT-08: veredicto 40 (culpable 16, motivo, momento, método y lugar 6 cada uno), posiciones 25, evidencias 15, secundarios 10, conducta 5, eficiencia 5. Fórmulas y umbrales sujetos a calibración conforme a MOTORES.md. No se premiará una acusación infundada por haber utilizado pocas acciones. Ayudas con penalización moderada y limitada, sin consumir turnos. Una acusación errónea nunca se considera resuelta aunque la puntuación sea alta.

## 12. Carrera profesional
Reputación, puntuación y estadísticas; sin dinero ni economía ficticia. Elección entre varios encargos; reputación influye moderadamente en percepción inicial y disponibilidad, sin ventajas que resuelvan puzles. Nuevas investigaciones, repetición por semilla, revisión de expediente y regreso al despacho. Repeticiones diferenciadas en estadísticas para evitar inflar resultados. Guardado manual y automático, varias partidas locales.

## 13. Dificultad y duración
MIS-001: duración orientativa en torno a 60 minutos de juego completo, sin límite obligatorio. Una duración superior es admisible; se evaluará la experiencia completa una vez implementada antes de decidir ajustes de contenido o dificultad (INC-007). Tres dificultades seleccionables; valores siguientes son hipótesis de calibración, no parámetros definitivos.

| Parámetro | Fácil | Normal | Difícil |
|---|---:|---:|---:|
| Sospechosos |8|8|8|
| Murdokus de referencia |6|8|10|
| Posiciones obligatorias de referencia |48|64|80|
| Otras pruebas jugables |Variable|Variable|Variable|
| Secretos |4|5–6|7–8|
| Misterios secundarios |2|3|4–5|
| Cartas |2–3|3–4|3–5|
| Duración objetivo (min) |30–40|40–50|50–60|

Distribución orientativa de 60 min: introducción 4, deducción 24, investigación 20, veredicto 4, revelación 8. Revisar mediante partidas completas. Costes provisionales: entrevista por sesión limitada, inspección o contraste externo 1 turno; reunión colectiva o comprobación compleja 2; navegación, lectura, comparación interna, hipótesis y ayudas 0. Tres niveles de ayuda: orientación, razonamiento y deducción concreta, solo con información descubierta. Complejidad por encadenamiento, pistas directas, contradicciones y dependencias, sin desnaturalizar personalidades.

## 14. Dirección artística
2D ilustrado, misterio contemporáneo elegante con estética clásica, no 3D ni exploración libre. Planos cenitales, retratos originales con expresiones emocionales que no revelan veracidad, cartas, documentos, escenas de introducción y revelación, despacho de carrera. Capas y recursos reutilizables; arte y textos no deben filtrar información oculta. Sin generación de ilustraciones durante la partida. Guía artística detallada en F2-T07.

## 15. Plataformas y UX
Motor compartido Steam/Android, interfaces adaptadas a ratón/teclado y táctil. Escritorio con tablero, pistas y cronología; móvil con paneles, zoom y controles legibles. Orientación horizontal Android aprobada; ergonomía pendiente de pruebas. Guardado local versionado y recuperación; sesiones interrumpibles. Localización ES/EN prevista desde diseño. Sin servidores ni servicios externos obligatorios para jugar.

## 16. Alcance y hoja de ruta
F0 concepto e investigación preliminar; F1 definición funcional MIS-001 cerrada; F2 consolidación documental y técnica; F3 prototipo deductivo; F4 primera historia manual; F5 primera investigación jugable; F6 simulación de personajes; F7 generación procedural; F8 MVP integrado; F9 arte e interfaces definitivas; F10 validación comercial y publicación. Plan preliminar aprobado, revisable. Primer hito: investigación manual completa entretenida y resoluble, con duración orientativa cercana a 60 minutos. El MVP integrará los motores, cartas, carrera, persistencia y desenlaces; volumen comercial de misiones y recursos pendiente. No confundir cierre funcional con implementación.

## 17. Restricciones técnicas y metodología
Godot 4 y GDScript tipado como base inicial aprobada; núcleo lógico modular independiente de interfaz, servicios de aplicación, datos de contenido y persistencia local. BFS para distancias transitables, grafo dirigido para relaciones, CSP para deducción, Utility AI para decisiones: propuestas a detallar en F2. JSON/recursos Godot, GitHub, GitHub Actions y pruebas headless como propuestas técnicas. No microservicios ni cloud. Cuatro roles: GAME DESIGN, TECH, DEV, QA; proceso ligero, revisión independiente proporcional al riesgo. IA permitida como herramienta de desarrollo, nunca como dependencia generativa del juego.

## 18. Calidad y aceptación
Requisitos obligatorios: ninguna historia aceptada incoherente, sin solución única, con pistas esenciales inaccesibles, filtración de solución, cambios retroactivos o testimonios sin procedencia; integridad de guardado y reproducción de historia inicial con misma semilla/configuración/versión. Validación independiente por motor, integración, regresión y simulaciones reproducibles (10, 100, 1.000, 10.000 y eventualmente 100.000 configuraciones como objetivos). Medir descartes, diversidad, tiempos, soluciones alternativas, accesibilidad, comportamiento y cartas. Pruebas humanas progresivas; objetivos orientativos de satisfacción ≥4/5 y deseo de repetir ≥70%. Rendimiento preliminar: generación <5 s, interrogatorio <200 ms, cambio de tablero <300 ms, 60 FPS objetivo; verificar en dispositivos reales. No son resultados medidos.

## Anexo A. Trazabilidad y precedencia
| Etapa | Secciones principales |
|---|---|
| M001-01 Contexto | 05 |
| M001-02 Personalidad | 07 |
| M001-03 Relaciones | 07 |
| M001-04 Intereses, secretos y cartas | 09 |
| M001-05 Generación | 05, 10 |
| M001-06 Cronología | 04, 06 |
| M001-07 Espacio | 05, 06 |
| M001-08 Evidencias | 06, 08 |
| M001-09 Interrogatorios | 08, 13 |
| M001-10 Deducción | 06, 10, 13 |
| M001-11 Veredicto | 11, 12 |
| M001-12 Validación | 13, 16, 18 |

Prevalecen las últimas decisiones aprobadas: víctima fija con ficha opcional sometida a exclusividad pública; un culpable; sin nuevos delitos; sin estados ocultos; exclusividad fila/columna; sin adyacencia directa entre sospechosos; sin confirmación de hipótesis antes del veredicto; duración orientativa de 60 minutos MIS-001; turnos ilimitados como métrica de eficiencia, sin prórrogas. Las decisiones podrán reabrirse justificadamente por pruebas.

## Anexo B. Pendientes y límites de esta revisión
- F2-T02: catálogo normativo completo, identificadores únicos y trazabilidad individual; este GDD no sustituye dicho catálogo.
- F2-T03: expediente de misión, vínculos detallados, intereses, secretos, plano y reglas de compatibilidad; historia manual definitiva en F4.
- F2-T04 a T06: arquitectura, modelo de datos, interfaces, solver y tratamiento formal de testimonios contradictorios; demostrar que las restricciones espaciales permiten historias naturales y una ruta de investigación viable.
- F2-T07 a T10: UX, arte, QA, plan técnico y revisión integral. Calibrar personalidad, costes, ayudas, puntuación, duración y rendimiento.
- No se ha creado repositorio ni implementado o probado ningún motor. No existe todavía una historia completa validada. Los valores y ejemplos provisionales no se convierten en requisitos definitivos por aparecer en este documento.

## Historial
| Versión | Cambio |
|---|---|
| 0.1 | Consolidación inicial de F1 y decisiones de inicio de F2; pendiente de revisión del propietario. |
| 0.2 | Revisión crítica INC-001 a INC-008; aclaraciones propuestas pendientes de ratificación. |

| 0.3 | Ratificación INC-001 a INC-008; turnos sin límite como métrica de eficiencia, duración orientativa y evaluación de conclusiones parciales. |

## Consolidación F2-T04.1 — decisiones aprobadas
Los estados históricos y las pruebas jugables son conceptos distintos (6–10 murdokus como referencia inicial revisable de MIS-001). Un estado puede tener murdoku, acertijos, ambos o investigación sin prueba independiente. El número de pruebas no es fijo. Los murdokus siguen siendo la mecánica principal de reconstrucción espacial; conservar sus reglas públicas y unicidad de las posiciones exigidas. Toda deducción criminal esencial debe ser demostrable mediante evidencias obtenibles, incluso cuando no se presente un tablero para un estado. No exigir reconstruir posiciones irrelevantes ocultas. Todos los tableros efectivamente incluidos deben estar accesibles y completos según reglas públicas antes de confirmar; los acertijos instrumentales no son una lista obligatoria de tareas: sus resultados esenciales deben ser alcanzables, y se admite veredicto parcial. Esta interpretación de cierre fue ratificada expresamente en F2-T04.1. No validar hipótesis criminales ni posiciones antes del veredicto. Los resultados instrumentales observables sí pueden confirmarse inmediatamente, sin certificar la veracidad de lo revelado. Catálogo y contratos en ACERTIJOS_DINAMICOS.md. Las pruebas no modifican el pasado.


## Actualización por retrospectiva · 27/12/2026
RET-001–006 y DEC-RET-001–003 ratificadas. Compartir habitación en un estado implica conocimiento recíproco de presencia, no de actividades, intenciones ni veracidad. Acertijos exclusivamente digitales con ratón/tacto, sin material físico; pueden aportar evidencias esenciales sin bloquear el veredicto. OPT-001: filtrar incompatibilidades por etapas, retroceso y registro versionado de rechazos; mantener validación independiente y determinismo. La referencia de 6–10 murdokus no fija el número de otras pruebas ni elimina estados documentados sin tablero (F2-T04.1).
