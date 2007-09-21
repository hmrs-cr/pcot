unit PrintMonitor;

interface
uses
  Windows, Messages, Winspool, Classes, SysUtils, Printers;

type
  TPrintNotifyEvent = procedure(Sender: TObject; const PrinterName, DocumentName,
      MachineName, UserName: string; const PagesPrinted,
        TotalPages, Time: Cardinal) of object;

  TPrinterMonitorThread = class(TThread)
  private
    // Uso interno 
    //FPrinterName_: string;
    FDocumentName: string;
    FUserName: string;
    FMachineName: string;
    FPagesPrinted: Cardinal;
    FTotalPages: Cardinal;
    FTime: Cardinal;
    // Propiedades
    FPrinterName: string;
    FPrinterChange: Cardinal;
    FOnPrintNotify: TPrintNotifyEvent;
    function GetIntJobId: Cardinal;
  protected
    procedure Execute; override;
    procedure DoOnPrintNotify;
  public
    property PrinterName: string read FPrinterName;
    property PrinterChange: Cardinal read FPrinterChange;
    property OnPrintNotify: TPrintNotifyEvent read FOnPrintNotify write FOnPrintNotify;
    property IntJobId: Cardinal read GetIntJobId;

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
    procedure PrintNotify(Sender: TObject; const PrinterName, DocumentName,
      MachineName, UserName: string; const PagesPrinted,
        TotalPages, Time: Cardinal);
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

function GetUniqueJobId(const JobTitle: string; const JobTime: Cardinal): Cardinal;
function PrinterExists(const PrinterName: string): Boolean;
implementation

function PrinterExists(const PrinterName: string): Boolean;
begin
  Result := Printer.Printers.IndexOf(PrinterName) >= 0;
end;

function GetUniqueJobId(const JobTitle: string; const JobTime: Cardinal): Cardinal;

  // Rutinas para cacular un hash de 32 bits
  // tomado de Inno Setup (c)2004 Jordan Russell
  // http://jrsoftware.org/
  var
    CRC32TableInited: BOOL;
    CRC32Table: array[Byte] of Longint;

  procedure InitCRC32Table;
  var
    CRC: Longint;
    I, N: Integer;
  begin
    for I := 0 to 255 do begin
      CRC := I;
      for N := 0 to 7 do begin
        if Odd(CRC) then
          CRC := (CRC shr 1) xor Longint($EDB88320)
        else
          CRC := CRC shr 1;
      end;
      Crc32Table[I] := CRC;
    end;
  end;

  function UpdateCRC32(CurCRC: Longint; const Buf; BufSize: Cardinal): Longint;
  var
    P: ^Byte;
  begin
    if not CRC32TableInited then begin
      InitCRC32Table;
      InterlockedExchange(Integer(CRC32TableInited), Ord(True));
    end;
    P := @Buf;
    while BufSize <> 0 do begin
      CurCRC := CRC32Table[Lo(CurCRC) xor P^] xor (CurCRC shr 8);
      Dec(BufSize);
      Inc(P);
    end;
    Result := CurCRC;
  end;

  function GetCRC32(const Buf; BufSize: Cardinal): Longint;
  begin
    Result := UpdateCRC32(Longint($FFFFFFFF), Buf, BufSize) xor Longint($FFFFFFFF);
  end;

var
  IdStr: string;
begin
  IdStr := JobTitle + ' - ' + IntToHex(JobTime, 8);
  Result := GetCRC32(PChar(IdStr)^, Length(IdStr));
end;

{ TPrinterMonitorThread }

constructor TPrinterMonitorThread.CreateWithPrinter(const APrinterName: string;
  const APrinterChange: Cardinal);
begin
  FPrinterName := APrinterName;
  FPrinterChange := APrinterChange;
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
    FOnPrintNotify(Self, FPrinterName, FDocumentName, FMachineName, FUserName,
      FPagesPrinted, FTotalPages, FTime);
end;

procedure TPrinterMonitorThread.Execute;
var
  hNotify, hPrinter: Cardinal;
  OldFlags: Cardinal;
  P: Pointer;
  PNotifyInfo: PPRINTERNOTIFYINFO;
  C: Integer;

  StatusPrinted: Boolean;
//  StatusPrinting: Boolean;
  //StatusDeleting: Boolean;
