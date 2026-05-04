# Claude Code + Conda Setup Script for Windows
# Run this on a new machine to verify the setup

Write-Host "=== Claude Code + Conda Setup Verification ===" -ForegroundColor Cyan
Write-Host ""

# Check if Claude is installed
Write-Host "Checking Claude installation..." -ForegroundColor Yellow
$claudePath = Get-Command claude -ErrorAction SilentlyContinue
if ($claudePath) {
    Write-Host "  Found: $($claudePath.Source)" -ForegroundColor Green
} else {
    Write-Host "  NOT FOUND - Install from: https://claude.ai/download" -ForegroundColor Red
}
Write-Host ""

# Check for conda installations
Write-Host "Searching for conda installations..." -ForegroundColor Yellow
$CondaPaths = @(
    "$env:USERPROFILE\AppData\Local\miniforge3",
    "$env:USERPROFILE\miniconda3",
    "$env:USERPROFILE\anaconda3",
    "C:\ProgramData\miniforge3",
    "C:\ProgramData\miniconda3",
    "C:\ProgramData\anaconda3"
)

$foundConda = $false
foreach ($path in $CondaPaths) {
    if (Test-Path $path) {
        Write-Host "  Found: $path" -ForegroundColor Green
        $foundConda = $true

        $condaExe = Join-Path $path "Scripts\conda.exe"
        if (Test-Path $condaExe) {
            $version = & $condaExe --version 2>&1
            Write-Host "    Version: $version" -ForegroundColor Gray
        }
    }
}

if (-not $foundConda) {
    Write-Host "  NOT FOUND - Install from: https://github.com/conda-forge/miniforge" -ForegroundColor Red
}
Write-Host ""

# Check Claude settings
Write-Host "Checking Claude settings..." -ForegroundColor Yellow
$settingsPath = ".claude\settings.json"
if (Test-Path $settingsPath) {
    Write-Host "  Found: $settingsPath" -ForegroundColor Green

    $settings = Get-Content $settingsPath | ConvertFrom-Json
    if ($settings.hooks.SessionStart) {
        Write-Host "    SessionStart hook: Configured" -ForegroundColor Green
    }
    if ($settings.env.CONDA_DEFAULT_ENV) {
        Write-Host "    Default environment: $($settings.env.CONDA_DEFAULT_ENV)" -ForegroundColor Green
    }
} else {
    Write-Host "  NOT FOUND: $settingsPath" -ForegroundColor Red
}
Write-Host ""

# Summary
Write-Host "=== Summary ===" -ForegroundColor Cyan
if ($claudePath -and $foundConda -and (Test-Path $settingsPath)) {
    Write-Host "All components ready! Run 'claude' in this directory." -ForegroundColor Green
} else {
    Write-Host "Setup incomplete - fix the issues above." -ForegroundColor Yellow
}
Write-Host ""
