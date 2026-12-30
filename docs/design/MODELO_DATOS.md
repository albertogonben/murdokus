# Modelo de datos del videojuego

> Baseline oficial F2-RET · aprobada por el propietario el 30/12/2026 · revisión documental del 27/12/2026; se conserva la procedencia de las versiones originales. No autoriza F3.
**F2-T05 · v0.1 · 25/12/2026 · Aprobado MD-01–08; copia reconciliada F2-T10**

Base normativa: GDD v0.5 (F2-RET), REGLAS_FUNCIONALES v0.3 (F2-RET), MIS-001 v0.2, ARQUITECTURA v0.2 y ACERTIJOS_DINAMICOS v0.1. F2-T04 y F2-T04.1 cerradas por aprobación expresa. La ratificación posterior prevalece sobre textos antiguos pendientes: todos los murdokus incluidos deben completarse según reglas públicas; los acertijos secundarios no son obligatorios para confirmar. No se exige acertar posiciones. Este documento define contratos conceptuales, no clases implementadas ni esquemas JSON ejecutables.

## 1. Convenciones y almacenamiento
Clases GDScript tipadas, objetos de dominio sin SceneTree, JSON UTF-8 declarativo y snapshots locales user://. No SQL ni backend. Las tablas siguientes son entidades lógicas, no tablas físicas. ID = cadena estable no localizada; Ref<T> = ID de entidad T; List<T> = colección ordenada; Set<T> = colección sin duplicados serializada en orden canónico; Map<K,V> = diccionario tipado conceptualmente; Int = entero; Bool = booleano; TextKey = clave localizada; ? = opcional. Campos obligatorios salvo ?. Las uniones etiquetadas se validan por discriminador; no diccionarios arbitrarios de efectos. Los IDs de catálogo son estables entre versiones compatibles; instancias únicas dentro de case_id, referencias cruzadas siempre del mismo caso salvo catálogo. Tiempos históricos en minutos enteros desde origen de misión; tiempos reales de guardado ISO 8601 UTC, nunca fuente de verdad histórica. Coordenadas de tablero enteras desde cero; coordenadas instrumentales normalizadas en enteros 0..10000 para evitar dependencia de píxeles. Enumeraciones cerradas por versión. Ausencia, desconocimiento y falso son distintos. Los rangos y cantidades de MIS-001 no son límites globales del motor.

## 2. Agregados y propiedad
| Agregado | Propietario | Mutabilidad |
|---|---|---|
| ContentCatalog | catálogo | solo nueva versión |
| HistoricalTruth | caso | sellado tras validación |
| CharacterKnowledge | caso/personaje | pasado inicial sellado; aprendizaje presente separado |
| InvestigationState | partida | transacciones |
| PlayerKnowledge | partida | descubrimientos y dossier |
| PlayerHypotheses | partida | editable hasta confirmar |
| CaseResult | partida | inmutable tras confirmar |
| CareerProfile | perfil | resultados idempotentes |

MissionDefinition 1:N CaseInstance; CaseInstance 1:1 HistoricalTruth, InvestigationState, PlayerKnowledge, PlayerHypotheses; 0:1 CaseResult. CareerProfile 1:N partidas. No compartir referencias mutables entre agregados; las proyecciones públicas son copias limitadas. La verdad privada puede residir en el guardado local, sin pretensión de DRM; nunca se entrega a UI, logs o ayudas antes de tiempo.

