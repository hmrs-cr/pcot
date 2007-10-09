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

; { $Id: config.nsh,v 1.24 2007/10/05 18:51:26 ranametal Exp $ }

!define VER_MAY "0"
!define VER_MIN "1"
!define VER_REV "40"
!define FULL_VER "${VER_MAY}.${VER_MIN}.${VER_REV}"

!packhdr tmpexe.tmp "UPX --best -q --compress-icons=0 tmpexe.tmp"

;!include "lang.nsh"
