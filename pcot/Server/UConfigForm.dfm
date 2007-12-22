object ConfigForm: TConfigForm
  Left = 373
  Top = 75
  BorderStyle = bsDialog
  Caption = '+'
  ClientHeight = 447
  ClientWidth = 550
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  ShowHint = True
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object PaintBox: TPaintBox
    Left = 152
    Top = 8
    Width = 393
    Height = 23
    OnPaint = PaintBoxPaint
  end
  object Label9: TLabel
    Left = 160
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
    Width = 137
    Height = 401
    HotTrack = True
    Indent = 19
    ReadOnly = True
    TabOrder = 0
    OnChange = TreeViewChange
    OnChanging = TreeViewChanging
  end
  object OkBtn: TButton
    Left = 384
    Top = 417
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    TabOrder = 1
    OnClick = OkBtnClick
  end
  object CancelBtn: TButton
    Left = 470
    Top = 417
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 2
  end
  object Panel2: TPanel
    Left = 152
    Top = 31
    Width = 393
    Height = 378
    BevelOuter = bvLowered
    TabOrder = 3
    object Label18: TLabel
      Left = 16
      Top = 16
      Width = 38
      Height = 13
      Caption = 'Label18'
    end
    object PageControl1: TPageControl
      Left = 1
      Top = 1
      Width = 391
      Height = 376
      ActivePage = TaxesConfigTabSheet
      Align = alClient
      MultiLine = True
      Style = tsButtons
      TabOrder = 0
      object TaxesConfigTabSheet: TTabSheet
        Caption = 'Tarifas'
        ImageIndex = 1
        TabVisible = False
        object PageControl3: TPageControl
          Left = 0
          Top = 0
          Width = 383
          Height = 362
          ActivePage = TabSheet6
          TabOrder = 0
          object TabSheet6: TTabSheet
            Caption = 'Tarifas'
            ImageIndex = 1
            object Label20: TLabel
              Left = 8
              Top = 8
              Width = 361
              Height = 65
              AutoSize = False
              Caption = 
                'Puede agregar todas las tarifas que desee y asignar montos de co' +
                'bro distintos a cada una. Por ejemplo puede configurar una tarif' +
                'a para clientes frecuentes y otra con descuentos especial. Tambi' +
                #233'n puede asignar un tipo de moneda distinto a cada tarifa, para ' +
                'agregar tipos de monedas use la pesta'#241'a "Tipos de moneda"'
              WordWrap = True
            end
            object TarifasList: TListView
              Left = 8
              Top = 80
              Width = 361
              Height = 213
              Columns = <
                item
                  Caption = 'Descripci'#243'n'
                  Width = 100
                end
                item
                  Caption = 'Moneda'
                  Width = 75
                end
                item
                  Caption = 'Tarifa'
                  Width = 75
                end
                item
                  Caption = 'Redondeo'
                  Width = 105
                end>
              ColumnClick = False
              ReadOnly = True
              RowSelect = True
              TabOrder = 0
              ViewStyle = vsReport
              OnDblClick = Button2Click
            end
            object Button1: TButton
              Left = 136
              Top = 300
              Width = 75
              Height = 25
              Caption = 'Nueva'
              TabOrder = 1
              OnClick = Button1Click
            end
            object Button2: TButton
              Left = 216
              Top = 300
              Width = 75
              Height = 25
              Caption = 'Editar'
              TabOrder = 2
              OnClick = Button2Click
            end
            object Button3: TButton
              Left = 294
              Top = 300
              Width = 75
              Height = 25
              Caption = 'Eliminar'
              TabOrder = 3
              OnClick = Button3Click
            end
          end
          object TabSheet5: TTabSheet
            Caption = 'Tipos de moneda'
            object Label21: TLabel
              Left = 8
              Top = 8
              Width = 361
              Height = 65
              AutoSize = False
              Caption = 
                'Si su Internet caf'#233' se realizan cobros en distintos tipo de mone' +
                'das puede agregar cada tipo de moneda aqu'#237', y luego configurar u' +
                'na tarifa para cada tipo de moneda creado. No se recomienda crea' +
                'r muchos tipos de monedas ya que los reportes pueden quedar ileg' +
                'ibles al incluir muchos montos en las columnas de cada reporte.'
              WordWrap = True
            end
            object MonedasList: TListView
              Left = 8
              Top = 80
              Width = 361
              Height = 213
              Columns = <
                item
                  Caption = 'Nombre'
                  Width = 200
                end
                item
                  Caption = 'S'#237'mbolo'
                  Width = 150
                end>
              ColumnClick = False
              ReadOnly = True
              RowSelect = True
              TabOrder = 0
              ViewStyle = vsReport
              OnDblClick = Button6Click
            end
            object Button5: TButton
              Left = 136
              Top = 300
              Width = 75
              Height = 25
              Caption = 'Nueva'
              TabOrder = 1
              OnClick = Button5Click
            end
            object Button6: TButton
              Left = 216
              Top = 300
              Width = 75
              Height = 25
              Caption = 'Editar'
              TabOrder = 2
              OnClick = Button6Click
            end
            object Button7: TButton
              Left = 294
              Top = 300
              Width = 75
              Height = 25
              Caption = 'Eliminar'
              TabOrder = 3
              OnClick = Button7Click
            end
          end
        end
      end
      object ClientsConfigTabSheet: TTabSheet
        Caption = 'Clientes'
        TabVisible = False
        object PageControl2: TPageControl
          Left = 8
          Top = 8
          Width = 369
          Height = 353
          ActivePage = TabSheet1
          TabOrder = 0
          OnChange = PageControl2Change
          object TabSheet1: TTabSheet
            Caption = 'Clientes en secuencia'
            object ClientNameFormatLbl: TLabel
              Left = 24
              Top = 152
              Width = 94
              Height = 13
              Caption = '&Formato de nombre:'
              FocusControl = HostNameFormatEdit
            end
            object ClientCountLbl: TLabel
              Left = 24
              Top = 216
              Width = 99
              Height = 13
              Caption = '&Cantidad de clientes:'
              FocusControl = ClientCountEdit
            end
            object ClientPortLbl: TLabel
              Left = 24
              Top = 248
              Width = 91
              Height = 13
              Caption = '&N'#250'mero de puerto: '
              FocusControl = ClientPortEdit
            end
            object StartClientCountLbl: TLabel
              Left = 24
              Top = 184
              Width = 117
              Height = 13
              Caption = '&Iniciar a partir del cliente:'
              FocusControl = StartCounterEdit
            end
            object Bevel1: TBevel
              Left = 168
              Top = 120
              Width = 185
              Height = 25
              Shape = bsTopLine
            end
            object Label22: TLabel
              Left = 8
              Top = 8
              Width = 345
              Height = 97
              AutoSize = False
              Caption = 
                'Configure aqu'#237'  las estaciones de trabajo que ser'#225'n controladas ' +
                'por el programa. Si las computadoras de su Internet Caf'#233' tienen ' +
                'nombres similares (estacion1, estacion2, estacion3, etc.)  Utili' +
                'ce un formato de nombre como el siguiente: estacion%d, el s'#237'mbol' +
                'o "%d" ser'#225' reemplazado por un n'#250'mero secuencial que va desde 1 ' +
                '(o el n'#250'mero que usted indique abajo) hasta el numero de computa' +
                'doras que usted indique en el campo "cantidad de clientes"'
              WordWrap = True
            end
            object HostNameFormatEdit: TEdit
              Tag = -666
              Left = 160
              Top = 152
              Width = 137
              Height = 21
              TabOrder = 0
            end
            object ClientCountEdit: TEdit
              Tag = -666
              Left = 160
              Top = 216
              Width = 49
              Height = 21
              TabOrder = 1
              Text = '0'
            end
            object ClientPortEdit: TEdit
              Tag = -666
              Left = 160
              Top = 248
              Width = 49
              Height = 21
              TabOrder = 2
              Text = '0'
            end
            object StartCounterEdit: TEdit
              Tag = -666
              Left = 160
              Top = 184
              Width = 49
              Height = 21
              TabOrder = 3
              Text = '0'
            end
            object DisableSecNamesChk: TCheckBox
              Left = 8
              Top = 112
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
            object InsertBtn: TSpeedButton
              Left = 8
              Top = 7
              Width = 25
              Height = 25
              Hint = 'Agregar...'
              Flat = True
              Margin = 4
              ParentShowHint = False
              ShowHint = True
              OnClick = Agregar1Click
            end
            object DelBtn: TSpeedButton
              Left = 58
              Top = 7
              Width = 25
              Height = 25
              Hint = 'Eliminar'
              Flat = True
              Margin = 4
              ParentShowHint = False
              ShowHint = True
              OnClick = Eliminar1Click
            end
            object Label2: TLabel
              Left = 144
              Top = 128
              Width = 34
              Height = 13
              Caption = 'Puerto:'
            end
            object Label1: TLabel
              Left = 144
              Top = 80
              Width = 61
              Height = 13
              Caption = 'Direcci'#243'n IP:'
            end
            object EditBtn: TSpeedButton
              Left = 33
              Top = 7
              Width = 25
              Height = 25
              Hint = 'Editar...'
              Flat = True
              Margin = 4
              ParentShowHint = False
              ShowHint = True
              OnClick = Editar1Click
            end
            object Label3: TLabel
              Left = 144
              Top = 32
              Width = 209
              Height = 41
              AutoSize = False
              Caption = 
                'Los siguientes par'#225'metros son opcionales y no es necesario espec' +
                'ificarlos. Se recomienda dejarlos en blanco.'
              WordWrap = True
            end
            object ClientsListBox: TListBox
              Left = 8
              Top = 33
              Width = 129
              Height = 280
              DragMode = dmAutomatic
              ItemHeight = 13
              PopupMenu = PopupMenu
              TabOrder = 0
              OnClick = ClientsListBoxClick
              OnDragDrop = ClientsListBoxDragDrop
              OnDragOver = ClientsListBoxDragOver
            end
            object IPAddEdt: TEdit
              Left = 144
              Top = 98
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
              Top = 146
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
              Top = 146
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
              Top = 176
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
          object TabSheet3: TTabSheet
            Caption = 'Direcci'#243'n fisica de red'
            ImageIndex = 2
            object Label6: TLabel
              Left = 0
              Top = 8
              Width = 361
              Height = 65
              AutoSize = False
              Caption = 
                'La direcci'#243'n f'#237'sica del dispositivo de red o direcci'#243'n  MAC es n' +
                'ecesaria para encender el equipo remotamente tambi'#233'n conocido co' +
                'mo Wake-On-Lan o WAO, permiti'#233'ndole poner a funcionar el equipo ' +
                'desde la computadora principal sin la necesidad de presionar el ' +
                'bot'#243'n de encendido de cada equipo.'
              WordWrap = True
            end
            object Label7: TLabel
              Left = 0
              Top = 80
              Width = 361
              Height = 49
              AutoSize = False
              Caption = 
                'Tenga en cuenta que para que esto funcione correctamente cada eq' +
                'uipo debe estar configurado para que reciba la se'#241'al de encendid' +
                'o a trav'#233's del dispositivo de red. Para mas informaci'#243'n consulte' +
                ' el BIOS de su equipo.'
              WordWrap = True
            end
            object Label8: TLabel
              Left = 152
              Top = 280
              Width = 74
              Height = 13
              Caption = 'Direcci'#243'n MAC:'
            end
            object Bevel2: TBevel
              Left = 8
              Top = 128
              Width = 345
              Height = 9
              Shape = bsTopLine
            end
            object SaveMACBtn: TSpeedButton
              Left = 328
              Top = 296
              Width = 23
              Height = 22
              Hint = 'Guardar'
              Enabled = False
              Flat = True
              Margin = 4
              OnClick = SaveMACBtnClick
            end
            object Label11: TLabel
              Left = 152
              Top = 136
              Width = 201
              Height = 137
              AutoSize = False
              Caption = 
                'HM-PCOT trata de obtener la direcci'#243'n MAC de cada cliente de man' +
                'era autom'#225'tica, pero es posible que esta operaci'#243'n falle. De ser' +
                ' as'#237' por favor introduzca manualmente la direcci'#243'n MAC de cada c' +
                'liente. Para averiguar la direcci'#243'n MAC abra una consola y ejecu' +
                'te el comando ipconfig /all esto debe mostrar la direcci'#243'n f'#237'sic' +
                'a o direcci'#243'n MAC del dispositivo de red'
              WordWrap = True
            end
            object MACListBox: TListBox
              Left = 8
              Top = 136
              Width = 137
              Height = 185
              ItemHeight = 13
              TabOrder = 0
              OnClick = MACListBoxClick
            end
            object MACAddrEdt: TEdit
              Left = 152
              Top = 296
              Width = 169
              Height = 21
              Enabled = False
              TabOrder = 1
              OnKeyDown = MACAddrEdtKeyDown
            end
          end
        end
      end
      object PrintMonitorTabSheet: TTabSheet
        Caption = 'Monitor de impresora'
        ImageIndex = 2
        TabVisible = False
        object Label10: TLabel
          Left = 56
          Top = 88
          Width = 289
          Height = 25
          AutoSize = False
          Caption = 'Seleccione las impresoras que desea sean monitoreadas:'
          WordWrap = True
        end
        object PrintersChkListBox: TCheckListBox
          Left = 56
          Top = 112
          Width = 321
          Height = 241
          ItemHeight = 13
          TabOrder = 0
        end
        object RemoteImpMonChk: TRadioButton
          Left = 16
          Top = 24
          Width = 313
          Height = 17
          HelpType = htKeyword
          HelpKeyword = 
            'Al marcar esta casilla se monitorean los trabajos de impresi'#243'n q' +
            'ue se hagan en  cualquier m'#225'quina de la red a las impresoras loc' +
            'ales de cada una, para esto es necesario que el cliente HM-PCOT ' +
            'este instalado en cada una.'
          Caption = 'Monitorear impresoras remotas '
          TabOrder = 1
          OnClick = LocalImpMonChkClick
        end
        object LocalImpMonChk: TRadioButton
          Left = 16
          Top = 64
          Width = 329
          Height = 17
          Hint = 
            'Al marcar esta casilla se monitorean los trabajos de impresi'#243'n q' +
            'ue sean enviados desde cualquier m'#225'quina a alguna de la impresor' +
            'as compartidas instaladas en esta m'#225'quina. No es necesario que e' +
            'l cliente HM-PCOT este instalado en las maquinas.'
          Caption = 'Monitorear impresoras localmente'
          TabOrder = 2
          OnClick = LocalImpMonChkClick
        end
      end
      object CajaTikTabSheet: TTabSheet
        Caption = 'Tiquete de caja'
        ImageIndex = 3
        TabVisible = False
        object Label4: TLabel
          Left = 8
          Top = 24
          Width = 102
          Height = 13
          Caption = '&Ancho en caracteres:'
          FocusControl = AnchoEdt
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label5: TLabel
          Left = 8
          Top = 79
          Width = 94
          Height = 13
          Caption = 'I&mpresora de salida:'
          FocusControl = PrintList
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object StaticText1: TLabel
          Left = 8
          Top = 8
          Width = 353
          Height = 41
          AutoSize = False
          Caption = 
            'Para que los cambios tengan efecto debe cerrar y volver a abrir ' +
            'el programa'
        end
        object AnchoEdt: TEdit
          Tag = 32
          Left = 8
          Top = 42
          Width = 81
          Height = 21
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          Text = '0'
        end
        object AnchoUd: TUpDown
          Left = 89
          Top = 42
          Width = 16
          Height = 21
          Associate = AnchoEdt
          TabOrder = 1
        end
        object Button4: TButton
          Left = 120
          Top = 38
          Width = 97
          Height = 25
          Caption = '&Fuente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          OnClick = Button4Click
        end
        object PrintList: TComboBox
          Left = 8
          Top = 97
          Width = 225
          Height = 21
          Style = csDropDownList
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ItemHeight = 13
          ParentFont = False
          TabOrder = 3
        end
        object rgPrint: TRadioGroup
          Left = 8
          Top = 128
          Width = 225
          Height = 89
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Items.Strings = (
            'Siempre imp&rimir.'
            'Nunca imprimir.'
            'Preguntar si se imprime o no.')
          ParentFont = False
          TabOrder = 4
        end
        object FactTabControl: TTabControl
          Left = 8
          Top = 229
          Width = 372
          Height = 132
          TabOrder = 5
          Tabs.Strings = (
            'Encabezado'
            'Pie de p'#225'gina')
          TabIndex = 0
          OnChange = FactTabControlChange
          OnChanging = FactTabControlChanging
          object FactTextEdit: TMemo
            Left = 5
            Top = 25
            Width = 361
            Height = 102
            ScrollBars = ssBoth
            TabOrder = 0
            WordWrap = False
            OnExit = FactTextEditExit
          end
        end
      end
      object TabSheet4: TTabSheet
        Caption = 'Base de datos'
        ImageIndex = 4
        TabVisible = False
        object Label12: TLabel
          Left = 8
          Top = 24
          Width = 109
          Height = 13
          Caption = '&Tipo de base de datos:'
          FocusControl = DataBaseTipeComboBox
        end
        object DBTypeLabel: TLabel
          Left = 8
          Top = 56
          Width = 369
          Height = 97
          AutoSize = False
          Caption = '*'
          WordWrap = True
        end
        object Notebook: TNotebook
          Left = 8
          Top = 160
          Width = 369
          Height = 169
          PageIndex = 1
          TabOrder = 0
          object TPage
            Left = 0
            Top = 0
            Caption = 'Embedded'
            object Label17: TLabel
              Left = 8
              Top = 8
              Width = 289
              Height = 17
              AutoSize = False
              Caption = 'Par'#225'metros de MySQL incrustado:'
              WordWrap = True
            end
            object MySQLEmbeddedArgumentsEdt: TMemo
              Left = 8
              Top = 24
              Width = 353
              Height = 137
              ScrollBars = ssBoth
              TabOrder = 0
            end
          end
          object TPage
            Left = 0
            Top = 0
            Caption = 'Remote'
            object Label13: TLabel
              Left = 8
              Top = 24
              Width = 25
              Height = 13
              Caption = '&Host:'
              FocusControl = HostNameEdit
            end
            object Label14: TLabel
              Left = 8
              Top = 56
              Width = 39
              Height = 13
              Caption = '&Usuario:'
              FocusControl = UsuarioEdit
            end
            object Label15: TLabel
              Left = 8
              Top = 88
              Width = 30
              Height = 13
              Caption = '&Clave:'
              FocusControl = PassEdit
            end
            object Label16: TLabel
              Left = 8
              Top = 120
              Width = 73
              Height = 13
              Caption = '&Base de Datos:'
              FocusControl = DBNameEdit
            end
            object HostNameEdit: TEdit
              Left = 96
              Top = 24
              Width = 257
              Height = 21
              TabOrder = 0
            end
            object UsuarioEdit: TEdit
              Left = 96
              Top = 56
              Width = 257
              Height = 21
              TabOrder = 1
            end
            object PassEdit: TEdit
              Left = 96
              Top = 88
              Width = 257
              Height = 21
              TabOrder = 2
            end
            object DBNameEdit: TEdit
              Left = 96
              Top = 120
              Width = 257
              Height = 21
              TabOrder = 3
            end
          end
        end
        object DataBaseTipeComboBox: TComboBox
          Left = 136
          Top = 24
          Width = 153
          Height = 21
          Style = csDropDownList
          ItemHeight = 13
          TabOrder = 1
          OnChange = DataBaseTipeComboBoxChange
          Items.Strings = (
            'MySQL Local incrustado'
            'MySQL Servidor remodo')
        end
      end
      object TabSheet7: TTabSheet
        Caption = 'Motivos de anulaci'#243'n'
        ImageIndex = 5
        TabVisible = False
        object Label19: TLabel
          Left = 3
          Top = 0
          Width = 374
          Height = 49
          AutoSize = False
          Caption = 
            'Escriba los motivos de anulaci'#243'n de tiempo que aparecer'#225'n en la ' +
            'lista de motivos predefinidos en el cuadro de anular tiempo de u' +
            'so. Por favor ingrese un motivo por linea.'
          WordWrap = True
        end
        object MotivosAnularMemo: TMemo
          Left = 8
          Top = 48
          Width = 369
          Height = 313
          Lines.Strings = (
            'MotivosAnularMemo')
          ScrollBars = ssBoth
          TabOrder = 0
        end
      end
    end
  end
  object PopupMenu: TPopupMenu
    Images = ServerMainForm.ImageList1
    Left = 49
    Top = 366
    object Agregar1: TMenuItem
      Caption = 'Agregar'
      ImageIndex = 14
      OnClick = Agregar1Click
    end
    object Editar1: TMenuItem
      Caption = 'Editar'
      ImageIndex = 12
      OnClick = Editar1Click
    end
    object Eliminar1: TMenuItem
      Caption = 'Eliminar'
      ImageIndex = 13
      OnClick = Eliminar1Click
    end
  end
end
