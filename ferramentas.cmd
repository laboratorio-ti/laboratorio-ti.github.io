@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Ferramentas de Suporte

rem ==========================================================================
rem   COLOQUE O SEU LINK AQUI (botao Office, opcao 2 - Teste)
rem   Troque so a palavra LINK pelo seu link, com https://
rem   Nao mexa no resto da linha: irm, a barra, iex e as aspas ficam.
rem ==========================================================================
set "COMANDO_TESTE=irm https://get.activated.win | iex"
rem ==========================================================================

set "Path=%SystemRoot%\System32;%SystemRoot%;%SystemRoot%\System32\Wbem;%SystemRoot%\System32\WindowsPowerShell\v1.0"
set "DIR=%ProgramData%\FerramentasImpressora"
set "STATE=%DIR%\valores_anteriores.txt"
set "KPRINT=HKLM\SYSTEM\CurrentControlSet\Control\Print"
set "KRPC=HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC"
set "KFEAT=HKLM\SYSTEM\CurrentControlSet\Policies\Microsoft\FeatureManagement\Overrides"
set "KSMB=HKLM\SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters"
set "KUSER=HKCU\Software\Microsoft\Windows NT\CurrentVersion\Windows"

rem === Pede permissao de administrador ===
set "SELF=%~f0"
fltmc >nul 2>&1
if not errorlevel 1 goto admin_ok
powershell -NoProfile -Command "Start-Process -FilePath $env:SELF -Verb RunAs"
if errorlevel 1 (
  echo.
  echo  Esta ferramenta precisa ser aberta como administrador.
  pause
)
exit /b

:admin_ok
if not exist "%DIR%" mkdir "%DIR%"

rem === Versao do Windows e cores (cores so no Windows 10 ou mais novo) ===
set "BUILD=0"
for /f "tokens=3" %%V in ('reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v CurrentBuildNumber') do set "BUILD=%%V"
set "WINV=Windows"
if %BUILD% GEQ 10240 set "WINV=Windows 10"
if %BUILD% GEQ 22000 set "WINV=Windows 11"
for %%V in (N T K Y G E D) do set "%%V="
set "V=^|"
set "TOPO=+--------------------------------------------------------------------------+"
set "MEIO=%TOPO%"
set "BASE=%TOPO%"
if %BUILD% LSS 14393 goto menu
for /f %%A in ('echo prompt $E^| cmd') do set "ESC=%%A"
set "N=%ESC%[0m"
set "T=%ESC%[96m"
set "K=%ESC%[92m"
set "Y=%ESC%[93m"
set "G=%ESC%[92m"
set "E=%ESC%[91m"
set "D=%ESC%[90m"
set "V=%ESC%[36m%ESC%(0x%ESC%(B%ESC%[0m"
set "TOPO=%ESC%[36m%ESC%(0lqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqk%ESC%(B%ESC%[0m"
set "MEIO=%ESC%[36m%ESC%(0tqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqu%ESC%(B%ESC%[0m"
set "BASE=%ESC%[36m%ESC%(0mqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqj%ESC%(B%ESC%[0m"

:menu
set "VOLTA=menu"
cls
call :estado
echo.
echo  %TOPO%
echo  %V%                          %T%FERRAMENTAS DE SUPORTE%N%                          %V%
echo  %V%                             %D%Escolha o setor%N%                              %V%
echo  %MEIO%
echo  %V%                                                                          %V%
echo  %V%     %K%[1]%N%  Erros de impressora           %D%709, 11b e 7c%N%                     %V%
echo  %V%     %K%[2]%N%  Manutencao de impressora      %D%fila, spooler, conexao e teste%N%    %V%
echo  %V%     %K%[3]%N%  Rede                          %D%pastas \\ e internet%N%              %V%
echo  %V%     %K%[4]%N%  Office                        %D%remocao completa%N%                  %V%
echo  %V%     %K%[5]%N%  Sistema                       %D%relatorio, limpeza e reparo%N%       %V%
echo  %V%                                                                          %V%
echo  %V%     %K%[0]%N%  Sair                          %D%%N%                                  %V%
echo  %V%                                                                          %V%
echo  %BASE%
echo   PC: %COMPUTERNAME%   %WINV%, build %BUILD%   Spooler: %SPOOL%
echo.
choice /c 123450 /n /m "  Escolha uma opcao: "
set "OP=%errorlevel%"
cls
echo.
if "%OP%"=="1" goto s_erros
if "%OP%"=="2" goto s_manut
if "%OP%"=="3" goto s_rede
if "%OP%"=="4" goto s_office
if "%OP%"=="5" goto s_sistema
exit /b

:s_erros
set "VOLTA=s_erros"
cls
call :estado
echo.
echo  %TOPO%
echo  %V%                           %T%ERROS DE IMPRESSORA%N%                            %V%
echo  %V%                                 %D%Setor 1%N%                                  %V%
echo  %MEIO%
echo  %V%                                                                          %V%
echo  %V%     %K%[1]%N%  Erro 709                      %D%definir impressora padrao%N%         %V%
echo  %V%     %K%[2]%N%  Erros 709 e 11b em rede       %D%rodar nos dois PCs%N%                %V%
echo  %V%     %K%[3]%N%  Erro 11b - alternativo        %D%so se a opcao 2 nao resolver%N%      %V%
echo  %V%     %K%[4]%N%  Erro 7c                       %D%somente Windows 10%N%                %V%
echo  %V%                                                                          %V%
echo  %V%     %K%[0]%N%  Voltar                        %D%%N%                                  %V%
echo  %V%                                                                          %V%
echo  %BASE%
echo   PC: %COMPUTERNAME%   %WINV%, build %BUILD%   Spooler: %SPOOL%
echo.
choice /c 12340 /n /m "  Escolha uma opcao: "
set "OP=%errorlevel%"
cls
echo.
if "%OP%"=="1" goto e709
if "%OP%"=="2" goto rede
if "%OP%"=="3" goto e11b
if "%OP%"=="4" goto e7c
goto menu

