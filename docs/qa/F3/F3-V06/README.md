# F3-V06 · Evidencia de diseño conceptual

30/12/2026 · Rama `f3` y base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. El propietario aprueba V05 con los retratos revisados y autoriza exclusivamente V06. Revisión conceptual para PC y Android horizontal. [Plan operativo](../../../PLAN_RECONCILIACION_F3.md) · [Mockup y recorrido](../../../visual/F3/F3-V06/README.md)

## Contraste con F2-RET

| Referencia | Comportamiento del mockup |
| --- | --- |
| ART-02, ART-08, RF-PIS-008 | Lista filtrable por persona, lugar, momento, tipo y lectura. Búsqueda en ES/EN, notas, favoritos, etiquetas y conexiones manuales. Detalle con procedencia, hora atribuida y afirmación. Los enlaces independientes conservan el expediente abierto y seleccionan el origen de muestra cuando su vista lo admite. |
| GDD §8, RF-PIS-001–002, RF-TEM-002, RF-VER-004 | El conjunto de datos contiene cinco entradas sintéticas disponibles al jugador. La cronología distingue hechos conocidos, declaraciones e hipótesis. Genera grupos de las entradas visibles y agrupa el documento sin hora establecida por separado. El recuento se obtiene de las propias entradas filtradas. |
| RF-DLG-004, RF-ESP-012 | El ejemplo de comparación señala dos valores incompatibles del campo «Hora de entrega». La hora declarada y la hipótesis conservan su atribución. No se asigna veracidad, culpabilidad ni una hora de entrega real. |
| RF-TEM-006 | La consulta, comparación, cambio de vista y edición de apuntes se ensayan sin contador de acciones. |
| ART-10, identidad V01 | Composición en paralelo en escritorio y detalle bajo demanda en Android horizontal. Controles principales de 48 px CSS o más, foco visible, operaciones por botones y tipos identificados con texto. |

[GDD](../../../design/GDD.md) · [Reglas funcionales](../../../design/REGLAS_FUNCIONALES.md) · [Dirección artística y UX](../../../design/DIRECCION_ARTISTICA_UX.md) · [Identidad V01](../../../visual/F3/F3-V01/README.md)

## Evidencia reproducible

- Chrome 159.0.8154.113 en Windows. Revisión visual a 1280×720 y 960×450. Pasaron 37 comprobaciones en cada modo, con filtros combinados y vacío, cambios de lectura, búsqueda bilingüe, horarios atribuidos, enlaces, retorno, foco, notas y cambios de vista e idioma. [Resultado PC](../../../../build/f3-v06-design/check-pc.json) · [Resultado Android](../../../../build/f3-v06-design/check-android.json)
- Desde la raíz, `node --check docs/visual/F3/F3-V06/mockup.js` comprueba la sintaxis. `pwsh -NoProfile -File build/f3-v06-design/verify.ps1` abre Chrome headless sobre una copia instrumentada que carga el CSS y JavaScript finales. El script local y las capturas quedan en el directorio ignorado `build/f3-v06-design/`. También se puede reproducir el recorrido en el mockup directamente desde su guía. [Capturas](../../../visual/F3/F3-V06/README.md)
- Manifiesto F2-RET 21/21. La comparación con el manifiesto R06 solo difiere en el seguimiento documental acumulado. La revisión de diferencias y el estado de Git confirman el alcance de V06.

Una sesión de diseño, tiempo humano y consumo de créditos sin medición. La vista Android se evaluó en navegador de escritorio. Las notas y los filtros se conservan en memoria, también al consultar una fuente en otra pestaña. La integración, el comparador general, la persistencia del juego y las pruebas físicas quedan fuera de esta entrega. Estado pendiente de revisión y aprobación del propietario. [Seguimiento](../../../SEGUIMIENTO.md)
