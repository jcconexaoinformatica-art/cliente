@echo off
setlocal
cd /d "%~dp0"
echo ============================================
echo SIGAT ERP - configuracao inicial
echo ============================================
where php >nul 2>nul || (echo ERRO: PHP nao encontrado no PATH. Instale PHP 8.2+ e tente novamente.& pause & exit /b 1)
where composer >nul 2>nul || (echo ERRO: Composer nao encontrado no PATH. Instale Composer e tente novamente.& pause & exit /b 1)
if not exist .env copy .env.example .env
if not exist database\database.sqlite type nul > database\database.sqlite
composer install --no-dev --optimize-autoloader
php artisan key:generate --force
php artisan migrate --force
php artisan db:seed --force
php artisan storage:link
php artisan optimize:clear
echo.
echo Configuracao concluida. Use o atalho SIGAT ERP.
pause
