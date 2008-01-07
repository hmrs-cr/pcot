unit VNCUtils;
(*******************************************************************************
 *   HM PCOT - Administrador de Cyber cafes, Internet cafes y similares.
 *
 *******************************************************************************
 *   Copyright (c) 2004-2007  Hector Mauricio Rodríguez Segura
 *   ranametal at users dot sourceforge dot net
 *
 *   This software is provided 'as-is', without any express or implied warranty.
 *   In no event will the authors be held liable for any damages arising from the
 *   use of this software.
 *
 *   Permission is granted to anyone to use this software for any purpose,
 *   including commercial applications, and to alter it and redistribute it
 *   freely, subject to the following restrictions:
 *
 *   1. The origin of this software must not be misrepresented; you must not claim
 *      that you wrote the original software. If you use this software in a product,
 *      an acknowledgment in the product documentation would be appreciated but
 *      is not required.
 *
 *   2. Altered source versions must be plainly marked as such, and must not be
 *      misrepresented as being the original software.
 *
 *  3. This notice may not be removed or altered from any source distribution.
 *
 ********************************************************************************
 *
 *  Utilidades para controlar WinVNC     
 *
 *)

interface
uses
  Windows, Messages, SysUtils;

const
  sVNCREgistryKey = 'Software\ORL\WinVNC3';
  VNC_MENU_CLASS_NAME = 'WinVNC Tray Icon';

var
  VNC_MENU_RELOAD_MSG: UINT;
  VNC_MENU_SERVICEHELPER_MSG: UINT;

function PostVNCReloadMessage: Integer;
function PostVNCUserHelperMessage: Integer;
procedure InitVNCUserHelper;
function WinVNCFileName: string;
implementation

function WinVNCFileName: string;
begin
  Result := ExtractFilePath(ParamStr(0)) + 'WinVNC.exe';
  if not FileExists(Result) then
    Result := ExtractFilePath(ParamStr(0)) + 'VNC\WinVNC.exe';
end;

var
  IsVNCUserHelperInited: Boolean = False;

// Le indica el VNC Server para que tome las opciones del usuario actual y no
// las del usuario de sistema. Esto porque el VNC Server corre como servicio de
// sistema
procedure InitVNCUserHelper;
begin
 if not IsVNCUserHelperInited then
   IsVNCUserHelperInited := PostVNCUserHelperMessage > 0;
end;

{ Las siguientes funciones fueron basadas en el codigo fuente de TightVNC y traducidas
  a Delphi por HMRS }

// El proposito de usar estas funciones en lugar de pasar al VNC la linea de comandos
// equibalente (--servicehelper y -reload) es por velocidad. El uso de estas funciones
// es mucho mas rapido que crear un nuevo proceso WinVNC pasandole la linea de comandos

function PostToWinVNC(message: UINT; wParam: WPARAM; lParam: LPARAM): Boolean;
var
  hservwnd: HWND;
begin
	// Locate the hidden WinVNC menu window
	hservwnd := FindWindow(VNC_MENU_CLASS_NAME, nil);
  Result := IsWindow(hservwnd);
	if Result then
  begin
  	// Post the message to WinVNC
	  PostMessage(hservwnd, message, wParam, lParam);
  end;
end;

function PostVNCUserHelperMessage: Integer;
var
  processId: DWord;
begin
	// - Get the current process ID
	processId := GetCurrentProcessId();

	// - Post it to the existing WinVNC
	Result := 6;
  while (Result > 0) and (not PostToWinVNC(VNC_MENU_SERVICEHELPER_MSG, 0, LPARAM(processId))) do
  begin
    Dec(Result);
    Sleep(10);
  end;

	// - Wait until it's been used
	Sleep(5);
end;

function PostVNCReloadMessage: Integer;
var
  processId: DWORD;
begin
	// - Get the current process ID
	processId := GetCurrentProcessId();

	// - Post it to the existing WinVNC
	// FIXME: Code duplication, see PostUserHelperMessage().
	Result := 6;
  while (Result > 0) and (not PostToWinVNC(VNC_MENU_RELOAD_MSG, 0, LPARAM(processId))) do
  begin
    Dec(Result);
    Sleep(10);
  end;

	// - Wait until it's been used
	Sleep(5);
end;

initialization
  VNC_MENU_RELOAD_MSG := RegisterWindowMessage('WinVNC.Reload.Message');
  VNC_MENU_SERVICEHELPER_MSG := RegisterWindowMessage('WinVNC.ServiceHelper.Message');
end.