## 3. Catálogo de contenido
| Entidad | Atributos |
|---|---|
| MissionDefinition | id, version, title_key, synopsis_key, scenario_ref, character_refs, victim_ref, suspect_refs, motive_refs, method_refs, secret_template_refs, card_refs, puzzle_definition_refs, generation_policy_ref |
| ScenarioDefinition | id, version, width:Int, height:Int, room_refs, cell_refs, edge_refs, asset_ref |
| RoomDefinition | id, name_key, cell_ids, public_description_key |
| CellDefinition | id, row:Int, column:Int, room_id?, traversable:Bool, occupiable:Bool |
| EdgeDefinition | from_cell, to_cell, traversal_allowed:Bool, boundary_kind (open/wall/door) |
| CharacterDefinition | id, name, age:Int, biography_key, portrait_refs, trait_bases, trait_ranges, role_key |
| StructuralLinkDefinition | id, participant_a, participant_b, link_type, shared_history_key |
| MotiveDefinition / MethodDefinition | id, version, label_key, eligibility_predicates, incompatibility_refs |
| InterestTemplate / SecretTemplate | id, version, category, participant_roles, eligibility_predicates, narrative_keys |
| GenerationPolicy | id, version, historical_state_range, suspect_count, secret_count_range, difficulty_profiles, bounded_attempts, allowed_puzzle_refs |
| AssetDefinition | id, version, resource_path, locale?, kind, accessibility_key? |
| LocalizationEntry | key, locale (es/en), text, typed_placeholders |

Escenario 1:N habitaciones y celdas; una celda pertenece como máximo a una habitación; aristas ortogonales entre celdas transitables, sin duplicados; recorridos respetan conectividad. Personajes únicos; víctima no sospechosa. MIS-001: Alejandro víctima, ocho sospechosos, ocho zonas, 9×9 provisional; 6–10 murdokus orientativos; 4–8 secretos distintos; 15 vínculos estructurales. Las definiciones no contienen culpable fijo. Validar todas las referencias, claves localizadas y placeholders; no permitir rutas de recursos externas arbitrarias.

## 4. Caso y verdad histórica
| Entidad | Atributos |
|---|---|
| CaseInstance | id, mission_id, mission_version, configuration, requested_seed, effective_seed, generator_version, rng_version, content_manifest, schema_version, truth_hash, fallback_reason? |
| HistoricalTruth | case_id, character_instance_ids, state_ids, event_ids, fact_ids, crime_id, secret_ids, artifact_ids, board_definition_ids, puzzle_instance_ids |
| HistoricalState | id, ordinal:Int, minute:Int, label_key, placement_ids, victim_state_id |
| HistoricalPlacement | state_id, suspect_id, cell_id |
| VictimState | state_id, location_cell_id?, life_status (alive/dead), location_reason? |
| HistoricalEvent | id, type, start_minute, end_minute, participants, location_refs, causal_parent_ids, fact_ids |
| HistoricalRoute | id, character_id, from_state, to_state, ordered_cell_ids, event_refs |
| CrimeTruth | id, victim_id, culprit_id, time_state_id? / interval_ref?, location_cell_id, method_id, motive_id, causal_fact_ids, premeditated:Bool, discovery_event_id |
| HistoricalFact | id, predicate:Proposition, origin_event_ids, causal_fact_ids |

Cada estado tiene exactamente una posición por sospechoso, sin duplicar fila, columna o celda en estados representados por murdoku; para estados sin tablero no imponer restricciones artificiales de cuadrícula salvo coherencia espacial. La víctima real tiene registro privado separado, nunca ficha obligatoria ni aviso de ocupación oculto. La ficha hipotética opcional respeta exclusividad junto a sospechosos. Estado temporal estrictamente ordenado; eventos pueden solaparse si son compatibles. No estados intermedios ocultos necesarios para resolver; intervalo criminal delimitado por información obtenible. Distancia mínima BFS distinta de recorrido real documentado. CrimeTruth exactamente uno para MIS-001, culpable entre sospechosos, lugar del crimen independiente del hallazgo. Hechos y eventos con procedencia causal verificable, sin ciclos causales imposibles. Hash canónico incluye hechos, artefactos, instancias y parámetros privados sellados; excluir progreso presente. No regenerar verdad al cargar.

