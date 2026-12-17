@echo off
setlocal

set "CSC=C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe"

if not exist "%CSC%" (
    echo [ERREUR] Compilateur C# introuvable : %CSC%
    pause
    exit /b 1
)

if not exist "launcher.cs" (
    echo [ERREUR] Fichier launcher.cs introuvable.
    pause
    exit /b 1
)

if not exist "firefox.ico" (
    if exist "App\firefox.exe" (
        powershell -NoProfile -Command "Add-Type -AssemblyName System.Drawing; $ico = [System.Drawing.Icon]::ExtractAssociatedIcon('App\firefox.exe'); $fs = New-Object IO.FileStream('firefox.ico', 'Create'); $ico.Save($fs); $fs.Close()"
    )
)

if exist "firefox.ico" (
    "%CSC%" /target:winexe /out:Firefox_Portable.exe /win32icon:firefox.ico launcher.cs
) else (
    "%CSC%" /target:winexe /out:Firefox_Portable.exe launcher.cs
)

if %errorlevel% equ 0 (
    echo [OK] Firefox_Portable.exe genere avec succes !
    if exist "firefox.ico" del "firefox.ico"
) else (
    echo [ERREUR] Echec de la compilation.
)

pause
endlocal
