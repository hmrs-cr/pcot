object TimerFrm: TTimerFrm
  Left = 307
  Top = 118
  BorderStyle = bsNone
  ClientHeight = 55
  ClientWidth = 107
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = ClientMainForm.PopupMenu
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Shape1: TShape
    Left = 0
    Top = 0
    Width = 107
    Height = 55
    Align = alClient
    Brush.Color = clBtnFace
  end
  object TimerLbl: TLabel
    Left = 0
    Top = 1
    Width = 105
    Height = 13
    Alignment = taCenter
    AutoSize = False
    Caption = '*'
    Transparent = True
    OnDblClick = TimerPanelDblClick
  end
  object TimerPanel: TPanel
    Left = 8
    Top = 16
    Width = 89
    Height = 33
    BevelOuter = bvNone
    BorderStyle = bsSingle
    Caption = '00:00:00'
    Color = clWhite
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Verdana'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    OnDblClick = TimerPanelDblClick
  end
  object Timer: TTimer
    Enabled = False
    OnTimer = TimerTimer
    Left = 64
    Top = 16
  end
end