## 5. Personajes, relaciones e intereses
| Entidad | Atributos |
|---|---|
| CharacterInstance | id, definition_id, effective_traits, initial_interest_ids, initial_knowledge_ids |
| TraitVector | ambition, honesty, prudence, sociability, observation, memory, intelligence, loyalty, empathy, self_control, persuasion, curiosity: Int 0..100 |
| RelationshipInitial | from_id, to_id, structural_link_ids, shared_past_event_ids, initial_dimensions |
| RelationshipDimensions | affection, shared_interest: Int -100..100; trust, respect, dependence, rivalry, fear: Int 0..100 |
| CharacterDynamicState | character_id, emotions, current_goal_ids, relationship_deltas, learned_knowledge_ids, commitments, reaction_history |
| InterestInstance | id, character_id, template_id, initial_priority, role (primary/secondary), source_fact_ids |
| InterestProgress | interest_id, current_priority, status, last_change_event_id |
| SecretInstance | id, template_id, direct_participant_ids, fact_ids, historical_origin_event_id |
| SecretKnowledge | secret_id, character_id, knowledge_record_ids |

Rasgos efectivos estables, desviación máxima ±25 respecto a base y rango particular más estrecho si definido; no rasgo de culpabilidad. Relaciones dirigidas sin autorrelación; 72 pares posibles para nueve personajes; dimensiones dinámicas acotadas, cambios justificados. Un interés principal y 1–3 secundarios por personaje según configuración aprobada; prioridades presentes variables. Máximo dos secretos por participación directa de cada personaje, sin límite de conocimiento ajeno; un secreto compartido cuenta una vez en el total y una por participante. Separar conocimiento de participación. Víctima no actúa en presente. Emociones, fórmulas de utilidad y escalas concretas pendientes T06.

## 6. Proposiciones, conocimiento y evidencias
Proposition = unión etiquetada con kind, typed_arguments, temporal_scope, polarity. Tipos iniciales: at_cell(character,state,cell), in_room(character,state,room), not_at, distance(character,stateA,stateB,metric,operator,value/range), direction, route_contains, event_before, event_during, participated, possesses, document_field, knows, secret_participation, crime_field. Operadores eq/ne/lt/le/gt/ge/between; métrica shortest_path o actual_route. No adyacencia directa entre sospechosos como pista. Referencias y unidades validadas por tipo. Un texto localizado nunca sustituye a la proposición formal. Una afirmación puede ser falsa.

| Entidad | Atributos |
|---|---|
| KnowledgeRecord | id, owner_character_id, proposition, source_kind, source_refs, acquired_at, perception_context, confidence_private?, interpretation_kind |
| Testimony | id, speaker_id, topic_id, assertion_ids, knowledge_source_ids, private_explanation_kind, private_cause_refs, issued_revision |
| Assertion | id, proposition, wording_key, wording_parameters, source_evidence_id |
| EvidenceDefinition | id, kind (material/testimony/document/card/puzzle), public_title_key, assertion_ids, artifact_refs, source_refs_private, discovery_conditions |
| EvidenceDiscovery | evidence_id, discovered_revision, acquisition_event_id, public_source_refs |
| EvidenceLink | id, from_evidence_id, to_evidence_id, relation (supports/contradicts/context), author (player/system), note? |
| PlayerKnowledge | discovered_evidence_ids, accessible_artifact_ids, known_topic_ids, unlocked_tool_ids, dossier_notes, evidence_links |

KnowledgeRecord puede representar percepción, memoria, rumor, inferencia o aprendizaje; distinguir información conocida de realidad. Procedencia por percepción/evento/comunicación anterior; no omnisciencia ni conocimiento por ser culpable salvo vivencia justificada. Testimonio repetido estable salvo cambio causal documentado; clasificación privada verdadero/incompleto/error/mentira/rumor/interpretación no se proyecta. Comparación pública detecta incompatibilidad de proposiciones, no determina quién miente. Una evidencia puede contener varias afirmaciones; descubrimiento único por ID, múltiples rutas registrables. El validador independiente debe demostrar resolución con evidencias accesibles y justificación de testimonios falsos, no con etiquetas privadas.

