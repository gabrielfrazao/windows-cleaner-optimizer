@echo off
:: Garante que o script corre como Administrador
NET SESSION >nul 2>&1
IF %ERRORLEVEL% NEQ 0 (
    echo.
    echo ============================================================
    echo ERRO: POR FAVOR, EXECUTE ESTE FICHEIRO COMO ADMINISTRADOR!
    echo Clica com o botao direito e escolhe "Executar como Administrador".
    echo ============================================================
    echo.
    pause
    exit /b
)

title Script de Otimizacao e Limpeza do Windows
echo ============================================================
echo   INICIANDO LIMPEZA E OTIMIZACAO DO SISTEMA
echo ============================================================
echo.

echo [1/9] A limpar ficheiros temporarios do sistema...
del /q /f /s %WINDIR%\Temp\* >nul 2>&1
echo Concluido!
echo.

echo [2/9] A limpar ficheiros temporarios do utilizador...
del /q /f /s %USERPROFILE%\AppData\Local\Temp\* >nul 2>&1
echo Concluido!
echo.

echo [3/9] A limpar a cache do Prefetch...
del /q /f /s %WINDIR%\Prefetch\* >nul 2>&1
echo Concluido!
echo.

echo [4/9] A limpar a cache do DNS...
ipconfig /flushdns
echo Concluido!
echo.

echo [5/9] A otimizar e desfragmentar as unidades de disco...
defrag C: /O
echo Concluido!
echo.

echo [6/9] A limpar a cache de downloads do Windows Update...
net stop wuauserv >nul 2>&1
rmdir /s /q %systemroot%\SoftwareDistribution\Download >nul 2>&1
net start wuauserv >nul 2>&1
echo Concluido!
echo.

echo [7/9] A abrir a Limpeza de Disco Avancada...
echo (Selecione as caixas que deseja e clique em OK para continuar)
cleanmgr /sageset:1
cleanmgr /sagerun:1
echo Concluido!
echo.

echo [8/9] A verificar e reparar ficheiros de sistema (SFC)...
echo (Isto pode demorar alguns minutos...)
sfc /scannow
echo Concluido!
echo.

echo [9/9] A verificar a imagem do sistema (DISM)...
echo (Isto pode demorar alguns minutos...)
DISM /Online /Cleanup-Image /RestoreHealth
echo Concluido!

echo.
echo ============================================================
echo   LIMPEZA CONCLUIDA COM SUCESSO!
echo   Recomendamos que reinicie o seu computador.
echo ============================================================
echo.
pause
