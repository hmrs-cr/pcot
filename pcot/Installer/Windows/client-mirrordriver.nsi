!define HMPCOT_CLIENT
!include "config.nsh"

SetCompressor /SOLID lzma

!define PRODUCT_NAME "HM-PCOT (client)"
!define PRODUCT_VERSION "${VER_MAY}.${VER_MIN}.${VER_REV}"

Name "${PRODUCT_NAME} ${PRODUCT_VERSION}"
OutFile "..\pcot-client-${VER_MAY}-${VER_MIN}-${VER_REV}-dfmirage.exe"
InstallDir "$PROGRAMFILES\HMSoft\pcotc"
SilentInstall silent

Function .onInit
  UserInfo::GetAccountType
  Pop $R0
  StrCmp $R0 "Admin" start

no_admin_abort:
    MessageBox MB_ICONEXCLAMATION|MB_OK "No puede instalar el programa porque no tiene suficientes permisos para hacerlo."
    Abort
    
start:
FunctionEnd

Section "Main" SEC01
  InitPluginsDir
  SetOutPath "$PLUGINSDIR"
  File "..\pcot-client-${VER_MAY}-${VER_MIN}-${VER_REV}.exe"
  File "..\dfmirage.exe"
  ExecWait "$PLUGINSDIR\pcot-client-${VER_MAY}-${VER_MIN}-${VER_REV}.exe"
SectionEnd
