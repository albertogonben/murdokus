# F4-T04 · Corrección DEV del hallazgo de QA en E05

**Candidata v0.3.** Esta revisión corrige el segundo testigo espacial que QA encontró en la v0.2. Resultados DEV reproducidos con el [manifiesto vigente](../../../../tests/fixtures/mis001_f4_t04_manifest.json), las [observaciones](../../../../tests/fixtures/mis001_f4_t04_observations.json) y el [comprobador](../../../../tests/unit/mis001_f4_t04_test.gd).

## Evidencia pública a las 20:47:00

| Pieza | Observación obtenible |
| --- | --- |
| `RETRATO` | La instantánea sincronizada con la toma del salón muestra a Beatriz sobre parquet a las 20:47:00. El encuadre deja abiertos los dos puestos interiores. Se consulta tras descubrir la hoja de fotos y el registro de paso del salón. |
| `PAVIMENTO` | B7, en el despacho, y E4, en el salón, tienen parquet. Junto a la mesa de terraza en C5 hay baldosa. Se inspecciona después de abrir la preparación del brindis. |

La prueba del original conserva a su portador en E4 a las 20:47:00. La instantánea excluye C5 para Beatriz, y E4 ya está ocupado; por tanto, Beatriz está en B7. Con las pistas públicas de E05 y la exclusividad, Nicolás ocupa C5. La compilación expresa la instantánea como un conjunto de salas candidatas, sin introducir el nombre de quien lleva el original ni una casilla exacta en la fotografía.

Se retiró la equivalencia entre recoger la copia en D5 y ocupar C5 en E05. El registro de terraza acredita el depósito a las 20:44:24. Se conservan el seguimiento del original, la cobertura de salón y comedor, el recuento de pasos y la traza de entrega de la copia en su propio intervalo. La cronología del impacto y el nexo con la lesión conservan sus fuentes.

## Resultados reproducidos

- **Unicidad.** El conjunto completo da una proyección de 48 posiciones y una explicación criminal en el comprobador DEV. Forzar Beatriz en C5 y Nicolás en B7 da `ZERO` con el retrato presente. Al retirarlo, sin retirar la custodia, se obtiene `MULTIPLE` y se recupera exactamente el segundo testigo de QA. Una enumeración local de E05 por filas y columnas reprodujo el contraste de dos asignaciones a una.
- **Omisiones.** Los seis controles se repitieron con el retrato y la inspección del pavimento disponibles. E04 conserva una segunda atribución si se retiran sus premisas: Beatriz puede ocupar E4 con el original, y el retrato sigue siendo compatible con el parquet del salón. E01, E02, E03, E05 y E06 conservan sus deducciones propias.
- **Custodia y acceso.** Se mantienen los fallos esperados al abrir un hueco de cobertura o quitar la continuidad del original. Se ejercitó en el visor DEV el acceso a la foto y los pavimentos. La fotografía se entrega como registro consultable en el expediente textual. La valoración humana de la puesta en escena sigue pendiente.
- **Regresión.** Pasó `./tests/check.ps1 -Godot $g` con 99 controles públicos de F4-T04, 102 al comparar posteriormente con la referencia privada, 224 de F4-T03 y 55 de su visor, 77 de F4-T02 y 13 de su visor, 617 de F3 y F2-RET 21/21. `--require-unique` devuelve código 0. Godot `4.8.stable.official.6b1d9928d`, Windows, sin semilla. Tiempo humano y consumo de créditos sin medición.

SHA-256 del manifiesto v0.3 `49EEB872ED324CB755B244DB6B5275DF321F47901E56DB2A0A0C39BEF5BADC4A`. La revisión apunta al manifiesto v0.2 y conserva la misma verdad privada. La corrección queda para nuevo contraste independiente. F5 sigue sin iniciarse.

---

## Historial de F4-T04

### Candidata v0.2

**Candidata v0.2. Puerta DEV satisfecha.** La corrección conserva los seis cortes, la geometría 9×9 y los tramos de custodia. El manifiesto de fuentes y verdad privada identifica esta versión. Los resultados del primer ensayo se conservan al final como historial.

[Manifiesto vigente](../../../../tests/fixtures/mis001_f4_t04_manifest.json) · [Observaciones vigentes](../../../../tests/fixtures/mis001_f4_t04_observations.json) · [Comprobador](../../../../tests/unit/mis001_f4_t04_test.gd)

## Impacto, custodia y controles

- La secuencia fija del comedor está sincronizada con el aviso de recogida. Alejandro está vivo a las **20:45:59**, el contacto dirigido se registra a las **20:46:00** y la caída a las **20:46:01**. El examen vincula la lesión mortal al contacto y al objeto documentado antes de moverlo. La secuencia no identifica a la persona que lo sostiene. El trazado en planta comprueba que la franja del gesto y Alejandro son visibles desde el soporte y que la jamba oculta el rostro.
- Se preservan las tomas de continuidad en salón y comedor, la entrega de terraza y los límites de cobertura. El comprobador cruza los puestos anónimos conservando la posibilidad de que una persona ocupe un puesto ajeno a ambos trayectos. Los registros cuentan una sola entrada y una sola salida por el salón en el tramo crítico. El corte del hallazgo y la entrada desde el comedor permiten excluir que un tercero permanezca dentro. La asignación conjunta sigue determinando 48 posiciones y un único portador de salida.
- La puerta `--require-unique` devuelve código 0. Al suprimir la secuencia vuelven a ser compatibles la visita anterior y el accidente. Separar el nexo con la lesión o eliminar el gesto dirigido reabre alternativas. Al retirar cobertura del comedor o continuidad del salón vuelve a ser posible un intercambio o una autoría adicional. Estos son controles sobre el modelo manual y los artefactos accesibles de esta candidata.

