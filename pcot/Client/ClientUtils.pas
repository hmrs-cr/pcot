unit ClientUtils;

interface

uses
  Windows, SysUtils, Classes, Graphics, Forms;

const
  sMainClassName = 'HMPCOT-Client-9b6423b51352df091df1165c42eb074d';
  sDefualtPassword = '202cb962ac59075b964b07152d234b70';

procedure CreateGUIRunFile;
procedure DeleteGUIRunFile;
function GUIRunFileExusts: Boolean;
procedure SetStreamAsDesktopWallPaper(Stream: TStream; Notyfy: Boolean = True);
procedure DecodeBase64Data(const Base64Str: string; Stream: TStream);
function RestartComputer(PowerOff: Boolean): Boolean;
procedure ScreenShot(X: Integer; Y: Integer; Width: Integer; Height: Integer;
  Bm: TBitMap);
function GetScreenShotEncode64: string;
procedure SaveBase64DataToImageBackground(const Data: string);
implementation

uses
  PNGImage, Jpeg, IdCoderMIME, IdStreamVCL, VisualUtils, Utils;


const
  sGUIRunigFileName = 'pcotgui.run';

procedure CreateGUIRunFile;
begin
  with TFileStream.Create(GetWorkPath + sGUIRunigFileName, fmCreate) do
    Free;
end;

procedure DeleteGUIRunFile;
begin
  DeleteFile(GetWorkPath + sGUIRunigFileName);
end;

function GUIRunFileExusts: Boolean;
begin
  Result := FileExists(GetWorkPath + sGUIRunigFileName);
end;

procedure SaveBase64DataToImageBackground(const Data: string);
var
  Stream: TMemoryStream;
  FileName: string;
begin
  Stream := TMemoryStream.Create;
  try
    DecodeBase64Data(Data, Stream);
     Stream.Position := 0;
    if StreamIsPNGImage(Stream) then
    begin
      FileName := GetWorkPath + 'image.png';
      DeleteFile(ChangeFileExt(FileName, '.png'));
    end else
    begin
      FileName := GetWorkPath + 'image.jpg';
      DeleteFile(ChangeFileExt(FileName, '.jpg'));
    end;
    with TFileStream.Create(FileName, fmCreate) do
    try
      CopyFrom(Stream, 0);
    finally
      Free;
    end;
  finally
    Stream.Free;
  end;
end;

procedure SetStreamAsDesktopWallPaper(Stream: TStream; Notyfy: Boolean = True);
var
  Graphic: TGraphic;
  Bitmap: TBitmap;
  X, Y: Integer;
begin
  if Stream <> nil then
  begin
    if StreamIsPNGImage(Stream) then
      Graphic := TPNGObject.Create
    else
      Graphic := TJPEGImage.Create;
    try
      Graphic.LoadFromStream(Stream);
      Bitmap := TBitmap.Create;
      try
        X := Screen.Width;
        Y := Screen.Height;
        if Graphic.Width > Graphic.Height then
          Y := MulDiv(Graphic.Height, X, Graphic.Width)
        else
          X := MulDiv(Graphic.Width, Y, Graphic.Height);

        Bitmap.Height := Screen.Height;
        Bitmap.Width := Screen.Width;
        Bitmap.Canvas.StretchDraw(Rect((Screen.Width - X) div 2, (Screen.Height - Y) div 2, X, Y), Graphic);
        Bitmap.SaveToFile(GetWorkPath + 'wallpaper.bmp');
      finally
        Bitmap.Free;
      end;
    finally
      Graphic.Free;
    end;
  end;
  if Notyfy then
    SystemParametersInfo(SPI_SETDESKWALLPAPER, 0, PChar(GetWorkPath + 'wallpaper.bmp'),
      SPIF_UPDATEINIFILE or SPIF_SENDCHANGE);
end;

procedure DecodeBase64Data(const Base64Str: string; Stream: TStream);
var
  IdStream: TIdStreamVCL;
begin
  IdStream := TIdStreamVCL.Create(Stream);
  try
    with TIdDecoderMIME.Create(nil) do
    try
      DecodeBegin(IdStream);
      Decode(Base64Str);
      DecodeEnd;
    finally
      Free;
    end;
  finally
    IdStream.Free;
  end;
end;

