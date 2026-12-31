param([string]$Godot = 'godot')
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $false
Set-Location "$PSScriptRoot/.."

function Invoke-GodotCheck([string[]]$Arguments, [string]$Marker, [int]$Expected = 0) {
    $timer = [Diagnostics.Stopwatch]::StartNew()
    $lines = & $Godot --headless @Arguments 2>&1
    $code = $LASTEXITCODE
    $log = $lines -join "`n"
    Write-Output "$Arguments -> $code ($($timer.ElapsedMilliseconds) ms)"
    if ($code -ne $Expected -or $log -match 'ERROR:' -or $log -notmatch $Marker) {
        throw "Resultado inesperado ($Marker)`n$log"
    }
    $lines | Select-String '^(PASS|FAIL|Murdokus|4\.8\.)' | ForEach-Object Line
}

Invoke-GodotCheck @('--version') '^4\.8\.stable\.official\.6b1d9928d'
Invoke-GodotCheck @('--import') 'Godot Engine'
Invoke-GodotCheck @('--language','es','--quit') '(?m)^Murdokus listo$'
Invoke-GodotCheck @('--language','en','--quit') '(?m)^Murdokus ready$'
Invoke-GodotCheck @('--script','tests/run.gd') 'PASS es\s+PASS en'
Invoke-GodotCheck @('--script','tests/run.gd','--','--force-failure') 'FAIL en expected=CONTROL_NEGATIVO actual=Murdokus ready' 1
Invoke-GodotCheck @('--script','tests/contract/public_content_test.gd') '(?m)^PASS F3-T02 \([0-9]+\)$'
Invoke-GodotCheck @('--script','tests/unit/spatial_test.gd') '(?m)^PASS F3-T03 \([0-9]+\)$'
Invoke-GodotCheck @('--script','tests/unit/public_deduction_test.gd') '(?m)^PASS F3-T04 \([0-9]+\)$'
Invoke-GodotCheck @('--script','tests/unit/public_deduction_scale_test.gd') '(?m)^PASS F3-R04 \([0-9]+\)$'
Invoke-GodotCheck @('--script','tests/unit/provisional_board_test.gd') '(?m)^PASS F3-T05 \([0-9]+\)$'
Invoke-GodotCheck @('--language','en','--quit','--','--ac01') '(?m)^Murdokus ready$'
Invoke-GodotCheck @('--script','tests/unit/overlay_test.gd') '(?m)^PASS F3-T06 \([0-9]+\)$'
Invoke-GodotCheck @('--language','en','--quit','--','--ac02') '(?m)^Murdokus ready$'
Invoke-GodotCheck @('--script','tests/unit/comparison_test.gd') '(?m)^PASS F3-T07 \([0-9]+\)$'
Invoke-GodotCheck @('--language','en','--quit','--','--ac05') '(?m)^Murdokus ready$'
Invoke-GodotCheck @('--script','tests/unit/impression_test.gd') '(?m)^PASS F3-T08 \([0-9]+\)$'
Invoke-GodotCheck @('--script','tests/integration/prototype_suite_test.gd') '(?m)^PASS F3-T09 \([0-9]+\)$'

Invoke-GodotCheck @('--script','tests/unit/mis001_f4_t02_test.gd') '(?m)^PASS F4-T02 \([0-9]+\)$'
Invoke-GodotCheck @('--language','es','--script','tests/unit/mis001_f4_t02_test.gd','--','--viewer','--viewer-smoke') '(?m)^PASS visor F4-T02 \([0-9]+\)$'

Invoke-GodotCheck @('--script','tests/unit/mis001_f4_t03_test.gd') '(?m)^PASS F4-T03 \([0-9]+\)$'
Invoke-GodotCheck @('--language','es','--script','tests/unit/mis001_f4_t03_test.gd','--','--viewer','--viewer-smoke') '(?m)^PASS expediente F4-T03 \([0-9]+\)$'

Invoke-GodotCheck @('--script','tests/unit/mis001_f4_t04_test.gd') '(?m)^PASS F4-T04 \([0-9]+\)'
Invoke-GodotCheck @('--script','tests/unit/mis001_f4_t04_test.gd','--','--require-unique') '(?m)^CRIMINAL ONE'

Push-Location docs/design
try {
    $manifest = Get-Content MANIFIESTO.sha256
    foreach ($line in $manifest) {
        $hash, $file = $line -split '  ', 2
        if ((Get-FileHash -LiteralPath $file).Hash -ne $hash) { throw "SHA256 $file" }
    }
    Write-Output "F2 OK ($($manifest.Count))"
} finally { Pop-Location }
