@echo off
setlocal

set "CSC=C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe"

if not exist "%CSC%" (
    echo [ERREUR] csc.exe introuvable.
    pause
    exit /b 1
)

if exist "App\firefox.exe" (
    if exist "extract.cs" (
        "%CSC%" /nologo /out:extract.exe extract.cs
        extract.exe "App\firefox.exe" "firefox.ico"
        del extract.exe
    )
)

if exist "firefox.ico" (
    echo [OK] Icone extraite. Compilation avec icone...
    "%CSC%" /nologo /target:winexe /out:Firefox_Portable.exe /win32icon:firefox.ico launcher.cs
    del "firefox.ico"
) else (
    echo [INFO] Icone non extraite. Compilation standard...
    "%CSC%" /nologo /target:winexe /out:Firefox_Portable.exe launcher.cs
)

if %errorlevel% equ 0 (
    echo [SUCCES] Firefox_Portable.exe cree !
) else (
    echo [ERREUR] Echec de compilation.
)

pause
endlocal
