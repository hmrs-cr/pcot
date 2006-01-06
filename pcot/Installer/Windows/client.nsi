/*
 *   HM PCOT - Administrador de Cyber cafes, Internet cafes y similares.
 *   Copyright (c) 2004-2005  Hector Mauricio Rodríguez Segura
 *   ranametal at users dot sourceforge dot net
 *
 *   [LICENSE HERE]
 *
 *  Programa instalador para el cliente (Windows)
 *
 */

; { $Id: client.nsi,v 1.1 2005/12/15 20:26:14 ranametal Exp $ }

!define HMPCOT_CLIENT
!include "config.nsh"

!define PRODUCT_NAME "HM PC Over Time (client)"
!define PRODUCT_VERSION "${VER_MAY}.${VER_MIN}.${VER_REV}"
!define PRODUCT_PUBLISHER "HM Software"
!define PRODUCT_DIR_REGKEY "Software\Microsoft\Windows\CurrentVersion\App Paths\pcotc.exe"
!define PRODUCT_UNINST_KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\${PRODUCT_NAME}"
!define PRODUCT_UNINST_ROOT_KEY "HKLM"

SetCompressor /SOLID lzma

!include "MUI.nsh"

!define MUI_ABORTWARNING
!define MUI_ICON "${NSISDIR}\Contrib\Graphics\Icons\modern-install.ico"
!define MUI_UNICON "${NSISDIR}\Contrib\Graphics\Icons\modern-uninstall.ico"

; Welcome page
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_LICENSE "..\..\license.txt"
; Directory page
!insertmacro MUI_PAGE_DIRECTORY
; Instfiles page
!insertmacro MUI_PAGE_INSTFILES
Page custom ConfigPage ConfigPageLeave
; Finish page
!define MUI_FINISHPAGE_RUN "$INSTDIR\pcotc.exe"
!insertmacro MUI_PAGE_FINISH

; Uninstaller pages
!insertmacro MUI_UNPAGE_INSTFILES

; Language files
!insertmacro MUI_LANGUAGE "Spanish"
!insertmacro MUI_LANGUAGE "English"
!include "lang.nsh"

; Reserve files
!insertmacro MUI_RESERVEFILE_INSTALLOPTIONS

; MUI end ------

!addplugindir .

Name "${PRODUCT_NAME} ${PRODUCT_VERSION}"
OutFile "..\pcot-client-${VER_MAY}-${VER_MIN}-${VER_REV}.exe"
InstallDir "$PROGRAMFILES\HMSoft\pcotc"
InstallDirRegKey HKLM "${PRODUCT_DIR_REGKEY}" ""
ShowInstDetails show
ShowUnInstDetails show

Function ConfigPage
  !insertmacro MUI_HEADER_TEXT "$(PCOT_CONGIG_PAGE_TITLE)" "$(PCOT_CONFIG_PAGE_SUBTITLE)"
  !insertmacro MUI_INSTALLOPTIONS_EXTRACT "client-config-page.ini"
  
  ReadINIStr $R0 "$INSTDIR\pcot.ini" "Server" "Host"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "client-config-page.ini" "Field 5" "State" "$R0"

  ReadINIStr $R0 "$INSTDIR\pcot.ini" "Server" "Port"
  IfErrors 0 +2
    StrCpy $R0 "5121"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "client-config-page.ini" "Field 6" "State" "$R0"

  ReadINIStr $R0 "$INSTDIR\pcot.ini" "Misc" "StartBloqued"
  IfErrors 0 +2
    StrCpy $R0 "1"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "client-config-page.ini" "Field 11" "State" "$R0"

  !insertmacro MUI_INSTALLOPTIONS_WRITE "client-config-page.ini" "Field 1" "Text" "$(PCOT_SERVER_CONFIG)"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "client-config-page.ini" "Field 4" "Text" "$(PCOT_SERVER_IP)"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "client-config-page.ini" "Field 3" "Text" "$(PCOT_SERVER_PORT)"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "client-config-page.ini" "Field 2" "Text" "$(PCOT_SERVER_PASSWORDBOX)"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "client-config-page.ini" "Field 9" "Text" "$(PCOT_SERVER_PASSWORD)"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "client-config-page.ini" "Field 7" "Text" "$(PCOT_SERVER_CONFIRM_PASSWORD)"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "client-config-page.ini" "Field 11" "Text" "$(PCOT_SERVER_LOCKSCREEN)"

  !insertmacro MUI_INSTALLOPTIONS_DISPLAY "client-config-page.ini"
