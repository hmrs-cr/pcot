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

; { $Id: client.nsi,v 1.18 2008/01/03 18:41:08 ranametal Exp $ }

!define HMPCOT_CLIENT
!include "config.nsh"
!include "sections.nsh"

!define MUI_COMPONENTSPAGE_SMALLDESC
!define PRODUCT_NAME "HM-PCOT (client)"
!define PRODUCT_VERSION "${VER_MAY}.${VER_MIN}.${VER_REV}"
!define PRODUCT_PUBLISHER "HM Software"
!define PRODUCT_DIR_REGKEY "Software\Microsoft\Windows\CurrentVersion\App Paths\pcotc.exe"
!define PRODUCT_UNINST_KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\${PRODUCT_NAME}"
!define PRODUCT_UNINST_ROOT_KEY "HKLM"

SetCompressor /SOLID lzma
RequestExecutionLevel admin

!system "StripReloc ..\..\Client\pcotc.exe"

!include "MUI.nsh"

!define MUI_ABORTWARNING
!define MUI_ICON "${NSISDIR}\Contrib\Graphics\Icons\modern-install.ico"
!define MUI_UNICON "${NSISDIR}\Contrib\Graphics\Icons\modern-uninstall.ico"

; Welcome page
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_LICENSE "..\..\license.txt"
!insertmacro MUI_PAGE_COMPONENTS
; Directory page
!insertmacro MUI_PAGE_DIRECTORY
; Instfiles page
!insertmacro MUI_PAGE_INSTFILES
Page custom ConfigPage ConfigPageLeave
Page custom AutoLoggPage AutoLoggPageLeave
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

var ConfigExists

Function ConfigPage
  StrCmp $ConfigExists "yes" 0 +2
    Abort

  !insertmacro MUI_HEADER_TEXT "$(PCOT_CONGIG_PAGE_TITLE)" "$(PCOT_CONFIG_PAGE_SUBTITLE)"
  !insertmacro MUI_INSTALLOPTIONS_EXTRACT "client-config-page.ini"
  
  ReadINIStr $R0 "$INSTDIR\pcot.ini" "Server" "Host"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "client-config-page.ini" "Field 4" "State" "$R0"

  ReadINIStr $R0 "$INSTDIR\pcot.ini" "Misc" "StartBloqued"
  IfErrors 0 +2
    StrCpy $R0 "1"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "client-config-page.ini" "Field 9" "State" "$R0"

  !insertmacro MUI_INSTALLOPTIONS_WRITE "client-config-page.ini" "Field 1" "Text" "$(PCOT_SERVER_CONFIG)"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "client-config-page.ini" "Field 3" "Text" "$(PCOT_SERVER_IP)"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "client-config-page.ini" "Field 2" "Text" "$(PCOT_SERVER_PASSWORDBOX)"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "client-config-page.ini" "Field 7" "Text" "$(PCOT_SERVER_PASSWORD)"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "client-config-page.ini" "Field 5" "Text" "$(PCOT_SERVER_CONFIRM_PASSWORD)"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "client-config-page.ini" "Field 9" "Text" "$(PCOT_SERVER_LOCKSCREEN)"

  !insertmacro MUI_INSTALLOPTIONS_DISPLAY "client-config-page.ini"
FunctionEnd

!define SERVE_NAME_VAR $0
!define PASSWORD_VAR $2
!define STARTBLOQUED_VAR $3

