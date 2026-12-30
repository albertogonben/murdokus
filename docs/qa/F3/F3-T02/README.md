# F3-T02 · Evidencia DEV · 26/12/2026

Rama `f3`, base `cad0f5c35002ab3116b2c54f5289575312e463c7`, cambios de trabajo sin commit. Windows, Godot `4.8.stable.official.6b1d9928d`, esquema de catálogo y fixture 1, misión 0.2. El fixture es manual y carece de semilla.

| Comando | Esperado | Observado |
| --- | --- | --- |
| `./tests/check.ps1 -Godot $g` | Importación, arranque ES/EN, humo y control negativo de F3-T01 | Importación 2 801 ms, ES 176 ms, EN 173 ms, humo 172 ms, control negativo 168 ms con código 1 |
| El mismo script, contrato F3-T02 | Carga de ambos documentos, rechazo de entradas inválidas y copias aisladas | `PASS F3-T02 (41)`, código 0, 171 ms |
| El mismo script, integridad F2 | 19 coincidencias | `F2 OK (19)` |
| `& $g --headless --export-pack Windows <ruta.zip>` y el mismo comando para Android | ZIP con catálogo MIS-001 y sin tests ni fixtures | Ambos códigos 0. Listado de los ZIP comprobado. Archivos temporales retirados |

Las comprobaciones de rechazo cubren archivo ausente, sintaxis JSON ilegible, campos ausentes y privados, versiones, tipos, ID, víctima, referencias, localización, límites, coordenadas y bandera de ocupación. Ver [contratos públicos](../../../CONTRATOS_F3_T02.md). La exportación comprueba el empaquetado de recursos. La ejecución en Android y el workflow remoto no se han probado en esta tarea. Evidencia DEV previa a la aceptación y al QA independiente de fase.