FunctionEnd

!define SERVE_NAME_VAR $0
!define SERVER_PORT_VAR $1
!define PASSWORD_VAR $2
!define STARTBLOQUED_VAR $3

Function ConfigPageLeave
  !insertmacro MUI_INSTALLOPTIONS_READ ${SERVE_NAME_VAR} "client-config-page.ini" "Field 5" "State"
  StrCmp ${SERVE_NAME_VAR} "" 0 +3
    MessageBox MB_ICONSTOP|MB_OK "$(PCOT_SERVER_NOSERVERIP)"
    Abort
    
  !insertmacro MUI_INSTALLOPTIONS_READ ${SERVER_PORT_VAR} "client-config-page.ini" "Field 6" "State"
  !insertmacro MUI_INSTALLOPTIONS_READ ${STARTBLOQUED_VAR} "client-config-page.ini" "Field 11" "State"
  
  !insertmacro MUI_INSTALLOPTIONS_READ $R0 "client-config-page.ini" "Field 8" "State"
  !insertmacro MUI_INSTALLOPTIONS_READ $R1 "client-config-page.ini" "Field 10" "State"
  StrCmp $R0 $R1 0 invalid_pass
    StrCmp $R0 "" 0 get_md5
      MessageBox MB_ICONSTOP|MB_OK "$(PCOT_SERVER_NOPASSWORD)"
      Abort
    
get_md5:
    md5::GetMD5 $R0
    Pop ${PASSWORD_VAR}
    Goto end
    
invalid_pass:
  MessageBox MB_ICONSTOP|MB_OK "$(PCOT_SERVER_NOSAMEPASSWORD)"
  Abort
  
end:
  WriteINIStr "$INSTDIR\pcot.ini" "Server" "Host" "${SERVE_NAME_VAR}"
  StrCmp ${SERVER_PORT_VAR} "" +2
    WriteINIStr "$INSTDIR\pcot.ini" "Server" "Port" "${SERVER_PORT_VAR}"
  WriteINIStr "$INSTDIR\pcot.ini" "Misc" "PwdMD5" "${PASSWORD_VAR}"
  WriteINIStr "$INSTDIR\pcot.ini" "Misc" "StartBloqued" "${STARTBLOQUED_VAR}"
FunctionEnd

!define SPS_LENGHT 20
!define SPS_CMDLINE "SECOND_PROCESS_STAGE"
!define WIN_CLASS_NAME "HMPCOT-Client-9b6423b51352df091df1165c42eb074d"

Function .onInit
  UserInfo::GetAccountType
  Pop $R0
  StrCmp $R0 "Admin" find_window

    ; Este es un truquillo para WinXP. Cuando el nombre de un programa es setup.exe y
    ; este es ejecutado por un usuario sin privilegios aparece una ventana para poder
    ; ejecutarlo como administrador.

    ; Lo que se hace aquí es que el instalador se "autorenombra" a setup.exe si es posible
    ; para que en caso de ser ejecutado por un usuario común aparezca la ventana que permite
    ; ejecutarlo como administrador.

    StrCpy $R0 $CMDLINE ${SPS_LENGHT} -${SPS_LENGHT}
    StrCmp $R0 "${SPS_CMDLINE}" no_admin_abort

    Banner::show /NOUNLOAD "$(PCOT_COPING_TOTEMPDIR)"
    System::Call 'kernel32::GetModuleFileNameA(i 0, t .R0, i 1024) i r1'
    CopyFiles /SILENT "$R0" "$PLUGINSDIR\setup.exe"
    Banner::destroy

    ExecShell open "$PLUGINSDIR\setup.exe" "${SPS_CMDLINE}"

    IfErrors no_admin_abort

    RMDir /r /REBOOTOK "$PLUGINSDIR"

    Quit

no_admin_abort:
    MessageBox MB_ICONEXCLAMATION|MB_OK "$(PCOT_NOADMIN_LOGGED)"
    Abort
    
find_window:
  FindWindow $R0 "${WIN_CLASS_NAME}"
  IsWindow $R0 0 start
    MessageBox MB_OK|MB_ICONEXCLAMATION "$(PCOT_CLOSEAPP_BEFOREINSTALL)"
    Abort
