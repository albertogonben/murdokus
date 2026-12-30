# F3-T04 · Evidencia DEV · 30/12/2026

Rama `f3`, base revisada `c1e04817e275491d4574eb8a3e94dc2d301fa677` de F3-T03, candidata en el árbol de trabajo. Windows NT 10.0.26300, PowerShell 7.7.0, Git 2.52.0.windows.1 y Godot 4.8.stable.official.6b1d9928d. Se reutilizó FIX-003, fixture público sintético v2 con catálogo y reglas v1. Los estados y las premisas se construyen en la prueba de forma determinista.

```powershell
$g = 'D:/Descargas/Godot_v4.8-stable_win64.exe/Godot_v4.8-stable_win64_console.exe'
$env:APPDATA = Join-Path (Get-Location) 'build/f3-t04-dev/appdata'
$env:LOCALAPPDATA = Join-Path (Get-Location) 'build/f3-t04-dev/localappdata'
New-Item -ItemType Directory -Force $env:APPDATA, $env:LOCALAPPDATA | Out-Null
./tests/check.ps1 -Godot $g
```

El perfil aislado contiene los archivos locales de Godot. Un primer intento con solo `APPDATA` aislado fue rechazado por la suite al detectar `Safe save failed` en la importación. Con ambos directorios aislados, la suite terminó con código 0.

| Control | Esperado | Observado |
| --- | --- | --- |
| Importación | 0 sin errores de Godot | 0 en 2646 ms |
| Arranque ES y EN | 0 y mensaje localizado en ambos | `Murdokus listo` y `Murdokus ready`, 186 y 178 ms |
| Humo y control negativo | 0 para el humo y 1 por discrepancia EN simulada | 0 en 186 ms y 1 en 190 ms |
| Contratos F3-T02 | Carga y rechazos del contrato público | `PASS F3-T02 (41)`, código 0, 281 ms |
| Núcleo espacial F3-T03 | BFS, recorridos y colocación pública | `PASS F3-T03 (34)`, código 0, 279 ms |
| CSP F3-T04 | Coincidencia con el enumerador, diagnósticos y control de presupuesto | `PASS F3-T04 (238)`, código 0, 270 ms |
| Manifiesto F2 | 19 coincidencias | `F2 OK (19)` |

El enumerador DEV recorre el producto de colocaciones de los estados sintéticos. Calcula la exclusividad mediante coordenadas, consulta una tabla de distancias establecida a mano y comprueba los pasos documentados con una lista explícita de aristas. Al terminar proyecta los modelos en los tableros incluidos. La prueba compara el recuento esperado con esa enumeración y comprueba que cada testigo del CSP pertenece al conjunto de referencia.

- Dos alternativas para cada tablero por separado se convierten en cuatro proyecciones conjuntas. Una condición entre estados las reduce a una. Una restricción adicional incompatible reduce el conjunto a cero.
- Los dieciséis subconjuntos de cuatro pares de transición cubren cardinalidades de cero a cuatro. Se verifican además los modelos de contexto que comparten una proyección y la coincidencia de fichas en un estado sin tablero.
- Se comprueban accesos dirigidos, un cambio de acceso entre dos estados, desconexión y la distinción entre tres pasos mínimos y cinco documentados.
- El presupuesto se agota antes y después del primer testigo. También se comprueba que agotar el presupuesto sin testigos deja el caso indeterminado y que el límite exacto permite cerrar una búsqueda.

Las mediciones son de Windows local y corresponden al proceso de prueba, incluido el arranque. No establecen rendimiento para tableros de 8×8, Android o el plano de MIS-001. Queda pendiente el QA independiente de fase.
