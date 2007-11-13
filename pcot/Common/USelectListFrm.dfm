object SelectListFrm: TSelectListFrm
  Left = 229
  Top = 140
  BorderStyle = bsDialog
  Caption = '*'
  ClientHeight = 238
  ClientWidth = 267
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object SelectionLbl: TLabel
    Left = 8
    Top = 216
    Width = 4
    Height = 13
    Caption = '*'
  end
  object PrompLbl: TLabel
    Left = 8
    Top = 8
    Width = 169
    Height = 25
    AutoSize = False
    Caption = '*'
    WordWrap = True
  end
  object ListListBox: TListBox
    Left = 8
    Top = 40
    Width = 169
    Height = 169
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListListBoxClick
    OnDblClick = ListListBoxDblClick
  end
  object AceptarBtn: TButton
    Left = 184
    Top = 8
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 1
  end
  object CancelarBtn: TButton
    Left = 184
    Top = 40
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 2
  end
end
