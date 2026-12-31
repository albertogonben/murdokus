# F4-T02 · Realización espacial de MIS-001

Entrega DEV sobre la rama local `f4`, base `1c824db` y dossier privado v0.3. Usa el escenario 9×9 de F3-R03 y los contratos de tablero, grafo y deducción existentes. Prepara seis tableros con borradores editables y fichas de víctima opcionales. La geometría es común a los seis cortes. El fixture y el visor viven bajo `tests/`, excluido de las exportaciones.

[Fixture y procedencia por pista](../../../../tests/fixtures/mis001_f4_t02.json) · [Prueba y visor DEV](../../../../tests/unit/mis001_f4_t02_test.gd) · [Plano F3-R03](../../F3/F3-R03/README.md)

## Resultados

| Control | Resultado DEV |
| --- | --- |
| Conjunto E01–E06 | Una proyección de 48 posiciones exigidas en 11 nodos. Las seis pasan las reglas de celda, fila y columna sin ficha de víctima. En cada tablero existe una casilla libre para los tres estados hipotéticos de esa ficha. |
| OBS-01, omisiones | Con toda la evidencia, forzar cada alternativa espacial devuelve `ZERO`. Al retirar el bloque espacial del corte correspondiente y su relación temporal cuando la usa, cada alternativa devuelve `MULTIPLE`. Se conservan las demás premisas del fixture. |
| Cruce E04–E05 | Sin la relación entre recorridos o sin el ancla de identidad quedan dos asignaciones. Anclar el destino en E05 recupera la misma recogida en E04. |
| OBS-02, custodia | El grafo conserva los dos accesos bidireccionales de la biblioteca. Los recorridos de los portadores son transitables y los puestos de recogida están a dos pasos entre sí. Las observaciones de continuidad y control de accesos son necesarias para acotar un único portador de salida. Sin el tramo de salón, el inventario inicial o la observación del comedor, reaparece una alternativa en el modelo de custodia. |
| OBS-03, visión | Tres muestras del mismo paso dan un segmento libre entre Marina y la cinta y un segmento interceptado por la jamba entre Marina y el rostro. Se comprueba contra las paredes del fixture. |
| OBS-04, ritmo | Se mantienen seis cortes, de 18:00 a 20:53. El tramo entre las 19:00 y las 20:44 conserva los acontecimientos documentados del dossier. La utilidad de un séptimo corte queda abierta a la evaluación de la candidata. |
| OBS-05, presentación | La ficha técnica distingue el detalle recuperable en investigación de la presentación de los objetos en la celebración. La puesta en escena y los diálogos quedan para F4-T03. |

### Aportaciones sometidas a omisión

| Corte | Deducción comprobada | Alternativa ejercitada |
| --- | --- | --- |
| E01 | Distinguir el puesto de entrada del lateral en la cadena de entrega inicial. | I6 en vez de I5. |
| E02 | Situar el extremo del encuadre que permite vincular el objeto con su puesto de origen. | A3 en vez de A1. |
| E03 | Distinguir dónde se encontraba el oyente directo durante el anuncio. | A2 en vez de D4. |
| E04 | Vincular el portador con uno de los dos puestos de recogida. | D5 en vez de E4. |
| E05 | Distinguir cuál de los dos trayectos permite interpretar el paso observado. | C5 en vez de E4. |
| E06 | Distinguir el punto de devolución en el salón al reconstruir el hallazgo. | D4 en vez de E4. |

Los controles actúan sobre la compilación espacial. Las referencias P1–P6 indican cómo deberá poder obtenerse cada observación. En F4-T03 se debe preservar la diferencia entre una observación parcial y la conclusión que el jugador obtiene al colocar las fichas. En F4-T04 se volverán a ejecutar las omisiones a partir de las evidencias alcanzables, incluidas las vías alternativas. Si una entrevista, inspección o diálogo entrega directamente la misma conclusión, la prueba de ese corte falla aunque el control del CSP haya pasado.

### Cobertura de la custodia y punto de vista

El caso fija el inicio de la recogida a las 20:44. Los desplazamientos entre E4 y E3 y entre D5 y C5 siguen las aristas del escenario. Se distinguen cuatro tramos observables:

1. Una toma fija de preparación enlaza los dos puestos y el gesto de recogida con la entrada hacia la biblioteca. Antes del primer cruce, el inventario visual tras la salida de Hugo deja constancia de quién queda en el interior.
2. La copia sigue el tramo D5–C5. La recepción de terraza confirma el destino y sirve de comprobación de la separación de trayectos.
3. Durante la estancia, la cobertura de E3–E4 y F2–G2 debe justificar que no entra ni sale una tercera persona. Los controles dejan abierta la posibilidad de contacto interior con el residente. Su presencia al hallazgo y la secuencia de cruces son las que excluyen que sea el portador de salida.
4. La salida registrada a las 20:47 conecta el rasgo visible con el punto de devolución sin perder de vista el objeto. Un hueco de cobertura vuelve a abrir la hipótesis de intercambio.

El modelo fija una toma general de salón que encuadra los objetos y el paso, una observación de Marina desde el comedor y una constancia de recepción en terraza. Las referencias temporales se sincronizan con el aviso de preparación. Cada fuente tiene un conjunto de puntos y un intervalo definido en el fixture. F4-T03 tendrá que materializar estas fuentes y su acceso sin regalar identidades ni sustituir la reconstrucción. La prueba DEV acepta esas observaciones como proposiciones y comprueba su consecuencia espacial. La constatación de que el conjunto público descarta todas las alternativas criminales corresponde a F4-T04.

En la vista de Marina, el portador cruza de E3 a E4 hacia el este, junto al borde sur del vano. Lleva el álbum al costado izquierdo, desplazado hacia el norte respecto del rostro. Desde G2 se ven la cinta y el movimiento a través de F2–G2 y del umbral del salón. Al mismo tiempo la visual hacia el rostro choca con la jamba de comedor. Las coordenadas de las tres muestras están en `observations.library.visibility`. La revisión visual deberá confirmar que la posición se entiende y que no se identifica a la persona por el resto de la silueta, la ropa u otro rasgo de la puesta en escena.

## Reproducción

Desde la raíz del repositorio, en Windows con Godot `4.8.stable.official.6b1d9928d`. Los perfiles locales se sitúan en `build/`.

```powershell
$g = 'D:/Descargas/Godot_v4.8-stable_win64.exe/Godot_v4.8-stable_win64_console.exe'
$env:APPDATA = Join-Path (Get-Location) 'build/f4-t02/appdata'
$env:LOCALAPPDATA = Join-Path (Get-Location) 'build/f4-t02/localappdata'
New-Item -ItemType Directory -Force $env:APPDATA, $env:LOCALAPPDATA | Out-Null
./tests/check.ps1 -Godot $g
& $g --language es --script tests/unit/mis001_f4_t02_test.gd -- --viewer
```

La suite pasó con 617 comprobaciones F3, 77 F4-T02 y 13 del visor, incluido el selector de los seis cortes. Arranques ES/EN, control negativo esperado y F2-RET 21/21. La comprobación del visor es headless. El comando interactivo permite probar las colocaciones con el selector de momentos y las premisas a la derecha.

Caso estático sin semilla. SHA-256 del fixture F4 `DEE16EB609B039CCB2903B8CF57310197C8A30B9C376E5D3B41D76323E72DEE7`. Geometría F3-R03 `3DF05E943C571BFC12E2CACABE6722D68209EA8D96E914ADDD64A3A9625231DB`. Tiempo humano y consumo de créditos sin medición. Queda pendiente el contraste visual en escena y la validación con los artefactos y rutas materializados.
