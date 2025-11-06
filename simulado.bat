@echo off
title Caixa Eletrônico Simples
color 0A

set saldo=500

:inicio
cls
echo ====================================
echo      🏧 CAIXA ELETRÔNICO SIMPLES
echo ====================================
echo.
echo 1 - Ver Saldo
echo 2 - Depositar
echo 3 - Sacar
echo 0 - Sair
echo.
set /p opcao=Escolha uma opcao: 

if "%opcao%"=="1" goto ver_saldo
if "%opcao%"=="2" goto depositar
if "%opcao%"=="3" goto sacar
if "%opcao%"=="0" goto sair
goto inicio

:ver_saldo
cls
echo Seu saldo atual e: R$ %saldo%
pause
goto inicio

:depositar
cls
set /p valor=Digite o valor para deposito: 
set /a saldo=%saldo%+%valor%
echo Deposito de R$%valor% realizado com sucesso!
pause
goto inicio

:sacar
cls
set /p valor=Digite o valor para saque: 
if %valor% GTR %saldo% (
    echo Saldo insuficiente!
) else (
    set /a saldo=%saldo%-%valor%
    echo Saque de R$%valor% realizado com sucesso!
)
pause
goto inicio

:sair
cls
echo Obrigado por usar o Caixa Eletronico!
pause
exit
