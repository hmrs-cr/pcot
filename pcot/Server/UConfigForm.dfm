object ConfigForm: TConfigForm
  Left = 182
  Top = 116
  BorderStyle = bsDialog
  Caption = 'Configurac'#237'on'
  ClientHeight = 436
  ClientWidth = 541
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object PaintBox: TPaintBox
    Left = 136
    Top = 8
    Width = 393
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
    Height = 385
    HotTrack = True
    Indent = 19
    ReadOnly = True
    TabOrder = 0
    OnChange = TreeViewChange
    OnChanging = TreeViewChanging
  end
  object OkBtn: TButton
    Left = 368
    Top = 401
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 1
  end
  object CancelBtn: TButton
    Left = 454
    Top = 401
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
    Width = 393
    Height = 362
    BevelOuter = bvLowered
    TabOrder = 3
    object PageControl1: TPageControl
      Left = 1
      Top = 1
      Width = 391
      Height = 360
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
          Width = 369
          Height = 305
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
          Left = 144
          Top = 320
          Width = 75
          Height = 25
          Caption = 'Nueva'
          TabOrder = 1
          OnClick = Button1Click
        end
        object Button2: TButton
          Left = 224
          Top = 320
          Width = 75
          Height = 25
          Caption = 'Editar'
          TabOrder = 2
          OnClick = Button2Click
        end
        object Button3: TButton
          Left = 304
          Top = 320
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
        object PageControl2: TPageControl
          Left = 8
          Top = 8
          Width = 369
          Height = 337
          ActivePage = TabSheet1
          TabOrder = 0
          object TabSheet1: TTabSheet
            Caption = 'Clientes en secuencia'
            object ClientNameFormatLbl: TLabel
              Left = 24
              Top = 64
              Width = 94
              Height = 13
              Caption = '&Formato de nombre:'
              FocusControl = HostNameFormatEdit
            end
            object ClientCountLbl: TLabel
              Left = 24
              Top = 96
              Width = 99
              Height = 13
              Caption = '&Cantidad de clientes:'
              FocusControl = ClientCountEdit
            end
            object ClientPortLbl: TLabel
              Left = 24
              Top = 160
              Width = 91
              Height = 13
              Caption = '&N'#250'mero de puerto: '
              FocusControl = ClientPortEdit
            end
            object StartClientCountLbl: TLabel
              Left = 24
              Top = 128
              Width = 117
              Height = 13
              Caption = '&Iniciar a partir del cliente:'
              FocusControl = StartCounterEdit
            end
            object Bevel1: TBevel
              Left = 168
              Top = 40
              Width = 185
              Height = 25
              Shape = bsTopLine
            end
            object HostNameFormatEdit: TEdit
              Tag = -666
              Left = 160
              Top = 64
              Width = 137
              Height = 21
              TabOrder = 0
            end
            object ClientCountEdit: TEdit
              Tag = -666
              Left = 160
              Top = 96
              Width = 49
              Height = 21
              TabOrder = 1
              Text = '0'
            end
            object ClientPortEdit: TEdit
              Tag = -666
              Left = 160
              Top = 160
              Width = 49
              Height = 21
              TabOrder = 2
              Text = '0'
            end
            object StartCounterEdit: TEdit
              Tag = -666
              Left = 160
              Top = 128
              Width = 49
              Height = 21
              TabOrder = 3
              Text = '0'
            end
            object DisableSecNamesChk: TCheckBox
              Left = 8
              Top = 32
              Width = 185
              Height = 17
              Caption = 'Deshabilitar nombres en secuencia'
              TabOrder = 4
              OnClick = DisableSecNamesChkClick
            end
          end
          object TabSheet2: TTabSheet
            Caption = 'Configuraci'#243'n individual'
            ImageIndex = 1
            object SpeedButton1: TSpeedButton
              Left = 8
              Top = 7
              Width = 25
              Height = 25
              Hint = 'Agregar'
              Flat = True
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                0400000000000001000000000000000000001000000000000000000000000000
                80000080000000808000800000008000800080800000C0C0C000808080000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                3333333333333333333333333333333333333333333333333333333333333333
                333333333333333333333333333333333333333F333333333333313333333333
                3333338FF33333333F3331133333333433333388FF33333F8F3F311133333434
                343333888FF333838F833111133333444333338888FF33F888FF311111334444
                444333888883388888883111133333444333338888333338883F311133333434
                34333388833333838F8331133333333433333388333333338333313333333333
                3333338333333333333333333333333333333333333333333333333333333333
                3333333333333333333333333333333333333333333333333333}
              Margin = 4
              NumGlyphs = 2
              ParentShowHint = False
              ShowHint = True
              OnClick = Agregar1Click
            end
            object SpeedButton2: TSpeedButton
              Left = 58
              Top = 7
              Width = 25
              Height = 25
              Hint = 'Eliminar'
              Flat = True
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                0400000000000001000000000000000000001000000000000000000000000000
                80000080000000808000800000008000800080800000C0C0C000808080000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                3333333333333333333333333333333333333333333333333333333333333333
                3333333333FFF33333FF333331883333388333F33888FF33388F313331188333
                318338FF38888F3338833113381183338133388FF8888FF388F3311133118831
                18333888FF8888F88833311113811881133338888F8888888333311111311111
                3333388888388888F3333111133811183333388883F88888FF33311138811118
                83333888388888888FF3311381133811883338838883388888FF313333333381
                1883383333333388888333333333333311333333333333338833333333333333
                3333333333333333333333333333333333333333333333333333}
              Margin = 4
              NumGlyphs = 2
              ParentShowHint = False
              ShowHint = True
              OnClick = Eliminar1Click
            end
            object Label2: TLabel
              Left = 144
              Top = 80
              Width = 34
              Height = 13
              Caption = 'Puerto:'
            end
            object Label1: TLabel
              Left = 144
              Top = 32
              Width = 61
              Height = 13
              Caption = 'Direcci'#243'n IP:'
            end
            object SpeedButton3: TSpeedButton
              Left = 33
              Top = 7
              Width = 25
              Height = 25
              Hint = 'Eliminar'
              Flat = True
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                0400000000000001000000000000000000001000000000000000000000000000
                80000080000000808000800000008000800080800000C0C0C000808080000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                3333333333333333333333333333333333333333333333333333333333333333
                333333F3F3F3F3333333330303030333333338383838FF333333333333330033
                3333333333388FF3333333333333000333333333333888FF3333333333330B80
                333333333338F88F3333333333330B703333333333383F8FF3333333333330B8
                0333333333338F88F3333333333330B703333333333383F8FF3333333333330B
                80333333333338F88F3333333333330B00333333333338388F33333333333330
                1133333333333388833333333333333003333333333333883333333333333333
                3333333333333333333333333333333333333333333333333333}
              Margin = 4
              NumGlyphs = 2
              ParentShowHint = False
              ShowHint = True
              OnClick = Editar1Click
            end
            object ClientsListBox: TListBox
              Left = 8
              Top = 33
              Width = 129
              Height = 265
              ItemHeight = 13
              PopupMenu = PopupMenu
              TabOrder = 0
              OnClick = ClientsListBoxClick
            end
            object IPAddEdt: TEdit
              Left = 144
              Top = 50
              Width = 153
              Height = 21
              Hint = 
                'Si es necesario especifique expl'#237'citamente la direcci'#243'n IP de la' +
                ' m'#225'quina. Si deja en blanco este espacio la direcci'#243'n IP se obti' +
                'ene autom'#225'ticamente (recomendado)'
              ParentShowHint = False
              ShowHint = True
              TabOrder = 1
              OnChange = IPAddEdtChange
            end
            object PortEdt: TEdit
              Left = 144
              Top = 98
              Width = 73
              Height = 21
              Hint = 
                'Si es necesario especifique expl'#237'citamente el puerto de la m'#225'qui' +
                'na. Si deja en blanco este espacio se usara el puerto por defect' +
                'o (recomendado)'
              ParentShowHint = False
              ReadOnly = True
              ShowHint = True
              TabOrder = 2
              Text = '0'
            end
            object PortUpDown: TUpDown
              Left = 217
              Top = 98
              Width = 15
              Height = 21
              Associate = PortEdt
              Max = 32767
              ParentShowHint = False
              ShowHint = True
              TabOrder = 3
              OnChanging = PortUpDownChanging
            end
            object DisComunChk: TCheckBox
              Left = 144
              Top = 128
              Width = 217
              Height = 33
              Hint = 
                'Al marcar esta casilla se desactiva toda comunicaci'#243'n con el pro' +
                'grama cliente. Use esta opci'#243'n si no tiene el programa cliente i' +
                'nstalado en las maquinas o si desea agregar maquinas que no nece' +
                'siten comunicaci'#243'n con el servidor'
              Caption = 'Desactivar com'#250'nicacion con el cliente'
              ParentShowHint = False
              ShowHint = True
              TabOrder = 4
              WordWrap = True
              OnClick = DisComunChkClick
            end
          end
        end
      end
    end
  end
  object PopupMenu: TPopupMenu
    Left = 177
    Top = 134
    object Agregar1: TMenuItem
      Caption = 'Agregar'
      OnClick = Agregar1Click
    end
    object Editar1: TMenuItem
      Caption = 'Editar'
      OnClick = Editar1Click
    end
    object Eliminar1: TMenuItem
      Caption = 'Eliminar'
      OnClick = Eliminar1Click
    end
  end
end
