param([switch]$PanelOnly)
$ErrorActionPreference = 'Stop'

# 1. Check Python
$pulsePython = Get-Command python -ErrorAction SilentlyContinue
if (-not $pulsePython) {
    Write-Host "[Antigravity Corner] Error: Python 3.10+ is required." -ForegroundColor Red
    Write-Host "Please install Python from https://www.python.org/downloads/ or Microsoft Store and ensure 'Add python.exe to PATH' is checked." -ForegroundColor Yellow
    exit 1
}

# 2. Determine execution context (local repository vs remote one-liner web pipe)
$localManagePy = $null
if ($PSScriptRoot -and (Test-Path (Join-Path $PSScriptRoot 'manage.py'))) {
    $localManagePy = Join-Path $PSScriptRoot 'manage.py'
} elseif (Test-Path (Join-Path (Get-Location) 'manage.py')) {
    $localManagePy = Join-Path (Get-Location) 'manage.py'
}

if ($localManagePy) {
    # Running from local cloned repository
    $pulseArguments = @($localManagePy, 'install')
    if ($PanelOnly) { $pulseArguments += '--panel-only' }
    & $pulsePython.Source @pulseArguments
    if ($LASTEXITCODE -ne 0) { throw 'Antigravity Corner installation failed. See the error above.' }
    Write-Host "`nEnjoying Antigravity Corner? Star us on GitHub: https://github.com/WilChew/antigravity-corner" -ForegroundColor Yellow
} else {
    # Remote One-Line Installation (e.g. irm ... | iex)
    Write-Host "==================================================" -ForegroundColor Cyan
    Write-Host "  Installing Antigravity Corner from GitHub...    " -ForegroundColor Cyan
    Write-Host "==================================================" -ForegroundColor Cyan
    
    $repo = "WilChew/antigravity-corner"
    $latestReleaseUrl = "https://api.github.com/repos/$repo/releases/latest"
    $zipUrl = $null
    $version = "latest"

    Write-Host "-> Fetching latest release information..." -ForegroundColor Gray
    try {
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor [Net.SecurityProtocolType]::Tls13
        $headers = @{ 'User-Agent' = 'AntigravityCorner-Installer' }
        $release = Invoke-RestMethod -Uri $latestReleaseUrl -Headers $headers -TimeoutSec 10
        $version = $release.tag_name
        $asset = $release.assets | Where-Object { $_.name -like 'antigravity-corner-*.zip' } | Select-Object -First 1
        if ($asset) {
            $zipUrl = $asset.browser_download_url
        }
    } catch {
        Write-Host "-> Notice: GitHub API rate limited or unreachable, using default fallback download URL..." -ForegroundColor DarkYellow
    }

    if (-not $zipUrl) {
        $zipUrl = "https://github.com/$repo/releases/latest/download/antigravity-corner-1.4.0.zip"
    }

    $tempDir = Join-Path $env:TEMP ("antigravity-corner-" + [guid]::NewGuid().ToString("N"))
    $tempZip = Join-Path $env:TEMP ("antigravity-corner-install-" + [guid]::NewGuid().ToString("N") + ".zip")
    
    try {
        Write-Host "-> Downloading Antigravity Corner ($version)..." -ForegroundColor Cyan
        Invoke-WebRequest -Uri $zipUrl -OutFile $tempZip -UseBasicParsing
        
        Write-Host "-> Extracting files..." -ForegroundColor Gray
        Expand-Archive -Path $tempZip -DestinationPath $tempDir -Force
        
        $managePy = Join-Path $tempDir 'manage.py'
        if (-not (Test-Path $managePy)) {
            $child = Get-ChildItem -Path $tempDir -Directory | Select-Object -First 1
            if ($child -and (Test-Path (Join-Path $child.FullName 'manage.py'))) {
                $managePy = Join-Path $child.FullName 'manage.py'
            }
        }
        
        if (-not (Test-Path $managePy)) {
            throw "Failed to locate manage.py in downloaded package."
        }
        
        Write-Host "-> Running setup and registering plugin..." -ForegroundColor Cyan
        $pulseArguments = @($managePy, 'install')
        if ($PanelOnly) { $pulseArguments += '--panel-only' }
        & $pulsePython.Source @pulseArguments
        if ($LASTEXITCODE -ne 0) { throw 'Installation script exited with an error.' }
        
        Write-Host "`n[Antigravity Corner] Installation successfully completed! Enjoy coding!" -ForegroundColor Green
        Write-Host "Enjoying Antigravity Corner? Star us on GitHub: https://github.com/WilChew/antigravity-corner" -ForegroundColor Yellow
    } finally {
        if (Test-Path $tempZip) { Remove-Item $tempZip -Force -ErrorAction SilentlyContinue }
        if (Test-Path $tempDir) { Remove-Item $tempDir -Recurse -Force -ErrorAction SilentlyContinue }
    }
}
