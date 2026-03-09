$ErrorActionPreference = 'SilentlyContinue'

$tools = @(
    @{ Name = 'git';    VersionArgs = '--version'; InstallHint = 'winget install --id Git.Git -e' },
    @{ Name = 'python'; VersionArgs = '--version'; InstallHint = 'winget install --id Python.Python.3.12 -e' },
    @{ Name = 'py';     VersionArgs = '--version'; InstallHint = 'Install Python from python.org or winget to get the Windows launcher (py).' },
    @{ Name = 'node';   VersionArgs = '--version'; InstallHint = 'winget install --id OpenJS.NodeJS.LTS -e' },
    @{ Name = 'npm';    VersionArgs = '--version'; InstallHint = 'npm ships with Node.js (reinstall Node LTS if missing).' },
    @{ Name = 'pnpm';   VersionArgs = '--version'; InstallHint = 'npm install -g pnpm' }
)

function Test-Tool($tool) {
    $command = Get-Command $tool.Name
    if ($null -eq $command) {
        return [PSCustomObject]@{
            Name       = $tool.Name
            Installed  = $false
            Version    = ''
            InstallHint= $tool.InstallHint
        }
    }

    $versionOutput = & $tool.Name $tool.VersionArgs 2>$null | Select-Object -First 1
    if (-not $versionOutput) { $versionOutput = 'Installed (version check failed)' }

    return [PSCustomObject]@{
        Name       = $tool.Name
        Installed  = $true
        Version    = $versionOutput
        InstallHint= ''
    }
}

Write-Host '=== Windows Development Environment Check ===' -ForegroundColor Cyan
Write-Host ''

$results = foreach ($tool in $tools) { Test-Tool $tool }
$results | Format-Table Name, Installed, Version -AutoSize

$missing = $results | Where-Object { -not $_.Installed }
Write-Host ''
if ($missing.Count -eq 0) {
    Write-Host 'Great! Core tools (git/python/node/npm) are installed.' -ForegroundColor Green
} else {
    Write-Host 'Missing tools and suggested install commands:' -ForegroundColor Yellow
    foreach ($item in $missing) {
        Write-Host "- $($item.Name): $($item.InstallHint)"
    }
}

Write-Host ''
if (Get-Command winget) {
    Write-Host 'winget: available' -ForegroundColor Green
} else {
    Write-Host 'winget: not found (install App Installer from Microsoft Store)' -ForegroundColor Yellow
}

if (Get-Command choco) {
    Write-Host 'choco: available' -ForegroundColor Green
} else {
    Write-Host 'choco: not found (optional package manager)' -ForegroundColor DarkYellow
}

if (Get-Command scoop) {
    Write-Host 'scoop: available' -ForegroundColor Green
} else {
    Write-Host 'scoop: not found (optional package manager)' -ForegroundColor DarkYellow
}

Write-Host ''
Write-Host 'Tip: restart terminal after installation so PATH updates take effect.' -ForegroundColor Cyan
