# F3-V02 · Evidencia de diseño conceptual

30/12/2026 · Rama `f3` y base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. El propietario aprueba V01 y autoriza exclusivamente V02. Entradas aprobadas: [identidad V01](../../../visual/F3/F3-V01/README.md) y [geometría candidata R03](../F3-R03/README.md). [Fila V02](../../../PLAN_RECONCILIACION_F3.md#3-diseño-conceptual-temprano-línea-f3-v)

[Guía de revisión](../../../visual/F3/F3-V02/README.md) · [Mockup local](../../../visual/F3/F3-V02/mockup.html) · [Captura PC 1280×720](../../../../build/f3-v02-design/murdoku-pc.png) · [Captura Android horizontal 960×450](../../../../build/f3-v02-design/murdoku-android.png)

## Resultados

| Criterio | Observado |
| --- | --- |
| Geometría pública | 81 celdas, ocho zonas, 25 aristas de pared y ocho puertas, coincidentes con la proyección del fixture R03. Dos obstáculos y una casilla de solo paso. La geometría candidata conserva el SHA-256 `3df05e943c571bfc12e2cacabe6722d68209ea8d96e914addd64a3a9625231db`. |
| Lectura PC | Vista simultánea de bandeja, cuadrícula y expediente. Cronología en cabecera, coordenadas y etiquetas de zonas. La evidencia y la declaración incluyen procedencia y la nota está identificada como anotación del jugador. |
| Lectura Android horizontal | La captura final incluye las filas A–I, la bandeja y las acciones principales a 960×450. Las pestañas abren pistas, notas y zonas conservando contexto. La vista ampliada lleva la celda a 48 px CSS. Los selectores de coordenada y el botón Colocar alcanzan 48 px CSS en la prueba de navegador. |
| Hipótesis y conflictos | Pasar de 6/8 a 8/8. Rechazar una casilla ocupada sin mutación. Retirar a V conserva 8/8 y el estado hipotético seleccionado. Deshacer y rehacer recuperan ambas variantes. |
| Cambio de contexto | Nota y descarte pertenecen al momento. Navegar con flechas mantiene el foco en la cuadrícula. Cambiar a EN conserva casilla y avance del borrador. |

Chrome 159.0.8154.113 en Windows. Revisión visual a 1280×720 y 960×450. La primera composición compacta dejaba la fila I fuera de la vista inicial. Se agrupó la cronología con la cabecera y se reorganizó la bandeja. La captura final contiene las nueve filas sin desplazar la página.

Se ejecutaron 24 comprobaciones de DOM e interacción mediante eventos de navegador sobre una copia instrumentada del HTML que reutiliza sus CSS y JavaScript. Código y resultados locales en el [documento de prueba](../../../../build/f3-v02-design/check.html) y su [resultado](../../../../build/f3-v02-design/check-dom.html). Para inspección manual, abrir el mockup, elegir PC o Android horizontal y seguir el recorrido de revisión. Para verificar JavaScript, ejecutar `node --check docs/visual/F3/F3-V02/mockup.js`. Una sesión de diseño, tiempo humano y consumo de créditos sin medición.

La comprobación se limita al mockup en navegador. La ergonomía en teléfono físico, el render de fuentes finales y la verificación de accesibilidad del juego quedan abiertos. F3-V03 requiere una autorización propia. [Seguimiento](../../../SEGUIMIENTO.md)
