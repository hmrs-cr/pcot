unit PrintMonitor;
{ *******************************************************************************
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
 *  Un objeto que lanza un evento cada vez que un cambio en la cola de impresion
 *  ocurre.
 *)

{ $Id: ExceptionHandler.pas,v 1.2 2007/09/25 19:37:37 ranametal Exp $ }

interface
uses
  Windows, Messages, Winspool, Classes, SysUtils, Printers;

type
  TPrintNotifyParams = record
    JobId: DWORD;
    PrinterName: string;
    MachineName: string;
    UserName: string;
    Document: string;
    NotifyName: string;
    Datatype: string;
    PrintProcessor: string;
    Parameters: string;
    DriverName: string;
    StatusStr: string;
    Status: DWORD;
    Priority: DWORD;
    Position: DWORD;
    StartTime: DWORD;
    UntilTime: DWORD;
    TotalPages: DWORD;
    Submitted: TDateTime;
    Time: DWORD;
    PagesPrinted: DWORD;
    ChangeFlags: DWORD;    
  end;


  TPrintNotifyEvent = procedure(Sender: TObject;
    const Params: TPrintNotifyParams) of object;

  TPrinterMonitorThread = class(TThread)
  private
    // Uso interno 
    FParams: TPrintNotifyParams;
    // Propiedades
    FPrinterName: string;
    FPrinterChange: Cardinal;
    FPrinterChangeNext: Cardinal;
    FOnPrintNotify: TPrintNotifyEvent;
  protected
    procedure Execute; override;
    procedure DoOnPrintNotify;
  public
    property PrinterName: string read FPrinterName;
    property PrinterChange: Cardinal read FPrinterChange;
    property OnPrintNotify: TPrintNotifyEvent read FOnPrintNotify write FOnPrintNotify;

    constructor CreateWithPrinter(const APrinterName: string;
      const APrinterChange: Cardinal);
    destructor Destroy; override;
  end;


  TPrintersMonitor = class(TObject)
  private
    FThreadList: TList;
    FLastNotifyThread: TPrinterMonitorThread;
    FOnPrintNotify: TPrintNotifyEvent;
    procedure AddThreadToList(Thread: TThread);
    procedure RemoveThreadFromList(Thread: TThread; FreeThread: Boolean = True);
    function FindMonitorThread(const PrinterName: string): TPrinterMonitorThread;
    procedure PrintNotify(Sender: TObject; const Params: TPrintNotifyParams);
  public
    property OnPrintNotify: TPrintNotifyEvent read FOnPrintNotify write FOnPrintNotify;
    property LastNotifyThread: TPrinterMonitorThread read FLastNotifyThread;

    constructor Create;
    destructor Destroy; override;

    function IsPrinterMonitored(const PrinterName: string): Boolean;
    procedure StartMonitorPrinter(const PrinterName: string;
      const ChangesToMonitor: Cardinal = PRINTER_CHANGE_ALL);
    procedure EndMonitorPrinter(const PrinterName: string);
  end;

