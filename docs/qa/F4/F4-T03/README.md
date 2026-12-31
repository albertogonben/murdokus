# F4-T03 · Expediente manual de MIS-001

Entrega DEV sobre la rama local `f4`, base `1c824db`, dossier privado v0.3 y F4-T02 aceptada por el propietario. Contenido de referencia en castellano de España. El expediente incorpora 16 artefactos, 12 diálogos atribuidos, 30 acciones de investigación y dos acertijos instrumentales. Incluye la ficha inicial de relaciones conocidas y los seis paquetes espaciales del 9×9.

[Contenido del expediente](../../../../tests/fixtures/mis001_f4_t03.json) · [Prueba y visor DEV](../../../../tests/unit/mis001_f4_t03_test.gd) · [Realización espacial](../F4-T02/README.md)

## Custodia y procedencia

| Observación | Pieza consultable | Límite para la deducción |
| --- | --- | --- |
| Recogida, separación y cruce por salón | `TOMA` sincroniza la recogida con la entrada, la salida y el punto de devolución. La transcripción registra qué se ve en cada intervalo y qué parte queda fuera del encuadre. | Las manos y los objetos se vinculan a puestos. El registro no identifica a la persona por el rostro. |
| Continuidad de la otra entrega | `COPIA` documenta el tramo a terraza y su extremo. `NIC` aporta un recuerdo acotado a dos posiciones. | El relato no fija cuál de las dos casillas ocupaba Nicolás. La asignación depende de E04 y el trayecto se contrasta en E05. |
| Inventario anterior y vía del comedor | `VISITA` ancla la salida de Hugo. `HUG` atribuye a Hugo la constatación de la última visita. `UMBRAL` cubre el paso del comedor. | La cámara no mira dentro de la biblioteca. El inventario inicial conserva la naturaleza de testimonio y debe contrastarse como tal. |
| Marca y observación parcial | La superposición de `FOTO` o su cotejo ordinario identifica la marca. `MAR` describe lo que pudo ver; `UMBRAL` conserva la limitación del ángulo. | El encuadre explica la visibilidad de la cinta y la oclusión de la cara. La revisión de la puesta en escena sigue pendiente. |
| Declaración y contraste | `GAB` recoge el recorrido afirmado. `GAB2` sólo aparece tras presentar los registros pertinentes y conserva la afirmación anterior. | La reacción no certifica una mentira ni concede una confesión. Cruzar E04–E05 sigue siendo necesario para interpretar quién hizo cada recorrido. |

La prueba compara los puntos y los intervalos de las tres piezas con F4-T02. Para los registros tratados como tomas se entrega una **transcripción digital estructurada** con tiempo, zonas cubiertas y límites de observación. En el visor se consulta esa transcripción. La imagen en movimiento y la legibilidad del encuadre real requieren una puesta en escena posterior. El paquete evita anunciar la importancia de los álbumes en el programa o en las primeras respuestas sobre la fiesta.

## Acceso manual y controles

- La apertura muestra el programa. Las visitas, inspecciones, preguntas y dos ejercicios se habilitan por evidencias descubiertas. El expediente conserva las declaraciones atribuidas y no examina la corrección de las fichas, una acusación, el número de intentos ni una reacción emocional.
- Ruta de custodia sin acertijos: programa → preparativos → registros de salón y terraza; la entrada al hallazgo o el tema contextual con Marina permite consultar el respaldo del comedor. Las tomas de la búsqueda abren la visita de Hugo. Los objetos y la hoja de contactos permiten el cotejo de la marca. La entrevista de Nicolás aporta la ubicación aproximada de su puesto.
- El AC-01 reutiliza la superposición digital para leer la marca y la estación. También se obtiene mediante cotejo con los objetos inspeccionados. El AC-02 reutiliza la comparación para detectar los dos cambios del aviso. También se obtienen mediante contraste ordinario con Isabel. Saber quién recibió el aviso requiere su propia observación.
- Si se retira la toma de salón, el respaldo del comedor, la entrega de terraza o el inventario inicial, el banco DEV declara incompleto el paquete de custodia. Los dos ejercicios son opcionales, igual que la reacción posterior de Gabriel y las conversaciones sobre secretos secundarios.
- La prueba de alcance encuentra las 41 observaciones con o sin ejercicios. El visor recorre en headless una ruta de custodia por el hallazgo sin abrir el tema de Marina, y conserva la declaración anterior al presentar los registros a Gabriel.

## Reproducción

```powershell
$g = 'D:/Descargas/Godot_v4.8-stable_win64.exe/Godot_v4.8-stable_win64_console.exe'
$env:APPDATA = Join-Path (Get-Location) 'build/f4-t03/appdata'
$env:LOCALAPPDATA = Join-Path (Get-Location) 'build/f4-t03/localappdata'
New-Item -ItemType Directory -Force $env:APPDATA, $env:LOCALAPPDATA | Out-Null
./tests/check.ps1 -Godot $g
& $g --language es --script tests/unit/mis001_f4_t03_test.gd -- --viewer
```

Godot `4.8.stable.official.6b1d9928d`. Resultado: 194 comprobaciones F4-T03 y 46 del visor, 77 F4-T02 y 13 de su visor, 617 de regresión F3, control negativo esperado, arranque ES/EN y F2-RET 21/21. SHA-256 del contenido `CE3E7DF45162DCC854236AD810AB27B0DAD9E5C28270BEB1950F11CD1E575CBF`. Caso estático sin semilla. Tiempo humano y consumo de créditos sin medición.

El expediente y sus pruebas están bajo `tests/` y quedan fuera de las exportaciones. Esta entrega comprueba disponibilidad, procedencia y correspondencia temporal de las observaciones. La validación criminal, el fixture sellado y el contraste de la suficiencia de las pruebas, incluidas las omisiones con la evidencia alcanzable, corresponden a F4-T04.
