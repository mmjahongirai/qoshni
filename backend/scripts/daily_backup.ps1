# Saves the live database next to this script's folder. Run daily by Windows Task Scheduler.
# Start it through "conhost.exe --headless": a visible window can be closed by mistake,
# which kills the backup halfway.
# Works from a private folder that also holds a copy of app/jobs/database_backup.py.
param(
    [Parameter(Mandatory)][string]$Python,
    [Parameter(Mandatory)][string]$EnvFile,
    [int]$Keep = 30,
    [int]$Attempts = 3,
    [int]$WaitSeconds = 300
)

$folder = Split-Path $PSScriptRoot -Parent
$log = Join-Path $folder 'log.txt'

function Write-Log([string]$Text) {
    "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') $Text" | Out-File $log -Append -Encoding utf8
}

try {
    # Left by a run that was killed.
    Remove-Item (Join-Path $folder 'qoshni-*.part') -ErrorAction SilentlyContinue

    $line = Get-Content $EnvFile -ErrorAction Stop |
        Where-Object { $_ -match '^\s*QOSHNI_DATABASE_URL=' } | Select-Object -First 1
    if (-not $line) { throw 'No database address in the settings file' }
    $env:QOSHNI_DATABASE_URL = ($line -replace '^\s*QOSHNI_DATABASE_URL=', '').Trim().Trim('"', "'")

    for ($attempt = 1; $attempt -le $Attempts; $attempt++) {
        # Only the exit code is logged: an error text could hold the address.
        & $Python (Join-Path $PSScriptRoot 'database_backup.py') save $folder --keep $Keep | Out-Null
        if ($LASTEXITCODE -eq 0) {
            Write-Log 'Saved'
            exit 0
        }
        Write-Log "Attempt $attempt failed with exit code $LASTEXITCODE"
        if ($attempt -lt $Attempts) { Start-Sleep -Seconds $WaitSeconds }
    }
}
catch {
    Write-Log "Failed: $($_.Exception.GetType().Name)"
}

msg.exe $env:USERNAME /TIME:86400 "QO'SHNI: bugungi baza zaxirasi olinmadi. Batafsil: $log"
exit 1
