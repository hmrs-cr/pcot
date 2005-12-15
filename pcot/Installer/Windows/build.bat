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

REM { $Id: build.bat,v 1.1 2005/05/28 21:59:41 hm Exp $ }

REM Cambiar esto en caso de haber instalado NSIS en otro directorio
REM NSIS puede ser obtenido de http://nsis.sourceforge.net/ tamnien se
REM recomienda visitar http://hmne.sourceforge.net/
set NSISDIR=C:\Archivos de programa\NSIS
set NSIS="%NSISDIR%\makensis.exe"

REM StripReloc y UPX deben estar en el PATH del sistema. Por ejemplo en
REM C:\Windows
REM StripReloc puede ser obtenido en http://jrsoftware.org y UPX en
REM http://upx.sourceforge.net/
echo Comprimiendo los ejecutables
StripReloc ..\..\Client\pcotc.exe ..\..\Server\pcots.exe ..\..\Server\pcotsc.exe
upx --best  ..\..\Client\pcotc.exe ..\..\Server\pcots.exe ..\..\Server\pcotsc.exe

echo Compilando el paquete instalador (Servidor)
%NSIS% server.nsi
echo Compilando el paquete instalador (Cliente)
%NSIS% client.nsi
