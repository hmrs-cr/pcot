object ConfigForm: TConfigForm
  Left = 182
  Top = 116
  BorderStyle = bsDialog
  Caption = 'Configurac'#237'on'
  ClientHeight = 361
  ClientWidth = 457
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object PaintBox: TPaintBox
    Left = 136
    Top = 8
    Width = 313
    Height = 23
    OnPaint = PaintBoxPaint
  end
  object Label9: TLabel
    Left = 144
    Top = 12
    Width = 7
    Height = 16
    Caption = '*'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBtnFace
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
  end
  object TreeView: TTreeView
    Left = 8
    Top = 8
    Width = 121
    Height = 310
    HotTrack = True
    Indent = 19
    ReadOnly = True
    TabOrder = 0
    OnChange = TreeViewChange
    OnChanging = TreeViewChanging
  end
  object OkBtn: TButton
    Left = 288
    Top = 329
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 1
  end
  object CancelBtn: TButton
    Left = 374
    Top = 329
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 2
  end
  object Panel2: TPanel
    Left = 136
    Top = 31
    Width = 313
    Height = 289
    BevelOuter = bvLowered
    TabOrder = 3
    object PageControl1: TPageControl
      Left = 1
      Top = 1
      Width = 311
      Height = 287
      ActivePage = ClientsConfigTabSheet
      Align = alClient
      MultiLine = True
      Style = tsButtons
      TabOrder = 0
      object TaxesConfigTabSheet: TTabSheet
        Caption = 'Tarifas'
        ImageIndex = 1
        TabVisible = False
        object TarifasList: TListView
          Left = 8
          Top = 8
          Width = 289
          Height = 209
          Columns = <
            item
              Caption = 'Descripci'#243'n'
              Width = 130
            end
            item
              Caption = 'Tarifa'
              Tag = 75
              Width = 70
            end
            item
              Caption = 'Redondeo'
              Width = 75
            end>
          ColumnClick = False
          ReadOnly = True
          RowSelect = True
          TabOrder = 0
          ViewStyle = vsReport
          OnDblClick = Button2Click
        end
        object Button1: TButton
          Left = 64
          Top = 232
          Width = 75
          Height = 25
          Caption = 'Nueva'
          TabOrder = 1
          OnClick = Button1Click
        end
        object Button2: TButton
          Left = 144
          Top = 232
          Width = 75
          Height = 25
          Caption = 'Editar'
          TabOrder = 2
          OnClick = Button2Click
        end
        object Button3: TButton
          Left = 224
          Top = 232
          Width = 75
          Height = 25
          Caption = 'Eliminar'
          TabOrder = 3
          OnClick = Button3Click
        end
      end
      object ClientsConfigTabSheet: TTabSheet
        Caption = 'Clientes'
        TabVisible = False
        object ClientNameFormatLbl: TLabel
          Left = 8
          Top = 16
          Width = 94
          Height = 13
          Caption = '&Formato de nombre:'
          FocusControl = HostNameFormatEdit
        end
        object ClientCountLbl: TLabel
          Left = 8
          Top = 48
          Width = 99
          Height = 13
          Caption = '&Cantidad de clientes:'
          FocusControl = ClientCountEdit
        end
        object ClientPortLbl: TLabel
          Left = 8
          Top = 112
          Width = 91
          Height = 13
          Caption = '&N'#250'mero de puerto: '
          FocusControl = ClientPortEdit
        end
        object StartClientCountLbl: TLabel
          Left = 8
          Top = 80
          Width = 117
          Height = 13
          Caption = '&Iniciar a partir del cliente:'
          FocusControl = StartCounterEdit
        end
        object HostNameFormatEdit: TEdit
          Tag = -666
          Left = 144
          Top = 16
          Width = 145
          Height = 21
          TabOrder = 0
        end
        object ClientCountEdit: TEdit
          Tag = -666
          Left = 144
          Top = 48
          Width = 49
          Height = 21
          TabOrder = 1
          Text = '0'
        end
        object ClientPortEdit: TEdit
          Tag = -666
          Left = 144
          Top = 112
          Width = 49
          Height = 21
          TabOrder = 3
          Text = '0'
        end
        object StartCounterEdit: TEdit
          Tag = -666
          Left = 144
          Top = 80
          Width = 49
          Height = 21
          TabOrder = 2
          Text = '0'
        end
      end
    end
  end
end
