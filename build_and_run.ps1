# PowerShell script to build and run HelloWorld C++ project

Write-Host "====================================" -ForegroundColor Cyan
Write-Host "Building HelloWorld C++ Project..." -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan

# Path to MSBuild
$msbuildPath = "C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe"

# Build the solution
& $msbuildPath "HelloWorld.sln" /p:Configuration=Debug /p:Platform=x64 /nologo

# Check if build was successful
if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "====================================" -ForegroundColor Red
    Write-Host "Build FAILED!" -ForegroundColor Red
    Write-Host "====================================" -ForegroundColor Red
    exit $LASTEXITCODE
}

Write-Host ""
Write-Host "====================================" -ForegroundColor Green
Write-Host "Build SUCCESS!" -ForegroundColor Green
Write-Host "====================================" -ForegroundColor Green
Write-Host ""
Write-Host "Running HelloWorld.exe..." -ForegroundColor Yellow
Write-Host "====================================" -ForegroundColor Cyan
Write-Host ""

# Run the compiled program
& "bin\Debug\HelloWorld.exe"

Write-Host ""
Write-Host "====================================" -ForegroundColor Cyan
Write-Host "Program finished." -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan