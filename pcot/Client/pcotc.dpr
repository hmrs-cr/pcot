program pcotc;
(*******************************************************************************
 *   HM PCOT - Administrador de Cyber cafes, Internet cafes y similares.
 *
 *******************************************************************************
 *   Copyright (c) 2004-2005  Hector Mauricio Rodríguez Segura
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
 *)
{ $Id: pcotc.dpr,v 1.10 2005/05/28 21:16:29 hm Exp $ }

{$I config.inc}

uses
{$IFDEF MSWINDOWS}
  XPTheme,
{$ENDIF}
{$IFDEF LINUX}
  execshieldfix,
{$ENDIF}  
  ExceptionHandler,
{$IFNDEF PCOT_USE_CLX}
  Forms,
{$IFNDEF LINUX}
  UConfigForm in 'UConfigForm.pas' {ConfigForm},
{$ENDIF}  
{$ELSE}
  QForms,
{$IFDEF LINUX}
  LinuxFormManager,
{$ENDIF}  
{$ENDIF}
  UMain in 'UMain.pas' {ClientMainForm},
  UTimer in 'UTimer.pas' {TimerFrm};

{$IFDEF MSWINDOWS}
{$R *.RES}
{$ENDIF}

begin
  Application.Initialize;
  try
    Application.ShowMainForm := False;
    Application.CreateForm(TClientMainForm, ClientMainForm);
    Application.Run;
  except
    Application.HandleException(Application);
    Halt(1);
  end;
end.