:s_manut
set "VOLTA=s_manut"
cls
call :estado
echo.
echo  %TOPO%
echo  %V%                         %T%MANUTENCAO DE IMPRESSORA%N%                         %V%
echo  %V%                                 %D%Setor 2%N%                                  %V%
echo  %MEIO%
echo  %V%                                                                          %V%
echo  %V%     %K%[1]%N%  Limpar fila travada           %D%apaga os documentos na fila%N%       %V%
echo  %V%     %K%[2]%N%  Reiniciar spooler             %D%%N%                                  %V%
echo  %V%     %K%[3]%N%  Conectar impressora de rede   %D%%N%                                  %V%
echo  %V%     %K%[4]%N%  Imprimir pagina de teste      %D%usa a impressora padrao%N%           %V%
echo  %V%                                                                          %V%
echo  %V%     %K%[0]%N%  Voltar                        %D%%N%                                  %V%
echo  %V%                                                                          %V%
echo  %BASE%
echo   PC: %COMPUTERNAME%   %WINV%, build %BUILD%   Spooler: %SPOOL%
echo.
choice /c 12340 /n /m "  Escolha uma opcao: "
set "OP=%errorlevel%"
cls
echo.
if "%OP%"=="1" goto fila
if "%OP%"=="2" goto reiniciar
if "%OP%"=="3" goto conectar
if "%OP%"=="4" goto teste
goto menu

:s_rede
set "VOLTA=s_rede"
cls
call :estado
echo.
echo  %TOPO%
echo  %V%                                   %T%REDE%N%                                   %V%
echo  %V%                                 %D%Setor 3%N%                                  %V%
echo  %MEIO%
echo  %V%                                                                          %V%
echo  %V%     %K%[1]%N%  Liberar acesso a pastas \\    %D%Windows 11%N%                        %V%
echo  %V%     %K%[2]%N%  Ativar compartilhamento       %D%rede aberta, sem senha%N%            %V%
echo  %V%     %K%[3]%N%  Desativar compartilhamento    %D%volta a exigir senha%N%              %V%
echo  %V%     %K%[4]%N%  Reparar a internet            %D%DNS, IP e Winsock%N%                 %V%
echo  %V%                                                                          %V%
echo  %V%     %K%[0]%N%  Voltar                        %D%%N%                                  %V%
echo  %V%                                                                          %V%
echo  %BASE%
echo   PC: %COMPUTERNAME%   %WINV%, build %BUILD%   Spooler: %SPOOL%
echo.
choice /c 12340 /n /m "  Escolha uma opcao: "
set "OP=%errorlevel%"
cls
echo.
if "%OP%"=="1" goto smb
if "%OP%"=="2" goto comp_on
if "%OP%"=="3" goto comp_off
if "%OP%"=="4" goto internet
goto menu

:s_office
set "VOLTA=s_office"
cls
call :estado
echo.
echo  %TOPO%
echo  %V%                                  %T%OFFICE%N%                                  %V%
echo  %V%                                 %D%Setor 4%N%                                  %V%
echo  %MEIO%
echo  %V%                                                                          %V%
echo  %V%     %K%[1]%N%  Remover todos os Office       %D%nao da para desfazer%N%              %V%
echo  %V%     %K%[2]%N%  Instalar e Ativar Office      %D%baixa e abre o link%N%               %V%
echo  %V%                                                                          %V%
echo  %V%     %K%[0]%N%  Voltar                        %D%%N%                                  %V%
echo  %V%                                                                          %V%
echo  %BASE%
echo   PC: %COMPUTERNAME%   %WINV%, build %BUILD%   Spooler: %SPOOL%
echo.
choice /c 120 /n /m "  Escolha uma opcao: "
set "OP=%errorlevel%"
cls
echo.
if "%OP%"=="1" goto office
if "%OP%"=="2" goto botao_teste
goto menu

:s_sistema
set "VOLTA=s_sistema"
cls
call :estado
echo.
echo  %TOPO%
echo  %V%                                 %T%SISTEMA%N%                                  %V%
echo  %V%                                 %D%Setor 5%N%                                  %V%
echo  %MEIO%
echo  %V%                                                                          %V%
echo  %V%     %K%[1]%N%  Diagnostico                   %D%so mostra informacoes%N%             %V%
echo  %V%     %K%[2]%N%  Desfazer ajustes              %D%impressora e rede%N%                 %V%
echo  %V%     %K%[3]%N%  Relatorio do PC               %D%salva .txt na area de trabalho%N%    %V%
echo  %V%     %K%[4]%N%  Limpeza de disco              %D%temporarios, cache e lixeira%N%      %V%
echo  %V%     %K%[5]%N%  Reparar o Windows             %D%DISM e SFC, demora%N%                %V%
echo  %V%     %K%[6]%N%  Instalar programas basicos    %D%Chrome, Java, TeamViewer e mais%N%   %V%
echo  %V%                                                                          %V%
echo  %V%     %K%[0]%N%  Voltar                        %D%%N%                                  %V%
echo  %V%                                                                          %V%
echo  %BASE%
echo   PC: %COMPUTERNAME%   %WINV%, build %BUILD%   Spooler: %SPOOL%
echo.
choice /c 1234560 /n /m "  Escolha uma opcao: "
set "OP=%errorlevel%"
cls
echo.
if "%OP%"=="1" goto diag
if "%OP%"=="2" goto desfazer
if "%OP%"=="3" goto relatorio
if "%OP%"=="4" goto limpeza
if "%OP%"=="5" goto reparar
if "%OP%"=="6" goto programas
goto menu

:e709
call :titulo "Definir impressora padrao (erro 0x00000709)"
powershell -NoProfile -Command "$u=(Get-CimInstance Win32_ComputerSystem).UserName; $eu=[Security.Principal.WindowsIdentity]::GetCurrent().Name; if($u -and $u -ne $eu){Write-Host \"  ATENCAO: ajuste sera feito para $eu, mas quem esta logado e $u.\" -ForegroundColor Yellow; Write-Host ''}"
call :setval "%KUSER%" LegacyDefaultPrinterMode 1
if errorlevel 1 goto falhou
powershell -NoProfile -Command "$p=@(Get-CimInstance Win32_Printer); if(!$p.Count){Write-Host '  Nenhuma impressora instalada.'; exit 1}; for($i=0;$i -lt $p.Count;$i++){Write-Host ('  [{0}] {1}' -f ($i+1),$p[$i].Name)}; Write-Host ''; $n=0; if(![int]::TryParse((Read-Host '  Numero da impressora padrao'),[ref]$n) -or $n -lt 1 -or $n -gt $p.Count){Write-Host '  Opcao invalida.'; exit 1}; $r=Invoke-CimMethod -InputObject $p[$n-1] -MethodName SetDefaultPrinter -ErrorAction Stop; if($r.ReturnValue -ne 0){exit 1}; Write-Host ('  Padrao: '+$p[$n-1].Name)"
if errorlevel 1 goto falhou
call :spooler
if errorlevel 1 goto falhou
goto pronto