start:
  !insertmacro MUI_LANGDLL_DISPLAY
FunctionEnd

Section "Main" SEC01
  SetOutPath "$INSTDIR"
  SetOverwrite ifnewer
  File "..\..\Client\pcotc.exe"
  SetShellVarContext all
  CreateShortCut "$SMSTARTUP\hmpcotc.lnk" "$INSTDIR\pcotc.exe"
  SetOverwrite off
  File /oname=pcot.ini "..\..\Client\default-config.ini"
  SetOutPath "$INSTDIR\Work"
#  File /oname=image.jpg "..\..\Client\Work\hm-logo.jpg"
  File /nonfatal /oname=image.jpg "..\..\Client\Work\hm-logo.jpg"
  SetOverwrite lastused
  SetOutPath "$INSTDIR\Lang"
  File "..\..\Client\Lang\*.lng"
SectionEnd

Section -Post
  WriteUninstaller "$INSTDIR\uninst.exe"
  WriteRegStr HKLM "${PRODUCT_DIR_REGKEY}" "" "$INSTDIR\pcotc.exe"
  WriteRegStr ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "DisplayName" "$(^Name)"
  WriteRegStr ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "UninstallString" "$INSTDIR\uninst.exe"
  WriteRegStr ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "DisplayIcon" "$INSTDIR\pcotc.exe"
  WriteRegStr ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "DisplayVersion" "${PRODUCT_VERSION}"
  WriteRegStr ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "Publisher" "${PRODUCT_PUBLISHER}"
  DetailPrint "$(PCOT_CHANGING_ACL)"
  SetDetailsPrint none
  ExecWait '"$INSTDIR\pcotc.exe" -setupacls'
  SetDetailsPrint lastused
  WriteINIStr "$INSTDIR\pcot.ini" "Misc" "Language" "$(PCOT_LANG_NAME)"
SectionEnd

Function un.onRebootFailed
  MessageBox MB_ICONSTOP|MB_OK "Ocurrió un error al reiniciar la computadora. Por favor reiniciela manualmente."
FunctionEnd

Function un.onUninstSuccess
  HideWindow
  IfRebootFlag 0 uninstsuccess
    MessageBox MB_ICONEXCLAMATION|MB_YESNO "Para que la desinstalación se complete correctamente debe reiniciar su computadora. ¿Desea reiniciar ahora?" IDNO uninstsuccess_end
    Reboot

uninstsuccess:
  MessageBox MB_ICONINFORMATION|MB_OK "La desinstalación de VClub finalizó satisfactoriamente."

uninstsuccess_end:
FunctionEnd

Function un.onInit
  UserInfo::GetAccountType
  Pop $R0
  StrCmp $R0 "Admin" find_window
    MessageBox MB_ICONSTOP|MB_OK "Para desinstalar $(^Name) debe tener permisos de administrador."
    Abort

find_window:
  FindWindow $R0 "${WIN_CLASS_NAME}"
  IsWindow $R0 0 start
    MessageBox MB_OK|MB_ICONEXCLAMATION "Debe cerrar $(^Name) antes de desinstalarlo"
    Abort
    
start:
  MessageBox MB_ICONQUESTION|MB_YESNO|MB_DEFBUTTON2 "¿Está completamente seguro que desea desinstalar $(^Name) junto con todos sus componentes?" IDYES +2
  Abort
FunctionEnd

Section Uninstall
  SetShellVarContext all
  Delete /REBOOTOK "$INSTDIR\uninst.exe"
  Delete /REBOOTOK "$INSTDIR\pcotc.exe"
  Delete /REBOOTOK "$INSTDIR\pcot.ini"
  Delete /REBOOTOK "$SMSTARTUP\hmpcotc.lnk"
  Delete /REBOOTOK "$INSTDIR\Lang\*.lng"
  Delete /REBOOTOK "$INSTDIR\Work\image.jpg"
  Delete /REBOOTOK "$INSTDIR\Work\exception.log"
  Delete "$INSTDIR\Work\pcotc.status"
  RMDir "$INSTDIR\Lang"
  RMDir "$INSTDIR\Work"
  RMDir "$INSTDIR"

  DeleteRegKey ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}"
  DeleteRegKey HKLM "${PRODUCT_DIR_REGKEY}"
  SetAutoClose true
SectionEnd
