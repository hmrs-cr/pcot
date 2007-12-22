object EditTarifaForm: TEditTarifaForm
  Left = 186
  Top = 97
  BorderStyle = bsDialog
  Caption = 'Editar tarifa'
  ClientHeight = 467
  ClientWidth = 438
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 59
    Height = 13
    Caption = 'Descripci'#243'n:'
  end
  object Label2: TLabel
    Left = 8
    Top = 144
    Width = 72
    Height = 13
    Caption = 'Tarifa por hora:'
  end
  object Label3: TLabel
    Left = 8
    Top = 40
    Width = 80
    Height = 13
    Caption = 'Tipo de moneda:'
  end
  object Label4: TLabel
    Left = 8
    Top = 72
    Width = 154
    Height = 13
    Caption = 'Costo impreci'#243'n por p'#225'gina B/N:'
  end
  object Label5: TLabel
    Left = 8
    Top = 104
    Width = 166
    Height = 13
    Caption = 'Costo impreci'#243'n por p'#225'gina a color:'
  end
  object DescripcionEdt: TEdit
    Left = 184
    Top = 8
    Width = 225
    Height = 21
    TabOrder = 0
  end
  object Button1: TButton
    Left = 272
    Top = 432
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 1
  end
  object Button2: TButton
    Left = 360
    Top = 432
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 2
  end
  object TarifaEdt: TEdit
    Left = 184
    Top = 136
    Width = 129
    Height = 21
    TabOrder = 3
    OnKeyPress = TarifaEdtKeyPress
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 168
    Width = 425
    Height = 257
    Caption = 'Tarifa por rango de minutos'
    TabOrder = 4
    object Label6: TLabel
      Left = 8
      Top = 16
      Width = 409
      Height = 81
      AutoSize = False
      Caption = 
        'Agregue rangos de minutos y una tarifa para cobrar cuando el tie' +
        'mpo de uso se encuentre entre los rangos especificados. Por ejem' +
        'plo puede cobrar un monto si el tiempo de uso esta entre 1 y 15 ' +
        'minutos otro si el tiempo es de 16 a 30 y as'#237' sucesivamente. Si ' +
        'no hay montos especificadas para cierto rango de tiempo el progr' +
        'ama calcular'#225' el monto a cobrar dividiendo el monto por hora esp' +
        'ecificado en el cuadro de arriba entre el tiempo de uso transcur' +
        'rido hasta el momento del cobro.'
      WordWrap = True
    end
    object RedondeoListView: TListView
      Left = 8
      Top = 97
      Width = 329
      Height = 152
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
          Width = 100
        end>
      ColumnClick = False
      ReadOnly = True
      RowSelect = True
      TabOrder = 0
      ViewStyle = vsReport
      OnDblClick = EditarRedondeo
    end
    object Button5: TButton
      Left = 344
      Top = 161
      Width = 75
      Height = 25
      Caption = 'Eliminar'
      TabOrder = 1
      OnClick = Button5Click
    end
    object Button4: TButton
      Left = 344
      Top = 129
      Width = 75
      Height = 25
      Caption = 'Editar'
      TabOrder = 2
      OnClick = EditarRedondeo
    end
    object Button3: TButton
      Left = 344
      Top = 97
      Width = 75
      Height = 25
      Caption = 'Agregar'
      TabOrder = 3
      OnClick = Button3Click
    end
  end
  object MonedasComboBox: TComboBox
    Left = 184
    Top = 40
    Width = 161
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 5
  end
  object PrintBNEdt: TEdit
    Left = 184
    Top = 72
    Width = 57
    Height = 21
    TabOrder = 6
    OnKeyPress = TarifaEdtKeyPress
  end
  object PrintColorEdit: TEdit
    Left = 184
    Top = 104
    Width = 57
    Height = 21
    TabOrder = 7
    OnKeyPress = TarifaEdtKeyPress
  end
end
