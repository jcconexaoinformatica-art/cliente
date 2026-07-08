@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"
title SIGAT ERP - Inicializador

echo ============================================
echo  SIGAT ERP - Inicializador Laravel
echo ============================================
echo.

where php >nul 2>nul
if errorlevel 1 (
    echo [ERRO] PHP nao encontrado no PATH.
    echo Instale PHP 8.2+ ou XAMPP/Laragon e tente novamente.
    pause
    exit /b 1
)

if not exist vendor (
    echo [INFO] Pasta vendor nao encontrada.
    echo Rode: composer install
    echo.
    where composer >nul 2>nul
    if not errorlevel 1 (
        set /p RUNCOMPOSER="Deseja executar composer install agora? (S/N): "
        if /I "!RUNCOMPOSER!"=="S" composer install
    )
)

if not exist .env (
    if exist .env.example (
        echo [INFO] Criando arquivo .env a partir do .env.example...
        copy .env.example .env >nul
    )
)

if exist artisan (
    echo [INFO] Gerando APP_KEY, se necessario...
    php artisan key:generate --force >nul 2>nul
    echo [INFO] Executando migrations e seeders...
    php artisan migrate --seed --force
    echo.
    echo [INFO] Iniciando servidor local em http://127.0.0.1:8000
    start "" "http://127.0.0.1:8000"
    php artisan serve --host=127.0.0.1 --port=8000
) else (
    echo [ERRO] Arquivo artisan nao encontrado. Execute este launcher na raiz do projeto Laravel.
    pause
    exit /b 1
)