Function ConfigPageLeave
startCPL:
  !insertmacro MUI_INSTALLOPTIONS_READ ${SERVE_NAME_VAR} "client-config-page.ini" "Field 4" "State"
  StrCmp ${SERVE_NAME_VAR} "" 0 +3
    MessageBox MB_ICONSTOP|MB_OK "$(PCOT_SERVER_NOSERVERIP)"
    Abort
    
  !insertmacro MUI_INSTALLOPTIONS_READ ${STARTBLOQUED_VAR} "client-config-page.ini" "Field 9" "State"
  
  !insertmacro MUI_INSTALLOPTIONS_READ $R0 "client-config-page.ini" "Field 6" "State"
  !insertmacro MUI_INSTALLOPTIONS_READ $R1 "client-config-page.ini" "Field 8" "State"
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
  WriteINIStr "$INSTDIR\pcot.ini" "Misc" "PwdMD5" "${PASSWORD_VAR}"
  WriteINIStr "$INSTDIR\pcot.ini" "Misc" "PwdBlqMD5" "${PASSWORD_VAR}"
  WriteINIStr "$INSTDIR\pcot.ini" "Misc" "StartBloqued" "${STARTBLOQUED_VAR}"
  
  ExecWait '"$INSTDIR\pcotc.exe" -TestServerConn' $R0
  StrCmp $R0 "1" 0 +4
  ReadIniStr $R0 "$INSTDIR\pcot.ini" "Install" "ServerTestError"
  MessageBox MB_ICONSTOP|MB_YESNO|MB_DEFBUTTON2 "Ocurrió un error al comunicarse con ${SERVE_NAME_VAR}:$\n$\n$R0$\n$\n ¿Desea usar esta configuración de todos modos?" IDYES +2
  Abort
FunctionEnd


!macro EnumerateUsers USER_ARRAY_NAME
  # Enumerate the local users
  !define Index "Line${__LINE__}"
  # $R1 holds the number of entries processed
  # $R2 holds the total number of entries
  System::Call 'netapi32::NetUserEnum(w "",i 0,i 2,*i .R0,i ${NSIS_MAX_STRLEN}, \
*i .R1,*i .R2,*i .r1)i .r2'
  StrCpy $R8 $R0
  # dump them into an array object
  StrCpy $9 0
  ${Index}-loop:
    StrCmp $9 $R2 ${Index}-stop +1
    System::Call "*$R0(w.R9)"
    StrCpy ${USER_ARRAY_NAME} "${USER_ARRAY_NAME}|$R9"
    IntOp $R0 $R0 + 4
    IntOp $9 $9 + 1
    Goto ${Index}-loop
  ${Index}-stop:
  System::Call 'netapi32.dll::NetApiBufferFree(i R8)i .R1'
  !undef Index
!macroend

!define NO_AUTOLOGG "No usar inicio de sesión automático"

Function AutoLoggPage
  !insertmacro MUI_HEADER_TEXT "Inicio de sesión automático" "Inicio de sesión automático"
  !insertmacro MUI_INSTALLOPTIONS_EXTRACT "client-autologg.ini"

  StrCpy $0 "${NO_AUTOLOGG}"
  !insertmacro EnumerateUsers $0
  !insertmacro MUI_INSTALLOPTIONS_WRITE "client-autologg.ini" "Field 2" "ListItems" "$0"

  StrCpy $0 "${NO_AUTOLOGG}"
  StrCpy $1 ""
  ReadRegStr $R0 HKLM "SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" "AutoAdminLogon"
  StrCmp $R0 "1" 0 +3
  ReadRegStr $0 HKLM "SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" "DefaultUserName"
  ReadRegStr $1 HKLM "SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" "DefaultPassword"

  !insertmacro MUI_INSTALLOPTIONS_WRITE "client-autologg.ini" "Field 2" "State" $0
  !insertmacro MUI_INSTALLOPTIONS_WRITE "client-autologg.ini" "Field 4" "State" $1

  !insertmacro MUI_INSTALLOPTIONS_DISPLAY "client-autologg.ini"

FunctionEnd

Function AutoLoggPageLeave
  !insertmacro MUI_INSTALLOPTIONS_READ $R0 "client-autologg.ini" "Field 2" "State"
  StrCmp $R0 "${NO_AUTOLOGG}" 0 +3
    WriteRegStr HKLM "SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" "AutoAdminLogon" "0"
    Return
    
  WriteRegStr HKLM "SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" "AutoAdminLogon" "1"
  WriteRegStr HKLM "SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" "DefaultUserName" "$R0"
  !insertmacro MUI_INSTALLOPTIONS_READ $R0 "client-autologg.ini" "Field 4" "State"
  WriteRegStr HKLM "SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" "DefaultPassword" "$R0"
