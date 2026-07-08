Set-Location $PSScriptRoot
Write-Host "SIGAT ERP - Inicializador Laravel" -ForegroundColor Cyan

if (-not (Get-Command php -ErrorAction SilentlyContinue)) {
    Write-Host "[ERRO] PHP nao encontrado no PATH. Instale PHP 8.2+ ou XAMPP/Laragon." -ForegroundColor Red
    Read-Host "Pressione ENTER para sair"
    exit 1
}

if (-not (Test-Path "vendor")) {
    Write-Host "[INFO] Pasta vendor nao encontrada. Rode composer install." -ForegroundColor Yellow
    if (Get-Command composer -ErrorAction SilentlyContinue) {
        $r = Read-Host "Deseja executar composer install agora? (S/N)"
        if ($r -eq "S" -or $r -eq "s") { composer install }
    }
}

if (-not (Test-Path ".env") -and (Test-Path ".env.example")) {
    Copy-Item ".env.example" ".env"
}

if (Test-Path "artisan") {
    php artisan key:generate --force | Out-Null
    php artisan migrate --seed --force
    Start-Process "http://127.0.0.1:8000"
    php artisan serve --host=127.0.0.1 --port=8000
} else {
    Write-Host "[ERRO] Arquivo artisan nao encontrado." -ForegroundColor Red
    Read-Host "Pressione ENTER para sair"
    exit 1
}