## 7. Murdokus e hipótesis
| Entidad | Atributos |
|---|---|
| BoardDefinition | id, state_id, scenario_id, suspect_ids, public_rule_version, access_condition_id |
| BoardHypothesis | board_id, assignments:Map<suspect_id,cell_id>, victim_hypothesis?, revision |
| VictimHypothesis | location_cell_id?, life_status (alive/dead/unknown) |
| PlayerHypotheses | board_hypotheses, crime_hypothesis, secondary_hypotheses, notes |
| CrimeHypothesis | culprit_id?, time_state_or_interval?, location_cell_id?, method_id?, motive_id? |
| SecondaryHypothesis | id, proposition, supporting_evidence_ids, note? |

Estado histórico 0:1 tablero en modelo inicial; número de tableros variable, no uno obligatorio por estado. Completo = todos los sospechosos asignados a celdas válidas sin duplicar fila/columna/celda; no significa correcto. Hipótesis de víctima opcional; si se coloca, debe respetar exclusividad de celda, fila y columna con sospechosos. Retirar libremente; no cuenta para completitud ni penalización. Guardar borradores incompletos; rechazar solo violaciones públicas al confirmar tablero. No consultar verdad para avisos, desbloqueos ni ayudas. Los tableros incluidos deben estar completos antes de confirmar veredicto; no exigir reconstrucción de estados sin tablero. La unicidad se prueba conjuntamente sobre posiciones exigidas y resultado criminal, no sobre detalles irrelevantes.

## 8. Artefactos y acertijos dinámicos
Separar artefacto histórico, plantilla de interacción, instancia sellada, progreso y resultado. Un documento puede existir sin acertijo y participar en varias pruebas; una prueba puede abarcar varios estados o ninguno directamente. AC-20 es infraestructura, no instancia autónoma.

| Entidad | Atributos |
|---|---|
| ArtifactInstance | id, kind, historical_origin_event_id, owner_id?, location_ref?, content_version, localized_layout_refs, source_fact_ids_private, layers, access_condition_id |
| ArtifactLayer | id, asset_ref?, text_key?, typed_parameters, bounds, visibility_policy, render_order |
| ToolDefinition | id, version, mechanic_capabilities, asset_ref, accessibility_key |
| PuzzleDefinition | id (AC-xx), version, mechanic, parameter_schema_version, eligibility_predicates, interaction_contract_version, supported_artifact_kinds, hint_template_refs |
| PuzzleInstance | id, definition_id, definition_version, source_fact_ids, artifact_ids, tool_ids, related_state_ids, parameters:TaggedUnion, access_condition_id, private_solution:TaggedUnion, output_evidence_ids, seed_label, essential_output_refs |
| PuzzleProgress | instance_id, revision, status (not_started/in_progress/resolved), transforms, selections, revealed_regions, applied_result_id? |
| PuzzleResult | id, instance_id, output_evidence_ids, event_id, resolved_revision |
| PuzzlePublicView | instance_id, visible_artifact_views, permitted_actions, public_progress, discovered_hint_ids |

PuzzleDefinition 1:N instancias; instancia 1:N artefactos, 0:N herramientas, 0:N estados, 1:N evidencias de salida; progreso 0:1 y resultado 0:1 por partida/instancia. Esencialidad pertenece al hecho/ruta, no obliga a completar una prueba concreta para emitir veredicto. Resultados instrumentales observables se confirman inmediatamente; interpretaciones y culpabilidad no. No enviar private_solution, capas aún ocultas ni source_fact_ids privados a presentación. El render de revelación se compone desde proyección autorizada por región; no enviar textura completa oculta antes de revelar. Herramientas y pistas de uso accesibles; tolerancia y alternativa táctil/teclado sin precisión fina. No exigir secuencia exacta de gestos si estados finales equivalentes. No modificar historia ni crear nuevos delitos.

