@echo off

REM Limpar_temp.bat - Versão simplificada
if "%1"=="" (
    echo Executando interface Python...
    if exist "limpar_temp_gui.py" (
        python limpar_temp_gui.py
    ) else if exist "limpar_temp.py" (
        python limpar_temp.py
    ) else (
        echo Erro: Arquivo Python nao encontrado!
        echo.
        echo Por favor, digite o nome do usuario:
        set /p usuario="Usuario: "
        call :limpar %usuario%
    )
    exit /b
)

call :limpar %1
exit /b

:limpar
set "caminho=C:\Users\%1\AppData\Local\Temp"
echo Limpando: %caminho%
del /f /q "%caminho%\*" 2>nul
echo Concluido!
pause