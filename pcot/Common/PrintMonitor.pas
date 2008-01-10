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

{ $Id: PrintMonitor.pas,v 1.11 2007/12/22 14:34:35 ranametal Exp $ }

interface
uses
  Windows, Messages, Winspool, Classes, SysUtils, Printers;

type
  TPrintNotifyParams = record
    JobId: DWORD;
    PrinterName: string;
    MachineName: string;
    UserName: string;
    Parametres: string;
    Document: string;
    Color: Boolean;
    Copies: SHORT;
    PagesPrinted: DWORD;
    TotalPages: DWORD;
  end;

  { Record to Class "wrapper" }
  TPrintJob = class(TObject)
  private
    // Cuando True el trabajo debe ser eliminado de la cola
    FMustDelete: Boolean;
  public
    Params: TPrintNotifyParams;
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
    FJobList: TList;
    function FindJob(JobId: Cardinal): TPrintJob;
    function NewJob(Id: Cardinal): TPrintJob;
    procedure RemoveJob(Job: TPrintJob);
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
    procedure StartMonitorPrinter(const PrinterName: string);
    procedure EndMonitorPrinter(const PrinterName: string);
  end;

const
  DMNUP_SYSTEM = 1;
  DMNUP_ONEUP  = 2;

  DMCOLOR_COLOR = 2;

function PrinterExists(const PrinterName: string): Boolean;
function GetDefaultPrinter: string;
implementation
uses
  ExceptionHandler;

function GetDefaultPrinter: string;
var
  C: Integer;
begin
  Result := '';
  for C := 0 to Printer.Printers.Count - 1 do
  begin
    if C = 0 then
      Result := Format('"%s"', [Printer.Printers[C]])
    else
      Result := Format('%s,"%s"', [Result, Printer.Printers[C]]);
  end;
end;

function PrinterExists(const PrinterName: string): Boolean;
begin
  Result := Printer.Printers.IndexOf(PrinterName) >= 0;
end;

{ TPrinterMonitorThread }

var
  JobFields: array[0..6] of WORD =
   (JOB_NOTIFY_FIELD_PRINTER_NAME,
    JOB_NOTIFY_FIELD_MACHINE_NAME,
    //JOB_NOTIFY_FIELD_STATUS,
    JOB_NOTIFY_FIELD_DOCUMENT,
    JOB_NOTIFY_FIELD_USER_NAME,
    JOB_NOTIFY_FIELD_TOTAL_PAGES,
    JOB_NOTIFY_FIELD_PAGES_PRINTED,
    //JOB_NOTIFY_FIELD_SUBMITTED,
    JOB_NOTIFY_FIELD_DEVMODE);

  Notifications: PRINTER_NOTIFY_OPTIONS_TYPE =
    (
    wType: JOB_NOTIFY_TYPE;
    Reserved0: 0;
    Reserved1: 0;
    Reserved2: 0;
    Count: sizeof(JobFields) div sizeof(JobFields[0]);
    pFields: @JobFields[0];
    );

  NotificationOptions: PRINTER_NOTIFY_OPTIONS =
  (
    Version: 2;
    Flags: PRINTER_NOTIFY_OPTIONS_REFRESH;
    Count: 1;
    pTypes: @Notifications;
    );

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
  while FJobList <> nil do
    RemoveJob(FJobList[0]);
  inherited Destroy;
end;

procedure TPrinterMonitorThread.DoOnPrintNotify;
begin
  if Assigned(FOnPrintNotify) then
    FOnPrintNotify(Self, FParams);
end;

