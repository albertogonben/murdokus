# Catálogo de reglas funcionales

> Baseline oficial F2-RET · aprobada por el propietario el 30/12/2026 · revisión documental del 27/12/2026; se conserva la procedencia de las versiones originales. No autoriza F3.

**Versión:** 0.3 · retrospectiva F2 · 27/12/2026  
**Estado:** diseño ratificado en retrospectiva; baseline oficial F2-RET aprobada el 30/12/2026. No implementado.
**Fuente principal:** GDD v0.5 (F2-RET) y decisiones M001-01 a M001-12; INC-001 a INC-008.

## Convenciones

RF identifica requisitos canónicos; los identificadores históricos quedan como referencias de origen, no como requisitos paralelos. La trazabilidad se indica por sección GDD y etapa de origen en cada grupo; los criterios son pruebas propuestas, no ejecutadas. Dependencias indican prerrequisitos funcionales principales, no orden de implementación. «—» significa sin dependencia o excepción adicional identificada. Las reglas específicas MIS prevalecen para esa misión. Los cambios requieren decisión versionada.
## Producto y generación
**Origen común:** GDD 01–05,10; M001-05.
| ID | Regla normativa | Dependencias | Excepciones / límites | Criterio de aceptación |
|---|---|---|---|---|
| RF-GEN-001 | **Historia primero.** Cada prueba deriva de una historia causal coherente. | — | — | Comparar posiciones con acontecimientos y motivaciones. |
| RF-GEN-002 | **Verdad fija.** Generar la historia pasada antes de investigar; no modificarla durante la partida. | — | — | Comparar hash de historia antes y después de acciones y cartas. |
| RF-GEN-003 | **Universo reutilizable.** Separar escenario, reparto, vínculos y anclas de las circunstancias variables. | — | — | Generar dos variantes compatibles sin cambiar identidades ni anclas. |
| RF-GEN-004 | **Compatibilidad.** Aplicar restricciones absolutas y preferencias separadas a culpable, motivo, método, lugar, tiempo y secretos. | — | — | Rechazar una combinación prohibida aunque tenga alta probabilidad. |
| RF-GEN-005 | **Motivación.** Cada crimen tiene motivación principal coherente y puede tener complementarias. | — | — | Trazar motivo a conflicto, conocimiento y oportunidad. |
| RF-GEN-006 | **Variabilidad.** No fijar culpable ni asociarlo obligatoriamente a un lugar o método. | — | Solo combinaciones compatibles; sin distribución uniforme. | Demostrar variantes compatibles con mismo culpable y circunstancias diferentes; no exigir todas las combinaciones. |
| RF-GEN-007 | **Semilla.** Misma semilla, configuración y versión reproducen historia inicial. | — | — | Comparar resultados con historiales de jugador distintos. |
| RF-GEN-008 | **Diversidad.** Priorizar historias distintas al seleccionar nuevas semillas. | — | — | Verificar que el historial no modifica una semilla explícita. |
| RF-GEN-009 | **Reintentos.** Limitar intentos y utilizar alternativa previamente validada si fallan. | — | Si no hay alternativa compatible, no iniciar partida. | Forzar fallo del generador y comprobar alternativa compatible con configuración; si no existe, informar sin iniciar caso inválido. |
| RF-GEN-010 | **Historia manual.** Construir primera historia de referencia manual antes de automatizar generación completa. | — | — | Validar caso manual antes de avanzar a generación integral. |
| RF-GEN-011 | **Crimen único.** No introducir nuevos delitos durante investigación. | — | — | Ejecutar cartas y acciones y verificar ausencia de nuevos delitos. |
| RF-GEN-012 | **Calidad.** Priorizar diversidad narrativa real sobre número de combinaciones. | — | — | Revisión humana de variantes y métricas de repetición. |
| RF-GEN-013 | **Prevención de fallos.** Filtrar incompatibilidades demostrables por etapas, registrar rechazos por semilla/configuración/versiones y mantener validador independiente. | RF-GEN-004, RF-GEN-007, RF-GEN-009 | Timeout no prueba imposibilidad; caché no altera semilla explícita. | Comparar generación con/sin filtros, verificar determinismo y ausencia de descartes falsos en fixtures. |
## Tiempo e investigación
**Origen común:** GDD 04,06,13; M001-06; INC-001,007.
| ID | Regla normativa | Dependencias | Excepciones / límites | Criterio de aceptación |
|---|---|---|---|---|
| RF-TEM-001 | **Relojes.** Separar tiempo histórico, contador de acciones y tiempo real. | RF-GEN-002 | — | Esperar o leer no altera historia ni contador. |
| RF-TEM-002 | **Estados.** Entre 6 y 10 murdokus como referencia, un estado por murdoku; estados documentados sin tablero posibles; cantidad total de pruebas variable. | RF-GEN-002 | — | Comprobar separación estado/prueba y ausencia de estados ocultos. |
| RF-TEM-003 | **Intervalos.** Permitir intervalos variables y eventos en estados o transiciones. | RF-GEN-002 | — | Ordenar eventos y comprobar que ninguna deducción esencial exige posiciones intermedias no documentadas. |
| RF-TEM-004 | **Anclas.** Combinar anclas fijas con acontecimientos dinámicos compatibles. | RF-GEN-002 | — | Comprobar orden causal y distinguir evento previsto de realizado. |
| RF-TEM-005 | **Acciones.** Contabilizar acciones investigadoras con costes configurables sin presupuesto máximo. | RF-GEN-002 | El límite de intervenciones por sesión no es límite global. | Superar antiguo presupuesto sin bloqueo ni prórroga. |
| RF-TEM-006 | **Gratuidad.** Navegación, lectura, reflexión, comparación interna, hipótesis y ayudas no incrementan contador. | RF-GEN-002 | Contraste externo e inspección son acciones investigadoras. | Ejecutar cada acción y verificar contador inalterado. |
| RF-TEM-007 | **Cierre.** Finalización voluntaria; no cuenta atrás ni agotamiento. | RF-GEN-002 | — | Mantener partida abierta tras tiempo prolongado y muchas acciones. |
| RF-TEM-008 | **Desbloqueo.** Desbloquear por progreso narrativo e investigación, nunca por acierto; garantizar ruta a todos los tableros. | RF-GEN-002 | — | Acceder a todos con hipótesis incorrectas mediante ruta viable. |
| RF-TEM-009 | **Duración.** MIS-001 tiene objetivo orientativo cercano a 60 minutos, sin límite obligatorio. | RF-GEN-002 | — | Medir partidas completas y revisar después; no cerrar automáticamente al minuto 60. |
| RF-TEM-010 | **Eventos.** Registrar acontecimientos relevantes con participantes, causa, lugar, estado o transición y consecuencias. | RF-GEN-002 | — | Reconstruir cronología y procedencia desde registro. |
## Espacio y deducción
**Origen común:** GDD 05–06,10,13; M001-07,10; INC-002,003.
| ID | Regla normativa | Dependencias | Excepciones / límites | Criterio de aceptación |
|---|---|---|---|---|
| RF-ESP-001 | **Escenario.** Estructura fija por misión con puertas, objetos y circunstancias variables. | RF-TEM-002 | — | Comparar geometría de todos los tableros; comprobar cambios permitidos. |
| RF-ESP-002 | **Casillas.** Las paredes son límites/aristas entre casillas y no consumen casillas, filas ni columnas; el mobiliario incompatible puede impedir ocupar una casilla. | RF-TEM-002 | — | Rechazar colocación en casilla pública inválida. |
| RF-ESP-003 | **Ocupación.** Cada sospechoso ocupa exactamente una casilla, con exclusividad por fila y columna. | RF-TEM-002 | Ficha de víctima opcional, si se coloca comparte exclusividad de casilla/fila/columna; varias personas por habitación. | Detectar duplicados y conflictos públicos; permitir varias personas por habitación. |
| RF-ESP-004 | **Movimiento.** Desplazamiento ortogonal por conexiones transitables, considerando obstáculos y accesos. | RF-TEM-002 | — | Comprobar distancias en plano con pared y puerta. |
| RF-ESP-005 | **Distancia.** Distinguir distancia mínima entre extremos y recorrido real documentado. | RF-TEM-002 | — | Un recorrido real de 10 no implica distancia mínima de 10 salvo prueba de ruta mínima. |
| RF-ESP-006 | **Recorridos.** Registrar solo recorridos narrativamente relevantes, sin simular cada paso. | RF-TEM-002 | — | Comprobar que una pista de recorrido tiene soporte documental. |
| RF-ESP-007 | **Visibilidad.** Compartir habitación en un estado implica conocimiento recíproco de presencia. La observación de actividades y detalles depende de posiciones y circunstancias. | RF-TEM-002 | — | Probar presencia recíproca en misma sala incluso con obstáculo; no inferir actividades ni sinceridad. |
| RF-ESP-008 | **Coherencia.** Satisfacer conjuntamente comportamiento, actividades, cronología y restricciones espaciales. | RF-TEM-002 | — | Rechazar posiciones válidas matemáticamente pero incompatibles con historia. |
| RF-ESP-009 | **Dependencias.** Permitir restricciones temporales en ambas direcciones. | RF-TEM-002 | — | Deducir posición anterior desde evidencia posterior. |
| RF-ESP-010 | **Edición.** Permitir editar tableros desbloqueados hasta veredicto; incluir fichas, notas, descartes y comparación. | RF-TEM-002 | — | Modificar una hipótesis previa sin penalización ni confirmación. |
| RF-ESP-011 | **Completitud.** Completo significa todas las fichas colocadas conforme a reglas públicas, no acierto. | RF-TEM-002 | — | Completar tablero incorrecto sin revelar resultado. |
| RF-ESP-012 | **Avisos.** Avisar solo infracciones de reglas públicas; no contrastar hipótesis con verdad oculta. | RF-TEM-002 | — | Colocar ficha incorrecta pero legal sin aviso de error. |
| RF-ESP-013 | **Víctima.** Ficha de víctima opcional, disponible uniformemente, con ubicación y estado hipotético. Si se coloca, respeta exclusividad pública junto a sospechosos. | RF-TEM-002 | Retirada libre; no afecta completitud, unicidad obligatoria ni penalización; ocupación real no se filtra. | Comparar interfaz antes y después de muerte sin filtraciones por ausencia o bloqueo oculto. |
| RF-ESP-014 | **Unicidad.** Todas las posiciones exigidas tienen solución única global con evidencias obtenibles. | RF-TEM-002 | — | Solver independiente descarta segunda solución usando información justificable. |
| RF-ESP-015 | **Catálogo.** Admitir habitación, exclusión, objeto, actividad, ocupación, zona, posición fija, distancia exacta/mínima/máxima/rango, dirección, distancia relativa, acceso, transición y recorrido documentado. | RF-TEM-002 | — | Validar cada tipo contra semántica y procedencia; excluir adyacencia directa entre sospechosos. |
| RF-ESP-016 | **Proximidad.** Conversación o cercanía narrativa no determina automáticamente geometría exacta. | RF-TEM-002 | — | Una conversación no crea restricción de casillas contiguas. |
| RF-ESP-017 | **Ayudas.** Tres niveles: orientación, razonamiento y deducción concreta explicada; solo información descubierta. | RF-TEM-002 | — | Solicitar ayuda sin evidencia suficiente y comprobar que no revela datos ocultos. |
## Personalidad y relaciones
**Origen común:** GDD 07; M001-02,03.
| ID | Regla normativa | Dependencias | Excepciones / límites | Criterio de aceptación |
|---|---|---|---|---|
| RF-PER-001 | **Identidad.** Separar identidad permanente, contexto de misión y estado dinámico. | RF-GEN-003 | — | Variar contexto sin cambiar identidad base. |
| RF-PER-002 | **Atributos.** Doce atributos: ambición, honestidad, prudencia, sociabilidad, observación, memoria, inteligencia, lealtad, empatía, autocontrol, persuasión y curiosidad, todos 0–100. | RF-GEN-003 | — | Validar esquema y límites; no incluir atributo de culpabilidad. |
| RF-PER-003 | **Variación.** Valores efectivos iniciales dentro de ±25 por defecto, acotados a 0–100, márgenes menores configurables y preferencia por base. | RF-GEN-003 | — | Muestrear semillas y verificar límites y distribución centrada. |
| RF-PER-004 | **Estabilidad.** Atributos efectivos estables durante partida; emociones, confianza y objetivos evolucionan. | RF-GEN-003 | — | Comparar atributos antes y después de conflicto. |
| RF-PER-005 | **Influencia.** Personalidad afecta decisiones, movimientos, percepción, memoria, testimonios y reacciones. | RF-GEN-003 | — | Comparar respuestas de perfiles diferentes ante contexto controlado. |
| RF-PER-006 | **Relaciones.** Grafo dirigido asimétrico con afecto e interés compartido −100 a 100; confianza, respeto, dependencia, rivalidad y miedo 0–100. | RF-GEN-003 | — | Verificar A→B distinto de B→A y rangos. |
| RF-PER-007 | **Vínculos.** Mantener vínculos estructurales y pasado compartido; variar estado inicial coherentemente. | RF-GEN-003 | — | Generar variantes sin cambiar parentesco fijo. |
| RF-PER-008 | **Evolución.** Cambios de relaciones y emociones requieren causa registrada; pueden superar margen inicial dentro de rango absoluto. | RF-GEN-003 | — | Trazar cambio a evento conocido por personaje. |
| RF-PER-009 | **Privacidad.** Relaciones públicas, privadas, secretas o aparentes; valores numéricos ocultos. | RF-GEN-003 | — | Verificar que interfaz no muestra puntuaciones internas. |
| RF-PER-010 | **Decisiones.** Acciones dependen de personalidad, objetivos, conocimiento y circunstancias; sin omnisciencia ni acciones incompatibles simultáneas. | RF-GEN-003 | — | Simular conflicto de acciones y comprobar consistencia. |
| RF-PER-011 | **Fallecidos.** Personajes fallecidos no realizan acciones posteriores. | RF-GEN-003 | — | Rechazar acción atribuida a víctima después de muerte. |
## Intereses, secretos y cartas
**Origen común:** GDD 09; M001-04; INC-004.
| ID | Regla normativa | Dependencias | Excepciones / límites | Criterio de aceptación |
|---|---|---|---|---|
| RF-SEC-001 | **Intereses.** Un interés principal y 1–3 secundarios por personaje, con prioridades dinámicas y visibilidad pública, privada u oculta. | RF-PER-010, RF-GEN-002 | — | Validar cantidades y cambios causales. |
| RF-SEC-002 | **Secretos.** 0–2 participaciones directas en secretos por personaje (conocimiento ajeno sin límite numérico, con procedencia causal) y 4–8 distintos por partida MIS-001; participantes y conocimiento parcial compatibles. | RF-PER-010, RF-GEN-002 | — | Contar secretos distintos y participaciones directas; no contar meros conocedores ni exigir secreto a todos. |
| RF-SEC-003 | **Preexistencia.** Secretos históricos generados antes de investigar; revelación no inventa pasado. | RF-PER-010, RF-GEN-002 | — | Comparar registro inicial con revelaciones. |
| RF-SEC-004 | **Relevancia.** Solo secretos imprescindibles son necesarios para resolver crimen; otros aportan conflictos. | RF-PER-010, RF-GEN-002 | — | Demostrar ruta sin descubrir secretos opcionales. |
| RF-SEC-005 | **Cartas.** Cinco familias: revelación, testimonio, suceso social, complicación y encrucijada. | RF-PER-010, RF-GEN-002 | — | Validar tipo y efectos permitidos. |
| RF-SEC-006 | **Activación.** Condicionar cartas a progreso, descubrimientos, decisiones y simulación; no repetir instancia. | RF-PER-010, RF-GEN-002 | — | Evaluar condiciones y reintentar activación de instancia consumida. |
| RF-SEC-007 | **Visibilidad.** Cartas públicas, privadas u ocultas; historial y expediente respetan acceso. | RF-PER-010, RF-GEN-002 | — | Verificar que carta oculta no aparece hasta descubrimiento permitido. |
| RF-SEC-008 | **Efectos.** Modificar conocimiento, relaciones y acontecimientos presentes permitidos, nunca pasado ni nuevos delitos. | RF-PER-010, RF-GEN-002 | — | Comparar historia inmutable y efectos registrados. |
| RF-SEC-009 | **Protección.** Cartas y reacciones no eliminan todas las rutas viables de pistas imprescindibles. | RF-PER-010, RF-GEN-002 | El jugador puede elegir no investigar una ruta viable. | Explorar ramas relevantes y verificar alternativa antes de aceptar efecto; no garantiza que jugador elija ruta correcta. |
## Evidencias y conocimiento
**Origen común:** GDD 08,10; M001-08; INC-002,004.
| ID | Regla normativa | Dependencias | Excepciones / límites | Criterio de aceptación |
|---|---|---|---|---|
| RF-PIS-001 | **Capas.** Separar realidad, percepción, memoria, interpretación y declaración. | RF-GEN-002, RF-PER-010 | — | Trazar declaración errónea a percepción o memoria sin alterar realidad. |
| RF-PIS-002 | **Procedencia.** Toda evidencia tiene origen registrado y vínculo a acontecimiento, objeto, documento o testimonio. | RF-GEN-002, RF-PER-010 | — | Rechazar evidencia sin fuente válida. |
| RF-PIS-003 | **Tipos.** Clasificar pistas espaciales, movimiento, temporales, relacionales, materiales, documentales, psicológicas y causales. | RF-GEN-002, RF-PER-010 | — | Validar etiquetas y representación narrativa. |
| RF-PIS-004 | **Fiabilidad.** Permitir testimonios precisos, incompletos, imprecisos, evasivos, erróneos, falsos, rumores e interpretaciones con causa. | RF-GEN-002, RF-PER-010 | — | Generar ejemplos coherentes y mantener fiabilidad real oculta. |
| RF-PIS-005 | **Formalización.** Formalizar solo significado inequívoco de afirmación; no tratar afirmación falsa como hecho. | RF-GEN-002, RF-PER-010 | — | Probar testimonio falso y comprobar que no se incorpora como restricción verdadera. |
| RF-PIS-006 | **Acceso.** Información inicial y descubrimiento progresivo; rutas viables y alternativas necesarias para pistas esenciales. | RF-GEN-002, RF-PER-010 | — | Demostrar ruta accesible sin conocimiento oculto ni límite de turnos. |
| RF-PIS-007 | **Distractores.** Solo distractores justificados por historia. | RF-GEN-002, RF-PER-010 | — | Trazar distractor a conflicto o acontecimiento real. |
| RF-PIS-008 | **Expediente.** Centralizar evidencias con filtros, notas, favoritos y conexiones temporales; conservar descubrimientos. | RF-GEN-002, RF-PER-010 | — | Guardar y recargar expediente sin perder evidencia. |
| RF-PIS-009 | **Contradicciones.** Contradicciones esenciales resolubles mediante evidencias obtenibles. | RF-GEN-002, RF-PER-010 | — | Demostrar cadena de contraste que no presupone fiabilidad oculta. |
| RF-PIS-010 | **Valoración.** Permitir valoración personal de fiabilidad sin certificar verdad. | RF-GEN-002, RF-PER-010 | — | Cambiar etiqueta personal sin modificar evidencia objetiva. |
| RF-PIS-011 | **Cantidad.** Determinar cantidad de pistas por historia, dificultad y validación, no cuota fija. | RF-GEN-002, RF-PER-010 | — | Rechazar caso insuficiente aunque cumpla cantidad orientativa. |
## Interrogatorios
**Origen común:** GDD 08,13; M001-09.
| ID | Regla normativa | Dependencias | Excepciones / límites | Criterio de aceptación |
|---|---|---|---|---|
| RF-DLG-001 | **Contexto.** Preguntas y respuestas mediante plantillas locales; temas desbloqueados por descubrimientos. | RF-PIS-001, RF-TEM-005 | — | No ofrecer pregunta específica sobre secreto desconocido. |
| RF-DLG-002 | **Estrategias.** Cordial, analítica, empática y confrontativa; efectos dependen de personalidad y contexto. | RF-PIS-001, RF-TEM-005 | — | Comparar efectos en perfiles distintos sin estrategia universal óptima. |
| RF-DLG-003 | **Evidencias.** Permitir presentar documentos y testimonios descubiertos. | RF-PIS-001, RF-TEM-005 | — | Presentar evidencia y registrar reacción causal. |
| RF-DLG-004 | **Contraste.** Comparación manual de evidencias seleccionadas; señalar incompatibilidad lógica sin certificar verdad. | RF-PIS-001, RF-TEM-005 | — | Comparar dos afirmaciones incompatibles sin identificar automáticamente mentiroso. |
| RF-DLG-005 | **Sesión.** Interrogatorio por sesión con intervenciones limitadas y coste configurable; nuevas sesiones disponibles sin límite global. | RF-PIS-001, RF-TEM-005 | — | Agotar intervenciones y abrir otra sesión sin bloqueo de partida. |
| RF-DLG-006 | **Historial.** Conservar preguntas, respuestas, evidencias, estrategia, compromisos y reacciones. | RF-PIS-001, RF-TEM-005 | — | Consultar declaraciones previas tras guardar y cargar. |
| RF-DLG-007 | **Repetición.** Respuesta solo cambia por causa justificada, no por reroll. | RF-PIS-001, RF-TEM-005 | — | Repetir pregunta sin cambio de contexto y comprobar contenido estable. |
| RF-DLG-008 | **Consecuencias.** Modificar confianza, emociones y relaciones según acciones; activar cartas compatibles. | RF-PIS-001, RF-TEM-005 | — | Verificar cambio causal y protección de pistas esenciales. |
| RF-DLG-009 | **Confesión.** Confesiones verdaderas, parciales o falsas justificadas; no sustituyen veredicto. | RF-PIS-001, RF-TEM-005 | — | Obtener confesión sin finalizar automáticamente. |
| RF-DLG-010 | **Expresiones.** Retratos emocionales no certifican veracidad. | RF-PIS-001, RF-TEM-005 | — | Comprobar que una expresión no identifica de forma determinista mentira. |
## Veredicto, evaluación y carrera
**Origen común:** GDD 11–13; M001-11; INC-005,006.
| ID | Regla normativa | Dependencias | Excepciones / límites | Criterio de aceptación |
|---|---|---|---|---|
| RF-VER-001 | **Preparación.** Revisión gratuita; todos los tableros completos conforme a reglas públicas antes de confirmar. | RF-ESP-011, RF-PIS-008 | — | Intentar confirmar con tablero incompleto y permitir completarlo sin coste. |
| RF-VER-002 | **Conclusiones.** Culpable, momento o intervalo, lugar del crimen, método y motivación; admitir desconocido y no acusar. | RF-ESP-011, RF-PIS-008 | Se admite desconocido o ausencia de acusación. | Presentar veredicto parcial sin acusación. |
| RF-VER-003 | **Justificación.** Evaluar automáticamente si las evidencias descubiertas respaldan las conclusiones seleccionadas; no exigir explicación escrita ni selección manual. | RF-ESP-011, RF-PIS-008 | — | Comparar mismo veredicto con conjuntos descubiertos suficiente e insuficiente; no consultar etiquetas privadas de fiabilidad. |
| RF-VER-004 | **Confirmación.** Veredicto definitivo tras confirmación; no revelar verdad antes. | RF-ESP-011, RF-PIS-008 | — | Cancelar revisión sin revelar solución; confirmar y bloquear cambios evaluados. |
| RF-VER-005 | **Resolución.** Separar resolución criminal de puntuación; culpable correcto y justificación suficiente necesarios. | RF-ESP-011, RF-PIS-008 | — | Acusación errónea con puntuación alta no cuenta resuelta. |
| RF-VER-006 | **Desenlaces.** Completa, parcial, insuficiente, errónea o sin resolver. | RF-ESP-011, RF-PIS-008 | — | Probar las cinco categorías con casos de referencia; umbrales pendientes. |
| RF-VER-007 | **Exposición.** Reunión ilustrada y exposición pública respetando confidencialidad y justificación de acusación. | RF-ESP-011, RF-PIS-008 | Revelación privada posterior no comunica secretos a NPC. | Mantener secreto no comunicado fuera del conocimiento de NPC. |
| RF-VER-008 | **Revelación.** Mostrar privadamente cronología real, comparación de tableros, víctima, contradicciones, secretos y razonamiento. | RF-ESP-011, RF-PIS-008 | — | Revisar todos los estados y secretos tras confirmación sin cambiar puntuación. |
| RF-VER-009 | **Epílogo.** Componer bloques preescritos según personalidad, relaciones, secretos y decisiones. | RF-ESP-011, RF-PIS-008 | — | Variar decisiones y comprobar consecuencias sin modificar pasado. |
| RF-VER-010 | **Puntuación.** Evaluación multidimensional sobre 100, incluye eficiencia, posiciones, conclusiones, evidencias, secundarios y conducta. | RF-ESP-011, RF-PIS-008 | — | Verificar rango y que rapidez no bonifica acusación infundada; pesos iniciales según MOT-08, pendientes de calibración. |
| RF-VER-011 | **Ayudas.** Penalización moderada y limitada, sin coste de turnos. | RF-ESP-011, RF-PIS-008 | — | Verificar contador intacto y penalización acotada según configuración. |
| RF-VER-012 | **Carrera.** Reputación, puntuación, estadísticas e historial; elección entre encargos; sin economía ficticia. | RF-ESP-011, RF-PIS-008 | — | Finalizar caso y comprobar actualización persistente. |
| RF-VER-013 | **Progresión.** Reputación influye moderadamente en percepción y disponibilidad, sin resolver puzles. | RF-ESP-011, RF-PIS-008 | — | Comparar acceso y percepción sin revelar solución. |
| RF-VER-014 | **Repeticiones.** Distinguir casos nuevos y repetidos en estadísticas. | RF-ESP-011, RF-PIS-008 | — | Repetir semilla y comprobar clasificación sin inflar nuevos casos. |
## Producto, interfaz y persistencia
**Origen común:** GDD 01–03,12,14–17; F2 aprobación.
| ID | Regla normativa | Dependencias | Excepciones / límites | Criterio de aceptación |
|---|---|---|---|---|
| RF-APP-001 | **Plataformas.** Steam Windows inicialmente y Android con lógica común e interfaces adaptadas. | — | — | Ejecutar mismo caso en ambas plataformas y comparar lógica. |
| RF-APP-002 | **Local.** Juego individual offline, sin servidores obligatorios ni IA generativa en ejecución. | — | — | Jugar caso completo sin red y revisar dependencias. |
| RF-APP-003 | **Arte.** 2D ilustrado original, misterio contemporáneo con estética clásica y humor negro moderado; sin exploración libre 3D. | — | — | Revisión artística y de interacción. |
| RF-APP-004 | **Interfaz.** Seleccionar habitaciones, personas y acciones; escritorio ratón/teclado y móvil táctil legible. | — | — | Completar flujo en ambas interfaces. |
| RF-APP-005 | **Localización.** Español e inglés iniciales. | — | — | Comprobar textos, plantillas y ausencia de cadenas sin traducir. |
| RF-APP-006 | **Guardado.** Varias partidas locales con guardado manual y automático versionado y recuperación. | — | — | Guardar, cerrar, recuperar y verificar historia, hipótesis y contador. |
| RF-APP-007 | **Comercial.** Precio objetivo 6,99 €, sin anuncios ni micropagos. | — | — | Revisión de alcance comercial; precio final pendiente de publicación. |
| RF-APP-008 | **Arquitectura.** Godot 4 y GDScript como base inicial, núcleo modular independiente de interfaz. | — | — | Ejecutar pruebas lógicas headless sin escenas gráficas. |
| RF-APP-009 | **Roles.** GAME DESIGN, TECH, DEV y QA; revisión proporcional al riesgo. | — | — | Comprobar responsabilidades y evidencias de revisión. |
## Validación y calidad
**Origen común:** GDD 16–18; M001-12; INC-002,003,007.
| ID | Regla normativa | Dependencias | Excepciones / límites | Criterio de aceptación |
|---|---|---|---|---|
| RF-VAL-001 | **Independencia.** Validador separado del generador y de la interfaz. | RF-GEN-004, RF-ESP-014, RF-PIS-009 | — | Inyectar caso inválido y comprobar rechazo independiente. |
| RF-VAL-002 | **Resolución.** Demostrar crimen identificable por evidencias accesibles, no por verdad interna ni mera presencia. | RF-GEN-004, RF-ESP-014, RF-PIS-009 | — | Validar cadena de deducción y descartar alternativas criminales compatibles. |
| RF-VAL-003 | **Accesibilidad.** Comprobar ruta viable a pistas y tableros sin presupuesto máximo de acciones. | RF-GEN-004, RF-ESP-014, RF-PIS-009 | — | Ejecutar ruta con hipótesis erróneas y sin consultar datos ocultos. |
| RF-VAL-004 | **Dificultad.** Tres niveles seleccionables; complejidad por cadenas, pistas, secretos y tableros, sin desnaturalizar personalidad. | RF-GEN-004, RF-ESP-014, RF-PIS-009 | — | Comparar casos y revisar dificultad humana. |
| RF-VAL-005 | **Pruebas.** Pruebas unitarias, integración, regresión y simulaciones reproducibles. | RF-GEN-004, RF-ESP-014, RF-PIS-009 | — | Registrar semillas, fallos, descartes, diversidad y tiempos. |
| RF-VAL-006 | **Jugabilidad.** Validación humana progresiva de narrativa, claridad, duración y deseo de repetir. | RF-GEN-004, RF-ESP-014, RF-PIS-009 | — | Realizar partidas completas y recoger métricas; objetivos orientativos no resultados. |
| RF-VAL-007 | **Rendimiento.** Medir generación, respuesta, cambio de tablero y fluidez en hardware real. | RF-GEN-004, RF-ESP-014, RF-PIS-009 | — | Registrar mediciones Steam y Android; umbrales provisionales. |
| RF-VAL-008 | **Evolución.** Reabrir decisiones justificadamente mediante pruebas y actualizar trazabilidad. | RF-GEN-004, RF-ESP-014, RF-PIS-009 | — | Registrar decisión, impacto y versión antes de cambiar regla. |
## Reglas específicas de MIS-001
**Origen común:** GDD 05–07,09,13; M001-01 a 12.
| ID | Regla normativa | Dependencias | Excepciones / límites | Criterio de aceptación |
|---|---|---|---|---|
| RF-MIS-001 | **Contexto.** El último brindis: trigésimo aniversario del grupo de distribución alimentaria en Finca Valdés; anuncio de Alejandro y hallazgo antes de terminar velada. | RF-GEN-003, RF-ESP-003 | — | Comprobar anclas de introducción y cronología sin revelar variante. |
| RF-MIS-002 | **Víctima.** Alejandro Valdés siempre víctima de asesinato; un único culpable, premeditado o impulsivo. | RF-GEN-003, RF-ESP-003 | — | Rechazar variante con otra víctima, otro tipo de crimen o varios culpables. |
| RF-MIS-003 | **Reparto.** Ocho sospechosos: Adrián, Beatriz, Gabriel, Marina, Teresa, Hugo, Isabel y Nicolás. | RF-GEN-003, RF-ESP-003 | — | Verificar ocho fichas obligatorias y una ficha opcional de víctima con las mismas restricciones públicas. |
| RF-MIS-004 | **Escenario.** Una planta y ocho zonas iniciales: biblioteca, despacho, salón, comedor, vestíbulo, cocina, terraza y jardín. | RF-GEN-003, RF-ESP-003 | — | Validar plano de referencia; geometría final pendiente de prototipo. |
| RF-MIS-005 | **Cuadrícula.** 9×9 inicial revisable; 6–10 murdokus como referencia inicial; estados documentados adicionales sin tablero permitidos; ocho sospechosos. | RF-GEN-003, RF-ESP-003 | Dimensión inicial revisable mediante pruebas. | Comprobar ocho posiciones por tablero incluido y exclusividad por fila/columna. |
| RF-MIS-006 | **Hallazgo.** Lugar de hallazgo puede diferir del crimen; momento de muerte no revelado anticipadamente. | RF-GEN-003, RF-ESP-003 | — | Validar variante compatible y ausencia de filtraciones. |
| RF-MIS-007 | **Referencia.** Identidades, edades, perfiles y valores base según GDD 05 y 07; vínculos detallados en F2-T03. | RF-GEN-003, RF-ESP-003 | — | Comparar datos con tablas GDD y expediente cuando exista. |
## Parámetros no normativos
| Parámetro | Referencia inicial | Validación pendiente |
|---|---|---|
| Costes | Sesión, inspección, contraste externo: 1; reunión o comprobación compleja: 2; acciones gratuitas: 0 | Equilibrio y eficiencia |
| Dificultad | 6/8/10 murdokus orientativos; 4/5–6/7–8 secretos; 2/3/4–5 secundarios; 2–3/3–4/3–5 cartas | Partidas completas |
| Cartas | 2–4 por seis tableros como referencia histórica | Frecuencia y efecto |
| Evaluación | Veredicto 40, posiciones 25, evidencias 15, secundarios 10, conducta 5, eficiencia 5 | MOT-08; calibración pendiente |
| Duración | Cerca de 60 minutos MIS-001, no límite | Medir tras integración |
| Rendimiento | Generación <5 s, interrogatorio <200 ms, cambio tablero <300 ms, 60 FPS | Hardware real |
| Simulaciones | 10/100/1.000/10.000 y eventualmente 100.000 | Escalado según rendimiento |
| Satisfacción | 4/5 y 70 % deseo de repetir | Pruebas humanas |
| Personalidad | Tabla de bases GDD 07; fórmulas y distribución concreta pendientes | Calibración |
## Trazabilidad de correcciones
| Incidencia | Reglas canónicas | Resolución |
|---|---|---|
| INC-001 | RF-TEM-005 a 008, RF-VAL-003 | Sin agotamiento ni prórroga; acceso viable a todos los tableros. |
| INC-002 | RF-ESP-014, RF-PIS-005,009, RF-VAL-002 | Unicidad sin fiabilidad oculta. |
| INC-003 | RF-ESP-008, RF-GEN-004 | Coherencia conjunta. |
| INC-004 | RF-SEC-009, RF-PIS-006 | Proteger rutas esenciales. |
| INC-005 | RF-VER-002,005,006 | Conclusiones parciales y sin acusación. |
| INC-006 | RF-VER-007,008 | Exposición pública y revelación privada separadas. |
| INC-007 | RF-TEM-009 | Duración orientativa. |
| INC-008 | RF-GEN-007,008 | Diversidad en selección de semillas. |
## Revisión de coherencia y pendientes
- No se conserva presupuesto máximo de turnos, prórroga ni cierre forzado. El contador mide eficiencia y puede ordenar sucesos sin limitar la partida.
- No se exige duración máxima ni se modifica el contenido antes de probarlo.
- Víctima opcional con exclusividad pública, sin estados históricos intermedios ocultos ni adyacencia directa como pista.
- La unicidad debe demostrarse con información accesible, no solo con restricciones verdaderas conocidas por el motor.
- Pendiente F2-T03: plano, fichas, relaciones, catálogo de secretos y compatibilidades concretas.
- Pendiente F2-T04–06: semántica formal de pistas, algoritmo de generación y solver, prueba de accesibilidad en ramas dinámicas, determinismo multiplataforma.
- Pendiente F2-T07–10: UX, guardado y recuperación detallados, fórmula de eficiencia, clasificación de desenlaces, calibración y pruebas.
- No se ha implementado ni ejecutado ningún criterio de aceptación. No existe aún historia manual completa validada.
- La trazabilidad histórica es por etapa y sección, no una equivalencia exhaustiva uno a uno de todos los identificadores antiguos. Revisar esta equivalencia en F2-T10 si se necesita conservar referencias antiguas.