FunctionEnd


Section "!Archivos principales" PROGRAM_FILES
  SectionIn RO
  SetOutPath "$INSTDIR"
  SetOverwrite ifnewer
  File "..\..\Client\pcotc.exe"
  File "..\..\Common\received.wav"
  nsExec::ExecToStack 'netsh firewall add allowedprogram "$INSTDIR\pcotc.exe" PCOT-Client'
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


Var MirrorDriverSetupFile

SectionGroup "Escritorio remoto" VNC_FILES

Section "TightVNC Server" VNC_SERVER
  SetOutPath "$INSTDIR"
  nsExec::ExecToStack "net stop winvnc"
  File "..\..\Client\VNC\WinVNC.exe"
  File "..\..\Client\VNC\VNCHooks.dll"
  nsExec::ExecToStack 'netsh firewall add allowedprogram "$INSTDIR\WinVNC.exe" PCOT-VNC'
  
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3" "ConnectPriority" 2
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3" "LoopbackOnly" 0
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3" "EnableHTTPDaemon" 1
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3" "EnableURLParams" 1
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3" "AllowLoopback" 0
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3" "AuthRequired" 1
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3" "DebugMode" 0
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3" "DebugLevel" 2
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3" "DisableTrayIcon" 1

  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "SocketConnect" 1
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "AutoPortSelect" 1
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "InputsEnabled" 1
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "LocalInputsDisabled" 0
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "IdleTimeout" 0
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "LocalInputsPriorityTime" 3
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "QuerySetting" 2
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "QueryTimeout" 30
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "QueryAccept" 0
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "QueryAllowNoPass" 0
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "LockSetting" 0
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "RemoveWallpaper" 0
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "BlankScreen" 0
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "EnableFileTransfers" 1
  WriteRegBin HKLM "SOFTWARE\ORL\WinVNC3\Default" "Password" 5302e2706819e393
  WriteRegBin HKLM "SOFTWARE\ORL\WinVNC3\Default" "PasswordViewOnly" 5302e2706819e393
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "PollUnderCursor" 0
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "PollForeground" 1
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "PollFullScreen" 0
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "OnlyPollConsole" 1
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "OnlyPollOnEvent" 0
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "PollingCycle" 300
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "DontSetHooks" 0
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "DontUseDriver" 0
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "DriverDirectAccess" 1
  WriteRegDWord HKLM "SOFTWARE\ORL\WinVNC3\Default" "LocalInputsPriority" 0

  services::IsServiceInstalled "winvnc"
  Pop $R0
  StrCmp $R0 "Yes" +2
  ExecWait '"$INSTDIR\WinVNC.exe" -reinstall'
  nsExec::ExecToStack "net start winvnc"
SectionEnd
  
Section "Mirror Driver" VNC_MIRROR_DRIVER
  StrCmp $MirrorDriverSetupFile "" no_mirror_driver
  DetailPrint "Instalando driver de video espejo"
  SetDetailsPrint none
  ExecWait '"$MirrorDriverSetupFile" /SP- /VERYSILENT /NORESTART'
  SetDetailsPrint lastused
  Goto end_
no_mirror_driver:
  DetailPrint "No se encontró el instalador del driver de video espejo"
end_:
SectionEnd

SectionGroupEnd

Var FTPServSetupFile

Section /o "Servidor FTP" FTP_SERV_SEC
  StrCmp $FTPServSetupFile "" no_ftp_setup
  DetailPrint "Instalando el servidor FTP"
  SetDetailsPrint none
  ExecWait '"$FTPServSetupFile" /S'
  SetDetailsPrint lastused
  Goto end_
no_ftp_setup:
  DetailPrint "No se encontró el instalador del servidor FTP"
end_:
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

