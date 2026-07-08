@echo off
setlocal
cd /d "%~dp0"
echo ============================================
echo Gerador do SIGAT_Setup.exe
echo ============================================
if exist "%ProgramFiles(x86)%\Inno Setup 6\ISCC.exe" (
  "%ProgramFiles(x86)%\Inno Setup 6\ISCC.exe" "installer\inno\SIGAT_Setup.iss"
  echo.
  echo Instalador gerado em: installer\inno\output\SIGAT_Setup.exe
  pause
  exit /b 0
)
if exist "%ProgramFiles%\Inno Setup 6\ISCC.exe" (
  "%ProgramFiles%\Inno Setup 6\ISCC.exe" "installer\inno\SIGAT_Setup.iss"
  echo.
  echo Instalador gerado em: installer\inno\output\SIGAT_Setup.exe
  pause
  exit /b 0
)
echo Inno Setup 6 nao encontrado.
echo Instale o Inno Setup 6 e execute este arquivo novamente.
pause
exit /b 1