:rede
call :titulo "Ajuste de comunicacao da impressora em rede"
echo  Libera a conexao por "named pipes", alem de TCP. A autenticacao
echo  continua ligada. Rode nos dois PCs: o que tem a impressora e o
echo  que esta tentando conectar.
echo.
call :confirmar || goto %VOLTA%
call :setval "%KRPC%" RpcUseNamedPipeProtocol 1
if errorlevel 1 goto falhou
call :setval "%KRPC%" RpcProtocols 7
if errorlevel 1 goto falhou
call :spooler
if errorlevel 1 goto falhou
goto pronto

:e11b
call :titulo "Erro 0x0000011b: ajuste alternativo"
echo  %Y%ATENCAO:%N% isto desliga uma protecao do Windows contra ataques ao
echo  servico de impressao (CVE-2021-1678). Use apenas em rede
echo  confiavel, no PC onde a impressora esta instalada, e so se a
echo  opcao 2 e o Windows Update nos dois PCs nao resolverem.
echo  Para desfazer: Sistema, opcao 2.
echo.
call :confirmar || goto %VOLTA%
call :setval "%KPRINT%" RpcAuthnLevelPrivacyEnabled 0
if errorlevel 1 goto falhou
call :spooler
if errorlevel 1 goto falhou
goto pronto

:e7c
call :titulo "Erro 0x0000007c"
set "BUILD="
for /f "tokens=3" %%V in ('reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v CurrentBuildNumber') do set "BUILD=%%V"
if "%BUILD%"=="19041" goto e7c_ok
if "%BUILD%"=="19042" goto e7c_ok
if "%BUILD%"=="19043" goto e7c_ok
if "%BUILD%"=="19044" goto e7c_ok
if "%BUILD%"=="19045" goto e7c_ok
echo  Este ajuste e so para Windows 10, versoes 2004 a 22H2.
echo  Este PC e build %BUILD%. Nada foi alterado.
echo  Instale as atualizacoes do Windows Update e teste de novo.
goto fim
:e7c_ok
echo  Desativa a mudanca de uma atualizacao de 2021 que causou o erro.
echo  Prefira atualizar o Windows; use isto se nao for possivel.
echo  E preciso reiniciar o PC depois.
echo.
call :confirmar || goto %VOLTA%
call :setval "%KFEAT%" 713073804 0
if errorlevel 1 goto falhou
call :spooler
if errorlevel 1 goto falhou
echo.
echo  Reinicie o PC para o ajuste valer.
goto fim

:smb
call :titulo "Liberar acesso a pastas de rede \\ no Windows 11"
echo  Rode no PC que esta tentando ACESSAR a pasta. Este ajuste:
echo   - deixa de exigir assinatura SMB
echo   - permite entrar como convidado, sem usuario e senha
echo.
echo  %Y%ATENCAO:%N% isso reduz a seguranca. Alguem na mesma rede pode se
echo  passar pelo servidor ou alterar arquivos no caminho. Use so em
echo  rede confiavel. Para desfazer: Sistema, opcao 2.
echo.
call :confirmar || goto %VOLTA%
call :guardar "%KSMB%" RequireSecuritySignature
if errorlevel 1 goto falhou
call :guardar "%KSMB%" AllowInsecureGuestAuth
if errorlevel 1 goto falhou
powershell -NoProfile -Command "$ErrorActionPreference='Stop'; try { Set-SmbClientConfiguration -RequireSecuritySignature $false -Force -Confirm:$false; Set-SmbClientConfiguration -EnableInsecureGuestLogons $true -Force -Confirm:$false; Get-SmbClientConfiguration | Format-List RequireSecuritySignature,EnableInsecureGuestLogons } catch { Write-Host $_ -ForegroundColor Red; exit 1 }"
if errorlevel 1 goto falhou
goto pronto

:comp_on
call :titulo "Ativar compartilhamento de rede"
echo  Vai deixar as opcoes avancadas de compartilhamento assim:
echo   - Descoberta de rede                    ativada, privada e publica
echo   - Arquivos e impressoras                ativado, privada e publica
echo   - Pasta publica                         ativada
echo   - Criptografia                          128 bits
echo   - Protegido por senha                   DESATIVADO
echo.
echo  %Y%ATENCAO:%N% qualquer pessoa na mesma rede podera abrir, sem senha, o
echo  que estiver compartilhado para Todos. Vale tambem em redes publicas:
echo  evite em notebook usado fora da empresa.
echo.
call :confirmar || goto %VOLTA%
set "MODO=ativar"
goto comp_run

:comp_off
call :titulo "Desativar compartilhamento de rede"
echo  Desliga a descoberta de rede e o compartilhamento de arquivos e
echo  impressoras, e volta a exigir senha. Outros PCs deixam de acessar
echo  as pastas e impressoras deste computador.
echo.
call :confirmar || goto %VOLTA%
set "MODO=desativar"

:comp_run
echo.
powershell -NoProfile -Command "$t=[IO.File]::ReadAllText($env:SELF); & ([scriptblock]::Create($t.Substring($t.LastIndexOf('#PS-REDE'+'#')))) $env:MODO"
if errorlevel 1 goto falhou
goto pronto