!insertmacro MUI_FUNCTION_DESCRIPTION_BEGIN
  !insertmacro MUI_DESCRIPTION_TEXT ${PROGRAM_FILES} "Archivos esenciales para el funcionamiento del cliente de HM-PCOT"
  !insertmacro MUI_DESCRIPTION_TEXT ${VNC_FILES} "Componente de escritorio remoto. Insatale este componente si desea controlar los clientes desde la computadora principal"
  !insertmacro MUI_DESCRIPTION_TEXT ${VNC_SERVER} "Archivos esenciales para el funcionamiento del Escritorio Remoto"
  !insertmacro MUI_DESCRIPTION_TEXT ${VNC_MIRROR_DRIVER} "Driver espejo de video. Instale este componente para obtener mejor rendimiento al usar el escritorio remoto"
  !insertmacro MUI_DESCRIPTION_TEXT ${FTP_SERV_SEC} "Permite administrar remotamente todos los archivos de la estación"
!insertmacro MUI_FUNCTION_DESCRIPTION_END


!define SPS_LENGHT 20
!define SPS_CMDLINE "SECOND_PROCESS_STAGE"
!define WIN_CLASS_NAME "HMPCOT-Client-9b6423b51352df091df1165c42eb074d"

Function .onInit
  UserInfo::GetAccountType
  Pop $R0
  StrCmp $R0 "Admin" find_window

    StrCpy $R0 $CMDLINE ${SPS_LENGHT} -${SPS_LENGHT}
    StrCmp $R0 "${SPS_CMDLINE}" no_admin_abort

    System::Call 'kernel32::GetModuleFileNameA(i 0, t .R0, i 1024) i r1'
    ExecShell runas "$R0" "${SPS_CMDLINE}"

    IfErrors no_admin_abort
    RMDir /r /REBOOTOK "$PLUGINSDIR"

    Quit

no_admin_abort:
    MessageBox MB_ICONEXCLAMATION|MB_OK "$(PCOT_NOADMIN_LOGGED)"
    Abort

find_window:
  FindWindow $R0 "${WIN_CLASS_NAME}"
  IsWindow $R0 0 show_lang_dialog
    MessageBox MB_YESNO|MB_ICONEXCLAMATION "$(PCOT_CLOSEAPP_BEFOREINSTALL)" IDNO abortinst
    SendMessage $R0 1034 0 0
    Sleep 1000
    Goto find_window
    
abortinst:
    Abort
    
show_lang_dialog:
  ;!insertmacro MUI_LANGDLL_DISPLAY



; Se busca una configuración existente ----------------------------------------------------------------------
   IfFileExists "$INSTDIR\pcot.ini" 0 +2
   StrCpy $ConfigExists "yes"

; Se busca el instalador del servidor FTP  ---------------------------------------
   StrCpy $FTPServSetupFile ""
   IfFileExists "$EXEDIR\ftpserv-setup.exe" 0 find_ftp2
   StrCpy $FTPServSetupFile "$EXEDIR\ftpserv-setup.exe"
find_ftp2:
   IfFileExists "$EXEDIR\client-addons\ftpserv-setup.exe" 0 check_ftp_setup
    StrCpy $FTPServSetupFile "$EXEDIR\client-addons\ftpserv-setup.exe"

   
check_ftp_setup:
   StrCmp $FTPServSetupFile "" 0 start_find_mirror
   !insertmacro UnselectSection ${FTP_SERV_SEC}
   !insertmacro SetSectionFlag ${FTP_SERV_SEC} ${SF_RO}

   
start_find_mirror:
; Se busca el instalador del Mirror Video Driver para el Servidor VNC ---------------------------------------
   StrCpy $MirrorDriverSetupFile ""
   IfFileExists "$EXEDIR\dfmirage-setup.exe" 0 find_mirror2
     StrCpy $MirrorDriverSetupFile "$EXEDIR\dfmirage-setup.exe"
     !insertmacro SetSectionFlag ${VNC_FILES} ${SF_EXPAND}
     Goto start
     
