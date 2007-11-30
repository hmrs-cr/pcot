object NuevoEgresoFrm: TNuevoEgresoFrm
  Left = 490
  Top = 191
  ActiveControl = ConceptoEdt
  BorderStyle = bsDialog
  Caption = 'Nuevo egreso de caja'
  ClientHeight = 279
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
    Top = 48
    Width = 49
    Height = 13
    Caption = '&Concepto:'
    FocusControl = ConceptoEdt
  end
  object Label2: TLabel
    Left = 8
    Top = 176
    Width = 80
    Height = 13
    Caption = '&Tipo de moneda:'
    FocusControl = TipoMonedaCombo
  end
  object Label3: TLabel
    Left = 8
    Top = 208
    Width = 33
    Height = 13
    Caption = '&Monto:'
    FocusControl = MontoEdt
  end
  object Label4: TLabel
    Left = 8
    Top = 144
    Width = 63
    Height = 13
    Caption = '&Recibido por:'
    FocusControl = RecibidoPorEdt
  end
  object Label5: TLabel
    Left = 8
    Top = 16
    Width = 65
    Height = 13
    Caption = 'Responsable:'
  end
  object RepLabel: TLabel
    Left = 112
    Top = 16
    Width = 46
    Height = 13
    Caption = 'RepLabel'
  end
  object TipoMonedaCombo: TComboBox
    Left = 112
    Top = 176
    Width = 145
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 2
  end
  object MontoEdt: TEdit
    Left = 112
    Top = 208
    Width = 121
    Height = 21
    TabOrder = 3
    Text = '0'
    OnKeyPress = MontoEdtKeyPress
  end
  object Aceptar: TButton
    Left = 152
    Top = 248
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 4
  end
  object Cancelar: TButton
    Left = 240
    Top = 248
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 5
  end
  object ConceptoEdt: TMemo
    Left = 112
    Top = 48
    Width = 201
    Height = 89
    TabOrder = 0
  end
  object RecibidoPorEdt: TEdit
    Left = 112
    Top = 144
    Width = 201
    Height = 21
    TabOrder = 1
  end
end