procedure TPrinterMonitorThread.Execute;
var
  hNotify, hPrinter: Cardinal;
  OldFlags: Cardinal;
  P: Pointer;
  PNotifyInfo: PPRINTERNOTIFYINFO;
  C: Integer;
  Job: TPrintJob;

  procedure UpdateJobFields;
  var
    C: Integer;
    Job: TPrintJob;
  begin
    for C := 0 to PNotifyInfo.Count - 1 do
    begin
       Job := FindJob(PNotifyInfo.aData[C].Id);
       if Job = nil then
         Job := NewJob(PNotifyInfo.aData[C].Id);

        { Cuando el cambio incluye PRINTER_CHANGE_DELETE_JOB se actualizan los valores
          de todos los trabajos de la cola excepto de el o los trabajos que van a ser eliminados
          de esta manera cambiamos el campo FMustDelete para saber cuales se deben eliminar }
        Job.FMustDelete := (FPrinterChangeNext and PRINTER_CHANGE_DELETE_JOB) = 0;

        case PNotifyInfo.aData[C].field of
          {JOB_NOTIFY_FIELD_STATUS:
            begin
              Job.Params.Status := PNotifyInfo.aData[C].NotifyData.adwData[0];
            end;}
          JOB_NOTIFY_FIELD_MACHINE_NAME:
            begin
              Job.Params.MachineName := PChar(PNotifyInfo.aData[C].NotifyData.Data.pbuf);
            end;
          JOB_NOTIFY_FIELD_PRINTER_NAME:
            begin
              Job.Params.PrinterName := PChar(PNotifyInfo.aData[C].NotifyData.Data.pbuf);
            end;
          JOB_NOTIFY_FIELD_DOCUMENT:
            begin
              Job.Params.Document := PChar(PNotifyInfo.aData[C].NotifyData.Data.pbuf);
            end;
          JOB_NOTIFY_FIELD_USER_NAME:
            begin
              Job.Params.UserName := PChar(PNotifyInfo.aData[C].NotifyData.Data.pbuf);
            end;
          JOB_NOTIFY_FIELD_PAGES_PRINTED:
            begin
              Job.Params.PagesPrinted := PNotifyInfo.aData[C].NotifyData.adwData[0];
            end;
          JOB_NOTIFY_FIELD_TOTAL_PAGES:
            begin
              Job.Params.TotalPages := PNotifyInfo.aData[C].NotifyData.adwData[0];
            end;
          {JOB_NOTIFY_FIELD_SUBMITTED:
            begin
              Job.Params.Submitted :=
                SystemTimeToDateTime(SYSTEMTIME(PNotifyInfo.aData[C].NotifyData.Data.pbuf^));
            end;}
          JOB_NOTIFY_FIELD_DEVMODE:
            with PDeviceMode(PNotifyInfo.aData[C].NotifyData.Data.pbuf)^ do
            begin
              Job.Params.Copies := dmCopies;
              Job.Params.Color := dmColor = DMCOLOR_COLOR;
            end;
       end;
    end;
  end;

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

          if (FPrinterChangeNext and PRINTER_CHANGE_DELETE_JOB) <> 0 then
          begin
            UpdateJobFields;

            C := 0;
            while (FJobList <> nil) and (C < FJobList.Count) do
            begin
               Job := FJobList[C];
               if Job.FMustDelete then
               begin
                 FParams := Job.Params;
                 //FParams.ChangeFlags := FPrinterChangeNext;
                 Synchronize(DoOnPrintNotify);
                 RemoveJob(Job);
               end else
                 Inc(C);
            end;   
          end else
            UpdateJobFields;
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

function TPrinterMonitorThread.FindJob(JobId: Cardinal): TPrintJob;
var
  C: Integer;
begin
  if FJobList <> nil then
    for C := 0 to FJobList.Count - 1 do
    begin
      Result := FJobList[C];
      if Result.Params.JobId = JobId then
        Exit;
    end;
  Result := nil;
end;

function TPrinterMonitorThread.NewJob(Id: Cardinal): TPrintJob;
begin
  Result := TPrintJob.Create;
  Result.Params.JobId := Id;
  if FJobList = nil then
    FJobList := TList.Create;
  FJobList.Add(Result);
end;

procedure TPrinterMonitorThread.RemoveJob(Job: TPrintJob);
begin
  FJobList.Remove(Job);
  Job.Free;
  if FJobList.Count = 0 then
    FreeAndNil(FJobList);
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

procedure TPrintersMonitor.StartMonitorPrinter(const PrinterName: string);
var
  Thread: TPrinterMonitorThread;
begin                    
  Thread := TPrinterMonitorThread.CreateWithPrinter(PrinterName, PRINTER_CHANGE_DELETE_JOB);
  Thread.OnPrintNotify := PrintNotify;
  AddThreadToList(Thread);
end;

end.

