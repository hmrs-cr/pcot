/*
 *   HM PCOT - Administrador de Cyber cafes, Internet cafes y similares.
 *   Copyright (c) 2004-2005  Hector Mauricio Rodríguez Segura
 *   ranametal at users dot sourceforge dot net
 *
 *   [LICENSE HERE]
 *
 *  Programa instalador para el servidor (Windows)
 *
 */

; { $Id: server.nsi,v 1.27 2008/01/03 18:41:08 ranametal Exp $ }

!system "compress.bat"

!define HMPCOT_SERVER
!include "config.nsh"
!ifndef HM_PCOT_NO_USE_MG
!include /NONFATAL "mg.nsh"
!endif

!define PRODUCT_NAME "HM-PCOT (server)"
!define PRODUCT_VERSION "${VER_MAY}.${VER_MIN}.${VER_REV}"
!define PRODUCT_PUBLISHER "HM Software"
!define PRODUCT_DIR_REGKEY "Software\Microsoft\Windows\CurrentVersion\App Paths\pcots.exe"
!define PRODUCT_UNINST_KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\${PRODUCT_NAME}"
!define PRODUCT_UNINST_ROOT_KEY "HKLM"

SetCompressor /SOLID lzma
RequestExecutionLevel admin

!system "StripReloc ..\..\Server\pcots.exe"

; MUI 1.67 compatible ------
!include "MUI.nsh"

; MUI Settings
!define MUI_ABORTWARNING

; Welcome page
!insertmacro MUI_PAGE_WELCOME
!ifdef HM_PCOT_MG
!insertmacro HM_PCOT_PAGE_MG
!endif
;!insertmacro MUI_PAGE_LICENSE "..\..\license.txt"
; Directory page
!insertmacro MUI_PAGE_DIRECTORY
; Instfiles page
!insertmacro MUI_PAGE_INSTFILES
Page custom ConfigPage ConfigPageLeave
Page custom ConfigPage2 ConfigPageLeave2
; Finish page
!define MUI_FINISHPAGE_RUN "$INSTDIR\pcots.exe"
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

!ifdef HM_PCOT_MG
!define OUTPUT_EXE_NAME "..\pcot-server-mg-${VER_MAY}-${VER_MIN}-${VER_REV}.exe"
!else
!define OUTPUT_EXE_NAME "..\pcot-server-${VER_MAY}-${VER_MIN}-${VER_REV}.exe"
!endif

Name "${PRODUCT_NAME} ${PRODUCT_VERSION}"
OutFile "${OUTPUT_EXE_NAME}"
InstallDir "$PROGRAMFILES\HMSoft\pcots"
InstallDirRegKey HKLM "${PRODUCT_DIR_REGKEY}" ""
ShowInstDetails show
ShowUnInstDetails show

!ifdef HM_PCOT_MG
!insertmacro HM_PCOT_MG_FUNCTIONS
!endif

Function ConfigPage
  !insertmacro MUI_HEADER_TEXT "$(PCOT_CONGIG_PAGE_TITLE)" "$(PCOT_CONFIG_PAGE_SUBTITLE)"
  !insertmacro MUI_INSTALLOPTIONS_EXTRACT "server-config-page.ini"

  ReadINIStr $R0 "$INSTDIR\pcot.ini" "Clients" "HostNameFormat"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "server-config-page.ini" "Field 3" "State" "$R0"

  ReadINIStr $R0 "$INSTDIR\pcot.ini" "Clients" "ClientCount"
  StrCmp $R0 "" 0 +2 ; IfErrors 0 +2
    StrCpy $R0 "4"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "server-config-page.ini" "Field 6" "State" "$R0"

  !insertmacro MUI_INSTALLOPTIONS_DISPLAY "server-config-page.ini"
FunctionEnd

!define START_IP_VAR $0
!define PCOUNT_VAR $1

Function ConfigPageLeave
  !insertmacro MUI_INSTALLOPTIONS_READ ${START_IP_VAR} "server-config-page.ini" "Field 3" "State"
  StrCmp ${START_IP_VAR} "" 0 +3
    MessageBox MB_ICONSTOP|MB_OK "Debe indicar la dirección del servidor"
    Abort

  !insertmacro MUI_INSTALLOPTIONS_READ ${PCOUNT_VAR} "server-config-page.ini" "Field 6" "State"
  IntCmp ${PCOUNT_VAR} 0 "" "" end
    MessageBox MB_ICONSTOP|MB_OK "El número de maquinas en la red debe ser mayor a cero"
    Abort