function RestartComputer(PowerOff: Boolean): Boolean;
{ Restarts the computer. The function will NOT return if it is successful,
  since Windows kills the process immediately after sending it a WM_ENDSESSION
  message. }
var
  Token: THandle;
  TokenPriv: TTokenPrivileges;
  Flags, Rl: Cardinal;
const
  SE_SHUTDOWN_NAME = 'SeShutdownPrivilege';  { don't localize }
begin
  if Win32Platform = VER_PLATFORM_WIN32_NT then
  begin
    if not OpenProcessToken(GetCurrentProcess, TOKEN_ADJUST_PRIVILEGES or
      TOKEN_QUERY, Token ) then
    begin
      Result := False;
      Exit;
    end;

    LookupPrivilegeValue(nil, SE_SHUTDOWN_NAME, TokenPriv.Privileges[0].Luid);

    TokenPriv.PrivilegeCount := 1;
    TokenPriv.Privileges[0].Attributes := SE_PRIVILEGE_ENABLED;

    Rl := 0;
    AdjustTokenPrivileges(Token, False, TokenPriv, 0, nil, Rl);

    { Cannot test the return value of AdjustTokenPrivileges. }
    if GetLastError <> ERROR_SUCCESS then
    begin
      Result := False;
      Exit;
    end;
  end;

  if PowerOff then
    Flags := EWX_POWEROFF or EWX_FORCE
  else
    Flags := EWX_REBOOT or EWX_FORCE;

  if not ExitWindowsEx(Flags, 0) then
  begin
    Result := False;
    Exit;
  end;

  Result := True;
  { If ExitWindows/ExitWindowsEx were successful, program execution halts here
    (at least on Win95) }
end;

procedure ScreenShot(X: Integer; Y: Integer; Width: Integer; Height: Integer;
  Bm: TBitMap);
var
  dc: HDC; lpPal : PLOGPALETTE;
begin
  if (Width = 0) or (Height = 0) then
    Exit;
// This ScrenShot code taken from the frequent usenet postings of
// Joe C. Hecht <joehecht@gte.net>  http://home1.gte.net/joehecht/index.htm
{test width and height}
  bm.Width := Width;
  bm.Height := Height;
{get the screen dc}
  dc := GetDc(0);
  if (dc = 0) then exit;
{do we have a palette device?}
  if (GetDeviceCaps(dc, RASTERCAPS) AND
      RC_PALETTE = RC_PALETTE) then
      begin
      {allocate memory for a logical palette}
        GetMem(lpPal, sizeof(TLOGPALETTE) + (255 * sizeof(TPALETTEENTRY)));
      {zero it out to be neat}
        FillChar(lpPal^, sizeof(TLOGPALETTE) + (255 * sizeof(TPALETTEENTRY)), #0);
      {fill in the palette version}
        lpPal^.palVersion := $300;
      {grab the system palette entries}
        lpPal^.palNumEntries :=
          GetSystemPaletteEntries(dc,0,256,lpPal^.palPalEntry);
        if (lpPal^.PalNumEntries <> 0) then
            begin
            {create the palette}
            bm.Palette := CreatePalette(lpPal^);
            end;
        FreeMem(lpPal, sizeof(TLOGPALETTE) + (255 * sizeof(TPALETTEENTRY)));
      end;
{copy from the screen to the bitmap}
BitBlt(bm.Canvas.Handle,0,0,Width,Height,Dc,x,y,SRCCOPY);
{release the screen dc}
ReleaseDc(0, dc);
end;

function GetScreenShotEncode64: string;
var
  Bmp: TBitmap;
  Encoder: TIdEncoderMIME;
  Stream: TMemoryStream;
  IdStream: TIdStreamVCL;
begin
  Bmp := TBitmap.Create;
  try
    ScreenShot(0, 0, Screen.Width, Screen.Height, Bmp);
    Encoder := TIdEncoderMIME.Create(nil);
    try
      Stream := TMemoryStream.Create;
      IdStream := TIdStreamVCL.Create(Stream);
      try
        SaveBitmapAsPNG(Bmp, Stream);
        Stream.Position := 0;
        Result := Encoder.Encode(IdStream);
      finally
        IdStream.Free;
        Stream.Free;
      end;
    finally
      Encoder.Free;
    end;
  finally
    Bmp.Free;
  end;
end;

end.