var
  // initialised variables ... needed
  JobFields: array[0..8] of WORD =
  (
    JOB_NOTIFY_FIELD_PRINTER_NAME,
    JOB_NOTIFY_FIELD_MACHINE_NAME,
    JOB_NOTIFY_FIELD_STATUS, // Status bits
    JOB_NOTIFY_FIELD_DOCUMENT, // Document Name
    JOB_NOTIFY_FIELD_USER_NAME, // Name of Documents owner
    JOB_NOTIFY_FIELD_TOTAL_PAGES, // Total pages in the job
    JOB_NOTIFY_FIELD_PAGES_PRINTED, // # of pages of the job that have printed
    JOB_NOTIFY_FIELD_SUBMITTED, // The time and date job was submitted
    JOB_NOTIFY_FIELD_TIME
    );

  PrinterFields: array[0..4] of WORD =
  (
    PRINTER_NOTIFY_FIELD_STATUS, // Status bits of printer queue
    PRINTER_NOTIFY_FIELD_CJOBS, // # of jobs in printer queue
    PRINTER_NOTIFY_FIELD_PRINTER_NAME, // Name of the printer queue
    PRINTER_NOTIFY_FIELD_SERVER_NAME, // Name of the server when the queue is remote
    PRINTER_NOTIFY_FIELD_SHARE_NAME // The queue's sharename
    );

  Notifications: array[0..1] of PRINTER_NOTIFY_OPTIONS_TYPE =
  (
    (
    wType: JOB_NOTIFY_TYPE;
    Reserved0: 0;
    Reserved1: 0;
    Reserved2: 0;
    Count: sizeof(JobFields) div sizeof(JobFields[0]);
    pFields: @JobFields[0];
    ),
    (
    wType: PRINTER_NOTIFY_TYPE;
    Reserved0: 0;
    Reserved1: 0;
    Reserved2: 0;
    Count: sizeof(PrinterFields) div sizeof(PrinterFields[0]);
    pFields: @PrinterFields[0];
    )
    );

  NotificationOptions: PRINTER_NOTIFY_OPTIONS =
  (
    Version: 2;
    Flags: PRINTER_NOTIFY_OPTIONS_REFRESH;
    Count: 2;
    pTypes: @Notifications[0];
    );

function PrinterExists(const PrinterName: string): Boolean;
implementation
uses
  ExceptionHandler;

function PrinterExists(const PrinterName: string): Boolean;
begin
  Result := Printer.Printers.IndexOf(PrinterName) >= 0;
end;

{ TPrinterMonitorThread }

constructor TPrinterMonitorThread.CreateWithPrinter(const APrinterName: string;
  const APrinterChange: Cardinal);
begin
  FPrinterName := APrinterName;
  FPrinterChange := APrinterChange;
  FPrinterChangeNext := APrinterChange;
  inherited Create(False);
end;

destructor TPrinterMonitorThread.Destroy;
begin
  Terminate;
  TerminateThread(Handle, 0);
  inherited Destroy;
end;

procedure TPrinterMonitorThread.DoOnPrintNotify;
begin
  if Assigned(FOnPrintNotify) then
  begin
    FOnPrintNotify(Self, FParams);
  end;
end;
                   
procedure TPrinterMonitorThread.Execute;
var
  hNotify, hPrinter: Cardinal;
  OldFlags: Cardinal;
  P: Pointer;
  PNotifyInfo: PPRINTERNOTIFYINFO;
  C: Integer;