begin
  if not OpenPrinter(PChar(FPrinterName), hPrinter, nil) then
    RaiseLastOSError;

  hNotify := FindFirstPrinterChangeNotification(hPrinter, FPrinterChange, 0, @NotificationOptions);
  try
    if hNotify = INVALID_HANDLE_VALUE then
      RaiseLastOSError;

    while hNotify <> INVALID_HANDLE_VALUE do
    begin
      if Terminated then
        Exit;

      if WaitForSingleObject(hNotify, INFINITE) = WAIT_OBJECT_0 then
      begin
        try
          if not FindNextPrinterChangeNotification(hNotify, FPrinterChange,
            @NotificationOptions, P) then
              RaiseLastOSError;

          PNotifyInfo := P;
          if Assigned(PNotifyInfo) and ((PNotifyInfo.Flags and PRINTER_NOTIFY_INFO_DISCARDED) <> 0) then
          begin
            Oldflags := NotificationOptions.Flags;
            NotificationOptions.Flags := PRINTER_NOTIFY_OPTIONS_REFRESH;
            FreePrinterNotifyInfo(P);
            FindNextPrinterChangeNotification(hNotify, FPrinterChange, @NotificationOptions, P);
            //PNotifyInfo := P;
            NotificationOptions.Flags := OldFlags;
          end;

          StatusPrinted := False;
          for C := 0 to PNotifyInfo.Count - 1 do
          begin
            if Terminated then
              Exit;

            if (PNotifyInfo.aData[C].wType = JOB_NOTIFY_TYPE) then
              case PNotifyInfo.aData[C].field of
                JOB_NOTIFY_FIELD_STATUS:
                  begin
 //                   StatusPrinted := (PNotifyInfo.aData[C].NotifyData.adwData[0] and JOB_STATUS_PRINTED) <> 0;
                    StatusPrinted := ((PNotifyInfo.aData[C].NotifyData.adwData[0] and JOB_STATUS_PRINTED) <> 0);
                    //Status := PNotifyInfo.aData[C].NotifyData.adwData[0];
                      //and ((PNotifyInfo.aData[C].NotifyData.adwData[0] and JOB_STATUS_PRINTED) <> 0);

                    //StatusPrinting := (PNotifyInfo.aData[C].NotifyData.adwData[0] and JOB_STATUS_PRINTING) <> 0;
                  end;
                JOB_NOTIFY_FIELD_MACHINE_NAME:
                  begin
                    FMachineName := PChar(PNotifyInfo.aData[C].NotifyData.Data.pbuf);
                  end;
                JOB_NOTIFY_FIELD_DOCUMENT:
                  begin
                    FDocumentName := PChar(PNotifyInfo.aData[C].NotifyData.Data.pbuf);
                  end;
                JOB_NOTIFY_FIELD_USER_NAME:
                  begin
                    FUserName := PChar(PNotifyInfo.aData[C].NotifyData.Data.pbuf);
                  end;
                JOB_NOTIFY_FIELD_PAGES_PRINTED:
                  begin
                    FPagesPrinted := PNotifyInfo.aData[C].NotifyData.adwData[0];
                  end;
                JOB_NOTIFY_FIELD_TOTAL_PAGES:
                  begin
                    FTotalPAges := PNotifyInfo.aData[C].NotifyData.adwData[0];
                  end;
                JOB_NOTIFY_FIELD_SUBMITTED:
                  begin
                    { TODO: Hacer algo}
                  end;
                JOB_NOTIFY_FIELD_PORT_NAME:
                  begin
                    //PNotifyInfo.aData[C].NotifyData.Data.pbuf
                  end;
                JOB_NOTIFY_FIELD_NOTIFY_NAME:
                  begin

                  end;
                JOB_NOTIFY_FIELD_DATATYPE:
                  begin
                    //PNotifyInfo.aData[C].NotifyData.Data.pbuf
                  end;
                JOB_NOTIFY_FIELD_PRINT_PROCESSOR:
                  begin
                    //PNotifyInfo.aData[C].NotifyData.Data.pbuf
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
                    FTime := PNotifyInfo.aData[C].NotifyData.adwData[0]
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

             end;
          end;
          if StatusPrinted  then
            Synchronize(DoOnPrintNotify);
        finally
          FreePrinterNotifyInfo(P);
        end;
      end;
    end;
  finally
    FindClosePrinterChangeNotification(hNotify);
  end;
end;

function TPrinterMonitorThread.GetIntJobId: Cardinal;
begin
  Result := GetUniqueJobId(FDocumentName, FTime);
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

procedure TPrintersMonitor.PrintNotify(Sender: TObject; const PrinterName,
  DocumentName, MachineName, UserName: string; const PagesPrinted,
  TotalPages, Time: Cardinal);
begin
  FLastNotifyThread := TPrinterMonitorThread(Sender);
  if Assigned(FOnPrintNotify) then
    FOnPrintNotify(Self, PrinterName, DocumentName, MachineName, UserName,
      PagesPrinted, TotalPages, Time);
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
  Thread := TPrinterMonitorThread.CreateWithPrinter(PrinterName, PRINTER_CHANGE_JOB);
  Thread.OnPrintNotify := PrintNotify;
  AddThreadToList(Thread);
end;

end.

