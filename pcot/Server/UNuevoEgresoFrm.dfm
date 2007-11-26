object NuevoEgresoFrm: TNuevoEgresoFrm
  Left = 418
  Top = 113
  ActiveControl = ConceptoEdt
  BorderStyle = bsDialog
  Caption = 'Nuevo egreso de caja'
  ClientHeight = 225
  ClientWidth = 321
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 16
    Width = 48
    Height = 13
    Caption = 'Consepto:'
  end
  object Label2: TLabel
    Left = 8
    Top = 120
    Width = 80
    Height = 13
    Caption = 'Tipo de moneda:'
  end
  object Label3: TLabel
    Left = 8
    Top = 152
    Width = 33
    Height = 13
    Caption = 'Monto:'
  end
  object TipoMonedaCombo: TComboBox
    Left = 112
    Top = 120
    Width = 145
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 1
  end
  object MontoEdt: TEdit
    Left = 112
    Top = 152
    Width = 121
    Height = 21
    TabOrder = 0
    Text = '0'
    OnKeyPress = MontoEdtKeyPress
  end
  object Aceptar: TButton
    Left = 152
    Top = 192
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 3
  end
  object Cancelar: TButton
    Left = 240
    Top = 192
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 4
  end
  object ConceptoEdt: TMemo
    Left = 112
    Top = 16
    Width = 201
    Height = 89
    TabOrder = 2
  end
end