## Seis omisiones con las demás evidencias accesibles

En todos los casos, la alternativa es incompatible con el conjunto completo y vuelve a ser compatible al retirar sólo las premisas espaciales del corte correspondiente. Se conservan las tomas, el recuerdo aproximado del puesto, la relación anónima entre recorridos y las demás observaciones accesibles. El comprobador compara la deducción narrativa de los dos testigos espaciales.

| Corte | Deducción propia | Contraejemplo al omitir |
| --- | --- | --- |
| E01 | Identidad del invitado a quien Teresa pudo mostrar la dedicatoria de la fotografía suelta. | El puesto H4 admite a otra persona. El carril de paquetes I5 sigue documentado. |
| E02 | Persona asociada al extremo documentado en el encuadre. | Otra colocación cambia la asociación sin cambiar la marca del álbum. |
| E03 | Acceso directo de Adrián al anuncio. | Una posición fuera del salón deja abierta la recepción posterior por terceros. |
| E04 | Identidad de quien recoge el original en E4. | La alternativa pone a otro invitado en E4 y mantiene los dos recorridos sin intercambio. La ubicación aproximada de Nicolás abarca dos apoyos distintos, D5 y C6. |
| E05 | Si Marina podía corroborar visualmente la franja del contacto registrada por la cámara independiente. | G1 conserva su observación de la cinta en la salida y la oclusión del rostro, aunque pierde la visual del contacto. G2 permite ambas observaciones. |
| E06 | Si Marina podía ver la marca oeste del objeto antes de levantarlo. | F3 permite estar en la biblioteca con la cara oeste fuera de vista. F1 permite examinarla de frente. La devolución anterior en E4 sigue constando en la toma. |

## Validación reproducida

```powershell
$g = 'D:/Descargas/Godot_v4.8-stable_win64.exe/Godot_v4.8-stable_win64_console.exe'
$env:APPDATA = Join-Path (Get-Location) 'build/f4-t04/appdata'
$env:LOCALAPPDATA = Join-Path (Get-Location) 'build/f4-t04/localappdata'
New-Item -ItemType Directory -Force $env:APPDATA, $env:LOCALAPPDATA | Out-Null
./tests/check.ps1 -Godot $g
& $g --headless --script tests/unit/mis001_f4_t04_test.gd -- --require-unique
```

Pasaron 89 comprobaciones con fuentes públicas y 92 al comparar con la copia privada después de resolver. El expediente ofrece 45 observaciones alcanzables sin acertijos. Pasaron 208 comprobaciones de F4-T03, 48 de su visor, 77 de F4-T02, 13 de su visor, las 617 de F3 y F2-RET 21/21. SHA-256 del manifiesto vigente `11580CEC86102CBD9992BF2DE2D89607E58868CD17B0B4A1D81FA3CB367BAB39`. Entorno local Windows y Godot `4.8.stable.official.6b1d9928d`. Tiempo humano y consumo de créditos sin medición.

Las tomas se entregan como transcripciones temporales y trazados en planta. La lectura humana de la puesta en escena, el contraste independiente y la aceptación del propietario quedan pendientes. F4-T05 sigue sin iniciar.

---

## Historial del ensayo v0.1

Entrega DEV sobre `f4`, base `1c824db`, con F4-T03 aceptada por el propietario sobre el árbol local. Se fijó la identidad de la candidata: geometría, seis cortes, expediente y lectura formal de las observaciones, más la huella de la referencia privada. **La candidata queda bloqueada para avanzar.** La fijación de identidad permite reproducir las comprobaciones; la validación del caso requiere resolver los incumplimientos que figuran abajo.

[Manifiesto SHA-256](../../../../tests/fixtures/mis001_f4_t04_manifest.json) · [Observaciones públicas y procedencia](../../../../tests/fixtures/mis001_f4_t04_observations.json) · [Comprobador](../../../../tests/unit/mis001_f4_t04_test.gd) · [Expediente accesible](../F4-T03/README.md)

## Resultados DEV