### 8.1 Contratos parametrizados iniciales
| Mecánica | Parámetros de instancia | Solución privada | Progreso |
|---|---|---|---|
| AC-01 superposición | base_id, mask_id, allowed_rotations, alignment_marks, windows, locale_layout_version, tolerance | accepted_transform_set, expected_visible_regions, output_ids | translation, rotation, aligned_regions |
| AC-02 comparación | left_id, right_id, field_ids, selectable_regions, comparison_mode | objective_difference_ids, distractor_ids | selected_field_ids |
| AC-05 presión | artifact_id, tool_id, region_grid, coverage_threshold, accessible_selection_mode | required_regions, output_ids | covered_region_ids |
| AC-04 revelación futura | artifact_id, filter_tool_id, compatible_channel, regions | revealable_regions | revealed_regions |

AC-01 validar ventanas y lecturas alternativas en ES/EN; tolerancia en coordenadas normalizadas, no píxeles. AC-02 diferencias objetivas no equivalen a autoría o fraude; no confirmar inferencias. AC-05 cobertura discreta, no fuerza del gesto; restaurar progreso parcial. Los umbrales concretos son configurables y se calibran F3. AC-03/14 piezas; AC-06/16 comparación; AC-07/09/17 capas; AC-08/11/12/13 transformaciones; AC-10 respuesta; AC-15 secuencia; AC-18 recorrido; AC-19 asociación: reservar discriminadores, no fijar esquemas detallados hasta prototipo correspondiente. Variabilidad de contenido, configuración, descubrimiento y encadenamiento.

## 9. Acceso y dependencias
| Entidad | Atributos |
|---|---|
| AccessCondition | id, expression:ConditionTree |
| ConditionTree | kind (all/any/atom), children o atom tipado |
| CapabilityAtom | kind (evidence_discovered/artifact_accessible/tool_available/topic_unlocked/board_complete/puzzle_resolved/social_condition), target_ref, public_parameters |
| AcquisitionRoute | id, prerequisite_condition_id, action_kind, target_id, grants, cost_policy_ref |
| EssentialRequirement | id, target_fact_or_deduction_ref, acceptable_route_ids, justification_refs |
| ValidationReport | candidate_id, validator_version, status (valid/invalid/inconclusive), diagnostic_codes, private_witness_refs |

AND/OR expresa alternativas reales; las rutas pueden compartir recursos. No condición board_correct ni hypothesis_true. Las condiciones sociales requieren modelo de transición, no simple booleano permanente. Calcular cierre abstracto desde capacidades iniciales y verificar que cada requisito esencial es alcanzable; ciclos con entrada pueden ser válidos, ciclos bloqueantes no. El cierre abstracto no demuestra por sí solo compatibilidad temporal/social: T06 define abstracción finita y recuperación. Revalidar cartas y efectos que restringen accesos; proteger al menos una vía viable, no garantizar éxito ante toda decisión del jugador. Un veredicto parcial sigue disponible al completar tableros aunque no se hayan resuelto acertijos secundarios.

## 10. Investigación, diálogo, cartas y comandos
| Entidad | Atributos |
|---|---|
| InvestigationState | case_id, revision, action_count, phase, accessible_board_ids, character_dynamic_states, interview_sessions, card_instances, puzzle_progress, applied_effect_ids, rng_stream_states |
| InterviewSession | id, character_id, strategy (cordial/analytical/empathic/confrontational), opened_revision, intervention_count, status, exchange_ids |
| DialogueExchange | id, session_id, topic_id, player_action_kind, presented_evidence_ids, testimony_ids, reaction_id, causal_change_refs |
| TopicDefinition | id, text_key, access_condition_id, compatible_character_refs |
| Commitment | id, parties, subject_ref, visibility, status, created_event_id |
| CardDefinition | id, version, trigger_predicates, visibility, option_definitions, effect_specs |
| CardInstance | id, definition_id, trigger_event_id, status, chosen_option_id?, applied_effect_ids |
| InvestigationEvent | id, revision, kind, actor_ref?, target_refs, public_payload, private_cause_refs? |
| CommandEnvelope | command_id, case_id, expected_revision, kind, typed_payload |
| CommandReceipt | command_id, payload_digest, resulting_revision, status, effect_ids |
| HintUsage | id, target_kind, target_id, level (1/2/3), discovered_evidence_refs, revision |

