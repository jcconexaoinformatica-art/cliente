# Criar um .exe real para Windows

Este projeto Laravel é uma aplicação web. O caminho mais seguro é usar o `start_sigat.bat` ou `start_sigat.ps1` como inicializador.

Para transformar o BAT em um EXE visual, use no Windows uma destas opções:

## Opção 1 - Bat To Exe Converter
1. Abra o programa Bat To Exe Converter.
2. Selecione `start_sigat.bat`.
3. Marque `Invisible application` apenas se quiser esconder o terminal.
4. Gere `SIGAT.exe`.

## Opção 2 - Inno Setup
Use o Inno Setup para criar um instalador que copie o projeto e crie atalho para `start_sigat.bat`.

## Requisitos do computador do cliente
- PHP 8.2 ou superior
- Composer
- MySQL, MariaDB ou SQLite configurado no `.env`
- Extensões PHP comuns do Laravel habilitadas

