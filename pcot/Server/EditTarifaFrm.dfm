object EditTarifaForm: TEditTarifaForm
  Left = 192
  Top = 103
  BorderStyle = bsDialog
  Caption = 'Editar tarifa'
  ClientHeight = 130
  ClientWidth = 297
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
    Left = 16
    Top = 16
    Width = 59
    Height = 13
    Caption = 'Descripci'#243'n:'
  end
  object Label2: TLabel
    Left = 16
    Top = 48
    Width = 30
    Height = 13
    Caption = 'Tarifa:'
  end
  object DescripcionEdt: TEdit
    Left = 96
    Top = 16
    Width = 193
    Height = 21
    TabOrder = 0
  end
  object TarifaEdt: TEdit
    Left = 96
    Top = 48
    Width = 129
    Height = 21
    TabOrder = 1
    OnKeyPress = TarifaEdtKeyPress
  end
  object Button1: TButton
    Left = 120
    Top = 96
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 2
  end
  object Button2: TButton
    Left = 208
    Top = 96
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 3
  end
end
