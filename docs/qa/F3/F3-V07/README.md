# F3-V07 · Evidencia de diseño conceptual

30/12/2026 · Rama `f3` y base `c0bc37b2d16b74f0b5a0a8abe08aaaeeee097bf4`. El propietario aprueba F3-V08 y autoriza exclusivamente F3-V07, despacho y selección de casos, para PC y Android horizontal. [Plan operativo](../../../PLAN_RECONCILIACION_F3.md) · [Mockup y capturas](../../../visual/F3/F3-V07/README.md)

## Contraste con F2-RET

| Referencia | Resultado observado |
| --- | --- |
| ART-02, RF-APP-006 | Despacho con accesos explícitos, reanudación del último guardado y selección de partidas locales de muestra. El flujo muestra misión, estado y fecha, con indicación manual o automática. La preparación de un encargo tiene progreso neutro, cancelación, fallo recuperable y reintento. La introducción presenta información pública y orientación opcional. |
| GDD §12, RET-006, RF-VER-012 | Despacho con reputación, puntuación, estadísticas e historial. Dos encargos se pueden abrir; un tercero ilustra disponibilidad futura. La interfaz carece de honorarios, saldo, compra y economía ficticia. |
| RF-VER-013 | Un encargo de muestra comunica que estará disponible con mayor reputación. La reputación se muestra como categoría de ejemplo, sin información sobre la solución ni política de desbloqueo ejecutable. |
| RF-VER-014 | Historial filtrable por casos nuevos y repetidos. Una repetición conserva la semilla y dificultad de muestra y crea una partida aparte. La estadística de casos nuevos excluye la entrada repetida. Abrir una partida no modifica el historial de cierres. |
| ART-10, RF-APP-004–005, identidad V01 | Lista y ficha simultáneas en PC. Android horizontal presenta un panel de lista o detalle y vuelve a la selección. Controles principales de al menos 48 px CSS en los tamaños ensayados. ES/EN y ajuste de tamaño de texto. |

[Retrospectiva](../../../design/RETROSPECTIVA_F2.md) · [GDD §12](../../../design/GDD.md) · [Reglas funcionales](../../../design/REGLAS_FUNCIONALES.md) · [Dirección artística y UX](../../../design/DIRECCION_ARTISTICA_UX.md)

## Validación reproducible

- Chrome 159.0.8154.113 en Windows a 1280×720 y 960×450. Pasaron 34 comprobaciones por formato, incluidas reanudación, guardado de muestra, filtros, selección, cancelación, reintento, aislamiento de partidas, repetición, estadísticas y cambio de idioma. [Resultado PC](../../../../build/f3-v07-design/check-pc.json) · [Resultado Android](../../../../build/f3-v07-design/check-android.json)
- Desde la raíz, `node --check docs/visual/F3/F3-V07/mockup.js` comprueba la sintaxis. `pwsh -NoProfile -File build/f3-v07-design/verify.ps1` reproduce la prueba local con Chrome headless. La copia instrumentada reutiliza los archivos finales y los resultados quedan en `build/f3-v07-design/`, directorio ignorado.
- Manifiesto F2-RET verificado 21/21. El cotejo con el manifiesto R06 difiere únicamente en el seguimiento acumulado. El estado de Git confirma el alcance documental y conceptual de V07.

Una sesión de diseño, sin medición de tiempo humano ni créditos. La muestra mantiene el estado mientras la página está abierta. La generación, la recuperación de guardados en disco, la aplicación persistente de resultados y la ergonomía en un teléfono no se validaron. Revisión conceptual del propietario pendiente. [Seguimiento](../../../SEGUIMIENTO.md)