end:
  WriteINIStr "$INSTDIR\pcot.ini" "Clients" "HostNameFormat" "${START_IP_VAR}"
  WriteINIStr "$INSTDIR\pcot.ini" "Clients" "ClientCount" "${PCOUNT_VAR}"
FunctionEnd

Function ConfigPage2
  !insertmacro MUI_HEADER_TEXT "$(PCOT_CONGIG_PAGE_TITLE)" "$(PCOT_CONFIG_PAGE_SUBTITLE)"
  !insertmacro MUI_INSTALLOPTIONS_EXTRACT "server-config-page2.ini"

  ReadINIStr $R0 "$INSTDIR\pcot.ini" "GUI" "DefaultMainWindowCaption"
  StrCmp $R0 "" 0 +2 ; IfErrors 0 +2
    StrCpy $R0 "HM PCOT (server)"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "server-config-page2.ini" "Field 3" "State" "$R0"

/*  ReadINIStr $R0 "$INSTDIR\tarifas.ini" "Default" "MontoXHora"
  IfErrors 0 +2
    StrCpy $R0 "400"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "server-config-page2.ini" "Field 7" "State" "$R0"

  ReadINIStr $R0 "$INSTDIR\tarifas.ini" "Default" "Redondeo"
  IfErrors 0 +2
    StrCpy $R0 "1-16=150;17-36=200;37-40=250;41-51=300;52-59=400"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "server-config-page2.ini" "Field 8" "State" "$R0"*/

  !insertmacro MUI_INSTALLOPTIONS_DISPLAY "server-config-page2.ini"
FunctionEnd

Function ConfigPageLeave2
  !insertmacro MUI_INSTALLOPTIONS_READ $R0 "server-config-page2.ini" "Field 3" "State"
  WriteINIStr "$INSTDIR\pcot.ini" "GUI" "DefaultMainWindowCaption" $R0

/*  !insertmacro MUI_INSTALLOPTIONS_READ $R0 "server-config-page2.ini" "Field 7" "State"
  WriteINIStr "$INSTDIR\tarifas.ini" "Default" "MontoXHora" $R0
  
  !insertmacro MUI_INSTALLOPTIONS_READ $R0 "server-config-page2.ini" "Field 8" "State"
  WriteINIStr "$INSTDIR\tarifas.ini" "Default" "Redondeo" $R0*/
FunctionEnd

!define SPS_LENGHT 20
!define SPS_CMDLINE "SECOND_PROCESS_STAGE"
!define WIN_CLASS_NAME "HMPCOT-Server-ddf4d4b17879d3d18c0275fcfe4d494a"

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
  IsWindow $R0 0 start
    MessageBox MB_YESNO|MB_ICONEXCLAMATION "$(PCOT_CLOSEAPP_BEFOREINSTALL)" IDNO abortinst
    SendMessage $R0 1027 0 0
    Sleep 1000
    Goto find_window
abortinst:
    Abort
start:
  ;!insertmacro MUI_LANGDLL_DISPLAY
!ifdef HM_PCOT_MG
  SetSilent normal
!endif
FunctionEnd

Section "main" SEC01
  SetOutPath "$INSTDIR"
  SetOverwrite ifnewer
  File "..\..\Server\pcots.exe"
  File "..\..\Server\libmysqld50.dll"
  File "..\..\Server\libmySQL50.dll"
  File "..\..\Server\vncviewer.exe"
  File "..\..\Common\received.wav"
  nsExec::ExecToStack 'netsh firewall add allowedprogram "$INSTDIR\pcots.exe" PCOT-Server'
  File /nonfatal "..\..\Server\manual-pdf.pdf"
  SetShellVarContext all
  CreateShortCut "$DESKTOP\HM-PCOT.lnk" "$INSTDIR\pcots.exe"
  CreateShortCut "$SMSTARTUP\HM-PCOT.lnk" "$INSTDIR\pcots.exe" "-smtt"
  SetShellVarContext current
  SetOverwrite off
  File /oname=pcot.ini "..\..\Server\default-config.ini"
  
  # Report profiles
  SetOutPath "$INSTDIR\Work\reports\profiles\Default"
  File "..\..\Server\Work\reports\profiles\Default\*.*"
  SetOutPath "$INSTDIR\Work\reports"
  File "..\..\Server\Work\reports\logo.jpg"
  
  SetOverwrite lastused
  SetOutPath "$INSTDIR\Lang"
  File "..\..\Server\Lang\Español.lng"

  # MySQL data files
  SetOutPath "$INSTDIR\Work\Data\data\mysql"
  File "..\..\Server\Work\Data\data\mysql\*.*"
  SetOutPath "$INSTDIR\Work\Data\share"
  File /r "..\..\Server\Work\Data\share\*.*"