begin
  if not OpenPrinter(PChar(FPrinterName), hPrinter, nil) then
    RaiseLastOSError;

  hNotify := FindFirstPrinterChangeNotification(hPrinter, FPrinterChange, 0, @NotificationOptions);
  try
    if hNotify = INVALID_HANDLE_VALUE then
      RaiseLastOSError;

    while hNotify <> INVALID_HANDLE_VALUE do
    begin
      if WaitForSingleObject(hNotify, INFINITE) = WAIT_OBJECT_0 then
      begin
        try
          if not FindNextPrinterChangeNotification(hNotify, FPrinterChangeNext,
            @NotificationOptions, P) then
              RaiseLastOSError;

          PNotifyInfo := P;
          if Assigned(PNotifyInfo) and ((PNotifyInfo.Flags and PRINTER_NOTIFY_INFO_DISCARDED) <> 0) then
          begin
            Oldflags := NotificationOptions.Flags;
            NotificationOptions.Flags := PRINTER_NOTIFY_OPTIONS_REFRESH;
            FreePrinterNotifyInfo(P);
            FindNextPrinterChangeNotification(hNotify, FPrinterChangeNext, @NotificationOptions, P);
            //PNotifyInfo := P;
            NotificationOptions.Flags := OldFlags;
          end;

          FParams.ChangeFlags := FPrinterChangeNext;
          for C := 0 to PNotifyInfo.Count - 1 do
          begin
            if (PNotifyInfo.aData[C].wType = JOB_NOTIFY_TYPE) then
              case PNotifyInfo.aData[C].field of
                JOB_NOTIFY_FIELD_STATUS:
                  begin
                    FParams.Status := PNotifyInfo.aData[C].NotifyData.adwData[0];
                    FParams.JobId := PNotifyInfo.aData[C].Id;
                  end;
                JOB_NOTIFY_FIELD_MACHINE_NAME:
                  begin
                    FParams.MachineName := PChar(PNotifyInfo.aData[C].NotifyData.Data.pbuf);
                  end;
                JOB_NOTIFY_FIELD_PRINTER_NAME:
                  begin
                    FParams.PrinterName := PChar(PNotifyInfo.aData[C].NotifyData.Data.pbuf);
                  end;
                JOB_NOTIFY_FIELD_DOCUMENT:
                  begin
                    FParams.Document := PChar(PNotifyInfo.aData[C].NotifyData.Data.pbuf);
                  end;
                JOB_NOTIFY_FIELD_USER_NAME:
                  begin
                    FParams.UserName := PChar(PNotifyInfo.aData[C].NotifyData.Data.pbuf);
                  end;
                JOB_NOTIFY_FIELD_PAGES_PRINTED:
                  begin
                    FParams.PagesPrinted := PNotifyInfo.aData[C].NotifyData.adwData[0];
                  end;
                JOB_NOTIFY_FIELD_TOTAL_PAGES:
                  begin
                    FParams.TotalPages := PNotifyInfo.aData[C].NotifyData.adwData[0];
                  end;
                JOB_NOTIFY_FIELD_SUBMITTED:
                  begin
                    FParams.Submitted :=
                      SystemTimeToDateTime(SYSTEMTIME(PNotifyInfo.aData[C].NotifyData.Data.pbuf^));
                  end;
                JOB_NOTIFY_FIELD_PORT_NAME:
                  begin
                    //PNotifyInfo.aData[C].NotifyData.Data.pbuf
                  end;
                JOB_NOTIFY_FIELD_NOTIFY_NAME:
                  begin
                    FParams.NotifyName :=
                      PChar(PNotifyInfo.aData[C].NotifyData.Data.pBuf);
                  end;
                JOB_NOTIFY_FIELD_DATATYPE:
                  begin
                    //PNotifyInfo.aData[C].NotifyData.Data.pbuf
                  end;
                JOB_NOTIFY_FIELD_PRINT_PROCESSOR:
                  begin
                    FParams.PrintProcessor := PChar(PNotifyInfo.aData[C].NotifyData.Data.pbuf);
                  end;
                JOB_NOTIFY_FIELD_PARAMETERS:
                  begin
                    //PNotifyInfo.aData[C].NotifyData.Data.pbuf
                  end;
                JOB_NOTIFY_FIELD_DRIVER_NAME:
                  begin
                    //PNotifyInfo.aData[C].NotifyData.Data.pbuf
                  end;
                JOB_NOTIFY_FIELD_DEVMODE:
                  begin
                    { TODO: Hacer Algo aqui }
                  end;
                JOB_NOTIFY_FIELD_STATUS_STRING:
                  begin
                     //StatusStr := PChar(PNotifyInfo.aData[C].NotifyData.Data.pbuf)
                  end;
                JOB_NOTIFY_FIELD_SECURITY_DESCRIPTOR:
                  begin
                    { TODO: Hacer algo aqui }
                  end;
                JOB_NOTIFY_FIELD_PRIORITY:
                  begin
                    //PNotifyInfo.aData[C].NotifyData.adwData[0]
                  end;
                JOB_NOTIFY_FIELD_POSITION:
                  begin
                    //PNotifyInfo.aData[C].NotifyData.adwData[0]
                  end;
                JOB_NOTIFY_FIELD_START_TIME:
                  begin
                    //StartTime := PNotifyInfo.aData[C].NotifyData.adwData[0]
                  end;
                JOB_NOTIFY_FIELD_UNTIL_TIME:
                  begin
                    //StartTime := PNotifyInfo.aData[C].NotifyData.adwData[0]
                  end;
                JOB_NOTIFY_FIELD_TIME:
                  begin
                    //FTime := PNotifyInfo.aData[C].NotifyData.adwData[0]
                  end;
                JOB_NOTIFY_FIELD_TOTAL_BYTES:
                  begin
                    { TODO: Hacer algo aqui }
                   end;
                JOB_NOTIFY_FIELD_BYTES_PRINTED:
                  begin
                    { TODO: Hacer algo aqui }
                  end;
              else
                begin
                    { TODO: Hacer algo aqui }
                end;
             end else
             if (PNotifyInfo.aData[C].wType = PRINTER_NOTIFY_TYPE) then
             begin
               { Por ahora nada }
             end;
          end;
          // Se notifica unicamente el cambio solicitado
          if (FPrinterChangeNext and FPrinterChange) <> 0 then
            Synchronize(DoOnPrintNotify);
        finally
          FreePrinterNotifyInfo(P);
        end;
      end;
      // Se termina la monitorizacion si asi fue solisitado
      if Terminated then
        Exit;
    end;
  finally
    FindClosePrinterChangeNotification(hNotify);
  end;