:office
call :titulo "Remover todos os Office instalados"
echo  Office encontrados neste PC:
powershell -NoProfile -Command "$k='HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'; $n=@(Get-ItemProperty $k -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName -match '^Microsoft (Office|365|OneNote|Visio|Project)' } | Select-Object -ExpandProperty DisplayName | Sort-Object -Unique); if($n.Count){ $n | ForEach-Object { Write-Host ('   - '+$_) } } else { Write-Host '   (nenhum na lista de programas)' }"
echo.
echo  %Y%ATENCAO:%N% remove TODOS, inclusive Office comprado, Visio e Project.
echo  Nao da para desfazer: sera preciso instalar e ativar de novo.
echo  Salve seus arquivos. Word, Excel, Outlook e Teams serao fechados.
echo  Precisa de internet: baixa a ferramenta oficial da Microsoft e
echo  aceita os termos de uso dela.
echo.
call :confirmar || goto %VOLTA%
set "OFDIR=%DIR%\RemoverOffice"
if exist "%OFDIR%" rd /s /q "%OFDIR%"
mkdir "%OFDIR%" || goto falhou
echo.
echo  Baixando da Microsoft...
powershell -NoProfile -Command "$ErrorActionPreference='Stop'; $ProgressPreference='SilentlyContinue'; try { [Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; $z=Join-Path $env:OFDIR 'gethelp.zip'; Invoke-WebRequest -UseBasicParsing -Uri 'https://aka.ms/SaRA_EnterpriseVersionFiles' -OutFile $z; Expand-Archive -Path $z -DestinationPath $env:OFDIR -Force } catch { Write-Host $_ -ForegroundColor Red; exit 1 }"
if errorlevel 1 goto falhou
set "OFEXE="
for /r "%OFDIR%" %%F in (GetHelpCmd.exe) do if exist "%%F" set "OFEXE=%%F"
if not defined OFEXE (
  echo  O pacote da Microsoft veio sem o GetHelpCmd.exe.
  goto falhou
)
powershell -NoProfile -Command "$s=Get-AuthenticodeSignature -LiteralPath $env:OFEXE; if($s.Status -ne 'Valid' -or $s.SignerCertificate.Subject -notmatch 'O=Microsoft Corporation'){ Write-Host '  Assinatura da Microsoft invalida. Nada foi executado.' -ForegroundColor Red; exit 1 }"
if errorlevel 1 goto falhou
echo  Fechando os programas do Office...
powershell -NoProfile -Command "Stop-Process -Name lync,winword,excel,msaccess,mstore,infopath,setlang,msouc,ois,onenote,outlook,powerpnt,mspub,groove,visio,winproj,graph,teams -Force -ErrorAction SilentlyContinue"
echo  Removendo. Pode demorar varios minutos, nao feche esta janela.
echo.
"%OFEXE%" -S OfficeScrubScenario -AcceptEula -OfficeVersion All
echo.
echo  Veja o resultado acima. Codigos da ferramenta da Microsoft:
echo   00 removido, reinicie o PC     06 ha programa do Office aberto
echo   09 falha ao remover            66 ou 68 nenhum Office encontrado
goto fim

:fila
call :titulo "Limpar fila de impressao"
echo  Todos os documentos aguardando impressao serao apagados.
echo.
call :confirmar || goto %VOLTA%
net stop spooler /y
sc query spooler | find "STOPPED" >nul
if errorlevel 1 goto falhou
del /f /q "%SystemRoot%\System32\spool\PRINTERS\*.spl" "%SystemRoot%\System32\spool\PRINTERS\*.shd" 2>nul
net start spooler
if errorlevel 1 goto falhou
goto pronto

:reiniciar
call :titulo "Reiniciar o spooler"
call :spooler
if errorlevel 1 goto falhou
goto pronto

:conectar
call :titulo "Conectar a uma impressora de rede"
echo  Na janela que vai abrir, selecione a impressora ou digite
echo  \\NOME-DO-PC\NOME-DA-IMPRESSORA
start "" /wait rundll32 printui.dll,PrintUIEntry /il
call :spooler
if errorlevel 1 goto falhou
goto pronto

:teste
call :titulo "Imprimir pagina de teste"
rem Reinicia antes: reiniciar depois poderia cortar a pagina de teste
call :spooler
if errorlevel 1 goto falhou
powershell -NoProfile -Command "$p=Get-CimInstance Win32_Printer -Filter 'Default=TRUE'; if(!$p){Write-Host '  Nenhuma impressora padrao definida.'; exit 1}; Write-Host ('  Enviando para: '+$p.Name); $r=Invoke-CimMethod -InputObject $p -MethodName PrintTestPage -ErrorAction Stop; if($r.ReturnValue -ne 0){exit 1}"
if errorlevel 1 goto falhou
goto pronto

:diag
call :titulo "Diagnostico"
ver
sc query spooler | find "STATE"
powershell -NoProfile -Command "Get-CimInstance Win32_Printer | Format-Table Name,Default,Shared,PortName,DriverName -AutoSize | Out-String -Width 200"
echo  Ajustes no registro (sem linha = padrao do Windows):
reg query "%KUSER%" /v LegacyDefaultPrinterMode 2>nul | find "REG_"
reg query "%KRPC%" 2>nul | find "REG_"
reg query "%KPRINT%" /v RpcAuthnLevelPrivacyEnabled 2>nul | find "REG_"
reg query "%KFEAT%" /v 713073804 2>nul | find "REG_"
reg query "%KSMB%" /v RequireSecuritySignature 2>nul | find "REG_"
reg query "%KSMB%" /v AllowInsecureGuestAuth 2>nul | find "REG_"
goto fim

:botao_teste
call :titulo "Teste: abrir o link"
powershell -NoProfile -Command "$t=[IO.File]::ReadAllText($env:SELF); $i=$t.LastIndexOf('#PS-TESTE'+'#'); $f=$t.LastIndexOf('#PS-REDE'+'#'); & ([scriptblock]::Create($t.Substring($i,$f-$i)))"
if "%errorlevel%"=="20" goto %VOLTA%
if errorlevel 1 goto falhou
goto fim

:desfazer
call :titulo "Desfazer ajustes de impressora e rede"
if not exist "%STATE%" (
  echo  Nenhum ajuste para desfazer.
  goto fim
)
echo  Os valores voltarao ao que eram antes desta ferramenta.
echo.
call :confirmar || goto %VOLTA%
set "ERRO="
for /f "usebackq tokens=1-3 delims=;" %%A in ("%STATE%") do call :voltar "%%A" "%%B" "%%C"
if defined ERRO goto falhou
del "%STATE%"
call :spooler
if errorlevel 1 goto falhou
echo.
echo  Se desfez o ajuste do 7c ou das pastas de rede, reinicie o PC.
goto pronto