## Consolidación F2-T04.1 — decisiones aprobadas
Los estados históricos y las pruebas jugables son conceptos distintos (6–10 murdokus como referencia inicial revisable de MIS-001). Un estado puede tener murdoku, acertijos, ambos o investigación sin prueba independiente. El número de pruebas no es fijo. Los murdokus siguen siendo la mecánica principal de reconstrucción espacial; conservar sus reglas públicas y unicidad de las posiciones exigidas. Toda deducción criminal esencial debe ser demostrable mediante evidencias obtenibles, incluso cuando no se presente un tablero para un estado. No exigir reconstruir posiciones irrelevantes ocultas. Todos los tableros efectivamente incluidos deben estar accesibles y completos según reglas públicas antes de confirmar; los acertijos instrumentales no son una lista obligatoria de tareas: sus resultados esenciales deben ser alcanzables, y se admite veredicto parcial. Esta interpretación de cierre fue ratificada expresamente en F2-T04.1. No validar hipótesis criminales ni posiciones antes del veredicto. Los resultados instrumentales observables sí pueden confirmarse inmediatamente, sin certificar la veracidad de lo revelado. Catálogo y contratos en ACERTIJOS_DINAMICOS.md. Las pruebas no modifican el pasado.

| ID | Regla | Aceptación propuesta |
|---|---|---|
| RF-AC-001 | Historia primero; prueba justificada y parametrizable | Rechazar artefacto sin causa histórica |
| RF-AC-002 | Catálogo extensible y componentes reutilizables | Dos instancias distintas de una plantilla |
| RF-AC-003 | Cantidad variable; encadenamiento con evidencias y murdokus | Validar dos configuraciones diferentes |
| RF-AC-004 | Confirmación instrumental, no de hipótesis | Revelar texto sin marcarlo verdadero |
| RF-AC-005 | Accesibilidad de rutas esenciales y ausencia de ciclos bloqueantes | Simular desde conocimiento inicial y tras cartas |
| RF-AC-006 | Local, ratón y táctil; tolerancia y alternativas accesibles | Resolver sin precisión fina ni red |
| RF-AC-007 | Prioridad superposición, comparación y revelación | Prototipos F3, integración F5/F7 |
| RF-AC-008 | Persistir progreso y resultado sin duplicar efectos | Restaurar prueba y repetir comando |


## Actualización por retrospectiva · 27/12/2026
RET-004: todos los acertijos y herramientas se manipulan dentro del juego con ratón/tacto; ningún insumo físico. Se ratifica opción B de obligatoriedad. RET-005: exposición generada automáticamente por plantillas; preservar confidencialidad, separar evaluación privada del resultado público. Los pesos siguen provisionales. RET-001–006, OPT-001 y DEC-RET-001–003: ver RETROSPECTIVA_F2.md.
