# F3-V08 · Evidencia de diseño conceptual

30/12/2026 · Rama `f3` y base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. El propietario aprueba V06 y confirma expresamente F3-V08 como identificador de veredicto y revelación, conforme al plan aprobado. V07 corresponde a despacho y selección de casos. [Plan operativo](../../../PLAN_RECONCILIACION_F3.md) · [Mockup y capturas](../../../visual/F3/F3-V08/README.md)

## Contraste con F2-RET

| Referencia | Resultado observado |
| --- | --- |
| RF-VER-001–002, RF-ESP-011/013, RET-001/004 | El borrador permite elegir culpable, momento o intervalo, lugar, método y motivo. Se puede cerrar sin acusar y dejar campos desconocidos. Un tablero incompleto deshabilita la revisión. El tablero completo la habilita con acertijo secundario pendiente y sin exigir la ficha de víctima. |
| RF-VER-003–004, RET-005 | La revisión es gratuita y cancelable. La confirmación explícita cierra la edición y fija en memoria las conclusiones y las evidencias descubiertas. Para las mismas conclusiones, las dos muestras de evidencias conducen a resoluciones distintas. El formulario no solicita una justificación escrita ni seleccionar evidencias. |
| RF-VER-005–006/010, MOT-08 | Se recorrieron los cinco desenlaces en el mockup. El informe distingue la resolución del ejemplo de puntuación y recoge seis dimensiones, nueve acciones y una ayuda de muestra. Los ejemplos de acusación insuficiente y errónea asignan cero puntos de eficiencia. |
| RF-VER-007–009, INC-006, ART-09 | Exposición con las conclusiones elegidas y fuentes comunicables. La revelación privada requiere confirmar y después abrirla explícitamente. Incluye cronología de la víctima, comparación 9×9, contradicción y secreto. El epílogo ofrece dos textos preescritos y conserva la confidencialidad al volver a la reunión. |
| ART-10 y V01 | Diseño en paralelo en escritorio y paneles alternativos en horizontal. Botones, selectores y navegación principal tienen una altura mínima observada de 48 px CSS. El cambio de idioma y formato conserva el informe y su estado. |

[Retrospectiva](../../../design/RETROSPECTIVA_F2.md) · [GDD §11](../../../design/GDD.md) · [Reglas funcionales](../../../design/REGLAS_FUNCIONALES.md) · [Dirección artística y UX](../../../design/DIRECCION_ARTISTICA_UX.md)

## Validación reproducible

- Chrome 159.0.8154.113 en Windows a 1280×720 y 960×450. Pasaron 31 comprobaciones en cada uno de siete recorridos, con cinco desenlaces en PC y resolución parcial y acusación insuficiente en el formato Android. Se comprobaron bloqueo y cancelación, privacidad, cronología, retorno, comparación, puntuación e idioma. [Completa](../../../../build/f3-v08-design/pc-complete.json) · [Parcial](../../../../build/f3-v08-design/pc-partial.json) · [Insuficiente](../../../../build/f3-v08-design/pc-insufficient.json) · [Errónea](../../../../build/f3-v08-design/pc-incorrect.json) · [Sin resolver](../../../../build/f3-v08-design/pc-unresolved.json) · [Android parcial](../../../../build/f3-v08-design/android-partial.json) · [Android insuficiente](../../../../build/f3-v08-design/android-insufficient.json)
- Desde la raíz, `node --check docs/visual/F3/F3-V08/mockup.js` comprueba la sintaxis. `pwsh -NoProfile -File build/f3-v08-design/verify.ps1` reproduce la prueba local con Chrome headless. La copia instrumentada reutiliza los archivos finales y realiza los pasos de confirmación para generar las capturas posteriores. Los resultados y capturas están en el directorio ignorado `build/f3-v08-design/`.
- Manifiesto F2-RET 21/21. El cotejo con el manifiesto R06 difiere únicamente en el seguimiento acumulado. El estado de Git confirma el alcance documental y conceptual de V08.

Una sesión de diseño, sin medición de tiempo humano ni créditos. El caso, la evaluación de ejemplo y el informe viven en memoria y la inspección de privacidad se limita a las vistas mostradas. No se validaron el motor, la persistencia, el retorno a carrera ni la interacción en un teléfono. F3-V08 queda pendiente de revisión del propietario. [Seguimiento](../../../SEGUIMIENTO.md)