find_mirror2:
   IfFileExists "$EXEDIR\dfmirage.exe" 0 find_mirror3
     StrCpy $MirrorDriverSetupFile "$EXEDIR\dfmirage.exe"
     !insertmacro SetSectionFlag ${VNC_FILES} ${SF_EXPAND}
     Goto start

find_mirror3:
   IfFileExists "$EXEDIR\dfmirage-setup-1.1.68.2.exe" 0 find_mirror4
     StrCpy $MirrorDriverSetupFile "$EXEDIR\dfmirage-setup-1.1.68.2.exe"
     !insertmacro SetSectionFlag ${VNC_FILES} ${SF_EXPAND}
     Goto start

find_mirror4:
   IfFileExists "$EXEDIR\client-addons\dfmirage-setup.exe" 0 find_mirror5
     StrCpy $MirrorDriverSetupFile "$EXEDIR\client-addons\dfmirage-setup.exe"
     !insertmacro SetSectionFlag ${VNC_FILES} ${SF_EXPAND}
     Goto start

find_mirror5:
   IfFileExists "$EXEDIR\client-addons\dfmirage.exe" 0 find_mirror6
     StrCpy $MirrorDriverSetupFile "$EXEDIR\client-addons\dfmirage.exe"
     !insertmacro SetSectionFlag ${VNC_FILES} ${SF_EXPAND}
     Goto start

find_mirror6:
   IfFileExists "$EXEDIR\client-addons\dfmirage-setup-1.1.68.2.exe" 0 check_driver
     StrCpy $MirrorDriverSetupFile "$EXEDIR\client-addons\dfmirage-setup-1.1.68.2.exe"
     !insertmacro SetSectionFlag ${VNC_FILES} ${SF_EXPAND}
     Goto start

check_driver:
   StrCmp $MirrorDriverSetupFile "" 0 start
   !insertmacro UnselectSection ${VNC_MIRROR_DRIVER}
   !insertmacro SetSectionFlag ${VNC_MIRROR_DRIVER} ${SF_RO}

start:
FunctionEnd


Function un.onRebootFailed
  MessageBox MB_ICONSTOP|MB_OK "Ocurrió un error al reiniciar la computadora. Por favor reiniciela manualmente."
FunctionEnd

Function un.onUninstSuccess
  HideWindow
  IfRebootFlag 0 uninstsuccess
    MessageBox MB_ICONEXCLAMATION|MB_YESNO "Para que la desinstalación se complete correctamente debe reiniciar su computadora. ¿Desea reiniciar ahora?" IDNO uninstsuccess_end
    Reboot

uninstsuccess:
  MessageBox MB_ICONINFORMATION|MB_OK "La desinstalación de ${PRODUCT_NAME} finalizó satisfactoriamente."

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
  Delete /REBOOTOK "$INSTDIR\received.wav"
  Delete /REBOOTOK "$INSTDIR\pcot.ini"
  Delete /REBOOTOK "$SMSTARTUP\hmpcotc.lnk"
  Delete /REBOOTOK "$INSTDIR\Lang\*.lng"
  Delete /REBOOTOK "$INSTDIR\Work\image.jpg"
  Delete /REBOOTOK "$INSTDIR\Work\exception.log"
  
  ExecWait '"$INSTDIR\WinVNC.exe" -remove'
  ExecWait '"$INSTDIR\WinVNC.exe" -kill'
  Delete /REBOOTOK "$INSTDIR\WinVNC.exe"
  Delete /REBOOTOK "$INSTDIR\VNCHooks.dll"
  DeleteRegKey HKLM "SOFTWARE\ORL\WinVNC3"
  
  Delete "$INSTDIR\Work\pcotc.status"
  RMDir "$INSTDIR\Lang"
  RMDir "$INSTDIR\Work"
  RMDir "$INSTDIR"

  DeleteRegKey ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}"
  DeleteRegKey HKLM "${PRODUCT_DIR_REGKEY}"
  SetAutoClose true
SectionEnd
