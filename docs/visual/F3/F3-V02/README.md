# F3-V02 · Mockup del Murdoku 9×9

**Propuesta para revisión del propietario · F2-RET · 30/12/2026**

[Abrir el mockup](mockup.html) · [Vista PC](../../../../build/f3-v02-design/murdoku-pc.png) · [Vista Android horizontal](../../../../build/f3-v02-design/murdoku-android.png)

El mockup funciona localmente al abrir `mockup.html`. La barra de revisión permite cambiar de formato y de idioma conservando el momento y la selección. Los datos se mantienen en memoria durante la sesión. Las tres horas de ejemplo y los borradores son sintéticos. Muestran cómo se lee la interfaz y editan las hipótesis. [Identidad visual aprobada en V01](../F3-V01/README.md) · [Fila V02](../../../PLAN_RECONCILIACION_F3.md#3-diseño-conceptual-temprano-línea-f3-v)

## Composición para revisión

| Componente | PC · 1280×720 | Android horizontal · 960×450 |
| --- | --- | --- |
| Cronología | Franja superior con los momentos conocidos y hora seleccionada. Cambiar de momento permite comparar hipótesis conservando las ediciones de cada borrador. | Momentos en la misma cabecera que el título y el estado del tablero. Botones de hora y texto visibles sin depender de hover. |
| Cuadrícula | Papel, coordenadas A–I y 1–9, zonas legibles, límites y leyenda a pie de tablero. Bandeja de fichas a la izquierda y expediente a la derecha. | Tablero a la izquierda y un panel contextual a la derecha. Vista general para localizar posiciones, ampliación a celdas de 48 px CSS en el mockup y selectores separados de fila y columna como alternativa a tocar una celda pequeña. |
| Fichas y víctima | Ocho fichas numeradas con nombre y posición de borrador. La ficha V tiene contorno propio y selector de estado hipotético. | Bandeja compacta con nombres, opción V y acciones de texto. Seleccionar ficha, elegir coordenada o casilla y pulsar **Colocar**. **Retirar** actúa sobre la ficha en la casilla seleccionada. |
| Pistas y notas | El expediente en papel separa evidencia, declaración y anotación del jugador. Las fuentes permanecen visibles. Una marca N indica nota asociada a una casilla. | El panel alterna **Fichas**, **Pistas**, **Notas** y **Zonas**. El tablero, la selección y la cronología siguen presentes. El contenido largo desplaza solo el panel. |

Se recomienda mantener el tablero y el panel lado a lado en Android horizontal. Un panel inferior ofrecería más ancho a cada pista por separado, con menos espacio vertical para la cuadrícula. Una vista de pistas a pantalla completa puede servir en anchos más reducidos si conserva un retorno claro a la casilla y hora activas. La ergonomía final se revisará en un dispositivo real. [ART-05 y ART-10](../../../design/DIRECCION_ARTISTICA_UX.md)

## Geometría y semántica pública

- La cuadrícula representa las **81 casillas**, ocho zonas, 25 límites de pared y ocho puertas de la geometría candidata de R03. Pared y puerta se dibujan en su arista compartida. B2 y H8 tienen trama de obstáculo. E5 muestra puntos de solo paso. Las zonas conservan una abreviatura, nombre en la leyenda y nombre en la etiqueta de sus casillas. [Plano candidato R03](../../../qa/F3/F3-R03/README.md)
- El encabezado y el rombo identifican la vista como **hipótesis**. El contador indica fichas obligatorias colocadas y excluye a V. El ejemplo empieza en 6/8 con la víctima ubicada en I9 y su estado hipotético desconocido. Las opciones viva, fallecida y desconocida son independientes de la posición. Al retirar la ficha se conserva el estado elegido. RF-ESP-003, 011 y 013.
- La selección usa contorno, el foco de teclado conserva su propia marca y las habitaciones se distinguen con abreviaturas además del tono. Si se intenta colocar una ficha en una casilla ocupada, en una fila o columna en conflicto o sobre una casilla no ocupable, el aviso nombra esa regla pública. El mockup carece de historia resuelta y de oráculo de verdad. RF-ESP-002, 010, 011 y 012.
- La pista cartográfica es una descripción de una puerta del plano candidato. La declaración de entrevista es ficticia, con fuente explícita. Marcar una pista conserva su tipo. Una nota o un descarte son entradas del jugador y pueden deshacerse o rehacerse en su momento. La cronología solo enumera los momentos que presenta la muestra. RF-TEM-002, RF-PIS-001, 002 y 008. [Reglas funcionales](../../../design/REGLAS_FUNCIONALES.md)

## Recorrido de revisión

1. Abrir **19:25**, seleccionar **Isabel** y colocarla en **G3**. El indicador pasa a 7/8. Intentar colocar **Nicolás** en G3 para observar el aviso público.
2. Colocar **Nicolás** en **H5**. El indicador muestra **Tablero completo**. Cambiar el estado hipotético de la víctima a **Viva**, seleccionar **I9** y retirar V. El contador permanece en 8/8 y el selector conserva **Viva**. Deshacer y rehacer la retirada.
3. En **Notas**, guardar una anotación en la casilla seleccionada. Alternar a **19:10** y volver para comprobar que la anotación pertenece a **19:25**.
4. En Android horizontal, elegir la fila y columna con los selectores y abrir **Ampliar** para observar la alternativa táctil. Abrir **Pistas**, **Notas** y **Zonas** y comprobar que el contexto permanece. Cambiar a EN y comprobar el texto bilingüe.

La entrega es conceptual. Tipografía definitiva, accesibilidad y ergonomía en el juego requieren validación posterior. La exploración del escenario y la composición de habitaciones pertenecen a F3-V03, con autorización propia.
