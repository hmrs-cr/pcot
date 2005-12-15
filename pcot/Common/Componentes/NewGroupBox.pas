{$IFNDEF HM_USE_CLX}
unit NewGroupBox;
{$ENDIF}

{ Copyright (c) Hector Mauricio Rodríguez Segura }

{ $Id: NewGroupBox.pas,v 1.3 2005/05/24 19:50:48 hm Exp $ }

interface

uses
  Classes,
{$IFDEF HM_USE_CLX}
  QControls, QComCtrls, QStdCtrls;
{$ELSE}
  Controls, ComCtrls, StdCtrls;
{$ENDIF}


type
{$IFDEF HM_USE_CLX}
  TNewGroupBox = class(TGroupBox);
{$ELSE}
  TNewGroupBox = class(TWinControl)
  private
    function GetCaption: TCaption;
    procedure SetCaption(Value: TCaption);
  protected
    procedure CreateParams(var Params: TCreateParams); override;
  public
    constructor Create(AOwner: TComponent); override;
  published
    property Align;
    property Anchors;
    property BiDiMode;
    property Caption: TCaption read GetCaption write SetCaption;
    property Color;
    property Constraints;
    property Ctl3D;
    property DockSite;
    property DragCursor;
    property DragKind;
    property DragMode;
    property Enabled;
    property Font;
    property ParentBiDiMode;
    property ParentColor;
    property ParentCtl3D;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property TabOrder;
    property TabStop;
    property Visible;
    property OnClick;
    property OnContextPopup;
    property OnDblClick;
    property OnDragDrop;
    property OnDockDrop;
    property OnDockOver;
    property OnDragOver;
    property OnEndDock;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnGetSiteInfo;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDock;
    property OnStartDrag;
    property OnUnDock;
  end;
{$ENDIF}

procedure Register;
implementation

{$IFNDEF HM_USE_CLX}
uses
  Windows, CommCtrl;
{$ENDIF}

procedure Register;
begin
  RegisterComponents('Standard', [TNewGroupBox]);
end;


{$IFNDEF HM_USE_CLX}
{ TNewGroupBox }

constructor TNewGroupBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := [csAcceptsControls, csSetCaption];
  Width := 185;
  Height := 105;
end;

procedure TNewGroupBox.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  CreateSubClass(Params, 'BUTTON');
  Params.Style := Params.Style or BS_GROUPBOX;
  Params.ExStyle := Params.ExStyle or WS_EX_TRANSPARENT;
end;

function TNewGroupBox.GetCaption: TCaption;
begin
  Result := inherited Caption;
end;

procedure TNewGroupBox.SetCaption(Value: TCaption);
begin
  if Value <> '' then
  begin
    if (Value[1] = '"') and (Value[Length(Value)] = '"') then
    begin
      Delete(Value, 1, 1);
      SetLength(Value, Length(Value) - 1);
    end;
  end;
  inherited Caption := Value;
end;
{$ENDIF}

end.
