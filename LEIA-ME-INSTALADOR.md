# SIGAT ERP - Instalador Windows

Este pacote contém o projeto de instalador para gerar o arquivo `SIGAT_Setup.exe`.

## Gerar o Setup.exe

1. Instale o Inno Setup 6 no Windows.
2. Extraia este pacote.
3. Execute `GERAR_SETUP_EXE_WINDOWS.bat`.
4. O instalador será criado em:

```text
installer/inno/output/SIGAT_Setup.exe
```

## O que o instalador faz

- Instala o SIGAT ERP em `C:\Program Files\SIGAT ERP`.
- Cria atalho no Menu Iniciar.
- Cria atalho na Área de Trabalho.
- Executa `setup_prerequisitos_windows.bat` para configurar Laravel.
- Abre o sistema por `start_sigat.bat`.

## Requisitos no computador do cliente

- PHP 8.2 ou superior no PATH.
- Composer instalado.
- SQLite habilitado no PHP.

Para uma versão 100% offline, é necessário empacotar PHP portátil junto com o sistema.
