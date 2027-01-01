$ErrorActionPreference = 'Stop'
$port = 4174
$appUrl = "http://localhost:$port/"

$listener = Get-NetTCPConnection -LocalPort $port -State Listen -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $listener) {
    $env:PORT = "$port"
    Start-Process -FilePath 'node.exe' -ArgumentList 'server.mjs' -WorkingDirectory $PSScriptRoot -WindowStyle Hidden

    $ready = $false
    for ($attempt = 0; $attempt -lt 40; $attempt++) {
        try {
            $response = Invoke-WebRequest -Uri $appUrl -UseBasicParsing -TimeoutSec 1
            if ($response.StatusCode -eq 200) { $ready = $true; break }
        } catch {
            Start-Sleep -Milliseconds 250
        }
    }
    if (-not $ready) {
        Write-Error 'Setu did not start. Check that Node.js is installed, then try again.'
        exit 1
    }
}

Start-Process $appUrl
