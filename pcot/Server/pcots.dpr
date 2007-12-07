program pcots;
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
 *)

{ $Id: pcots.dpr,v 1.27 2007/12/03 19:29:17 ranametal Exp $ }

{$I config.inc}

{$R 'resources.res' 'resources.rc'}

uses
  XPTheme,
  ExceptionHandler,
  SysUtils,
  Forms,
  ServerMain in 'ServerMain.pas' {ServerMainForm},
  ClientObject in 'ClientObject.pas',
  ULimit in 'ULimit.pas' {LimitFrm},
  UCobrarForm in 'UCobrarForm.pas' {CobrarForm},
  PrintDBGrid in 'PrintDBGrid.pas',
  UEnviarMsgForm in 'UEnviarMsgForm.pas' {EnviarMsgForm},
  UFullScreenSSForm in 'UFullScreenSSForm.pas' {FullScreenSSForm},
  UConfigForm in 'UConfigForm.pas' {ConfigForm},
  Threads in 'Threads.pas',
  ServerUtils in 'ServerUtils.pas',
  EditTarifaFrm in 'EditTarifaFrm.pas' {EditTarifaForm},
  UEditRedondeo in 'UEditRedondeo.pas' {EditRedondeoFrm},
  UModulo in 'UModulo.pas' {Modulo: TDataModule},
  Reportes in 'Reportes.pas',
  UReporteMaquina in 'UReporteMaquina.pas' {ReporteMaquinaFrm},
  USelectDateRange in 'USelectDateRange.pas' {SelectDateRangeFrm},
  URepOptions in 'URepOptions.pas' {RepOptionsFrm},
  ReportCharts in 'ReportCharts.pas',
  UWebBrowserFrm in 'UWebBrowserFrm.pas' {WebBrowserFrm},
  URemoteDesktopFFrm in 'URemoteDesktopFFrm.pas' {RemoteDesktopFrm},
  UProdInventFrm in 'UProdInventFrm.pas' {ProdInventFrm},
  distctrl in 'distctrl.pas',
  USendFileFrm in 'USendFileFrm.pas' {SendFileFrm},
  Users in 'Users.pas',
  ULogginFrm in 'ULogginFrm.pas' {LogginForm},
  UAdminUsers in 'UAdminUsers.pas' {AdminUserFrm},
  UChangePasswordFrm in 'UChangePasswordFrm.pas' {ChangePasWordFrm},
  UNewUserFtm in 'UNewUserFtm.pas' {NewUserFrm},
  UInfoQueriesFrame in 'UInfoQueriesFrame.pas' {InfoQueryFrame: TFrame},
  InternalChat in '..\Common\InternalChat.pas' {InternalChatForm},
  UServChatFrm in 'UServChatFrm.pas' {ServChatForm},
  PreciosYTarifas in 'PreciosYTarifas.pas',
  UEditMoneda in 'UEditMoneda.pas' {EditMonedaFrm},
  Caja in 'Caja.pas',
  UAbrirCajaFrm in 'UAbrirCajaFrm.pas' {AbrirCajaFrm},
  UCerrarCajaFrm in 'UCerrarCajaFrm.pas' {CerrarCajaFrm},
  UNuevoEgresoFrm in 'UNuevoEgresoFrm.pas' {NuevoEgresoFrm},
  UConsultarCajaMov in 'UConsultarCajaMov.pas' {ConsultaCajaMovFrm},
  UConsultarEgresosFrm in 'UConsultarEgresosFrm.pas' {ConsultarEgresosFrm},
  UVentasFrame in 'UVentasFrame.pas' {VentasFrame: TFrame},
  UVentasFrm in 'UVentasFrm.pas' {VentasFrm},
  UCobrarVentas in 'UCobrarVentas.pas' {CobrarVentasFrm},
  UCierreGeneral in 'UCierreGeneral.pas' {CierreGeneralFrm},
  UInvAjuste in 'UInvAjuste.pas' {InvAjusteFrm},
  UAnularTiempoFrm in 'UAnularTiempoFrm.pas' {AnularTiempoFrm};

{$R *.res}

begin
  if CanNotRun then
    Exit;

  Application.Initialize;
  Application.CreateForm(TServerMainForm, ServerMainForm);
  Application.CreateForm(TModulo, Modulo);
  try
    // Inicializa el usuario por defecto
    ServerMainForm.InitDefaultUser;
    // Activa el servidor
    ServerMainForm.ActivateRexecServer;
    // El servidor se debe registrar despues que el
    // RexecServer haya sido activado
    Modulo.RegisterUnRegisterServer(True);
    // Inicia el monitor de impresiones
    ServerMainForm.StartMonitoringPrinters;
  except
    Application.HandleException(Application);
  end;

  if not ServerMainForm.InitUser then
  begin
    // Si no se pudo inisializar un usuario pues se
    // termina la aplicacion
    FreeAndNil(Modulo);
    FreeAndNil(ServerMainForm);
  end;
  
  Application.Run;
end.
