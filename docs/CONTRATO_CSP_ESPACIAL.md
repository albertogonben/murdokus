# CSP espacial conjunto de F3-T04

`PublicDeduction.solve(states, premises, max_nodes)` recibe estados públicos construidos a partir de fixtures validados de F3-T02/T03. Cada `State.new(fixture, included_board)` aporta un estado histórico y su escenario público. `included_board` vale `true` por defecto. Con `false`, el fixture aporta el instante, la geometría y el reparto de sospechosos para evaluar premisas sobre ese estado. La búsqueda permite coincidencias de casilla, fila y columna en esos estados y los omite de las proyecciones.

El conjunto debe incluir al menos un tablero, con IDs y ordinales de estado distintos. Los minutos se ordenan con los ordinales. Todos los estados comparten misión, versión, reparto, identidad y geometría del escenario. Las banderas de las casillas y las conexiones pueden cambiar entre instantes. El dominio inicial de cada sospechoso contiene las casillas ocupables de su estado. Las reglas de colocación de F3-T03 se aplican a cada tablero incluido.

## Premisas

Cada posición se referencia como `[id_estado, id_sospechoso]`. El llamador suministra proposiciones públicas ya justificadas. Una declaración atribuida requiere justificación antes de convertirse en premisa. Las restricciones se aplican en conjunción.

| `kind` | Campos adicionales | Interpretación |
| --- | --- | --- |
| `cells` | `position`, `cells` | Lista de casillas permitidas. Admite una posición fija o el conjunto público derivado de una habitación, zona, actividad o exclusión. |
| `pairs` | `from`, `to`, `pairs` | Lista de pares ordenados de IDs de casilla permitidos para las dos posiciones. Puede expresar una transición o relación espacial ya formalizada. |
| `distance` | `from`, `to`, `graph_state`, `minimum`, `maximum` | Intervalo inclusivo de distancias mínimas dirigidas en el grafo público citado. Los límites son enteros, con mínimo no negativo y `maximum = -1` para omitir el límite superior. Siempre exige que el destino sea alcanzable. |
| `route` | `from`, `to`, `graph_state`, `cells` | Recorrido documentado y ordenado de un mismo sospechoso, del estado anterior al posterior. Sus extremos fijan ambas posiciones. El grafo público citado debe permitir cada paso. Se admiten vueltas y un solo vértice para un recorrido de cero pasos. |

Una lista vacía de casillas permitidas o de pares representa una contradicción. Un recorrido vacío es una entrada inválida. El grafo citado debe representar los accesos aplicables a la premisa. Una ruta documentada puede superar la distancia mínima. El llamador aporta las condiciones temporales de movimiento que estén justificadas.

## Búsqueda y resultado

El solver propaga dominios y restricciones binarias en ambos sentidos, y usa `PublicBoardRules` para eliminar conflictos con las posiciones ya fijadas. Selecciona la variable con el menor dominio pendiente y desempata por ID de estado y sospechoso. Explora las casillas por ID. Los estados de contexto se resuelven cuando intervienen en el modelo, pero solo cuenta una vez cada proyección sobre los tableros incluidos.

| Resultado | Evidencia |
| --- | --- |
| `ZERO` | La búsqueda descarta todas las proyecciones. |
| `ONE` | Un testigo y descarte de toda segunda proyección. |
| `MULTIPLE` | Dos testigos con proyecciones distintas. |
| `INDETERMINATE` | Búsqueda incompleta o entrada inválida, con diagnóstico. Puede haber un testigo provisional. |

Cada testigo es un mapa `estado → sospechoso → casilla`. `visited_nodes` cuenta los nodos procesados, incluida la raíz. `max_nodes` limita esos nodos y excluye la preparación de premisas. Un presupuesto cero en una entrada válida devuelve `node_limit`. Las entradas inválidas se señalan antes de buscar. Solo `ONE` acredita unicidad espacial.

El alcance comprende posiciones espaciales y premisas unarias o binarias. La justificación de testimonios, la procedencia de evidencias, la identificación criminal y la integración jugable corresponden a sus etapas del plan. La comparación reproducible con el enumerador está en la [evidencia DEV](qa/F3/F3-T04/README.md).

## Escala 9×9 · F3-R04

El CSP consume el fixture público v3 mediante el mismo contrato. Una posición obligatoria corresponde a cada sospechoso de cada tablero incluido. La víctima opcional queda fuera de las variables y de los testigos. Los estados públicos sin tablero pueden intervenir en las premisas y quedan fuera de la proyección.

La propagación comprueba con las reglas públicas las posiciones ya fijadas y filtra los restantes dominios por las filas y columnas ocupadas. Los dominios parten de casillas ocupables de cada estado y solo se reducen. Durante cada resolución, las premisas de distancia reutilizan resultados BFS por origen y por instantánea de grafo, de modo que puertas abiertas y cerradas en estados distintos conservan distancias propias. El presupuesto sigue contando nodos de búsqueda. La medición de tiempo incluye la preparación de las premisas.

El contraste de 6, 8 y 10 tableros, incluidos casos con conflicto, ambigüedad, contexto y presupuesto agotado, se registra en la [evidencia DEV de F3-R04](qa/F3/F3-R04/README.md).
