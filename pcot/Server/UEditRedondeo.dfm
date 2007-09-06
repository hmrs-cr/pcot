object EditRedondeoFrm: TEditRedondeoFrm
  Left = 508
  Top = 231
  BorderStyle = bsDialog
  Caption = 'Editar tarifa de redondeo'
  ClientHeight = 164
  ClientWidth = 241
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
  object Label1: TLabel
    Left = 8
    Top = 16
    Width = 62
    Height = 13
    Caption = 'Minuto inicio:'
  end
  object Label2: TLabel
    Left = 8
    Top = 48
    Width = 49
    Height = 13
    Caption = 'Minuto fin:'
  end
  object Label3: TLabel
    Left = 8
    Top = 80
    Width = 27
    Height = 13
    Caption = 'Tarifa'
  end
  object Edit1: TEdit
    Left = 112
    Top = 16
    Width = 57
    Height = 21
    TabOrder = 0
    Text = '0'
    OnKeyPress = Edit1KeyPress
  end
  object StartUpDown: TUpDown
    Left = 169
    Top = 16
    Width = 15
    Height = 21
    Associate = Edit1
    Max = 10000
    TabOrder = 1
  end
  object Edit2: TEdit
    Left = 112
    Top = 48
    Width = 57
    Height = 21
    TabOrder = 2
    Text = '0'
    OnKeyPress = Edit1KeyPress
  end
  object EndUpDown: TUpDown
    Left = 169
    Top = 48
    Width = 15
    Height = 21
    Associate = Edit2
    Max = 10000
    TabOrder = 3
  end
  object TarifaEdt: TEdit
    Left = 112
    Top = 80
    Width = 121
    Height = 21
    TabOrder = 4
    OnKeyPress = Edit1KeyPress
  end
  object Button1: TButton
    Left = 72
    Top = 128
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 5
  end
  object Button2: TButton
    Left = 160
    Top = 128
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 6
  end
end
