/*
 *   HM PCOT - Administrador de Cyber cafes, Internet cafes y similares.
 *   Copyright (c) 2004-2005  Hector Mauricio Rodríguez Segura
 *   ranametal at users dot sourceforge dot net
 *
 *   [LICENSE HERE]
 *
 *  Configuración para el programa instalador (Windows)
 *
 */

; { $Id: config.nsh,v 1.8 2006/03/09 03:02:19 ranametal Exp $ }

!define VER_MAY "0"
!define VER_MIN "1"
!define VER_REV "17"
!define FULL_VER "${VER_MAY}.${VER_MIN}.${VER_REV}"

!packhdr tmpexe.tmp "UPX --best -q --compress-icons=0 tmpexe.tmp"

;!include "lang.nsh"