| Condición | Resultado |
| --- | --- |
| Identidad y aislamiento | Coincidencia de las cuatro fuentes públicas y la referencia privada por SHA-256. La referencia privada se conserva fuera del repositorio. Se leyó exclusivamente después de resolver con las observaciones públicas; coincide con las 48 posiciones y su autor figura entre las explicaciones admitidas. |
| Accesibilidad | Las observaciones del comprobador se alcanzan por inspección o entrevista sin acertijos. Cada observación asociada a una fuente conserva la frase que la sostiene y distingue lo registrado de lo declarado por un invitado. |
| Unicidad espacial | Una proyección conjunta de 48 posiciones al conservar todos los cortes. |
| Custodia | Un único portador de salida en el modelo de los dos ejemplares documentados, dados los registros completos y las posiciones del hallazgo. La continuidad hasta la entrada y tras la salida, los dos accesos de la biblioteca y la ausencia del portador inicial en la biblioteca al hallazgo excluyen que otro invitado salga con el original mediante un intercambio. Un contacto temporal con la víctima dentro de la biblioteca queda indeterminado y no cambia la atribución de la salida. |
| Control de custodia | El cambio de portador contradice la proyección con los registros de continuidad. Al retirar ese vínculo, vuelve a existir una colocación que admite el cambio. Un hueco de cobertura en salón o comedor abre un posible cruce. |
| Unicidad criminal | Al menos dos autorías explican el conjunto público. Además, el acta de inspección admite un impacto accidental. La conclusión es un límite inferior por contraejemplos, sin pretensión de enumerar todos los sucesos posibles. |
| Aportación de los cortes | E02 y E03 conservan una aportación que desaparece al omitir el corte. Cuatro controles identifican información redundante. |

La oportunidad del portador durante la recogida y el brindis es compatible con el relato previsto. También es compatible una agresión anterior durante la visita que precede a la cobertura continua. La cámara no mira dentro y la última constatación de vida es la declaración del propio visitante. En esa segunda explicación, el visitante hace un relato falso de cómo dejó a la víctima y el portador entra después con el álbum, sigue el trayecto registrado y falsea su recorrido por una razón distinta de la autoría. El ruido posterior puede pertenecer a la actividad de la velada: la transcripción carece de un vínculo verificable entre ese ruido y la lesión. La marca del sujetalibros y la lesión compatible con un impacto tampoco establecen por sí solas la intención. La contradicción sobre el recorrido prueba oportunidad y falta de concordancia con el relato, pero el expediente actual no discrimina entre estas explicaciones.

## Seis controles de omisión

Cada control conserva las observaciones accesibles por otras vías, incluso la ubicación aproximada de la recogida y la continuidad registrada. Se intenta forzar la alternativa espacial del fixture F4-T02 y se contrasta si modifica la deducción narrativa que ese corte debe aportar.

| Corte | Resultado | Explicación |
| --- | --- | --- |
| E01 | Redundante para el carril de entrega | Cambia una posición, pero la hoja de recepción distingue directamente I5 de I6. |
| E02 | Aporta una deducción | La hoja y la inspección identifican el objeto. Omitir el corte deja abierta la relación entre una persona y el extremo del encuadre. |
| E03 | Aporta una deducción | El apunte y la afirmación de Adrián dejan abierta una posición desde la que habría recibido el anuncio después. El corte determina el acceso directo a lo dicho. |
| E04 | Redundante para la asignación de la recogida | Con E05, el recuerdo aproximado del puesto y los trayectos registrados, la asignación anterior se obtiene hacia atrás. La alternativa espacial da `ZERO`. |
| E05 | Redundante para atribuir el trayecto | Con E04, la toma del salón y la entrega en terraza determinan hacia delante la salida, incluidos los destinos. La alternativa espacial da `ZERO`. |
| E06 | Redundante para el puesto de devolución | Cambia una posición al hallazgo, pero la toma registra directamente E4 a las 20:47:07. El hallazgo conserva valor narrativo y probatorio propio; la ganancia espacial especificada para el tablero es redundante. |

Para reabrir la aceptación hace falta una observación accesible que ate el impacto mortal a un intervalo y distinga agresión de accidente. También hace falta revisar el cometido de los cuatro cortes redundantes o ajustar la selección de cortes para que cada incluido aporte una deducción propia. La revisión de pistas y escenas requiere autorización previa.

## Reproducción

```powershell
$g = 'D:/Descargas/Godot_v4.8-stable_win64.exe/Godot_v4.8-stable_win64_console.exe'
$env:APPDATA = Join-Path (Get-Location) 'build/f4-t04/appdata'
$env:LOCALAPPDATA = Join-Path (Get-Location) 'build/f4-t04/localappdata'
New-Item -ItemType Directory -Force $env:APPDATA, $env:LOCALAPPDATA | Out-Null
./tests/check.ps1 -Godot $g
& $g --headless --script tests/unit/mis001_f4_t04_test.gd -- --require-unique
```

La puerta independiente `--require-unique` devuelve código 2 con la candidata actual. La regresión automatizada comprueba ese bloqueo esperado y pasó 56 controles F4-T04 con fuentes públicas, más 617 F3, 77 F4-T02 y 13 de visor, 194 F4-T03 y 46 de expediente, y F2-RET 21/21. La comparación local con la copia privada añadió tres controles (59 en total). La candidata es estática; tiempo humano y consumo de créditos sin medición. La ejecución no contiene un dictamen QA ni inicia F4-T05.

Manifiesto de identidad SHA-256 `7C1C76F82C538C3F0259D9D84C9CF8E42ECA27DD0604802BBB45EAAADFAC268D`.
