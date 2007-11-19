object EditTarifaForm: TEditTarifaForm
  Left = 492
  Top = 114
  BorderStyle = bsDialog
  Caption = 'Editar tarifa'
  ClientHeight = 323
  ClientWidth = 390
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
    Width = 72
    Height = 13
    Caption = 'Tarifa por hora:'
  end
  object DescripcionEdt: TEdit
    Left = 112
    Top = 16
    Width = 265
    Height = 21
    TabOrder = 0
  end
  object TarifaEdt: TEdit
    Left = 112
    Top = 48
    Width = 129
    Height = 21
    TabOrder = 1
    OnKeyPress = TarifaEdtKeyPress
  end
  object Button1: TButton
    Left = 216
    Top = 288
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 2
  end
  object Button2: TButton
    Left = 304
    Top = 288
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 3
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 80
    Width = 377
    Height = 193
    Caption = 'Tarifa por rango de minutos'
    TabOrder = 4
    object Label3: TLabel
      Left = 8
      Top = 24
      Width = 80
      Height = 13
      Caption = '&Tipo de moneda:'
      FocusControl = TipoMonedaCombo
    end
    object RedondeoListView: TListView
      Left = 8
      Top = 48
      Width = 281
      Height = 137
      Columns = <
        item
          Caption = 'Inicio'
          Width = 95
        end
        item
          Caption = 'Fin'
          Width = 95
        end
        item
          Caption = 'Tarifa'
          Width = 70
        end>
      ColumnClick = False
      ReadOnly = True
      RowSelect = True
      TabOrder = 0
      ViewStyle = vsReport
      OnDblClick = EditarRedondeo
    end
    object Button5: TButton
      Left = 296
      Top = 112
      Width = 75
      Height = 25
      Caption = 'Eliminar'
      TabOrder = 1
      OnClick = Button5Click
    end
    object Button4: TButton
      Left = 296
      Top = 80
      Width = 75
      Height = 25
      Caption = 'Editar'
      TabOrder = 2
      OnClick = EditarRedondeo
    end
    object Button3: TButton
      Left = 296
      Top = 48
      Width = 75
      Height = 25
      Caption = 'Agregar'
      TabOrder = 3
      OnClick = Button3Click
    end
    object TipoMonedaCombo: TComboBox
      Left = 96
      Top = 24
      Width = 193
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 4
    end
  end
end