Acciones ilimitadas, contador no presupuesto; costes provisionales 1 entrevista/inspección/contraste, 2 reunión/comprobación compleja, 0 navegación/lectura/hipótesis/ayudas. Manipulación interna gratuita propuesta pendiente de calibración. Intervenciones por sesión limitadas, sesiones ilimitadas. Cartas no repetibles por instancia; visibilidad pública/privada/oculta; efectos tipados sobre presente, nunca verdad histórica. Comandos ApplyPuzzleAction y RevealPuzzleEvidence junto a Inspect, StartInterview, AskQuestion, PresentEvidence, CompareStatements, ChooseCardOption, SetHypothesis, RequestHint, PrepareVerdict, ConfirmVerdict, UnlockBoard. Transacción: validar revisión y acceso, construir candidato, comprobar invariantes, publicar y registrar recibo. Reintento mismo ID/payload no duplica costes ni resultados; ID reutilizado con payload distinto rechazado. No efectos en comandos rechazados. Ayudas solo evidencias descubiertas, penalización moderada acotada pendiente.

## 11. Veredicto, revelación y carrera
| Entidad | Atributos |
|---|---|
| VerdictSubmission | id, case_id, confirmed_revision, crime_hypothesis_snapshot, board_hypothesis_snapshots, discovered_evidence_snapshot_ids, public_disclosure_ids, no_accusation:Bool |
| CaseResult | id, submission_id, outcome (complete/partial/insufficient/wrong/unresolved), dimension_scores, automatic_evidence_support_refs, score_policy_version, total_score, private_reveal_ref |
| RevealProjection | result_id, chronology, position_comparisons, crime_explanation, undiscovered_secrets, evidence_explanations |
| PublicDisclosure | id, authorized_assertion_ids, audience_ids, communicated_revision |
| Epilogue | result_id, public_disclosure_ids, reaction_refs, localized_text_keys |
| ScorePolicy | id, version, dimension_weights, thresholds, hint_penalty_policy, efficiency_policy |
| CareerProfile | id, revision, reputation, unlocked_mission_ids, applied_result_ids, statistics |
| CareerResultEntry | result_id, case_id, mission_id, effective_seed, outcome, score, reputation_delta |

Una confirmación irreversible por partida; permitir campos desconocidos y no acusación. Resolución exige culpable correcto y respaldo suficiente de evidencias descubiertas, evaluado automáticamente al confirmar, independiente de puntuación. No exigir redacción ni selección manual. Dimensiones: veredicto, posiciones, evidencias, secundarios (incluye acertijos), conducta, eficiencia; pesos iniciales MOT-08 (40/25/15/10/5/5), suma 100, sin premio de eficiencia por acusación infundada. No penalizar pruebas inexistentes; tratamiento de acertijos opcionales y denominadores según MOTORES.md §9, calibración pendiente. Revelación privada completa solo tras confirmar; epílogo y NPC usan exclusivamente información comunicada o conocida. Carrera aplica cada result_id una vez, incluso tras recuperación; semillas repetidas son partidas distintas. Reputación no cambia verdad histórica de semilla explícita.

