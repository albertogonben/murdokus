# Validación DEV · MIS-001 v0.5

Rama local f4, base 1c824db. Candidata sellada con manifiesto SHA-256 `3FA02E9DE623F7F5233E2ED79CB5742CC7A55AD531EF43AACE5A917A31F45DD8`. La extracción del expediente, la historia privada y el sello se entregan en esta carpeta. No se usaron cámaras, fotografías, grabaciones ni cinemáticas como fuentes de investigación.

## Respuesta a la revisión v0.4

| Incidencias | Cambio | Comprobación o límite |
| --- | --- | --- |
| INC-01, INC-02, INC-03 | Marina ve el gesto y llama a Teresa en el acto. Teresa sólo llega a ver la caída. El parte de las 20:48 recoge el auxilio inmediato. Las observaciones de los vanos proceden de tareas normales del brindis y de abrir paso cuando piden ayuda. Hugo reconoce a Gabriel como presente en el salón al despejarlo. Marina atribuye la cinta al cruce sin identificar a la persona. | Los puntos de vista son compatibles en planta, la custodia conserva sus dos accesos y la retirada de cobertura reabre alternativas. Se mantiene la diferencia entre reconocer una presencia y atribuirle una acción observada. La credibilidad de las conductas y las entrevistas queda para lectura independiente. |
| INC-04, INC-05 | E01 contrasta el encargo de Hugo. E02 vincula acceso previo al conocimiento de la marca. E03 contrasta la procedencia del rumor. E04 atribuye la recogida. E05 decide si la declaración de Marina sobre el gesto es compatible con su vista. E06 decide si la primera observación de la marca pudo ser directa. | Hugo y Adrián tienen conjuntos de casillas en E01 y E03. Las deducciones objetivo salen de combinar colocaciones y datos del expediente. Omitir cada corte permite un contraejemplo que cambia su aportación. |
| INC-06 | El programa presenta el avisador de voz como parte de la finca. La mesa de servicio pregunta por el apellido de Rosa Herrero, de las primeras rutas, y Beatriz responde en directo. E4 y B7 comparten canal. El puesto de terraza carece de pulsador. | Con el original en E4, Beatriz queda en B7 y Nicolás en C5. Al quitar el dato del avisador reaparece el segundo testigo de QA. La entrega de la copia sigue teniendo su propio intervalo. |
| INC-07 | Se incorporan cinco restricciones de movimiento visibles entre los seis cortes. | Quitar cualquiera por separado devuelve más de una colocación. Se mantienen independientes del acierto de las hipótesis del jugador. |
| INC-08 | Se distinguen el instante privado 20:46:54 y el intervalo público desde el doble aviso de las 20:46 inclusive hasta el de las 20:47 exclusive. | El cotejo privado verifica que el instante está dentro del intervalo público. El modelo manual acepta el intervalo como prueba. El veredicto jugable corresponde a una fase posterior. |
| Rutas y diálogos | Se abre la biblioteca desde el programa, se puede hablar con Hugo antes de cotejar su visita y la carpeta de facturas permite descubrir la comisión sin pasar por Isabel. Se revisan la voz de los personajes y sus reacciones al auxilio. | El visor permite comprobar esas rutas. Las 52 observaciones son alcanzables sin acertijos. Las dos pruebas instrumentales conservan alternativas ordinarias. |

## Restricciones jugables de movimiento

| Enlace | Fuente de la restricción | Qué elimina |
| --- | --- | --- |
| M12 · E01 → E02 | Adrián siguió el seto hasta la verja sin salir del jardín. | El apoyo equivalente de la terraza. |
| M23 · E02 → E03 | Isabel llevó las listas al norte por la misma tira del despacho. | El soporte alternativo fuera de ese recorrido. |
| M34 · E03 → E04 | El último cruce de Marina fue H4→H3, del vestíbulo al comedor. | El puesto de atención de cocina. |
| M45 · E04 → E05 | El último cruce de Hugo hacia las menciones fue G5→F5, del vestíbulo al salón. | El puesto alternativo que lo deja en el vestíbulo. |
| M56 · E05 → E06 | Isabel avanzó dos tramos de la tira de listas hacia el norte, sin cambiar de tira. | La posición de otra columna. |

## Controles de omisión

Cada alternativa cambia una deducción narrativa y conserva el resto de las observaciones accesibles, incluidas las restricciones de movimiento aplicables.

| Corte | Deducción comprobada | Contraejemplo al omitir |
| --- | --- | --- |
| E01 | Identidad de quien recibe el encargo en H4. | Isabel puede ocupar H4 en lugar de Hugo. |
| E02 | Vínculo de Gabriel con el extremo A1 y la posibilidad de reconocer la cinta. | Gabriel puede ocupar A3, sin acceso al extremo atribuido. |
| E03 | Acceso directo de Adrián al anuncio. | A2 lo sitúa fuera del salón. |
| E04 | Identidad de quien recoge el original. | Beatriz puede recogerlo en E4 y responder después desde ese pulsador. |
| E05 | Posibilidad de ver el gesto dirigido desde el puesto de Marina. | Desde G1 puede describir la cinta, sin ver el gesto. La caída descrita por Teresa sigue disponible. |
| E06 | Posibilidad de observar la cara oeste de la pieza antes del primer movimiento. | Desde F3, Marina queda al lado opuesto de la marca. |

## Resultado reproducido

La solución espacial completa contiene 48 posiciones. El comprobador DEV obtiene una única explicación criminal y confirma la custodia. Al retirar cobertura, la observación directa del gesto o el nexo con la lesión reaparecen alternativas. Pasaron 113 controles públicos de F4-T04 y 116 al comparar al final con la referencia privada. También pasaron 248 controles F4-T03, 60 de su visor, 81 F4-T02, 13 de su visor, 617 de F3 y F2-RET 21/21. La puerta `--require-unique` devuelve código 0. Godot 4.8 estable en Windows. Candidata manual estática, sin semilla. Tiempo humano y consumo de créditos sin medición.

Quedan para revisión independiente la lectura de la reacción, los campos de visión, la naturalidad de las tareas y el interés de cada reconstrucción. Las pruebas DEV no sustituyen esa revisión. F5 no se ha iniciado.
