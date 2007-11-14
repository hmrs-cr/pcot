!define HMPCOT_CLIENT
!include "config.nsh"

SetCompressor /SOLID lzma
!system "StripReloc ..\..\Client\pcotc.exe"

!define PRODUCT_NAME "HM-PCOT (client)"
!define PRODUCT_VERSION "${VER_MAY}.${VER_MIN}.${VER_REV}"
!define PRODUCT_DIR_REGKEY "Software\Microsoft\Windows\CurrentVersion\App Paths\pcotc.exe"

Name "${PRODUCT_NAME} ${PRODUCT_VERSION}"
OutFile "..\pcot-client-${VER_MAY}-${VER_MIN}-${VER_REV}-update.exe"
InstallDir "$PROGRAMFILES\HMSoft\pcotc"
InstallDirRegKey HKLM "${PRODUCT_DIR_REGKEY}" ""
SilentInstall silent

!define SPS_LENGHT 20
!define SPS_CMDLINE "SECOND_PROCESS_STAGE"
!define WIN_CLASS_NAME "HMPCOT-Client-9b6423b51352df091df1165c42eb074d"


Function .onInit
  IfFileExists "$INSTDIR\pcotc.exe" +3
    MessageBox MB_OK|MB_ICONSTOP "No se puede actualizar ${PRODUCT_NAME} porque este no se encuentra instalado"
    Abort
  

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
    MessageBox MB_ICONEXCLAMATION|MB_OK "No puede instalar el programa porque no tiene suficientes permisos para hacerlo."
    Abort

find_window:
  FindWindow $R0 "${WIN_CLASS_NAME}"
  IsWindow $R0 0 start
    MessageBox MB_YESNO|MB_ICONEXCLAMATION "Para actualizar debe cerrar el programa antes. ¿Desea hacerlo ahora?" IDNO abortinst
    SendMessage $R0 1034 0 0
    Sleep 1000
    Goto find_window
abortinst:
    Abort
start:
  MessageBox MB_YESNO|MB_ICONQUESTION "¿Desea actualizar $(^Name)?" IDYES +2
  Abort
FunctionEnd

Section "Main" SEC01
  Delete "$INSTDIR\Work\pcotc.status"
  SetOutPath "$INSTDIR"
  SetOverwrite ifnewer
  File "..\..\Client\pcotc.exe"
  IfErrors 0 +3
  MessageBox MB_OK|MB_ICONSTOP "Actualización FALLIDA"
  Abort
  MessageBox MB_OK|MB_ICONINFORMATION "Actualización exitoza!"
  Exec "$INSTDIR\pcotc.exe"
SectionEnd