## 12. Persistencia y versionado
SaveEnvelope {schema_version, save_id, slot_id, profile_id, revision, created_at, saved_at, content_manifest, generator_version, rng_version, payload, checksum}. Payload incluye CaseInstance, HistoricalTruth completo, conocimiento inicial, estado presente, hipótesis, progreso instrumental, resultados y recibos, RNG por subflujo y versión de políticas. Perfil separado con reconciliación por result_id. Múltiples partidas, guardado manual y automático, copia anterior válida. Escribir candidato temporal, cerrar, releer, verificar esquema/checksum/referencias, preservar copia anterior, promover y verificar. Recuperación ante corrupción; versión futura protegida, no sobrescribir; migraciones sobre copia con validación y rollback. No asumir atomicidad universal de rename. Autosave tras transacciones relevantes y suspensión Android cuando posible. Checksum detecta corrupción, no protege de manipulación deliberada.

Versiones independientes: schema_version (formato), mission_version, content_manifest (IDs/versiones/hash), generator_version, rng_version, puzzle_definition_version, interaction_contract_version, score_policy_version. Semilla como cadena hexadecimal de longitud fijada por contrato PRNG futuro, evitar pérdida de precisión JSON. Orden canónico, subflujos por etiqueta estable, sin dependencia de orden de diccionario ni reloj. Semilla explícita independiente de historial; registrar requested/effective y motivo de fallback. Política de fallback y PRNG inicial según MOTORES.md §10; implementación y vectores pendientes. Guardado antiguo conserva verdad y parámetros, no regenera por actualización; conservar lectores/recursos compatibles o informar incompatibilidad sin destruir datos.

## 13. Ejemplos JSON ilustrativos (fragmentos, no caso válido completo)
No fijan historia, culpable, plano ni parámetros finales de MIS-001.

```json
{"id":"state-03","ordinal":3,"minute":90,"label_key":"example.state03","placement_ids":["placement-03-02"],"victim_state_id":"victim-03"}
```
```json
{"id":"assert-01","proposition":{"kind":"in_room","character_id":"CH-002","state_id":"state-03","room_id":"library","polarity":true},"wording_key":"example.testimony","source_evidence_id":"ev-01"}
```
La afirmación anterior no certifica que Adrián estuviera allí.

```json
{"id":"puzzle-01","definition_id":"AC-01","definition_version":"1","source_fact_ids":["fact-letter"],"artifact_ids":["letter-01","mask-01"],"tool_ids":[],"related_state_ids":["state-03"],"parameters":{"kind":"overlay","base_id":"letter-01","mask_id":"mask-01","allowed_rotations":[0,180],"tolerance":150,"locale_layout_version":"1"},"access_condition_id":"access-01","private_solution":{"kind":"overlay","accepted_transform_set":[{"x":0,"y":0,"rotation":0}],"expected_visible_regions":["region-02"]},"output_evidence_ids":["ev-letter"],"seed_label":"puzzle-01","essential_output_refs":[]}
```
```json
{"instance_id":"puzzle-01","revision":12,"status":"in_progress","transforms":{"mask-01":{"x":120,"y":80,"rotation":0}},"selections":[],"revealed_regions":[]}
```
```json
{"id":"access-01","expression":{"kind":"all","children":[{"kind":"atom","atom":{"kind":"artifact_accessible","target_ref":"letter-01"}},{"kind":"any","children":[{"kind":"atom","atom":{"kind":"artifact_accessible","target_ref":"mask-01"}},{"kind":"atom","atom":{"kind":"evidence_discovered","target_ref":"ev-mask-location"}}]}]}}
```
La segunda alternativa solo es válida si existe acción que entrega la máscara antes de manipular; en una instancia real se recomienda separar acceso a la pantalla de disponibilidad de piezas. No confundir pista de localización con posesión. Ejemplos parciales no pasan validador de referencias completo.