:internet
call :titulo "Reparar a internet"
echo  Limpa o DNS, renova o IP e redefine o Winsock. Depois testa a
echo  conexao e mostra onde esta a falha.
echo.
echo  %Y%ATENCAO:%N% a conexao pode cair por alguns segundos. Se voce estiver
echo  em acesso remoto, pode perder o acesso. Alguns programas de VPN
echo  podem precisar ser reinstalados.
echo.
call :confirmar || goto %VOLTA%
echo.
echo  Limpando o DNS...
ipconfig /flushdns >nul
echo  Renovando o IP...
ipconfig /renew >nul 2>&1
echo  Redefinindo o Winsock...
netsh winsock reset >nul
if errorlevel 1 goto falhou
echo.
call :ps INTERNET
echo.
echo  Reinicie o PC para o reparo do Winsock valer.
goto fim

:relatorio
call :titulo "Relatorio do PC"
echo  Coletando informacoes...
call :ps RELATORIO
if errorlevel 1 goto falhou
goto fim

:limpeza
call :titulo "Limpeza de disco"
echo  Apaga, sem poder desfazer:
echo   - temporarios do Windows e de todos os usuarios, com mais de 1 dia
echo   - arquivos baixados pelo Windows Update (ele baixa de novo se precisar)
echo  A lixeira e perguntada separadamente.
echo.
call :confirmar || goto %VOLTA%
echo.
call :ps LIMPEZA
if errorlevel 1 goto falhou
goto fim

:reparar
call :titulo "Reparar o Windows"
echo  Verifica e corrige arquivos do Windows. Nao apaga seus arquivos.
echo  Precisa de internet e pode demorar de 15 minutos a 1 hora.
echo  Nao feche a janela nem desligue o PC.
echo.
call :confirmar || goto %VOLTA%
echo.
echo  %T%Etapa 1 de 2: DISM%N%
dism /Online /Cleanup-Image /RestoreHealth
set "RDISM=%errorlevel%"
echo.
echo  %T%Etapa 2 de 2: SFC%N%
sfc /scannow
echo.
if "%RDISM%"=="0" echo  DISM: %G%concluido%N%
if "%RDISM%"=="3010" echo  DISM: %G%concluido, falta reiniciar o PC%N%
if not "%RDISM%"=="0" if not "%RDISM%"=="3010" echo  DISM: %E%falhou, codigo %RDISM%%N%. Veja a internet e tente de novo.
echo  SFC: veja a mensagem final dele, logo acima:
echo   nao encontrou violacoes     esta tudo certo
echo   encontrou e reparou         reinicie o PC
echo   nao pode reparar alguns     reinicie e rode esta opcao de novo
goto fim

:programas
call :titulo "Instalar programas basicos"
call :ps PROGRAMAS
if "%errorlevel%"=="20" goto %VOLTA%
if errorlevel 1 goto falhou
goto fim

:pronto
echo.
echo  %G%CONCLUIDO.%N% Se o erro continuar, reinicie o PC e teste de novo.
goto fim
:falhou
echo.
echo  %E%NAO FOI POSSIVEL CONCLUIR.%N% Veja a mensagem acima.
:fim
echo.
echo  %D%Pressione uma tecla para voltar...%N%
pause >nul
goto %VOLTA%

rem === Funcoes ===
rem Executa um dos blocos de PowerShell do fim deste arquivo
:ps
set "BLOCO=%~1"
powershell -NoProfile -Command "$t=[IO.File]::ReadAllText($env:SELF); $i=$t.LastIndexOf('#PS-'+$env:BLOCO+'#'); $f=$t.IndexOf('#PS-',$i+5); & ([scriptblock]::Create($t.Substring($i,$f-$i)))"
exit /b %errorlevel%

:estado
set "SPOOL=%E%PARADO%N%"
sc query spooler | find "RUNNING" >nul && set "SPOOL=%G%ATIVO%N%"
exit /b 0

:titulo
echo  %TOPO%
echo    %T%%~1%N%
echo  %BASE%
echo.
exit /b 0

:confirmar
<nul set /p "=%Y%  Continuar? [S/N]%N% "
choice /c SN /n
if errorlevel 2 exit /b 1
exit /b 0

:spooler
echo.
echo  Reiniciando o spooler...
net stop spooler /y
net start spooler
exit /b %errorlevel%

rem Guarda o valor original (so na primeira vez) e grava o novo
:setval
call :guardar "%~1" %~2
if errorlevel 1 exit /b 1
reg add "%~1" /v %~2 /t REG_DWORD /d %~3 /f
exit /b %errorlevel%

:guardar
set "OLD=NONE"
for /f "tokens=3" %%V in ('reg query "%~1" /v %~2 2^>nul ^| find "REG_DWORD"') do set "OLD=%%V"
if exist "%STATE%" find /i "%~1;%~2;" "%STATE%" >nul 2>&1 && exit /b 0
>>"%STATE%" echo %~1;%~2;%OLD%|| exit /b 1
exit /b 0

:voltar
if "%~3"=="NONE" goto apagar
reg add "%~1" /v %~2 /t REG_DWORD /d %~3 /f || set "ERRO=1"
exit /b 0
:apagar
reg query "%~1" /v %~2 >nul 2>&1 || exit /b 0
reg delete "%~1" /v %~2 /f || set "ERRO=1"
exit /b 0

rem === Daqui para baixo e PowerShell, usado pelos botoes acima ===
#PS-INTERNET#
function Mostra($nome, $ok) {
  if ($ok) { Write-Host "  [OK]     $nome" -ForegroundColor Green } else { Write-Host "  [FALHOU] $nome" -ForegroundColor Red }
}
Write-Host '  Testando a conexao...'
$gw = $null
foreach ($n in 1..10) {
  $gw = Get-CimInstance Win32_NetworkAdapterConfiguration -Filter 'IPEnabled=TRUE' | ForEach-Object { $_.DefaultIPGateway } | Where-Object { $_ -match '^\d+\.' } | Select-Object -First 1
  if ($gw) { break }
  Start-Sleep 1
}
$rot = $false
if ($gw) { $rot = Test-Connection $gw -Count 2 -Quiet }
$net = $false
foreach ($ip in '1.1.1.1', '8.8.8.8') {
  $c = New-Object Net.Sockets.TcpClient
  try { if ($c.ConnectAsync($ip, 443).Wait(4000)) { $net = $true } } catch { } finally { $c.Close() }
  if ($net) { break }
}
$dns = $false
try { $dns = [Net.Dns]::GetHostAddresses('www.microsoft.com').Count -gt 0 } catch { }
Mostra "Roteador $gw" $rot
Mostra 'Internet' $net
Mostra 'DNS (nomes de sites)' $dns
Write-Host ''
if ($net -and $dns) { Write-Host '  A internet esta funcionando.' -ForegroundColor Green }
elseif ($net) { Write-Host '  A falha esta no DNS. Confira o DNS da placa de rede ou do roteador.' -ForegroundColor Yellow }
elseif (!$gw) { Write-Host '  O PC nao recebeu um roteador. Confira cabo, Wi-Fi e a placa de rede.' -ForegroundColor Yellow }
elseif ($rot) { Write-Host '  O PC chega no roteador, mas nao na internet. Confira o modem ou a operadora.' -ForegroundColor Yellow }
else { Write-Host '  O roteador nao respondeu. Confira cabo, Wi-Fi ou reinicie o roteador.' -ForegroundColor Yellow }
exit 0

