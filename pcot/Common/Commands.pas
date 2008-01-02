unit Commands;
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
 *
 *  Definición de los comandos admitidos por el Cliente y el Servidor
 *)
 
{ $Id: Commands.pas,v 1.22 2007/12/22 22:17:33 ranametal Exp $ }

interface

const
  { Nombre se usuario y claves }
  cmdRexecServerUserName = 'RexecServerUserName';
  cmdRexecServerPassword = '42a71e51874ebd0d250b048cb5d10344';
  cmdRexecClientUserName = 'RexecClientUserName';
  cmdRexecClientPassword = '702675c4856c9cdc2c34022b6a024bbe';

  { Comados comunes }
  cmdNoValidCommand = 'INVALID COMMAND!';
  cmdInvalidUserNamePassword = 'INVALID USER/PASS';
  cmdOK = 'OK';
  cmdError = 'ERROR!';
  cmdNoResponce = 'NOR';
  cmdCmdThreadRunning = 'MSGTRNG';
  cmdCmdThreadExecuted = 'MSGTEXEC';


  { Comandos para el cliente }

  // El cliente debe responder con un flujo de datos en formato Base64
  // correspondiente a una imagen PNG de la pantalla del cliente
  cmdGetScreenShoot = 'GETSCREENSHOOT';
  cmdGetScreenShootDisabled = 'GSSDISABLED';
  cmdGetScreenShootError = cmdError;

  // El cliente responde de acuerdo al estado en que se encuentra.
  // Si esta disponible responde con sGetStatusResponseVacant, si esta en cuenta
  // regresiva responde con sGetStatusResponseRemainderTime seguido de la cantidad
  // de segundos restante, si esta en modo de tiempo ilimitado responde con
  // sGetStatusResponseFreeTime seguido de la cantidad de segundos transcurridos
  // desde el inicio de uso.
  cmdClientGetStatus = 'GETSTATUS';
  cmdClientGetStatusResponseVacant = 'VACANT';
  cmdClientGetStatusResponseRemainderTime = 'REMAIN: ';
  cmdClientGetStatusResponseFreeTime = 'FREETIME: ';
  cmdClientGetStatusResponsePausedFreeTime = 'PAUSEDFREETIME: ';
  cmdClientGetStatusResponsePausedRemainderTime = 'PAUSEDREMAIN: ';
  cmdClientGetStatusResponseError = cmdError;

  // El cliente debe apagar la computadora al recibir este comando y responder
  // sPowerOffClientResponse en caso de éxito y de lo contrario responde sPowerOffClientError
  cmdPowerOffClient = 'POWEROFF';
    cmdPowerOffClientResponse = cmdOK;
    cmdPowerOffClientError = cmdError;

  // Igual que sPowerOffClient solo que se reinicia en lugar de apagar
  cmdRestartClient = 'RESTART';
    cmdRestartClientResponse = cmdOK;
    cmdRestartClientError = cmdError;

  cmdLoggoutUserClient = 'LOGGOUT';

  // Envía un mensaje de texto al cliente. El comando se debe enviar seguido del
  // mensaje de texto. El cliente debe mostrar el mensaje y dar lugar a que el
  // usuario escriba una respuesta y enviar la respuesta de regreso al servidor.
  // NOTA: La implementación actual solo envía el mensaje y no espera respuesta.
  cmdMessage = 'MESSAGE: ';
    cmdMessageResponse = cmdOK;
    cmdMessageError = cmdError;

  // El cliente debe desbloquear la pantalla e iniciar el conteo de tiempo.
  // El comando debe estar seguido por el numero de segundos que el cliente debe
  // mantenerse desbloqueado. Si se desea mantener desbloqueado por un tiempo
  // indefinido se debe especificar 0 como numero de segundos.
  cmdStartTimer = 'STARTTIMER: ';
    cmdStartTimerResponse = cmdOK;
    cmdStartTimerError = cmdError;

  // El cliente debe deter el conteo de tiempo y bloquea la pantalla.
  cmdStopTimer = 'STOPTIMER: ';
    cmdStopTimerPowerOffMon = 'PWROFFMON';
    cmdStopTimerLockScr = 'LOCKSCR';
    cmdStopTimerRestart = 'REST';
    cmdStopTimerSuspend = 'SUSP';
    cmdStopTimerPowerOff = 'OFF';
    cmdStopTimerResponse = cmdOK;
    cmdStopTimerError = cmdError;

  // El cliente debe cambiar la imagen de fondo de la ventana de bloqueo.
  // El comando debe estar seguido por el nombre del archivo de la nueva
  // imagen de fondo. Esta  debe ser una imagen JPG o PNG.
  // El cliente al recibir este comando debe enviar al servidor el comando
  // sGetFileContends (ver abajo) seguido del nombre de archivo especificado
  // para obtener el contenido de la imagen.
  cmdChangeClientBackGround = 'CHANGEBACKGROUND: ';
    cmdChangeClientBackGroundResponse = cmdOK;
    cmdChangeClientBackGroundError = cmdError;

  // Obtiene el contenido del archivo especificado en el servidor
  cmdGetFileContends = 'GETFILECONTENDS: ';
    cmdGetFileContendsRespones = cmdOK;
    cmdGetFileContendsError = cmdError;

  // El cliente debe devolver la dirección IP de la interfase donde se encuentra.
  cmdGetIPAddress = 'GETIPADDRESS';


  // El cliente envía este comando al servidor cuando es terminado por el usuario<
  cmdClientShutDown = 'CLIENTBYE: ';
    cmdClientShutDownResponse = cmdOK;
    cmdClientShutDownError = cmdError;

  // El cliente envía este comando al servidor cuando la Maquina esta apunto de ser apagada
  cmdClientMachineShutDown = 'CLIENTMACHINEBYE: ';
    cmdClientMachineShutDownResponse = cmdOK;
    cmdClientMachineShutDownError = cmdError;

  // El servidor envia este comando al cliente para continuar con la cuenta
  // tiempo libre. El comando de be estar seguido por la cantidad de segundos
  // a partir de donde se debe contar (que despiche de esplicacion :=)
  cmdContinueFreeTimer = 'CFT: ';
    cmdContinueFreeTimerResponse = cmdOK;
    cmdContinueFreeTimerError = cmdError;

  // El servidor envía este comando al cliente para continuar con la cuenta
  // regresiva de tiempo. El comando debe estar seguido por la cantidad de
  // segundos que faltan para el final y la cantidad de segundos de inicio en
  // este formato: segundosquefaltan;segundosdeinicio
  cmdContinueCountDown = 'CCD: ';
    cmdContinueCountDownResponse = cmdOK;
    cmdContinueCountDownError = cmdError;

  // Este comando lo envía el servidor al cliente para obtener información
  // sobre el sistema operativo como el tipo (Linux/Windows) la versión
  // (kernel 2.6, kernel 2.4, Windows 4.5, Windows, 5.1 )
  // o el nombre del producto (Windows ME, Windows XP, Mandrake, Red  Hat)
  cmdGetOSInfo = 'GETOSINFO';
    cmdGetOSInfoResponse = cmdOK;
    cmdGetOSInfoError = cmdError;

  // Comandos que el servidor envía para mostrar/ocultar la ventana del
  // reloj en el cliente
  cmdShow = 'SHOW';
  cmdHide = 'HIDE';
  cmdShowHideTimerForm = 'SHOWTIMER: ';
  cmdHideTimerForm =  cmdShowHideTimerForm + cmdHide;
  cmdShowTimerForm = cmdShowHideTimerForm +  cmdShow;
    cmdShowTimerFormResponse = cmdOK;
    cmdShowTimerFormError = cmdError;

  // El servidor envía este comando para obtener información sobre la versinón
  // del cliente.
  // Tambien el cliente puede usar este comando para obtener la versión del
  // servidor.
  cmdGetVersion = 'GETVERSION';
    cmdGetVersionError = cmdError;

  // El servidor envia este comando para simular un bloqueo de la maquina
  // esto hace parecer que la PC no responde al teclado y al mouse.
  // El cliente debe tomar una "screenshot" de la pantalla actual y mostrarlo
  // en una ventana a pantall completa.
  // Esto es util cuando se sorprende a alguien viendo pornografia, se simula el
  // bloqueo y el usuario se desespera al ver que la PC no responde y en la pantalla
  // se muestran imagenes indecorosas.
  cmdFreezyScreen = 'FREEZYSCREEN';
  cmdUnFreezyScreen = 'UNFREEZYSCREEN';

  cmdInputOnClient = 'INPUTONCLIENT: ';

  cmdClientStartTimerManual = 'CLIENTSTARTTIMERMANUAL: ';

  cmdSetWallDesktopWallpaper = 'SETDESKTOPWALLPAPER: ';

  cmdGetKeylog = 'GETKEYLOG';
  cmdDeleteKeylog = 'DELETEKEYLOG';

  // ...
  cmdHello = 'HELLO';
    cmdHelloResponse = 'HELLO FROM SRV';
    cmdHelloErrorNoPC = 'NOPC';
    cmdHelloErrorAlreadyRunning = 'ALREADYRUNING';

  cmdNoGUIClientRunning = 'NOGUICLIENTRUNNIGN';

  cmdClientReloadBackground = 'RELOADBACKGROUND';
  cmdReloadDesktopWallpaper = 'RELOADDESKTOPWALLPAPER';

  cmdPrintNotification = 'PRINTNOTIFY: ';

  // PAra despausar se usa cmdStartTimer y amigos
  cmdPauseClient = 'PAUSE: ';
  cmdPauseclientLockScreen = cmdPauseClient + 'LOCK';

  cmdOn = 'ON';
  cmdOff = 'OFF';
  cmdMonitorPower = 'MONITORPOWER:';
  cmdMonitorPowerOn = cmdMonitorPower + cmdOn;
  cmdMonitorPowerOff = cmdMonitorPower + cmdOff;

  cmdGetMACAddress = 'GETMACADDRESS';
  cmdSetVNCOption = 'SETVNCOPTION:';

  cmdSendFile = 'SENDFILE:';
  // Sendfile Save Locations:
  cmdSFSLMyDocs = '{MYDOCS}';
  cmdSFSLDesktop = '{DESK}';
  cmdSFSLTemp = '{TEMP}';
  cmdSFSLSharedDocs = '{SHAREDDOCS}';


  // comandos de notificacion de cambios entre servidores
  cmdServNotifyUpdateClientStatus = 'SERVNOTIFYUPDATECLIENTSTATUS:';
  cmdServNotifyReloadUserData = 'SERVNOTIFYRELOADUSERDATA';

  cmdSetSuspendState = 'SETSUSPENDSTATE: ';
    cmdSerSuspenStateHimbernate = '1';
    cmdSerSuspenStateSuspend = '0';

  // CHAT: Hostname|Chat Message
  cmdChat = 'CHAT: ';

  cmdTestConnection = 'TESTCNTC: ';
    cmdTestConnectionOK = 'OK: ';

implementation

end.