## 14. Validación y trazabilidad
| Control | Reglas / fase |
|---|---|
| Referencias, tipos, rangos, cardinalidades, localización | RF-APP, RF-MIS / F3 |
| Verdad sellada, rutas y posiciones compatibles | RF-GEN, RF-ESP / F3–F7 |
| Unicidad pública sin etiquetas privadas | RF-PIS, RF-VAL / F3–F7 |
| Tercer secreto directo rechazado; conocimiento ajeno permitido | RF-SEC, OBS-003 / F6 |
| Plantillas parametrizadas y artefactos justificados | RF-AC-001–003 / F3–F7 |
| Revelación instrumental sin validar culpabilidad | RF-AC-004 / F3–F5 |
| Dependencias, cartas y rutas esenciales | RF-AC-005, RF-SEC / F5–F8 |
| Accesibilidad táctil, tolerancia y ES/EN | RF-AC-006–007 / F3–F9 |
| Progreso restaurable y efectos idempotentes | RF-AC-008 / F3–F5 |
| Veredicto parcial sin acertijos secundarios, tableros completos | RF-VER, ratificación F2-T04.1 / F5 |
| Guardado interrumpido, versiones futuras, carrera idempotente | RF-APP, RF-VER / F5–F8 |
| Determinismo Windows/Android y ejecución offline | RF-GEN, RF-APP / F7–F10 |

Pruebas negativas: referencia inexistente, celda duplicada, víctima como sospechoso, hecho sin procedencia, mentira sin causa, acceso dependiente de exactitud oculta, máscara que revela texto alternativo, artefacto ilegible, carta que elimina última ruta, resultado repetido, guardado corrupto, proyección con solución privada. Comparar proyecciones públicas de verdades distintas compatibles con igual conocimiento. Timeout de solver = inconcluso, nunca unicidad demostrada. Prototipos F3 de superposición, comparación y presión; F4 historia manual; F7 generación conjunta. No se ha ejecutado ninguna prueba ni creado código.

## 15. Decisiones propuestas y pendientes
MD-01 IDs estables y agregados separados; MD-02 JSON versionado y clases tipadas; MD-03 coordenadas normalizadas enteras; MD-04 un tablero como máximo por estado inicialmente; MD-05 condiciones AND/OR tipadas y rutas explícitas; MD-06 resultados instrumentales idempotentes y proyección restringida; MD-07 semillas como cadenas; MD-08 puntuación versionada. Ratificados en revisión T05. Pendientes T06: semántica formal completa, PRNG, algoritmos de generación, utilidad social, abstracción de accesibilidad, puntuación, costes y fallback. T07: interacción táctil y alternativas; T08: matriz QA; T09: entregas y estimaciones; T10: reconciliar encabezados y textos históricos de documentos aprobados. No ampliar catálogo implementado ni fijar culpable, plano, cantidad de acertijos o duración. El modelo es una especificación lógica inicial; esquemas JSON completos, clases y pruebas se desarrollarán incrementalmente.

## 16. Seguimiento
F2-T01, T02, T03, T04 y T04.1: cerradas por aprobación. F2-T05: elaborado, pendiente de revisión y aprobación. F2-T06 a T10: pendientes. No se modifican los archivos fuente aprobados en esta tarea.


## Actualización por retrospectiva · 27/12/2026
RET-002: celdas con coordenadas 0..8 en configuración inicial 9×9; aristas de pared impasables, sin consumir celda. RET-003: KnowledgeRecord de presencia recíproca por habitación/estado histórico; separar presencia de percepción de actividad y declaración. RET-004: ToolDefinition representa herramientas virtuales, nunca insumos físicos. OPT-001: contrato candidato GenerationDiagnostic {seed, configuration_fingerprint, content_version, generator_version, rng_version, stage, reason_code, status (proven_incompatible/budget_exhausted/indeterminate), constraint_refs}; caché de rechazo únicamente para incompatibilidad demostrada y clave íntegra coincidente. Esquema concreto y política de invalidación pendientes de TECH/prototipado. No exponer diagnósticos privados en UI.