end;

{ TPrintersMonitor }

procedure TPrintersMonitor.AddThreadToList(Thread: TThread);
begin
  if FThreadList = nil then
    FThreadList := TList.Create;
  FThreadList.Add(Thread);
end;

constructor TPrintersMonitor.Create;
begin
  FThreadList := nil;
end;

destructor TPrintersMonitor.Destroy;
begin
  while FThreadList <> nil do
    RemoveThreadFromList(FThreadList[FThreadList.Count - 1]);
  inherited Destroy;
end;

procedure TPrintersMonitor.EndMonitorPrinter(const PrinterName: string);
var
  Thread: TPrinterMonitorThread;
begin
  Thread := FindMonitorThread(PrinterName);
  if Thread <> nil then
    RemoveThreadFromList(Thread);
end;

function TPrintersMonitor.FindMonitorThread(
  const PrinterName: string): TPrinterMonitorThread;
var
  C: Integer;
begin
  if FThreadList <> nil then
    for C := 0 to FThreadList.Count - 1 do
    begin
      Result := FThreadList[C];
      if SameText(PrinterName, Result.PrinterName) then
        Exit;
    end;
  Result := nil;
end;

function TPrintersMonitor.IsPrinterMonitored(
  const PrinterName: string): Boolean;
begin
  Result := FindMonitorThread(PrinterName) <> nil;
end;

procedure TPrintersMonitor.PrintNotify(Sender: TObject; const Params: TPrintNotifyParams);
begin
  FLastNotifyThread := TPrinterMonitorThread(Sender);
  if Assigned(FOnPrintNotify) then
    FOnPrintNotify(Self, Params);
end;

procedure TPrintersMonitor.RemoveThreadFromList(Thread: TThread;
  FreeThread: Boolean = True);
begin
  if FThreadList <> nil then
  begin
    FThreadList.Remove(Thread);
    if FreeThread then
      Thread.Free;
    if FThreadList.Count = 0 then
      FreeAndNil(FThreadList);
  end;
end;

procedure TPrintersMonitor.StartMonitorPrinter(const PrinterName: string;
  const ChangesToMonitor: Cardinal = PRINTER_CHANGE_ALL);
var
  Thread: TPrinterMonitorThread;
begin                    
  Thread := TPrinterMonitorThread.CreateWithPrinter(PrinterName, ChangesToMonitor);
  Thread.OnPrintNotify := PrintNotify;
  AddThreadToList(Thread);
end;

end.

