{$IFNDEF HM_USE_CLX}
unit HMDBGrid;
{$ENDIF}

{ Copyright (c) Hector Mauricio Rodríguez Segura }

// Esta es una nueva DBGrid con un mejor soporte para la rueda del ratón
// y otras pequeñas mejoras.

{ $Id: HMDBGrid.pas,v 1.4 2005/05/24 19:50:48 hm Exp $ }

interface

uses
  SysUtils, Classes,
{$IFNDEF HM_USE_CLX}
  Graphics, Controls, Forms, Dialogs, Grids, DBGrids,
{$ELSE}
  QGraphics, QControls, QForms, QDialogs, QGrids, QDBGrids,
{$ENDIF}
  Types;

type
  TCanSelectColEvent = procedure (Sender: TObject; Column: TColumn;
     Var Canselect: Boolean) of object;

  THMDBGrid = class(TDBGrid)
  private
    FCanSelectCol: TCanSelectColEvent;
  protected
    function DoMouseWheelDown(Shift: TShiftState;
      {$IFDEF HM_USE_CLX}const{$ENDIF} MousePos: TPoint): Boolean; override;
    function DoMouseWheelUp(Shift: TShiftState;
       {$IFDEF HM_USE_CLX}const{$ENDIF} MousePos: TPoint): Boolean; override;
    function SelectCell(ACol, ARow: Longint): Boolean;  override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure DoPageUp;
    procedure DoPageDown;
    function GetDataCellUnderMouse: TGridCoord;
    procedure ShowEditor;
  published
    Property OnCanSelectCol: TCanSelectColEvent  Read FCanSelectCol write FCanSelectCol;
    Property OnResize;
  end;

Procedure Register;
implementation

procedure Register;
begin
  RegisterComponents('Data Controls', [THMDBGrid]);
end;


constructor THMDBGrid.Create(AOwner: TComponent);
Begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csAcceptsControls];
end;


Function THMDBGrid.DoMouseWheelDown(Shift: TShiftState;
  {$IFDEF HM_USE_CLX}const{$ENDIF} MousePos: TPoint): Boolean;
Begin
  Result := True;
  if Assigned(DataLink.DataSet) and (DataLink.DataSet.Active) then
    DataLink.DataSet.Next;
end;

Function THMDBGrid.DoMouseWheelUp(Shift: TShiftState;
  {$IFDEF HM_USE_CLX}const{$ENDIF} MousePos: TPoint): Boolean;
Begin
  Result := True;
  if Assigned(DataLink.DataSet) and (DataLink.DataSet.Active) then
    DataLink.DataSet.Prior;
end;


procedure THMDBGrid.DoPageDown;
begin
  if Assigned(DataLink.DataSet) and (DataLink.DataSet.Active) then
    DataLink.DataSet.MoveBy(VisibleRowCount);
end;

procedure THMDBGrid.DoPageUp;
begin
  if Assigned(DataLink.DataSet) and (DataLink.DataSet.Active) then
    DataLink.DataSet.MoveBy(-VisibleRowCount);
end;

function THMDBGrid.GetDataCellUnderMouse: TGridCoord;
var
  Point: TPoint;
begin
  Point := ScreenToClient(Mouse.CursorPos);
  Result := MouseCoord(Point.X, Point.Y);
  Result.X := RawToDataColumn(Result.X);
  if dgTitles in Options then
    Dec(Result.Y);
end;

function THMDBGrid.SelectCell(ACol, ARow: Longint): Boolean;
begin
  Result := inherited SelectCell(ACol, ARow);
  if Assigned(FCanSelectCol) then
    FCanSelectCol(Self, Columns[RawToDataColumn(ACol)], Result);
end;

procedure THMDBGrid.ShowEditor;
begin
  Self.Show;
  inherited ShowEditor;
  Self.SetFocus;
end;

end.

