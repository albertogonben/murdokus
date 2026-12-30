# F3-V03 · Evidencia de diseño conceptual

30/12/2026 · Rama `f3` y base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. El propietario aprueba V02 y autoriza exclusivamente V03. Entradas aprobadas: [identidad V01](../../../visual/F3/F3-V01/README.md), [composición V02](../../../visual/F3/F3-V02/README.md) y [geometría candidata R03](../F3-R03/README.md). [Fila V03](../../../PLAN_RECONCILIACION_F3.md#3-diseño-conceptual-temprano-línea-f3-v)

[Guía de revisión](../../../visual/F3/F3-V03/README.md) · [Mockup local](../../../visual/F3/F3-V03/mockup.html) · [Captura PC](../../../../build/f3-v03-design/finca-pc.png) · [Plano Android](../../../../build/f3-v03-design/finca-android-plano.png) · [Estancia Android](../../../../build/f3-v03-design/finca-android-estancia.png)

| Criterio | Resultado observado |
| --- | --- |
| Coherencia con R03 | Coincidencia de 81 casillas y 33 aristas visibles: 25 paredes y ocho puertas. I5 conserva la entrada exterior, B2 y H8 los obstáculos y E5 el paso. La orientación y las coordenadas coinciden con V02. |
| Navegación | Los ocho destinos se abren tanto desde el mapa como desde la lista. El recorrido comprueba las conexiones esperadas en cada estancia. En Android se conserva el resaltado cuando se vuelve de Estancia a Plano. |
| Vistas ambientales y puntos | Ocho escenas provisionales con dos puntos cada una. La selección de un número en la escena activa la misma entrada de lista y viceversa. La descripción de muestra aparece después de pulsar **Inspeccionar**. |
| PC y Android horizontal | PC muestra plano y estancia en paralelo. A 960×450, Android alterna plano y estancia con la lista de acceso visible. Las muestras táctiles de lista, marcador y acción alcanzan 48 px CSS. Se comprobó el cambio a inglés conservando la estancia y sus salidas. |
| Separación de información | Los ejemplos describen elementos ambientales y accesos públicos. El plano solo marca la estancia consultada. El mockup carece de datos de una historia criminal para resolver. |

Chrome 159.0.8154.113 en Windows. Revisión visual a 1280×720 y 960×450. La primera captura del plano cubría parte de los símbolos de obstáculo y paso. Se desplazaron las etiquetas correspondientes y se ajustó el tamaño de las etiquetas del plano compacto, conservando el acceso de 48 px CSS en la lista equivalente.

Se validaron 28 comprobaciones de DOM e interacción en Chrome headless sobre una copia instrumentada del HTML que reutiliza los archivos finales del mockup. [Documento de prueba local](../../../../build/f3-v03-design/check.html) · [Resultado del navegador](../../../../build/f3-v03-design/check-dom.html)

Para reproducir la revisión visual, abrir `mockup.html?view=pc` en una ventana de 1280×720 y `mockup.html?view=android&panel=plan` y `mockup.html?view=android&panel=room` a 960×450. El recorrido manual está en la guía. `node --check docs/visual/F3/F3-V03/mockup.js` verifica la sintaxis. Se comprobaron también los datos proyectados frente al fixture original, el alcance Git y las 21 huellas del manifiesto F2-RET. Una sesión de diseño, tiempo humano y consumo de créditos sin medición.

La comprobación se limita al mockup. El montaje de escenas en juego, la ergonomía en teléfono y la accesibilidad de la implementación requieren validación posterior. F3-V04 requiere autorización propia. [Seguimiento](../../../SEGUIMIENTO.md)