#PS-RELATORIO#
$r = New-Object Collections.Generic.List[string]
function Secao($nome, [scriptblock]$acao) {
  $r.Add(''); $r.Add("=== $nome ===")
  try { $l = @(& $acao); if ($l.Count) { foreach ($x in $l) { $r.Add("$x") } } else { $r.Add('(nada encontrado)') } }
  catch { $r.Add('(nao foi possivel ler)') }
}
function GB($n) { '{0:N1} GB' -f ($n / 1GB) }
$ErrorActionPreference = 'Stop'
$r.Add('RELATORIO DO PC'); $r.Add('Gerado em ' + (Get-Date -Format 'dd/MM/yyyy HH:mm'))
Secao 'Computador' {
  $c = Get-CimInstance Win32_ComputerSystem; $b = Get-CimInstance Win32_BIOS
  "Nome: $($c.Name)"; "Usuario: $($c.UserName)"; "Dominio ou grupo: $($c.Domain)"
  "Fabricante: $($c.Manufacturer)"; "Modelo: $($c.Model)"; "Numero de serie: $($b.SerialNumber)"
}
Secao 'Windows' {
  $o = Get-CimInstance Win32_OperatingSystem
  $v = (Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion').DisplayVersion
  "$($o.Caption) $v, build $($o.BuildNumber), $($o.OSArchitecture)"
  "Instalado em: $($o.InstallDate.ToString('dd/MM/yyyy'))"; "Ligado desde: $($o.LastBootUpTime.ToString('dd/MM/yyyy HH:mm'))"
}
Secao 'Processador' { Get-CimInstance Win32_Processor | ForEach-Object { "$($_.Name.Trim()), $($_.NumberOfCores) nucleos" } }
Secao 'Memoria' {
  'Total: ' + (GB (Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory)
  Get-CimInstance Win32_PhysicalMemory | ForEach-Object { "$($_.DeviceLocator): $(GB $_.Capacity), $($_.Speed) MHz, $("$($_.Manufacturer)".Trim())" }
}
Secao 'Discos (Healthy = saudavel)' { Get-PhysicalDisk | ForEach-Object { "$($_.FriendlyName): $($_.MediaType), $(GB $_.Size), saude: $($_.HealthStatus)" } }
Secao 'Espaco livre' { Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | ForEach-Object { "$($_.DeviceID) $(GB $_.FreeSpace) livres de $(GB $_.Size)" } }
Secao 'Video' { Get-CimInstance Win32_VideoController | ForEach-Object { $_.Name } }
Secao 'Rede' { Get-CimInstance Win32_NetworkAdapterConfiguration -Filter 'IPEnabled=TRUE' | ForEach-Object { "$($_.Description)"; "  IP: $($_.IPAddress -join ', ')"; "  Roteador: $($_.DefaultIPGateway -join ', ')"; "  DNS: $($_.DNSServerSearchOrder -join ', ')"; "  MAC: $($_.MACAddress)" } }
Secao 'Impressoras' { Get-CimInstance Win32_Printer | ForEach-Object { "$($_.Name), porta $($_.PortName)$(if ($_.Default) { ' (padrao)' })" } }
Secao 'Antivirus' { Get-CimInstance -Namespace root\SecurityCenter2 -ClassName AntiVirusProduct | ForEach-Object { $_.displayName } }
try {
  $arq = Join-Path ([Environment]::GetFolderPath('Desktop')) ("Relatorio $env:COMPUTERNAME " + (Get-Date -Format 'yyyy-MM-dd HHmm') + '.txt')
  Set-Content -LiteralPath $arq -Value $r -Encoding UTF8
} catch { Write-Host "  $_" -ForegroundColor Red; exit 1 }
$r | ForEach-Object { Write-Host "  $_" }
Write-Host ''
Write-Host "  Salvo em: $arq" -ForegroundColor Green
exit 0

#PS-LIMPEZA#
$script:apagado = 0
$limite = (Get-Date).AddDays(-1)
# Nao segue atalhos de pasta e pula arquivos em uso
function Limpar($pasta, $limite) {
  foreach ($i in @(Get-ChildItem -LiteralPath $pasta -Force -ErrorAction SilentlyContinue)) {
    if ($i.Attributes -band [IO.FileAttributes]::ReparsePoint) { continue }
    $velho = ($i.LastWriteTime -lt $limite) -and ($i.CreationTime -lt $limite)
    if ($i.PSIsContainer) {
      Limpar $i.FullName $limite
      if ($velho) { try { [IO.Directory]::Delete($i.FullName) } catch { } }
    } elseif ($velho) {
      $n = $i.Length
      try { [IO.File]::Delete($i.FullName); $script:apagado += $n } catch { }
    }
  }
}
function Etapa($nome, $pasta, $limite) {
  if (!(Test-Path -LiteralPath $pasta)) { return }
  $antes = $script:apagado
  Limpar $pasta $limite
  Write-Host ('  {0}: {1:N0} MB' -f $nome, (($script:apagado - $antes) / 1MB))
}
if (!$env:SystemRoot) { Write-Host '  Pasta do Windows nao encontrada.' -ForegroundColor Red; exit 1 }
Etapa 'Temporarios do Windows' (Join-Path $env:SystemRoot 'Temp') $limite
foreach ($p in @(Get-CimInstance Win32_UserProfile -Filter 'Special=FALSE')) {
  if ($p.LocalPath) { Etapa "Temporarios de $(Split-Path $p.LocalPath -Leaf)" (Join-Path $p.LocalPath 'AppData\Local\Temp') $limite }
}
$ligados = @(Get-Service wuauserv, bits -ErrorAction SilentlyContinue | Where-Object { $_.Status -eq 'Running' })
try {
  $ligados | Stop-Service -Force -ErrorAction Stop
  Etapa 'Cache do Windows Update' (Join-Path $env:SystemRoot 'SoftwareDistribution\Download') (Get-Date).AddDays(1)
} catch { Write-Host '  Cache do Windows Update: em uso, foi pulado.' -ForegroundColor Yellow }
finally { $ligados | Start-Service -ErrorAction SilentlyContinue }
Write-Host ''
if ((Read-Host '  Esvaziar tambem a lixeira deste usuario? Nao da para desfazer [S/N]') -match '^[sS]') {
  try { Clear-RecycleBin -Force -ErrorAction Stop; Write-Host '  Lixeira esvaziada.' }
  catch { Write-Host '  A lixeira ja estava vazia ou nao pode ser esvaziada.' -ForegroundColor Yellow }
}
Write-Host ''
Write-Host ('  Liberado, sem contar a lixeira: {0:N0} MB' -f ($script:apagado / 1MB)) -ForegroundColor Green
$d = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='$env:SystemDrive'"
Write-Host ('  Espaco livre em {0} {1:N1} GB' -f $env:SystemDrive, ($d.FreeSpace / 1GB))
exit 0

#PS-PROGRAMAS#
$lista = @(
  @('Google Chrome', 'Google.Chrome'),
  @('7-Zip', '7zip.7zip'),
  @('AnyDesk', 'AnyDesk.AnyDesk'),
  @('Adobe Acrobat Reader', 'Adobe.Acrobat.Reader.64-bit'),
  @('Java 8 (Temurin, gratuito)', 'EclipseAdoptium.Temurin.8.JRE'),
  @('TeamViewer', 'TeamViewer.TeamViewer')
)
$wg = Join-Path $env:LOCALAPPDATA 'Microsoft\WindowsApps\winget.exe'
if (!(Test-Path $wg)) {
  $wg = $null
  $pac = Get-AppxPackage Microsoft.DesktopAppInstaller -ErrorAction SilentlyContinue | Select-Object -First 1
  if ($pac) { $x = Join-Path $pac.InstallLocation 'winget.exe'; if (Test-Path $x) { $wg = $x } }
}
if (!$wg) {
  Write-Host '  O winget nao esta neste PC. Atualize o "Instalador de Aplicativo"' -ForegroundColor Yellow
  Write-Host '  na Microsoft Store e tente de novo.' -ForegroundColor Yellow
  exit 1
}
for ($i = 0; $i -lt $lista.Count; $i++) { Write-Host "  [$($i + 1)] $($lista[$i][0])" }
Write-Host ''
Write-Host '  Digite os numeros (exemplo: 1 2), T para todos ou Enter para voltar.'
Write-Host '  Ao continuar, voce aceita os termos de uso de cada programa.'
$resp = (Read-Host '  Instalar').Trim()
if (!$resp) { exit 20 }
if ($resp -match '^[tT]$') { $esc = @(1..$lista.Count) }
else { $esc = @([regex]::Matches($resp, '\d+') | ForEach-Object { [int]$_.Value } | Where-Object { $_ -ge 1 -and $_ -le $lista.Count } | Select-Object -Unique) }
if (!$esc.Count) { Write-Host '  Opcao invalida.' -ForegroundColor Red; exit 1 }
$res = @()
foreach ($n in $esc) {
  $p = $lista[$n - 1]
  Write-Host ''
  Write-Host "  Instalando $($p[0])..." -ForegroundColor Cyan
  & $wg install --id $p[1] --exact --source winget --silent --accept-package-agreements --accept-source-agreements | Out-Host
  $c = $LASTEXITCODE
  if ($c -eq 0) { $s = 'OK' } elseif ($c -in -1978335189, -1978335135) { $s = 'JA INSTALADO' } else { $s = "FALHOU, codigo $c" }
  $res += , @($p[0], $s)
}
Write-Host ''
$ruim = $false
foreach ($x in $res) {
  if ($x[1] -like 'FALHOU*') { $ruim = $true; $cor = 'Red' } else { $cor = 'Green' }
  Write-Host "  $($x[0]): $($x[1])" -ForegroundColor $cor
}
if ($ruim) { exit 1 }
exit 0

#PS-TESTE#
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
try {
  # Le o link direto do arquivo, para aceitar links com o sinal de porcentagem
  $link = [regex]::Match($t, '(?mi)^set "COMANDO_TESTE=\s*irm\s+([^\s|"]+)\s*\|\s*iex\s*"').Groups[1].Value.Trim("'")
  if ($link -notmatch '^https://') { throw 'Link nao configurado. Edite este arquivo e, na linha COMANDO_TESTE, troque a palavra LINK por um link https://' }
  Write-Host "  Vai executar: irm $link | iex"
  Write-Host '  O script desse link roda como administrador. Use so link confiavel.' -ForegroundColor Yellow
  Write-Host ''
  if ((Read-Host '  Continuar? [S/N]') -notmatch '^[sS]') { exit 20 }
  Write-Host '  Baixando...'
  [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
  $codigo = Invoke-RestMethod -UseBasicParsing -Uri $link
  if ($codigo -isnot [string] -or $codigo -match '^\s*<(!doctype|html)') { throw 'O link nao devolveu um script do PowerShell. Pode ser uma pagina ou um arquivo.' }
  $codigo = $codigo.TrimStart([char]0xFEFF)
  $ErrorActionPreference = 'Continue'
  $ProgressPreference = 'Continue'
  Invoke-Expression $codigo
  exit 0
} catch { Write-Host "  $_" -ForegroundColor Red; exit 1 }

#PS-REDE#
param([string]$Modo)
$ErrorActionPreference = 'Stop'
$ligar = ($Modo -eq 'ativar')
$script:falhas = 0
function Passo($nome, [scriptblock]$acao) {
  try { & $acao | Out-Null; Write-Host "  [OK]     $nome" -ForegroundColor Green }
  catch { $script:falhas++; Write-Host "  [FALHOU] $nome" -ForegroundColor Red; Write-Host "           $_" }
}
function Regras($grupo, $estado) {
  Get-NetFirewallRule -Group $grupo | Where-Object { "$($_.Profile)" -match 'Private|Public|Any' } | Set-NetFirewallRule -Enabled $estado
}
$estado = if ($ligar) { 'True' } else { 'False' }
$convidado = Get-LocalUser | Where-Object { $_.SID.Value -like 'S-1-5-21-*-501' }
$lsa = 'HKLM:\SYSTEM\CurrentControlSet\Control\Lsa'
$srv = 'HKLM:\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters'
$sid = New-Object Security.Principal.SecurityIdentifier 'S-1-1-0'
$todos = $sid.Translate([Security.Principal.NTAccount]).Value

# Tira ou recoloca o Convidado em "Negar acesso a este computador pela rede"
function NegarConvidado($negar) {
  $a = Join-Path $env:DIR 'direitos.inf'; $b = Join-Path $env:DIR 'direitos_novo.inf'; $db = Join-Path $env:DIR 'direitos.sdb'
  Remove-Item $a, $b, $db -ErrorAction SilentlyContinue
  secedit /export /cfg $a /areas USER_RIGHTS | Out-Null
  if (!(Test-Path $a)) { throw 'secedit nao exportou os direitos de usuario' }
  $linha = Get-Content $a | Where-Object { $_ -match '^SeDenyNetworkLogonRight' } | Select-Object -First 1
  $lista = @()
  if ($linha) { $lista = @(($linha -split '=', 2)[1].Split(',') | ForEach-Object { $_.Trim() } | Where-Object { $_ }) }
  $g = '*' + $convidado.SID.Value
  $lista = @($lista | Where-Object { $_ -ne $g -and $_ -ne $convidado.Name })
  if ($negar) { $lista += $g }
  $txt = '[Unicode]', 'Unicode=yes', '[Version]', 'signature="$CHICAGO$"', 'Revision=1', '[Privilege Rights]', ('SeDenyNetworkLogonRight = ' + ($lista -join ','))
  Set-Content -Path $b -Value $txt -Encoding Unicode
  secedit /configure /db $db /cfg $b /areas USER_RIGHTS | Out-Null
  $cod = $LASTEXITCODE
  Remove-Item $a, $b, $db -ErrorAction SilentlyContinue
  if ($cod -ne 0) { throw "secedit retornou $cod" }
}

if ($ligar) {
  Passo 'Servicos de descoberta de rede' {
    foreach ($s in 'fdPHost', 'FDResPub') { Set-Service $s -StartupType Automatic; Start-Service $s }
    Start-Service SSDPSRV
    Set-Service LanmanServer -StartupType Automatic; Start-Service LanmanServer
  }
}
Passo "Descoberta de rede: $(if ($ligar) {'ativada'} else {'desativada'})" { Regras '@FirewallAPI.dll,-32752' $estado }
Passo "Arquivos e impressoras: $(if ($ligar) {'ativado'} else {'desativado'})" { Regras '@FirewallAPI.dll,-28502' $estado }
if ($ligar) {
  Passo 'Configurar dispositivos automaticamente: ativado' {
    $k = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\NcdAutoSetup\Private'
    if (!(Test-Path $k)) { New-Item $k -Force }
    Set-ItemProperty $k AutoSetup 1 -Type DWord
  }
  Passo 'Pasta publica compartilhada' {
    # Igual ao Windows: compartilha a pasta Users e libera so a Publica para Todos
    if (Get-SmbShare -Name Publico -ErrorAction SilentlyContinue) { Remove-SmbShare -Name Publico -Force }
    $raiz = Split-Path $env:PUBLIC -Parent
    $u = Get-SmbShare -Name Users -ErrorAction SilentlyContinue
    if ($u -and $u.Path -ne $raiz) { throw "ja existe um compartilhamento Users em $($u.Path)" }
    if ($u) { Grant-SmbShareAccess -Name Users -AccountName $todos -AccessRight Full -Force }
    else { New-SmbShare -Name Users -Path $raiz -FullAccess $todos -Description 'Criado por Ferramentas de Suporte' }
    icacls $env:PUBLIC /grant '*S-1-1-0:(OI)(CI)F' | Out-Null
    if ($LASTEXITCODE -ne 0) { throw 'icacls falhou' }
  }
  Passo 'Criptografia de 128 bits' {
    Set-ItemProperty "$lsa\MSV1_0" NtlmMinClientSec 0x20000000 -Type DWord
    Set-ItemProperty "$lsa\MSV1_0" NtlmMinServerSec 0x20000000 -Type DWord
  }
  Passo 'Compartilhamento protegido por senha: desativado' {
    if (!$convidado) { throw 'conta Convidado nao encontrada' }
    NegarConvidado $false
    Set-ItemProperty $lsa everyoneincludesanonymous 1 -Type DWord
    Set-ItemProperty $srv restrictnullsessaccess 0 -Type DWord
    Enable-LocalUser -SID $convidado.SID
  }
  try {
    if ((Get-SmbServerConfiguration).RequireSecuritySignature) {
      Write-Host ''
      Write-Host '  AVISO: este PC exige assinatura SMB para quem se conecta a ele.' -ForegroundColor Yellow
      Write-Host '  Com isso o Windows pode recusar o acesso sem senha.' -ForegroundColor Yellow
    }
  } catch { }
} else {
  Passo 'Pasta publica: compartilhamento removido' {
    if (Get-SmbShare -Name Publico -ErrorAction SilentlyContinue) { Remove-SmbShare -Name Publico -Force }
    $u = Get-SmbShare -Name Users -ErrorAction SilentlyContinue
    if ($u -and $u.Description -eq 'Criado por Ferramentas de Suporte') { Remove-SmbShare -Name Users -Force }
    icacls $env:PUBLIC /remove:g '*S-1-1-0' | Out-Null
    if ($LASTEXITCODE -ne 0) { throw 'icacls falhou' }
  }
  Passo 'Compartilhamento protegido por senha: ativado' {
    if ($convidado) { Disable-LocalUser -SID $convidado.SID; NegarConvidado $true }
    Set-ItemProperty $lsa everyoneincludesanonymous 0 -Type DWord
    Set-ItemProperty $srv restrictnullsessaccess 1 -Type DWord
  }
  Passo 'Servicos de descoberta no modo manual' { Set-Service fdPHost -StartupType Manual; Set-Service FDResPub -StartupType Manual }
}
if ($script:falhas) { exit 1 }
exit 0
