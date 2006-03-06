REM CommandInterpreter: $(COMSPEC)
@echo off
REM /*
REM  *   HM PCOT - Administrador de Cyber cafes, Internet cafes y similares.
REM  *   Copyright (c) 2004-2005  Hector Mauricio Rodríguez Segura
REM  *   ranametal at users dot sourceforge dot net
REM  *
REM  *   [LICENSE HERE]
REM  *
REM  *  Script para compilar los paquetes de instalación (Windows)
REM  *
REM  */

REM { $Id: build.bat,v 1.3 2006/02/28 19:46:16 ranametal Exp $ }

REM Cambiar esto en caso de haber instalado NSIS en otro directorio
REM NSIS puede ser obtenido de http://nsis.sourceforge.net/ tamnien se
REM recomienda visitar http://hmne.sourceforge.net/
set NSISDIR=C:\Archivos de programa\NSIS
set NSIS="%NSISDIR%\makensis.exe"

REM StripReloc debe estar en el PATH del sistema. Por ejemplo en
REM C:\Windows
REM StripReloc puede ser obtenido en http://jrsoftware.org y UPX en
echo Comprimiendo los ejecutables
StripReloc ..\..\Client\pcotc.exe ..\..\Server\pcots.exe ..\..\Server\pcotsc.exe

echo Compilando el paquete instalador (Servidor)
%NSIS% server.nsi
if errorlevel 1 goto failed
%NSIS% /DHM_PCOT_NO_USE_MG server.nsi
if errorlevel 1 goto failed
%NSIS% server-updater.nsi
if errorlevel 1 goto failed

echo Compilando el paquete instalador (Cliente)
%NSIS% client.nsi
if errorlevel 1 goto failed

%NSIS% client-updater.nsi
if errorlevel 1 goto failed

echo Listo!!!
pause
goto exit

:failed
echo Error al compilar los instaladores
exit /b 1

:exit