SectionEnd

Section -Post
  WriteUninstaller "$INSTDIR\uninst.exe"
  WriteRegStr HKLM "${PRODUCT_DIR_REGKEY}" "" "$INSTDIR\pcots.exe"
  WriteRegStr ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "DisplayName" "$(^Name)"
  WriteRegStr ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "UninstallString" "$INSTDIR\uninst.exe"
  WriteRegStr ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "DisplayIcon" "$INSTDIR\pcots.exe"
  WriteRegStr ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "DisplayVersion" "${PRODUCT_VERSION}"
  WriteRegStr ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}" "Publisher" "${PRODUCT_PUBLISHER}"
  WriteRegStr HKLM "Software\HM Software\pcots" "insdat" "1"
  WriteRegDWord HKCU "Software\ORL\VNCviewer\Settings" "SkipFullScreenPrompt" 1
  WriteRegDWord HKU "Software\ORL\VNCviewer\Settings" "SkipFullScreenPrompt" 1
  DetailPrint "Cambiando permisos de archivo..."
  SetDetailsPrint none
  ExecWait '"$INSTDIR\pcots.exe" -setupacls'
  ExecWait '"$INSTDIR\pcots.exe" -createdb'
  SetDetailsPrint lastused
  WriteINIStr "$INSTDIR\pcot.ini" "GUI" "DefaultLang" "$(PCOT_LANG_NAME)"
  SetOutPath "$INSTDIR"
SectionEnd


Function un.onUninstSuccess
  HideWindow
  MessageBox MB_ICONINFORMATION|MB_OK "La desinstalación de $(^Name) finalizó satisfactoriamente."
FunctionEnd

Function un.onInit
  IfSilent start_uninstall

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
  MessageBox MB_ICONQUESTION|MB_YESNO|MB_DEFBUTTON2 "¿Está completamente seguro que desea desinstalar $(^Name) junto con todos sus componentes?" IDYES start_uninstall
  Abort
start_uninstall:
  FindWindow $R0 "${WIN_CLASS_NAME}"
  IsWindow $R0 0 +2
  SendMessage $R0 1027 0 0
FunctionEnd

Section Uninstall
  Delete /REBOOTOK "$INSTDIR\uninst.exe"
  Delete /REBOOTOK "$INSTDIR\Lang\*.lng"
  Delete /REBOOTOK "$INSTDIR\pcots.exe"
  Delete /REBOOTOK "$INSTDIR\received.wav"
  Delete /REBOOTOK "$INSTDIR\pcotsc.exe"
  Delete /REBOOTOK "$INSTDIR\manual-pdf.pdf"
  Delete /REBOOTOK "$INSTDIR\vncviewer.exe"
  SetShellVarContext all
  Delete /REBOOTOK "$DESKTOP\HM-PCOT.lnk"
  SetShellVarContext current
  Delete /REBOOTOK "$INSTDIR\pcot.ini"
  Delete /REBOOTOK "$INSTDIR\Work\pcot-ui.ini"
  Delete /REBOOTOK "$INSTDIR\Work\exception.log"
  Delete /REBOOTOK "$INSTDIR\Work\pcots.status"
  Delete /REBOOTOK "$INSTDIR\Work\*.grd"
  Delete /REBOOTOK "$INSTDIR\Work\tempvncconfig.pcotvcn"
  Delete /REBOOTOK "$INSTDIR\libmysqld50.dll"
  Delete /REBOOTOK "$INSTDIR\libmySQL50.dll"
  Delete /REBOOTOK "$INSTDIR\tarifas.ini"

  RMDir /r "$INSTDIR\Work\screenshots"
  RMDir /r "$INSTDIR\Work\data"
  RMDir /r "$INSTDIR\Work\Labs"
  RMDir /r "$INSTDIR\Work\Reports"
  RMDir "$INSTDIR\Work"
  RMDir "$INSTDIR\Lang"
  RMDir "$INSTDIR"

  DeleteRegKey ${PRODUCT_UNINST_ROOT_KEY} "${PRODUCT_UNINST_KEY}"
  DeleteRegKey HKLM "${PRODUCT_DIR_REGKEY}"
  DeleteRegKey HKLM "Software\HM Software\pcots"
  SetAutoClose true
SectionEnd
