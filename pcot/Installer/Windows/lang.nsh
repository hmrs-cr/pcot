/*
 *   HM PCOT - Administrador de Cyber cafes, Internet cafes y similares.
 *   Copyright (c) 2004-2005  Hector Mauricio Rodríguez Segura
 *   ranametal at users dot sourceforge dot net
 *
 *   [LICENSE HERE]
 *
 *  Traducción del programa instalador (Windows)
 *
 */

; { $Id: lang.nsh,v 1.2 2005/05/24 19:50:49 hm Exp $ }


; Spanish strings
LangString PCOT_LANG_NAME ${LANG_SPANISH} "Español"

LangString PCOT_COPING_TOTEMPDIR ${LANG_SPANISH} "Copiando a directorio temporal..."
LangString PCOT_NOADMIN_LOGGED ${LANG_SPANISH} "No puede instalar el programa porque no tiene suficientes permisos para hacerlo."
LangString PCOT_CLOSEAPP_BEFOREINSTALL ${LANG_SPANISH} "Debe cerrar $(^Name) antes de reinstalarlo o actualizarlo"
LangString PCOT_CHANGING_ACL ${LANG_SPANISH} "Cambiando permisos de archivo..."

LangString PCOT_CONGIG_PAGE_TITLE ${LANG_SPANISH} "Configuración"
LangString PCOT_CONFIG_PAGE_SUBTITLE ${LANG_SPANISH} "Configuración de $(^Name)"
!ifdef HMPCOT_CLIENT
LangString PCOT_SERVER_CONFIG ${LANG_SPANISH} "Configuración del servidor"
LangString PCOT_SERVER_IP ${LANG_SPANISH} "¿Cual es la maquina donde está el servidor de HM PC Over Time?"
LangString PCOT_SERVER_PORT ${LANG_SPANISH} "¿Cual es el puerto donde el servidor de HM PC Over Time está corriendo?"
LangString PCOT_SERVER_PASSWORDBOX ${LANG_SPANISH} "Clave de acceso"
LangString PCOT_SERVER_PASSWORD ${LANG_SPANISH} "Escriba la clave que le permitirá desbloquear esta computadora sin necesidad del servidor:"
LangString PCOT_SERVER_CONFIRM_PASSWORD ${LANG_SPANISH} "Por favor confirme la clave:"
LangString PCOT_SERVER_LOCKSCREEN ${LANG_SPANISH} "Bloquear pantalla al iniciar la computadora"
LangString PCOT_SERVER_NOSERVERIP ${LANG_SPANISH} "Debe indicar el nombre o dirección IP del servidor"
LangString PCOT_SERVER_NOPASSWORD ${LANG_SPANISH} "Debe escribir la clave que le permitirá controlar $(^Name) sin necesidad del servidor"
LangString PCOT_SERVER_NOSAMEPASSWORD ${LANG_SPANISH} "Las claves no coinciden. Por favor vuelva a escribirlas"
!endif

; English strings
LangString PCOT_LANG_NAME ${LANG_ENGLISH} "English"

LangString PCOT_COPING_TOTEMPDIR ${LANG_ENGLISH} "Coping to temporal diretory..."
LangString PCOT_NOADMIN_LOGGED ${LANG_ENGLISH} "You must be logged in as an administrator when installing this program."
LangString PCOT_CLOSEAPP_BEFOREINSTALL ${LANG_ENGLISH} "You must close $(^Name) before update or reinstal it"
LangString PCOT_CHANGING_ACL ${LANG_ENGLISH} "Changing file premisions..."

LangString PCOT_CONGIG_PAGE_TITLE ${LANG_ENGLISH} "Configuration"
LangString PCOT_CONFIG_PAGE_SUBTITLE ${LANG_ENGLISH} "$(^Name) configuration"
!ifdef HMPCOT_CLIENT
LangString PCOT_SERVER_CONFIG ${LANG_ENGLISH} "Server configuration"
LangString PCOT_SERVER_IP ${LANG_ENGLISH} "Wath is the IP addrees of the machine where the HM PC Over Time server is running?"
LangString PCOT_SERVER_PORT ${LANG_ENGLISH} "Wath is the port where the HM PC Over Time server is running?"
LangString PCOT_SERVER_PASSWORDBOX ${LANG_ENGLISH} "Access password"
LangString PCOT_SERVER_PASSWORD ${LANG_ENGLISH} "Write the password that will allow you to unlock this computer without the server:"
LangString PCOT_SERVER_CONFIRM_PASSWORD ${LANG_ENGLISH} "Please confirm the password:"
LangString PCOT_SERVER_LOCKSCREEN ${LANG_ENGLISH} "Lock screen at computer startup"
LangString PCOT_SERVER_NOSERVERIP ${LANG_ENGLISH} "Please specify the server IP address"
LangString PCOT_SERVER_NOPASSWORD ${LANG_ENGLISH} "Please specify a password"
LangString PCOT_SERVER_NOSAMEPASSWORD ${LANG_ENGLISH} "The passwords are not the same. Please enter the passwords again"
!endif
