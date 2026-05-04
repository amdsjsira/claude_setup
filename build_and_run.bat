@echo off
echo ====================================
echo Building HelloWorld C++ Project...
echo ====================================

REM Build the solution using MSBuild
"C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe" "HelloWorld.sln" /p:Configuration=Debug /p:Platform=x64 /nologo

REM Check if build was successful
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ====================================
    echo Build FAILED!
    echo ====================================
    pause
    exit /b %ERRORLEVEL%
)

echo.
echo ====================================
echo Build SUCCESS!
echo ====================================
echo.
echo Running HelloWorld.exe...
echo ====================================
echo.

REM Run the compiled program
"bin\Debug\HelloWorld.exe"

echo.
echo ====================================
echo Program finished.
echo ====================================
pause
