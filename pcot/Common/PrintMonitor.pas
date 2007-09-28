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

{ $Id: PrintMonitor.pas,v 1.5 2007/09/27 20:03:59 ranametal Exp $ }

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
    OtrasVaras: string;
    Status: DWORD;
    Submitted: TDateTime;
    PagesPrinted: DWORD;
    TotalPages: DWORD;
    ChangeFlags: DWORD;
  end;

  { Record to Class "wrapper" }
  TPrintJob = class(TObject)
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

var
  // initialised variables ... needed
  JobFields: array[0..7] of WORD =
  (
    JOB_NOTIFY_FIELD_PRINTER_NAME,
    JOB_NOTIFY_FIELD_MACHINE_NAME,
    JOB_NOTIFY_FIELD_STATUS, // Status bits
    JOB_NOTIFY_FIELD_DOCUMENT, // Document Name
    JOB_NOTIFY_FIELD_USER_NAME, // Name of Documents owner
    JOB_NOTIFY_FIELD_TOTAL_PAGES, // Total pages in the job
    JOB_NOTIFY_FIELD_PAGES_PRINTED, // # of pages of the job that have printed
    JOB_NOTIFY_FIELD_SUBMITTED // The time and date job was submitted
    );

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
  while FJobList <> nil do
    RemoveJob(FJobList[0]);
  inherited Destroy;
end;

procedure TPrinterMonitorThread.DoOnPrintNotify;
begin
  if Assigned(FOnPrintNotify) then
  begin
    FOnPrintNotify(Self, FParams);
  end;
end;

(*// Debe de haber una manera mas eficiente de hacer esto
// pero ni modo....
type
  TCardinalList = class(TObject)
  private
    FArray: array of Cardinal;
    function GetValue(I: Integer): Cardinal;
    procedure SetValue(Index: Integer; I: Cardinal);
    function GetCount: Integer;
  public
    property Values[Index: Integer]: Cardinal read GetValue write SetValue; default;
    property Count: Integer read GetCount;
    function ValueExists(const Value: Cardinal): Boolean;
    procedure Add(const Value: Cardinal);
  end;

{ TCardinalList }

procedure TCardinalList.Add(const Value: Cardinal);
begin
  if not ValueExists(Value) then
  begin
    SetLength(FArray, GetCount + 1);
    SetValue(GetCount - 1, Value);
  end;
end;

function TCardinalList.GetCount: Integer;
begin
  Result := Length(FArray);
end;

function TCardinalList.GetValue(I: Integer): Cardinal;
begin
  Result := FArray[I];
end;

procedure TCardinalList.SetValue(Index: Integer; I: Cardinal);
begin
  FArray[Index] := I;
end;

function TCardinalList.ValueExists(const Value: Cardinal): Boolean;
var
  C: Integer;
begin
  for C := 0 to Length(FArray) - 1 do
    if FArray[C] = Value then
    begin
      Result := True;
      Exit;
    end;
  Result := False;
end;*)


{ TPrinterMonitorThread }

procedure TPrinterMonitorThread.Execute;
var
  hNotify, hPrinter: Cardinal;
  OldFlags: Cardinal;
  P: Pointer;
  PNotifyInfo: PPRINTERNOTIFYINFO;
  C: Integer;
  Job: TPrintJob;
  JobCanceled: Boolean;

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

        case PNotifyInfo.aData[C].field of
          JOB_NOTIFY_FIELD_STATUS:
            begin
              Job.Params.Status := PNotifyInfo.aData[C].NotifyData.adwData[0];
            end;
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
          JOB_NOTIFY_FIELD_SUBMITTED:
            begin
              Job.Params.Submitted :=
                SystemTimeToDateTime(SYSTEMTIME(PNotifyInfo.aData[C].NotifyData.Data.pbuf^));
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

            {  Cuando un documento se imprime correctamente el trabajo de
               impresión eliminado es el primero en la cola. Pero si el usuario
               elimina manualmente un trabajo en una posición arbitraria de la
               cola podríamos tener problemas usando este método, ya que si por
               ejemplo el usuario cancela el trabajo en la posición 3 de la
               cola el trabajo que será eliminado internamente y notificado como
               impreso correctamente será el primero en la cola }

            { No he encontrado una manera de saber cual fue el trabajo que se
              canceló manualmente. Solamente me he dado cuenta que al eliminarse
              un trabajo de la cola ya sea canelado manualmente o impreso
              correctamente todos los  trabajos en la cola actualizan su valores
              excepto el trabajo que fue eliminado }


            { TODO: Revisar cuando se elimina un trabajo manualmente en una
              posicion de la cola que no sea la primera }

             Job := FJobList[0];
             FParams := Job.Params;
             FParams.ChangeFlags := FPrinterChangeNext;
             Synchronize(DoOnPrintNotify);
             RemoveJob(Job);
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

