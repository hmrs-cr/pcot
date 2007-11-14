object ServerMainForm: TServerMainForm
  Left = 51
  Top = 61
  Width = 946
  Height = 633
  Caption = 'HM PCOT Server'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Menu = MainMenu1
  OldCreateOrder = False
  ShowHint = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 185
    Top = 0
    Width = 5
    Height = 568
    AutoSnap = False
    ResizeStyle = rsUpdate
    OnMoved = Splitter1Moved
  end
  object StatusBar: TStatusBar
    Left = 0
    Top = 568
    Width = 938
    Height = 19
    Panels = <
      item
        Width = 100
      end
      item
        Width = 50
      end>
  end
  object IconViewPanel: TPanel
    Left = 0
    Top = 0
    Width = 185
    Height = 568
    Align = alLeft
    BevelInner = bvLowered
    BevelOuter = bvNone
    FullRepaint = False
    PopupMenu = TabControlPopupMenu
    TabOrder = 1
    object IconViewTabControl: TTabControl
      Left = 1
      Top = 1
      Width = 183
      Height = 566
      Align = alClient
      HotTrack = True
      PopupMenu = TabControlPopupMenu
      TabOrder = 0
      OnChange = IconViewTabControlChange
    end
  end
  object BasePanel: TPanel
    Left = 190
    Top = 0
    Width = 748
    Height = 568
    Align = alClient
    BevelOuter = bvLowered
    Caption = 'Para comezar: clic en un icono de la izquierda'
    FullRepaint = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clMaroon
    Font.Height = -27
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object ClientIdPanel: TPanel
      Left = 1
      Top = 1
      Width = 746
      Height = 48
      Align = alTop
      BevelOuter = bvNone
      Caption = '*'
      FullRepaint = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -24
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Visible = False
      object Bevel1: TBevel
        Left = 0
        Top = 43
        Width = 746
        Height = 5
        Align = alBottom
        Shape = bsTopLine
      end
    end
    object PageControl: TPageControl
      Left = 1
      Top = 49
      Width = 746
      Height = 518
      ActivePage = ControlTabSheet
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      HotTrack = True
      Images = ImageList1
      ParentFont = False
      Style = tsFlatButtons
      TabOrder = 1
      Visible = False
      OnChange = PageControlChange
      object ControlTabSheet: TTabSheet
        Caption = 'Control'
        ImageIndex = 6
        object Splitter2: TSplitter
          Left = 0
          Top = 220
          Width = 738
          Height = 3
          Cursor = crVSplit
          Align = alBottom
          AutoSnap = False
          ResizeStyle = rsUpdate
        end
        object TimePanel: TPanel
          Left = 0
          Top = 50
          Width = 738
          Height = 170
          Align = alClient
          BevelOuter = bvLowered
          Caption = '00:55:22'
          FullRepaint = False
          Font.Charset = ANSI_CHARSET
          Font.Color = clMaroon
          Font.Height = -64
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnResize = TimePanelResize
          object StartTimeLbl: TLabel
            Left = 1
            Top = 125
            Width = 736
            Height = 44
            Align = alBottom
            Alignment = taCenter
            AutoSize = False
            Caption = 'Hora de inicio: '
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -19
            Font.Name = 'Courier New'
            Font.Style = [fsBold]
            ParentFont = False
            OnMouseEnter = StartTimeLblMouseEnter
          end
          object TimeLbl: TLabel
            Left = 1
            Top = 1
            Width = 736
            Height = 32
            Align = alTop
            Alignment = taCenter
            AutoSize = False
            Caption = 'Tiempo de uso:'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -24
            Font.Name = 'Courier New'
            Font.Style = [fsBold]
            ParentFont = False
            Layout = tlBottom
          end
          object CommunicatingPanel: TPanel
            Left = 216
            Top = 9
            Width = 361
            Height = 136
            BevelOuter = bvNone
            Font.Charset = ANSI_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            Visible = False
            object CommunicatingLabel: TLabel
              Left = 8
              Top = 8
              Width = 207
              Height = 13
              Caption = 'Estableciendo comunicaci'#243'n con %s'
              Font.Charset = ANSI_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object WaitLbl: TLabel
              Left = 24
              Top = 24
              Width = 78
              Height = 13
              Caption = 'Por favor espere'
            end
            object CommunicatingAnimate: TAnimate
              Left = 24
              Top = 48
              Width = 80
              Height = 50
              CommonAVI = aviFindFolder
              StopFrame = 29
            end
            object CommunicatingCancleBtn: TButton
              Left = 272
              Top = 96
              Width = 75
              Height = 25
              Cancel = True
              Caption = 'Cancelar'
              Default = True
              TabOrder = 1
              OnClick = CommunicatingCancleBtnClick
            end
          end
        end
        object ToolBar2: TToolBar
          Left = 0
          Top = 0
          Width = 738
          Height = 50
          AutoSize = True
          BorderWidth = 1
          ButtonHeight = 44
          ButtonWidth = 86
          Caption = 'ToolBar1'
          DisabledImages = ImageList32x32Dis
          Flat = True
          Images = ImageList32x32
          ShowCaptions = True
          TabOrder = 1
          object ModTimeBtn: TToolButton
            Left = 0
            Top = 0
            Action = ModifyTimeCmd
          end
          object SendMsgBtn: TToolButton
            Left = 86
            Top = 0
            Action = SendMessageCmd
          end
          object StopBtn: TToolButton
            Left = 172
            Top = 0
            Action = StopLockCmd
            DropdownMenu = PopupMenu1
            Style = tbsDropDown
          end
          object ToolButton5: TToolButton
            Left = 271
            Top = 0
            Width = 8
            Caption = 'ToolButton5'
            ImageIndex = 4
            Style = tbsSeparator
          end
          object RestartBtn: TToolButton
            Left = 279
            Top = 0
            Action = RestartCmd
          end
          object PowerOffBtn: TToolButton
            Left = 365
            Top = 0
            Action = PowerOffCmd
          end
        end
        object Panel1: TPanel
          Left = 0
          Top = 223
          Width = 738
          Height = 263
          Align = alBottom
          BevelOuter = bvLowered
          FullRepaint = False
          TabOrder = 2
          object Splitter3: TSplitter
            Left = 615
            Top = 14
            Height = 224
            Align = alRight
            AutoSnap = False
            ResizeStyle = rsUpdate
            OnMoved = Splitter3Moved
            OnPaint = Splitter3Paint
          end
          object VentasBtn: TLabel
            Left = 1
            Top = 1
            Width = 736
            Height = 13
            Align = alTop
            Caption = 'Ventas:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object NotasLbl: TLabel
            Left = 419
            Top = 1
            Width = 38
            Height = 13
            Caption = 'Notas:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Panel3: TPanel
            Left = 1
            Top = 238
            Width = 736
            Height = 24
            Align = alBottom
            BevelOuter = bvNone
            TabOrder = 0
            object TotalCapLbl: TLabel
              Left = 520
              Top = 1
              Width = 56
              Height = 18
              Caption = 'Total: '
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -16
              Font.Name = 'Verdana'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object TotalLbl: TLabel
              Left = 576
              Top = 1
              Width = 114
              Height = 18
              Caption = 'c 560.325,00'
              Font.Charset = ANSI_CHARSET
              Font.Color = clMaroon
              Font.Height = -16
              Font.Name = 'Verdana'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label9: TLabel
              Left = 152
              Top = 3
              Width = 80
              Height = 13
              Caption = 'Total ventas: '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object TotalVentasLbl: TLabel
              Left = 232
              Top = 3
              Width = 76
              Height = 13
              Caption = 'c 160.000,98'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clMaroon
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object TotalPrintsCapLbl: TLabel
              Left = 319
              Top = 3
              Width = 108
              Height = 13
              Caption = 'Total impresiones: '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object TotalPrintsLbl: TLabel
              Left = 426
              Top = 3
              Width = 76
              Height = 13
              Caption = 'c 160.000,98'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clMaroon
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object TimeCLbl: TLabel
              Left = 8
              Top = 3
              Width = 50
              Height = 13
              Caption = 'Tiempo: '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object TiempoTotalLbl: TLabel
              Left = 56
              Top = 3
              Width = 76
              Height = 13
              Caption = 'c 160.000,98'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clMaroon
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
          object Memo1: TMemo
            Left = 618
            Top = 14
            Width = 119
            Height = 224
            Align = alRight
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Courier'
            Font.Style = []
            ParentFont = False
            ScrollBars = ssVertical
            TabOrder = 1
            OnExit = Memo1Exit
          end
          object Panel6: TPanel
            Left = 1
            Top = 14
            Width = 614
            Height = 224
            Align = alClient
            BevelOuter = bvNone
            FullRepaint = False
            TabOrder = 2
            object Splitter4: TSplitter
              Left = 0
              Top = 101
              Width = 614
              Height = 3
              Cursor = crVSplit
              Align = alBottom
              AutoSnap = False
              ResizeStyle = rsUpdate
              OnMoved = Splitter4Moved
            end
            object VentasDBGrid: THMDBGrid
              Left = 0
              Top = 33
              Width = 614
              Height = 68
              Align = alClient
              DataSource = AdDataSourceTmp
              PopupMenu = GrindPopupMenu
              TabOrder = 0
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'MS Sans Serif'
              TitleFont.Style = []
              OnKeyDown = DBGridKeyDown
              Columns = <
                item
                  Expanded = False
                  FieldName = 'Cantidad'
                  Width = 73
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'Descripcion'
                  Width = 232
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'Precio'
                  Width = 68
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'Total'
                  Width = 69
                  Visible = True
                end>
            end
            object PrintsDBGridPanel: TPanel
              Left = 0
              Top = 104
              Width = 614
              Height = 120
              Align = alBottom
              BevelOuter = bvNone
              FullRepaint = False
              TabOrder = 2
              object Label11: TLabel
                Left = 0
                Top = 0
                Width = 614
                Height = 13
                Align = alTop
                Caption = 'Impresiones:'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object PrintsDBGrid: THMDBGrid
                Left = 0
                Top = 13
                Width = 614
                Height = 88
                Align = alClient
                DataSource = dsPrintsDataSet
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'MS Sans Serif'
                TitleFont.Style = []
                OnKeyDown = DBGridKeyDown
                Columns = <
                  item
                    Expanded = False
                    FieldName = 'Fecha'
                    ReadOnly = True
                    Width = 77
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'Impresora'
                    ReadOnly = True
                    Width = 145
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'Documento'
                    ReadOnly = True
                    Width = 146
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'Color'
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'Copias'
                    Width = 45
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'Paginas'
                    ReadOnly = True
                    Title.Caption = 'P'#225'ginas'
                    Width = 45
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'TotalPaginas'
                    Title.Caption = 'Total p'#225'ginas'
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'Precio'
                    Title.Caption = 'Precio/p'#225'gina'
                    Width = 73
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'Total'
                    Width = 61
                    Visible = True
                  end>
              end
              object Panel8: TPanel
                Left = 0
                Top = 101
                Width = 614
                Height = 19
                Align = alBottom
                BevelOuter = bvNone
                FullRepaint = False
                TabOrder = 1
                object TotalPagLbl: TLabel
                  Left = 8
                  Top = 4
                  Width = 86
                  Height = 13
                  Align = alCustom
                  Caption = 'Total p'#225'ginas: '
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
                object TotalPaginasLbl: TLabel
                  Left = 95
                  Top = 4
                  Width = 8
                  Height = 13
                  Align = alCustom
                  Caption = '0'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clMaroon
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = [fsBold]
                  ParentFont = False
                end
              end
            end
            object Panel7: TPanel
              Left = 0
              Top = 0
              Width = 614
              Height = 33
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 1
              object Bevel3: TBevel
                Left = 0
                Top = 0
                Width = 614
                Height = 50
                Align = alTop
                Shape = bsTopLine
              end
              object ProdCodeEdt: TEdit
                Left = 8
                Top = 7
                Width = 185
                Height = 21
                TabOrder = 0
                OnKeyDown = ProdCodeEdtKeyDown
              end
              object ShowLookupCodFrmBtn: TButton
                Left = 200
                Top = 7
                Width = 19
                Height = 21
                Caption = '...'
                TabOrder = 1
                OnClick = ShowLookupCodFrmBtnClick
              end
            end
          end
        end
      end
      object ScreenShotTabSheet: TTabSheet
        Caption = 'Pantalla'
        ImageIndex = 17
        object ScreenShotScrollBox: TScrollBox
          Left = 0
          Top = 28
          Width = 738
          Height = 458
          Align = alClient
          TabOrder = 0
          object ScreenShotImage: TImage
            Left = 0
            Top = 0
            Width = 734
            Height = 454
            Align = alClient
            Stretch = True
            OnMouseDown = ScreenShotImageMouseDown
            OnMouseMove = ScreenShotImageMouseMove
            OnMouseUp = ScreenShotImageMouseUp
          end
        end
        object ToolBar3: TToolBar
          Left = 0
          Top = 0
          Width = 738
          Height = 28
          AutoSize = True
          BorderWidth = 1
          Caption = 'ToolBar3'
          Customizable = True
          Flat = True
          Images = ImageList1
          ParentShowHint = False
          ShowHint = True
          TabOrder = 1
          object UpdateSSBtn: TToolButton
            Left = 0
            Top = 0
            Hint = 'Actualizar'
            Caption = 'Actualizar'
            ImageIndex = 7
            OnClick = UpdateSSBtnClick
          end
          object SaveSSBtn: TToolButton
            Left = 23
            Top = 0
            Hint = 'Guardar'
            Caption = 'Guardar'
            ImageIndex = 8
            OnClick = SaveSSBtnClick
          end
          object CopySSBtn: TToolButton
            Left = 46
            Top = 0
            Hint = 'Copiar'
            Caption = 'Copiar'
            ImageIndex = 10
            OnClick = CopySSBtnClick
          end
          object ToolButton11: TToolButton
            Left = 69
            Top = 0
            Width = 8
            Caption = 'ToolButton11'
            ImageIndex = 4
            Style = tbsSeparator
          end
          object AdjustSSBtn: TToolButton
            Left = 77
            Top = 0
            Hint = 'Ajustar a ventana'
            Caption = 'Ajustar a ventana'
            Down = True
            ImageIndex = 11
            OnClick = AdjustSSBtnClick
          end
          object FullSizeSSBtn: TToolButton
            Left = 100
            Top = 0
            Hint = 'Tama'#241'o  normal'
            Caption = 'Tama'#241'o  normal'
            ImageIndex = 11
            OnClick = FullSizeSSBtnClick
          end
          object FullScreenSSBtn: TToolButton
            Left = 123
            Top = 0
            Hint = 'Patalla completa'
            Caption = 'Patalla completa'
            ImageIndex = 11
            OnClick = FullScreenSSBtnClick
          end
          object ToolButton3: TToolButton
            Left = 146
            Top = 0
            Width = 8
            Caption = 'ToolButton3'
            ImageIndex = 12
            Style = tbsSeparator
          end
          object ToolButton4: TToolButton
            Left = 154
            Top = 0
            Hint = 'Video en vivo de la pantalla'
            Action = StartVNCCmd
            ImageIndex = 24
          end
        end
      end
      object InfoTabSheet: TTabSheet
        Caption = 'Informaci'#243'n'
        ImageIndex = 4
        object Panel5: TPanel
          Left = 0
          Top = 0
          Width = 738
          Height = 153
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          DesignSize = (
            738
            153)
          object Bevel2: TBevel
            Left = 0
            Top = 0
            Width = 738
            Height = 17
            Align = alTop
            Shape = bsTopLine
          end
          object Label3: TLabel
            Left = 8
            Top = 8
            Width = 106
            Height = 13
            Caption = 'Sistema operativo:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clMaroon
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object OSLabel: TLabel
            Left = 128
            Top = 8
            Width = 4
            Height = 13
            Caption = '*'
          end
          object Label4: TLabel
            Left = 8
            Top = 32
            Width = 87
            Height = 13
            Caption = 'Usuario actual:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clMaroon
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object UsrLabel: TLabel
            Left = 128
            Top = 32
            Width = 4
            Height = 13
            Caption = '*'
          end
          object Label5: TLabel
            Left = 8
            Top = 56
            Width = 113
            Height = 13
            Caption = 'Memoria disponible:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clMaroon
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object MemLabel: TLabel
            Left = 128
            Top = 56
            Width = 4
            Height = 13
            Caption = '*'
          end
          object Label7: TLabel
            Left = 8
            Top = 80
            Width = 102
            Height = 13
            Caption = 'Recursos usados:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clMaroon
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object ResourceLabel: TLabel
            Left = 128
            Top = 80
            Width = 4
            Height = 13
            Caption = '*'
          end
          object Label6: TLabel
            Left = 8
            Top = 104
            Width = 69
            Height = 13
            Caption = 'Procesador:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clMaroon
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object ProcLabel: TLabel
            Left = 128
            Top = 104
            Width = 4
            Height = 13
            Caption = '*'
          end
          object Label13: TLabel
            Left = 8
            Top = 128
            Width = 110
            Height = 13
            Caption = 'Versi'#243'n del cliente:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clMaroon
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object ClientVerLbl: TLabel
            Left = 128
            Top = 128
            Width = 4
            Height = 13
            Caption = '*'
          end
          object Button1: TButton
            Left = 646
            Top = 114
            Width = 78
            Height = 25
            Anchors = [akTop, akRight]
            Caption = 'Actualizar'
            TabOrder = 0
            OnClick = Button1Click
          end
        end
      end
    end
  end
  object MainMenu1: TMainMenu
    Left = 216
    Top = 272
    object FileMenu: TMenuItem
      Caption = 'Archivo'
      SubMenuImages = ImageList1
      ImageIndex = 26
      object Imprimirreportedeestado1: TMenuItem
        Action = StatusReportCmd
      end
      object N16: TMenuItem
        Caption = '-'
      end
      object SendMsgAllMenuItem: TMenuItem
        Caption = 'Enviar mensaje a todas...'
        ImageIndex = 16
        OnClick = SendMsgAllMenuItemClick
      end
      object SetBackgroundAllMenuItem: TMenuItem
        Caption = 'Cambiar fondo a todas...'
        OnClick = SetBackgroundAllMenuItemClick
      end
      object SetDesctopWallpaperAllMenuItem: TMenuItem
        Caption = 'Cambiar fondo de escritorio a todas...'
        ImageIndex = 17
        OnClick = SetBackgroundAllMenuItemClick
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object EncendertodasWOL1: TMenuItem
        Caption = 'Encender todas (WOL)'
        ImageIndex = 25
        OnClick = EncendertodasWOL1Click
      end
      object PowerOffAllAvaliableMenuItem: TMenuItem
        Caption = 'Apagar las disponibles'
        ImageIndex = 2
        OnClick = PowerOffAllMenuItemClick
      end
      object PowerOffAllMenuItem: TMenuItem
        Caption = 'Apagar todas'
        ImageIndex = 2
        OnClick = PowerOffAllMenuItemClick
      end
      object RestartAllMenuItem: TMenuItem
        Caption = 'Reiniciar todas'
        ImageIndex = 1
        OnClick = RestartAllMenuItemClick
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object Cerrar1: TMenuItem
        Caption = 'Cerrar'
        ImageIndex = 26
        OnClick = Cerrar1Click
      end
      object ExitMenuItem: TMenuItem
        Caption = 'Salir'
        ImageIndex = 0
        OnClick = ExitMenuItemClick
      end
    end
    object ShowMenu: TMenuItem
      Caption = 'Ver'
      SubMenuImages = ImageList1
      object Tiempodecadamaquina: TMenuItem
        Caption = 'Tiempo de cada m'#225'quina'
        OnClick = TiempodecadamaquinaClick
      end
      object ShowStatusBarMenuItem: TMenuItem
        AutoCheck = True
        Caption = 'Barra de estado'
        Checked = True
        OnClick = ShowStatusBarMenuItemClick
      end
      object N4: TMenuItem
        Caption = '-'
      end
      object ShowOptionsMenuItem: TMenuItem
        Caption = 'Opciones...'
        ImageIndex = 23
        OnClick = ShowOptionsMenuItemClick
      end
    end
    object Chatinterno1: TMenuItem
      Caption = 'Chat interno'
      SubMenuImages = ImageList1
      Visible = False
      OnClick = Chatinterno1Click
      object Iniciarchatconotroadministrador1: TMenuItem
        Caption = 'Iniciar chat con otro administrador...'
        ImageIndex = 33
        OnClick = Iniciarchatconotroadministrador1Click
      end
      object N21: TMenuItem
        Caption = '-'
      end
      object Ventanasdechat1: TMenuItem
        Caption = 'Ventanas de chat'
      end
    end
    object Reportes1: TMenuItem
      Caption = 'Reportes'
      SubMenuImages = ImageList1
      object ShowReportDailyMenuItem: TMenuItem
        Caption = 'Por m'#225'quina...'
        ImageIndex = 3
        OnClick = ShowReportDailyMenuItemClick
      end
      object Ventasporrangodefechayhora1: TMenuItem
        Caption = 'Por horas...'
        ImageIndex = 3
        OnClick = ShowReportDateRangeMenuItemClick
      end
      object Ventasdiarias1: TMenuItem
        Caption = 'Diario...'
        ImageIndex = 3
        OnClick = Ventasdiarias1Click
      end
      object Ventasmensuales1: TMenuItem
        Caption = 'Mensual...'
        ImageIndex = 3
        OnClick = Ventasmensuales1Click
      end
      object Ventasanuales1: TMenuItem
        Caption = 'Anual...'
        ImageIndex = 3
        OnClick = Ventasanuales1Click
      end
      object N13: TMenuItem
        Caption = '-'
      end
      object Opcionesdereportes1: TMenuItem
        Caption = 'Opciones de reportes...'
        ImageIndex = 23
        OnClick = Opcionesdereportes1Click
      end
    end
    object Administrar1: TMenuItem
      Caption = 'Administrar'
      SubMenuImages = ImageList1
      OnClick = Administrar1Click
      object Inventario1: TMenuItem
        Caption = 'Inventario de productos...'
        ImageIndex = 32
        OnClick = Inventario1Click
      end
      object N17: TMenuItem
        Caption = '-'
      end
      object Usuariosypermisos1: TMenuItem
        Caption = 'Usuarios y permisos...'
        ImageIndex = 27
        OnClick = Usuariosypermisos1Click
      end
      object Cambiardeusuario1: TMenuItem
        Caption = 'Cambiar de usuario...'
        ImageIndex = 28
        OnClick = Cambiardeusuario1Click
      end
      object Cambiarcontraseades1: TMenuItem
        Caption = 'Cambiar contrase'#241'a de %s...'
        ImageIndex = 31
        OnClick = Cambiarcontraseades1Click
      end
    end
    object HelpMenu: TMenuItem
      Caption = 'Ayuda'
      SubMenuImages = ImageList1
      object ManualMenuItem: TMenuItem
        OnClick = ManualMenuItemClick
      end
      object N10: TMenuItem
        Caption = '-'
      end
      object AboutMenuItem: TMenuItem
        Caption = 'Acerca de...'
        OnClick = AboutMenuItemClick
      end
    end
  end
  object IdAntiFreeze1: TIdAntiFreeze
    Left = 312
    Top = 272
  end
  object ImageList1: TImageList
    Left = 216
    Top = 304
    Bitmap = {
      494C010122002700040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      000000000000360000002800000040000000A0000000010020000000000000A0
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FAFA
      FA00E3E3E300C5C5C500BBBBBB00C2C2C200CBCBCB00D4D4D400DDDDDD00E4E4
      E400EAEAEA00EFEFEF00F3F3F300F9F9F9000000000000000000000000000000
      0000FBFAF900F8F7F500FEFEFE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000D3D3
      D9003C5A85002B54810040506C005B5E6C00747478008D8D8D00A2A2A200B1B1
      B100BABABA00C2C2C200CBCBCB00DADADA000000000000000000000000000000
      0000ECE9E300D3C8B200EBE6DA00FBFAF9000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FCFCFC006473
      B20040DEFF004EB3C700308DAD001F96D1001388D600136EBF001A5396002A47
      7800404A6900595B6B0076767A00ABABAB000000000000000000000000000000
      0000FAFAF800DBD2BC00EEDDB600EAE4D100FAF8F500FBFAF800FDFCFB00FFFF
      FE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000ECECF000286E
      BF0060D3F400B37B5B00E2A98400C1947100A6987C0082A39D005FB0CC0043B8
      F6002FB1FF00239EFF001361D30060606C000000000000000000FFFFFE00F3F2
      EF00E6E1D500E3DAC100F8E9BE00F9ECC200E6D9B800E3D0B200E7D5BC00F3E8
      DC00FBF9F6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000A3A4C70031A9
      F4006AA3B400E4B48B00FFCFC400FFD6BD00FFDCB600FBC89D00E6B38400C4A0
      78009F9B7F007CAAAA0059CEFF003A4C80000000000000000000F2EFE900E1CE
      B000E7D2AA00F6E6BB00FBF0C500FCF5CB00FCF2C700F9E8BB00F4DAAA00EECA
      9F00E9CDB400FAF8F30000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FBFBFB004A60AE0051CF
      FF0097908000FDD5BA00F4BBB900FDDEBF00FEDDBF00FFE6CB00FFE7CB00FFE7
      C900FFD1AE00D1A062002789D20075798A0000000000F4EDE600EDCDA500F5D6
      A400F7E0B000F9EABD00FBF3C900FDF9D200FCF4CB00FAECC000F8E2B400F7D9
      A700F3C89300E6C4A000FAF5F100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DCDCE6001C64CF0072C9
      EB00C8A07D00FCD3D100F6CBC500FCE3CA00FDE0CA00AEA08100E2C5B000FFDD
      C500F4C9AC00F8D8AB003F466600CCCCCC00FCF9F700EED4B600F4D09E00F6D8
      A600F7DFAF00F9E8BB00FBEFC400FCF2C800FBEFC400F9E8BB00F7DFB000F6D6
      A400F4D09B00EFBE8800EACEB400FDFBFA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FEFEFE008C8EC20039A0FD0095B0
      AD00EDC4A400F5C7D500F8E1D200FFE9DB00CFC3A7003AA44B0060915700DFBB
      AC00F5CBB400F8CEA0009B8B7800E5E5E500F4EBE000EDC89E00F6D6AB00F5D6
      A400F7DCAB00F8E3B400F9E8BB00FAEABD00F8E7BA00F8E2B300F6DBAA00F5D3
      9F00F3CB9600F1C28A00E8B98D00F6EEE6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F9F9F9003652BD0069C8FF00B8A6
      8500F9D6D300F3CBD800F7EBDE00FCE4DE0081B178006AE89F005CDB8D006096
      5A00EBD6CB00A1867000C0C0C000EEEEEE00F0DCCB00EEC49600F7DAB600F4D1
      9D00F5D5A300F7DBAA00F7DEAF00F7E0B000F7DEAE00F6DAA800F5D4A100F3CD
      9800F2C68F00F0BF8600E8AF7900ECD5C1000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C3C3DE001A5DE50095CEE200D8B6
      9100F7D3EC00F3E0E400FCEEEC00CAD0B8005BC6750069BA720066CF84005DE8
      9B005B9957006E6B6D00B5B5B500DCDCDC00F2E3D400EEC99E00F7DCBA00F3CE
      9B00F4CF9A00F5D4A100F5D6A400F5D7A500F5D6A200F5D29E00F3CD9800F2C7
      9000F1C18800EFBA8000E7AB7400ECD2BB000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000646EC800499EFF00B5BEAA00F2CE
      BE00F7D3EF00FCF3F100FFF1F40069BA6A0064BA6B00EBDED800C8D2B9006ECA
      780053EE950042815000A5A5A500C0C0C000F9F3EC00F2D6B700F8DBBA00F5D2
      A700F2C89200F3CC9700F3CE9900F3CE9A00F3CD9700F2CA9400F2C68F00F0C0
      8800EFBB8100EEB67A00E9B38200F2E2D6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000001246D80087CEFD00CEB99200FFDD
      F100FCDEEE00DEDBD400E6DBDB00C4D2B600F1EAE300FFF3F500FFF7EE009592
      A5004E80680045E67100448E5500B2B2B200FEFEFD00F5E6D900F7DBBF00F6D7
      B200F1C69200F1C48D00F1C48D00F2C58E00F1C38C00F1C18900F0BE8500EEB9
      7E00EDB37800EEB67D00EDC6A600FAF7F5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003D66E100BCE3E400E9C79200EED7
      D0005F9C52001A8A15001980120056834000EFDDCE00FFF2E000E7E1C200475A
      9700D9D9D900CEE3CD0051CF6000458A490000000000FAF7F500F3E2C600F6CE
      A600F2C99B00F3CEA200F1C28D00F0BD8400EFBC8200EEB98000EEB77C00ECB2
      7500EFB67C00EDB58800F5E8DE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000BCC3F000738AE4007086E0006489
      830051CA4C0053DD510046D84000228C32008DACC500AACCD700608BEA00B0B5
      D300F4F4F400FEFEFE00FCFEFC00D3ECD3000000000000000000FCFAF600EFDA
      C500F6DABE00F5D6B500F5D2AC00F2C89A00EFBB8400EFB98200EEB67E00EEB6
      8300EABB9000F6E9E000FEFEFE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000DCE0
      D7008ABF820093DE930076B86D009BA0A90097A9F60090A6F900D2D7F600FAFA
      FA00FEFEFE00000000000000000000000000000000000000000000000000FEFC
      FB00F3E9DF00F2DCC800F0D4B900EFCEAF00EDC09900ECC09700EEC6A200EFD7
      C100FAF5EF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FDFBFA00F9F3ED00F8EEE700F8ECE500F8EEE700FBF6F200FFFE
      FE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000ADC3950080B7800082B8
      820082B8820082BA820082BC820080C080007EBF7E0080C180007EC17E007DC2
      7D007DC57D007CC17C00A6C59700EEB49800000000007796AC0080B2D50082B4
      D60082B5D60083B5D60082B6D70080BBDC0080BBDC007FBBDC007FBBDC007EBC
      DD007DBEDF007EB8DB007391AA00403C3A0000000000ACB7C8007EA7C40080AA
      C70080AAC70080AAC70083ADCA0082ADCA0081ADCB007EACCC007EABC9007CAB
      CB007CACCC007CA9C900ABBDCD00F0B9A1000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000AFCE9E000E920E00169816001F9D
      1F001F9F1F00209E20001FA41F0021A821001DA81D0017B2170010B4100010B5
      100010B510000AAA0A0003920300A6C69700779FBA000C89D5001992DD001E93
      E0002195DE002095E200209DDF001BA3DF001AA9E30015AEE4000FB3E8000BB7
      EB0008B5EB0006AAE4000385CA007392AD00B0C1D1000C73B6001378B9001E7F
      C0001E80C0001E80C0001E80C0001D81C1001A84C3001487C5000F88C6000A88
      C6000786C7000278C1000364A300AEBBCE000000000000000000000000000000
      0000000000000000000000000000C2BBBB00958B8B00ABA2A200000000000000
      00000000000000000000000000000000000081D3810018AC180026B226002FB4
      2F0034B5340033BB330031BC31002EBD2E004EC84E0085D9850027CA270022CC
      220022CC22001BC21B000AA90A007CC07C0082CBF50019A1FB0024A5F9002EAB
      FA0032AFFD0032AFFD0036B2FE0032BAFD002DC0FD002CCDFD0021D6FE0018D8
      FD0013D2FB000AC6F60007AAE4007EB8DB0080BCE4001887D2002992D500429D
      D90044A0DC003D9CDB00309ADA002C9DDC002B9EDC0022A3DF0018A6E00010A6
      DF0009A5DF00059ADA00047CC2007CAAC9000000000000000000000000000000
      00000000000000000000FDFCFC0088808000B9B4B4009C939300FEFEFE000000
      00000000000000000000000000000000000083D7830020B0200033B833003BBE
      3B003EC03E003EC03E0041C141003EC43E004CD44C00D1F2D10095E2950027CC
      270022CC220022CC22000EB10E007DC47D0085CDFC001FA5FC0031AFFD003CB4
      FE0042B6FE0063C3FD009EDBFD00ABE4FE00A9E8FE0092E2FC003FD8FD001DDB
      FE001BDBFE0010CDF90009B8EC007DBEDF0082C0E700228FD60046A1DD00FAFD
      FE00EAF4FB00D7E9F8007EBFEA006FBDE90038AAE20029ABE40020AEE50019B1
      E6000DAAE10009A4DE000584C7007DACCD000000000000000000000000000000
      000000000000000000009D959500A29B9B00BDB8B800B4ADAD00FEFEFE000000
      00000000000000000000000000000000000084D784002CB52C003CBF3C008CDA
      8C00BBE9BB00BBE9BB00BBE9BB00BBE9BB00BBE9BB00CBEECB00FCFEFC0096E3
      960027CC270022CC220010B510007EC37E0086CDFD002DADFD003DB4FE0048B9
      FE0088D1FD00E1F3FD00B1E1FC0077D6FC007BD6FD00B2E4FC00DAF0FD005CDA
      FE001BDBFE0013D2FB0009B8EC007FBDDE0085C0E7002D94D8004FA6DF00ECF5
      FC0057AAE1009CCEED00EBF5FC00E6F3FB00BADFF40040B4E70024ADE5001AB1
      E60015AFE40009A6DF000988C6007DACCD000000000000000000000000000000
      000000000000D6D2D2008D878700C7C1C100A39C9C00F4F3F300000000000000
      00000000000000000000000000000000000086D7860035BA350046C34600A6E1
      A600E0F4E000DFF4DF00DEF4DE00DDF4DD00DCF4DD00E8FAE800FFFFFF00B8EB
      B8002CCD2C0022CC220010B5100080C2800086CDFD0036B1FE0046B9FE0069C5
      FD00DDF1FD007ACCFD004BBBFE0043C0FE003EC5FD0039C8FD0082D9FC00C9ED
      FD0028DBFE0016D2FB000EB3E8007FBDDD0089C3E9003699DA004EA5DF00C4E1
      F500C0E0F5005BACE2005AAFE400BADFF500F9FDFE0065C4EB002CB0E6001EB0
      E60017B0E50011A7E0000E88C7007DACCD00000000000000000000000000FEFE
      FE00C5BFBF0096909000BBB4B400BAB5B500C8C2C20000000000FDFCFC00B2AB
      AB00C1BBBB00E9E7E70000000000000000008DD58D003FBF3F0050C3500053C4
      530052C3520051C351004BC34B0044C3440050CB5000C5F5C500B9E8B9002DCC
      2D0022CC220022CC220017B4170081C281008DD1FE003BB3FE0050BCFE0091D4
      FC00BDE5FC0053BDFE004ABBFE0049BEFE003DC3FD0033C8FD0034CDFD00D5F2
      FD0054D9FE001ECAFB0015AEE60080BCDC008BC4EA003F9EDC004FA5DF0060AE
      E200C4E1F500BFE0F50054A9E10096CCED00E7F3FB00CDEAF800C4E8F70091D6
      F20030B3E6001AA2DE001689C80082ADCB000000000000000000F5F4F4009C94
      94009C969600BDB7B700C6BFBF00ADA6A600FBFBFB00B3ACAC00A29B9B00B7B1
      B100BFB8B800C3BCBC0000000000000000008ED58E004AC24A0053C3530059C6
      590056C5560052C352004AC34A0044C3440073D37300D0F0D00035CA350024CA
      240023CB230023CB230021B1210084C1840090D3FE0049B9FE0056BDFE00A9DD
      FD00AFE0FC0051BCFE004ABBFE0049BCFE0039BAFE0032C7FD0030CAFD00B4E5
      FC006ED4FD0029C6FC001FA7EB0085BDDE008FC6EA004AA3DE0054A7E00056A9
      E10063AFE300D4EAF800B2D9F20044A4DF004EAFE30061B8E60060B8E600C4E6
      F900B6DEF50025A0DC001B87C70084ADCB0000000000FCFCFC00A79F9F00B0A7
      A700C4BCBC00C0B8B800B8B2B200968B8B009F979700A9A4A400C8C2C200C9C2
      C200A39A9A00EEECEC00000000000000000091DB91004EC44E005DC85D005EC8
      5E0059C6590080D38100AEE4AF0043C243004BC54B0055C7550027C5270025C7
      250024C7240028C1280023AF230084C1840090D3FE004CBAFE005DC0FE00A4D9
      FC00B6E2FC0053BCFE004ABBFE00A6DDFE00A2DFFE0034C2FD0030C4FD00C2E9
      FC0067D0FB002BBCFD0022A5E50084BBDC0090C6EA004CA3DF0058AAE20059AA
      E20054A7E00084C0E900E1F0FA0066B2E400379DDC002FA0DD002B9EDC0051B1
      E400DCEDF9004BABE2001D87C60084AECB0000000000D0CBCB00A69D9D00C3B7
      B700C9C6C600D3D3D300D7D5D500A1969600BCB5B500C9C2C100B4ABA900B8B0
      AD00F1EFEF0000000000000000000000000094DC940059C6590063CA630064CA
      640089D78A00DDF2DD0076D0760042C242003ABE3A0032BB32002ABC2A002ABC
      2A002ABC2A002ABC2A0025A8250084C0840094D5FE0058BFFE0063C3FE008ED2
      FC00DCF0FD0064C2FD0049BBFE00BFE4FD00BFE5FE0036B6FD0051C1FD00DCF2
      FE0045B9FD002EAEFD0027A1E20084BADB0095C9EB0057A9E10060AEE2005DAC
      E20055A8E10056A8E000CEE6F6006BB4E500359ADA00309BDB003AA2DD00279B
      DB009CCEEE008DC7EC002687C40084AECA0000000000A9A2A200BDB2B200BBB2
      B200C8C6C600E2E3E300E0DDDD00A89E9E00BCAEAE00B3A8A800E7E5E6000000
      00000000000000000000000000000000000098DC980064C9640071CD710090D9
      9000F4FBF400F4FBF500DBF4DD00D9F3DC00D7F2D900D7F2D900D4F2D600D3F2
      D50040C040002CB82C0028A3280086BF860098D7FE0061C2FE006FC7FE0072C8
      FE00C6E9FC00C3E6FC0055BFFE00BFE4FD00BCE4FD0047B8FD00C5E8FD0094D5
      FD002FADFD002EADFD002699E30088B9D90098CBEC0061AEE30069B2E40062AE
      E20058AAE10057A9E000CBE4F60066B1E400379ADA0056A8E100D9EAF7004BA8
      DF0090C7EB009ACBED002886C30084AECA00000000009C929200B9AEAC00887A
      7B00A59B9B00ECEBEB00B8AEAE00A99E9A0046709900909ABE00ADB0CE00979B
      C500CBCBDF00ACACCE00000000000000000098DC98006BCC6B007ACF7A0088D5
      8800ECF8EC00F5FBF500C6EAC600BCE9BC00BAE9BA00B6E6B600B5E4B500B5E5
      B5003DC03D002EB82E0029A3290086BE860099D8FE006DC6FE0077CAFE0074C9
      FE0077CAFD00A8DCFD0061C2FD00C0E5FD00C0E6FE0057BDFD0089CFFC0038B1
      FD002DADFD002DADFD002598E30088B9D9009ACCED0069B2E30072B6E5006BB3
      E4005DACE20055A8E100B0D7F100AED8F3004CA4DE003E9DDC0071B9E8004AA3
      DE00DAECF90063B0E2002986C30084AECA0000000000ECEAEA008E8388008B7A
      7800B3A6A600BBB3B300BEB5B400C4AEAB0021ABC90000CBFC0000ACEC0000B3
      F0000094DD00009EE700677AB300000000009FE09F007DCF7D008CD28C007ED0
      7E0088D58800E9F7E900B1E2B10055C555004EC34E0048C2480042BF42003CBE
      3C0038B9380034B3340027A3270083BB83009DD9FE007ECDFD0093D4FB007CCC
      FD0074C9FE0067C4FE005DC0FE00C7E7FE00C6E8FE0049B9FE0044B7FE003CB4
      FE0036B1FD0031AFFD002498E30086B8D8009DCDED0077BBE70082C2E90074B8
      E50067B1E30060AEE2006BB3E500D6EAF900E4F1FA009FCEEE0095C9EB00D7EB
      F800ABD4EF00389ADA002784C20084ADCA000000000000000000777DA700A39D
      9900A4929000A6939200B4ABA90047B0BD001FD3EF0022D6F30021D5F40022D1
      F30023D5F6001DB2E4005A72AD0000000000A4E0A4008AD28A00A1D8A1008DD2
      8D007FD07F0088D58800B0E3B00066CB66005FC85F005FC85F0057C557004EC3
      4E0047C3470034B83400219F210083B88300A3DCFE0089D1FC0098D6FA008BD1
      FC0077CAFE0074C9FE006AC5FE006DC6FE006CC6FE005DC0FE0056BDFE004DBB
      FE0044B8FE0035B1FD002297E30083B5D600A1D0EE0085C4EC009BC9F00082C2
      E90073B7E5006CB4E40067B1E3006EB5E50089C4EA00B3D8F200B3D9F20083BC
      E90049A3DE003397D9002181C00083ADCA0000000000000000007084B8007AA3
      B6009BADB00092C2C30081E2E3002DA4D800949ABD00A0A5C800A2A6C800A3A6
      C900A3A6C900B2B2CF000000000000000000BDD9AD0072CD72008CD48C0078CE
      78006BCC6B0064C964005BC75B005AC65A005AC65A0053C553004CC34C0047C2
      47003BBE3B002DB22D001A9A1A00AAC99B0088AAC00078CAFD0089D1FC007ACB
      FD006DC6FE0062C2FE005EC1FE005AC0FE005CC0FE0053BDFE004CBAFE0045B8
      FE0039B3FE002BACFD001B93DD007695B100BECEDD006FB7E50084C3EC0072B8
      E50067B1E30060AEE2005BABE10059AAE10058AAE10052A7E0004CA4DF0047A1
      DD003C9CDB002C94D600197CBC00AFBDCF000000000000000000D9D9E5008890
      B400607FAC006099C100658BB400858EB3000000000000000000000000000000
      000000000000000000000000000000000000ECAC9000C2DBB200A0E0A0009BDE
      9B0098DC980098DC980098DC980097DC970092DD920092DD92008FD78F008ED5
      8E008AD68A0088D68800AACF9C00EEB59900000000008AAAC0009DD9FE009CD9
      FE0096D6FE0096D6FE0096D6FE0095D5FE0091D3FE0090D3FE0090D3FE0090D3
      FE008CD1FD0086CDFD00799EB900403C3A00F5C3AB00BECEDD009FCEEE009ACC
      ED0098CBEC0095C9EB0097CAEC0095C9EB0094C8EB0092C8EA008FC6EA008FC6
      EA008BC4EA0088C2E800B0C4DC00F2BCA4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000031313100313131005C5C5C000000000000000000000000000000
      00005C5C5C00515151002B2B2B00000000000000000000000000000000000000
      00000000000000000000F5F5F500A9A8A700A6A5A500EFEFEF00000000000000
      0000000000000000000000000000000000000000000000000000EBE6E000A28D
      7800E1D9D000000000000000000000000000000000000000000000000000E7E1
      D900A5907B00E5DED70000000000000000000000000000000000FCFDFC00F9FC
      F900F3FAF400FCFDFC0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000A1A1A100ADADAD00393939000000000000000000000000000000
      000039393900A1A1A100A1A1A100000000000000000000000000000000000000
      00000000000000000000EEEEEE005755550057555400E2E2E200000000000000
      00000000000000000000000000000000000000000000E9E4DE00A08B76009F8A
      7400A28B7300DED4CA0000000000000000000000000000000000E5DED6009C86
      71009B846D0099826C00E3DCD400000000000000000000000000497849001170
      160018842000C0BEAE00DCCAC800DFCFCD00E9E1E000FDFCFC00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008989890079797900393939008989890040404000404040008989
      8900393939007979790089898900000000000000000000000000000000000000
      0000FBFBFB00E0E0E000B7B6B8003737370037383800B0AFB000E2E3E200FCFB
      FB0000000000000000000000000000000000E2DAD10090786100967D6200AA90
      7100B1997D00A0866B00D4C9BD000000000000000000DCD3CA00947D6800B19A
      8000A88E6E00967C62008C735B00DBD1C600FCFEFC00F4F4F200646A450029C4
      3500157E1B00B47A3A00D47A3D00D47C4100DE764400AE5E4800A77E7A00EFE8
      E800000000000000000000000000000000000000000000000000000000000000
      00005C5C5C00212121002C2C2C00404040004545450089898900898989004545
      450040404000404040001D1D1D005C5C5C00000000000000000000000000B2B7
      B800646162004C4C4D00515051005151520050525100505050004D4D4E006564
      6300E8EBEB00000000000000000000000000B6A59200876E5400917252009477
      57009B806100AD9578009F856900D6CBBE00DDD4CA008D765F00AC9479009E83
      63009476570092735300896F5500A59079001E84260005800B00118C14003CC5
      49001F8126003284330038893900E5894900E67D4000DE6D3900B23D1B00C4B1
      B20000000000000000000000000000000000FDFDFD00F9F5F500F6F2F100F4EF
      EE00383737008A8A8A00ADADAD009A9A9A00464646003F3E3E003F3E3E004645
      45009A9A9A00ADADAD008A8A8A00393939000000000000000000ECF1F100625E
      5F0061615F006261630064626200636462006263630064626400626262006160
      60005E5E5C00E3E5EC000000000000000000EEE9E4009079620093785B008B6C
      4D009072530095785900A58B6E008F765E008B735C00A2886D0096795A008F72
      52008B6C4D0095795C008D765F00E2DBD4001A8B220049D1580056D564005CCF
      680063D06E0068DA780039934400D3874500DB652D00DB582700BF4622005C4F
      B8005960D4006971BB009BA4BB00E2E5EA00D8C4BA00AE765300AE755000AF77
      4F001E1D1C0058585800898989006E6E6E002B2A290089898900898989002B2A
      29006E6E6E0089898900585858001F1E1E000000000000000000938E90007473
      74006D6D6D006A69690064656600646364006465640067676700676767006767
      67006A6B6A0097969500000000000000000000000000EAE6E10097836F00947A
      5C0084654500856647008B6C4C00997E62009D8367008B6D4D00856849008465
      4600977B5E0095806C00E5E0DB0000000000629463005A855500677841006EDD
      7A003385360044591800705A1F00A65F2F00B9411D00AB360A008E312D005349
      E600534CF6004B46F2002230B2005A68A500CEB3A6008B472A00843B28008E48
      2B001D1C1B0058585800898989006E6E6E002A2A290089898900898989002A29
      29006E6E6E0089898900585858001F1E1E000000000000000000949494007F7F
      80007D7C7D007C7C7D007A7C7C0076767700717072006E6E6E006D6D6D006D6D
      6C00707070009999990000000000000000000000000000000000F1EDEA009E8A
      770094785B007D5D3E007A5B3D007D5D3E007C5C3D007B5C3D007B5D3D00947A
      5C009F8C7800F0ECE900000000000000000000000000000000005B8052007EE4
      8A0039853C00A8592500D7532B00B33B1B0086261800682954004F3AC0004947
      F3004342EB00373CE5002733D4007885BF00C9AFA50099654800DCC6B7008B48
      2A002A211D0058585800898989006E6E6E003C363300342D2900342D29003C36
      33006E6E6E008989890058585800312F2E000000000000000000979797008A8A
      8B008988890088888900888889008786870084858500808081007B7B7C007878
      7800787878009C9C9C000000000000000000000000000000000000000000EBE7
      E30089746000997E610076573800795A3B00795A3B00755637008D715300846D
      5900E3DDD70000000000000000000000000000000000000000006A986B003689
      3B0037863C0081442600AB402500873533002F2D94002234C7002333D1002231
      C9002030C5001E2EB8001B2DA700A2ABC900C7AEA500A3725300FFFEFE00A06B
      4300473B36001F1E1D002A292900342D29003A33300089898900898989003A33
      3000332C2900312B28001D1D1D00514D4C0000000000000000009B9B9B009594
      9500949495009494950093939300919192008F8E8F008C8C8D0089888A008585
      8600858485009F9F9F0000000000000000000000000000000000EDEDED008674
      6700927759008B6E4E007F6042007F5F3F007E5F3F0080624300896A4B00896C
      4E007E695A00E2E1E10000000000000000000000000000000000FBFEFC00EEF9
      EF00E0E5DA0088332A00B7411D00BB5B4100263D8600122A99002A35C5002A34
      C400192D9B00273C8B007C89B100F1F2F600C8B0A40094582F00B48A5D00975B
      2E0091512C002B231D00606060002A221D008E512B0028211C0028211C009553
      2D002A211D006060600024242400BEAAA50000000000000000009E9E9E009E9E
      9F009A9B9C009C9D9E00A1A1A200A0A0A0009D9E9F0099999A00909091008A8B
      8C008B8B8D00A2A2A200000000000000000000000000E1E1E10061565000967C
      5F00977A5B0086684800896A4B009A7F6300997E6100896A4B00876A4A009577
      58009376580059494200D3D3D300000000000000000000000000000000000000
      0000C1969500832D1E00AF3C1C00F06F3200DABFB5008D97BD001F329A002C3B
      AA007886B100E7EAEF000000000000000000C9B2A500A26D3A00D8C6C100A169
      3100A46832002D251E00898989002B231D0090552C0094562D0097572E009452
      2D002A211D00898989002A2A2A00BDA9A4000000000000000000E3E3E300BDB9
      B000EDE7E300C4B8AE00CBCBCA00C6C6C700C7C7C800C7C6C500BBB7AE00EDE7
      E300C8BCB400E2E2E2000000000000000000D3CFCD0053504D00A28E7400B297
      77009D826300A2876800AD947700907962008F776000AD947700A28869009E84
      6400B0957700A08B710046423F00C7C2BE000000000000000000000000000000
      000091524E0067130E00902A1700CC4E2300EFA78A00C5C5D200162E8E002937
      C800A7ACDC00000000000000000000000000CEBAA600BD9B5A00ECF5F800BB98
      4500B78C3800B38639002E2C2900A26C3300965E2E0090532C0090512C008D4D
      2B00864629003A2E290080412700C0ABA400000000000000000000000000C8C3
      BB00EDE7E300D6CBC30000000000000000000000000000000000C8C3BB00EDE7
      E300D6CBC30000000000000000000000000085756800D5C8BA00D4BFA500B8A1
      8600BFAA9100D0C0AB0097816C00D1C4B700D0C4B80096816C00D0BFAA00BFAB
      9200BAA48B00D6C2A800C1B2A0007D6B5A00000000000000000000000000FCFA
      FA00883E370066110B006B150E008F291400B16657005E679700192F8E002230
      CC00615EF400F9F9FF000000000000000000CCB8A600B48D4700B18E5400B996
      3F00BFA04400C09E4900BA924600B0823F00A6743B009E693600975C2E009352
      2D008F4E2C0089482A0080412700BEA9A300000000000000000000000000C8C3
      BB00EDE7E300D6CBC30000000000000000000000000000000000C8C3BB00EDE7
      E300D6CBC300000000000000000000000000C7C4C10077706A00E1D5C600E6DB
      CD00EBE2D700A6938100C6B9AD000000000000000000C6BAAE00A4917E00EAE1
      D500E6DCCE00EADFD20079706700B4B3B100000000000000000000000000FEFD
      FD00AC716400C283680079271C00792214008E6265001E3874000F286F001C2E
      A8002935D700D8DAF9000000000000000000CCB9A700C3A57100C2ADA800BC9A
      5D00B78B4500B5874900B1824800AE7C4700AB794700A8764700A8754800A068
      3B0093532D008E4A2B0089492A00BFAAA400000000000000000000000000C6C2
      BA00EDE8E400D7CCC30000000000000000000000000000000000C6C2BA00EDE8
      E400D7CCC30000000000000000000000000000000000CDCDCD008B7B6D00E7E3
      E000AD9E9000D1C6BB0000000000000000000000000000000000D3C9BF00AD9D
      8F00E6E2DF008F7E7000C4C4C400000000000000000000000000000000000000
      0000E0CECC00BB8574008C3F2F009C584C00B9B1BD00112E7C000C2567001129
      7300192D9600BEC3E5000000000000000000CBB8A500D0BB8E00E6E3F200CCB4
      8000C09E5F00BC945F00B68B5900B2865600B3875800B1855700B0825600B183
      5A00AF7F56009E643A008C4B2B00BDA8A100000000000000000000000000D1CD
      C700EBE6E200D0C4BA0000000000000000000000000000000000D1CDC700EBE6
      E200D0C4BA000000000000000000000000000000000000000000DFDBD800A794
      8200D7CDC400000000000000000000000000000000000000000000000000DAD2
      CA00AA988600D7D1CC0000000000000000000000000000000000000000000000
      000000000000FAF7F700EEE4E300FEFDFD00ECEDF2005B64B7005C62B6001128
      6C0027388600DEE1EB000000000000000000D6C7B900CBB07E00CBB27F00CDB6
      8300CCB38600C7AC8100C4A47B00C2A07800C29F7800C19D7800BD997500BB95
      7400BB937300B9907100AE7F6100CFBEB700000000000000000000000000EAEA
      E700D0CCC400E8E4E00000000000000000000000000000000000EAEAE700D0CC
      C400E8E4E000000000000000000000000000000000000000000000000000EDE8
      E400FDFCFB000000000000000000000000000000000000000000000000000000
      0000EDE8E300FDFDFD0000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000B7BED5005D68A900374A
      8800AAB2CC000000000000000000000000000000000000000000000000000000
      0000FEFDFC00F0E1CC00E4CAA400DFC29000E0C29000E4CAA400F0DFCA00FDFC
      FA0000000000000000000000000000000000000000000000000000000000FDFD
      FD00F8F8F800FBFBFB00FDFDFD00FEFEFE00FEFEFE00FDFDFD00FAFAFA00F8F8
      F800FDFDFD00000000000000000000000000000000000000000000000000FDFD
      FD00F8F8F800FBFBFB00FDFDFD00FEFEFE00FEFEFE00B2B4CD007477D0007374
      C5007577CD00AEB0CB000000000000000000000000009B9A9B0087807F00CFCF
      D000C1C1C300B8B9BB00BDBEBF00C1C2C100C1C2C100C0C0BE00BBBAB800C8C6
      C500DEDEDF008D8D9600C9C9CA0000000000000000000000000000000000EBDC
      CE00D5A16F00D8854500EC986600FDB08800FFB38D00F19C6D00D6834500D29B
      6800EADAC900000000000000000000000000000000000000000000000000FDFD
      FD00B6B5B500DCDCDC00D0CFCF00CDCDCD00CDCCCD00CECECE00DDDDDD00B8B8
      B80000000000000000000000000000000000000000000000000000000000FDFD
      FD00B6B5B500DCDCDC00D0CFCF00CDCDCD005357A0000A0EE6000F17EC002B36
      EA001A23F600090CEC006367B40000000000B9A7A100DE641600EC8C2E00863B
      1900000000000000000000000000000000000000000000000000000000000000
      00001C1C78004C4CE3006767E700EBEBF2000000000000000000E5CFBD00D684
      4300B14B1B008F2B0900A9472400C8684600CD6B4B00B3512E0095331100A743
      1600CA753600E3C9B30000000000000000000000000000000000000000000000
      0000C0BFBF00CCCCCC00FBFBFB00F8F8F800FAF9FA00FBFBFC00CECECE00C3C2
      C200000000000000000000000000000000000000000000000000000000000000
      0000C0BFBF00CCCCCC00FBFBFB00B0B2CD000B0DC9000E1BB6004B5ACA00C3C2
      C200DFE0EA005057BC00090BCB00ABADCB00DA7A4500EB862A00CD450200EB86
      2A00C26839000000000000000000000000000000000000000000000000001919
      A7002A2AD000DFDEF9005958E500797CE50000000000E7D7CF00CF7F44009235
      0F00701500007F3013008B42260092381400933813008E432700803417007218
      0000862B0B00BF6E3500E4D2C80000000000000000000000000000000000CCCB
      CB00ECECEC00F6F6F600F5F5F500F4F4F400F5F5F500F6F6F600F9F9F900EDED
      EC00CDCDCC00000000000000000000000000000000000000000000000000CCCB
      CB00ECECEC00F6F6F600F5F5F5006D70CA0005097E006170B300041DB2004A58
      B300CDCDCC00DADCE500121874006366BD0000000000D76F2800E9842800CB41
      0000EB872A00BF6E4600000000000000000000000000000000001818A4002626
      C600E0E0F9006462E7001818A30000000000FBF9F800CA92710091421800540D
      00006D1A0000CBB3A900E2D8D50091492D0090442800E1D7D400CCB9B2007122
      0900590F00007D330F00C0866300F9F5F4000000000000000000F9F9F900C5C4
      C400E6E6E600F0F0F000D1D1E500E8E8EE00EEEEEE00C9C9C900F1F1F100F2F1
      F200D1D1D100F9F9F90000000000000000000000000000000000F9F9F900C5C4
      C400E6E6E600F0F0F000D1D1E500383CA100040B7600C9C9C9005061C400051F
      C5003F4E9100F9F9F9001A237000393CA8000000000000000000CE621700E881
      2600CE440100EB862900C47F5C0000000000000000008E8ED1001A1AB000E1E0
      F9006563E70015159000E6E9F80000000000E5D2CB00AD603000481303004E11
      00005A170200E4DEDC00000000009659440090523E0000000000ECE8E7006224
      1400521000004410010090471D00E2CCC3000000000000000000DCDBDB00E9E9
      E900EBEBEB00EAEAEA00EDEDEB00ABAAD400B8B8B600ECECEB00ECECEC00ECEC
      EC00F0F0F000E2E2E10000000000000000000000000000000000DCDBDB00E9E9
      E900EBEBEB00EAEAEA00EDEDEB005254D0000D13C000C6C8D300ECECEC00596A
      E4000C26DE00707DAC00080FA0006467D600000000000000000000000000D06A
      1D00E57E2400CE460100EB882A009D5C4C009796D6001919B000DCDDF9005857
      E50015158C00D2D6F1000000000000000000D1ABA0007C3E1B00250400003A0C
      0000410E0200DCD4D200000000008C533E00874D380000000000E6E0DE005520
      1400410A0000260400005A291000CAA395000000000000000000D7D7D600D2D2
      D300E6E6E600E6E6E600E2E2E5009392B300B1B0CA00ACACD200ADACD300D0D0
      E200E2E2E200DADAD90000000000000000000000000000000000D7D7D600D2D2
      D300E6E6E600E6E6E600E2E2E5007A7CC1002829FF00363EC2009090BC00D0D0
      E2006B77EE003B3FFF002528FF00AFB1DF000000000000000000000000000000
      0000D06B1F00E67E2400CB420000D58B73001918B900A2A4F0005050E4001616
      9800FDFDFE00000000000000000000000000C3938500572B1200260600005819
      0100611F0600DFD6D30000000000A8664C00A361450000000000EBE3E0008038
      1E0074240500551904005F290C00B98776000000000000000000E1E1E000D9D9
      DA00E2E2E200E2E2E200E2E2E200BCBCBC00EAEAEA00E4E4E400E8E8E900EAEA
      EA00DCDCDC00E3E2E20000000000000000000000000000000000E1E1E000D9D9
      DA00E2E2E200E2E2E200E2E2E200BCBCBC007D80D4008A8CFF00767DD700646A
      AE007A7FC6008C8FFF008285DA00000000000000000000000000000000000000
      000000000000D45F0A000C095F001D22D300B2B4F3001A18B2006160C7000000
      000000000000000000000000000000000000C29084009E4B1D0088320E00A241
      1500923B1700E3D9D50000000000BB785C00B5705300FEFFFF00EEE5E2009F4E
      2D00A34217009C3E1600AC4E1B00BE8779000000000000000000FAFAFA00BAB9
      BA00E0E0E000DDDDDD00DEDEDE00B8B8B800EAEAEA00E8E8E800E9E9E900DBDB
      DB00B6B6B600FCFCFB0000000000000000000000000000000000FAFAFA00BAB9
      BA00E0E0E000DDDDDD00DEDEDE00B8B8B800EAEAEA00AAABDC009E9FE600888A
      DE008F8FD400BABCEC0000000000000000000000000000000000000000000000
      000000000000000000001F1FD500ABAEF2001919AA004847AF00B67762000000
      000000000000000000000000000000000000CBA49E00CD6F3800AA4D2500B255
      2B00A34B2900E6DAD70000000000C9866A00C37D6000FDFFFF00F1E8E500B060
      3D00B4552C00AE532C00C1653300C79C96000000000000000000CDCDCC00BFBE
      BE00D1D1D100E6E6E600E3E2E300D7D7D700E8E8E900E8E8E800E0E0E000BDBD
      BD00BBBBBA00CFCFCE0000000000000000000000000000000000CDCDCC00BFBE
      BE00D1D1D100E6E6E600E3E2E300D7D7D700E8E8E900E8E8E800E0E0E000BDBD
      BD00BBBBBA00CFCFCE0000000000000000000000000000000000000000000000
      000000000000000000008A89EA004E4FE4001A1AB000F7F6FB0093848600968B
      8B0092929200A9A9A900F8F8F80000000000DFCAC900D9855500DA7D5100D576
      4E00C3694400EDE2DE0000000000E2A18400DB977A00FDFFFF00F7F0EF00D07F
      5C00D8774D00DC805500D37B4D00DBC2C1000000000000000000D6D6D600E2E2
      E100CBCBCA00C4C4C500DADADA00D4D4D500D4D4D400CECECE00A5A4A500C3C2
      C200E2E1E100D7D6D50000000000000000000000000000000000D6D6D600E2E2
      E100CBCBCA00C4C4C500DADADA00D4D4D500D4D4D400CECECE00A5A4A500C3C2
      C200E2E1E100D7D6D50000000000000000000000000000000000000000000000
      000000000000787B8200E1E2FB000000000068518900FCFCFD00A4A4A400A5A5
      A500EBEBEB00D4D4D4009A9A9A0000000000FAF7F700C48D7A00FFB48200F89A
      7200EA906700E7CDC000EBE3DE00F4AD8D00F1A68500E7DFDA00EBD3C700EE98
      7100F99D7300FFB38000C2867300F7F3F3000000000000000000EEEEEE00ECEB
      EB00F8F8F700CDCCCB00B0B0AF00B9B8B800B8B7B700AFAEAE00C8C8C700F8F8
      F700EBEAEA00EFEFEF0000000000000000000000000000000000EEEEEE00ECEB
      EB00F8F8F700CDCCCB00B0B0AF00B9B8B800B8B7B700AFAEAE00C8C8C700F8F8
      F700EBEAEA00EFEFEF000000000000000000000000000000000000000000F8F8
      F8007A7D8300E2E4E6000000000000000000CCCCCC00DDDDDD00A4A4A400E7E7
      E700E4E4E400EFEFEF00CCCCCC00D4D4D40000000000DDCACA00DA9D7700FFD4
      A900FFBB9700EDAB8A00E4A78900FAB49100FCB49100E2A48500E7A78700FFBA
      9600FFD5AB00DA987300D9C3C20000000000000000000000000000000000F0F0
      F000B2B2B200C8C7C700E5E5E5000000000000000000E4E4E400C7C6C500B2B1
      B100F1F1F100000000000000000000000000000000000000000000000000F0F0
      F000B2B2B200C8C7C700E5E5E5000000000000000000E4E4E400C7C6C500B2B1
      B100F1F1F1000000000000000000000000000000000000000000E7E7E9007C7E
      8400E0E2E400000000000000000000000000BBBBBB00EFEFEF00E9E9E900C9C8
      C800B0ADAB0095929200FCFCFC00B6B6B6000000000000000000D6B9B500D6A5
      8400FFEBCA00FFE5CA00FFD9BF00FFD7BF00FFD7BF00FFDAC100FFE6CB00FFEB
      CD00D6A28400D3B2AD0000000000000000000000000000000000000000000000
      0000B9B9B900FDFDFD0000000000000000000000000000000000FBFBFB00B9B9
      B900000000000000000000000000000000000000000000000000000000000000
      0000B9B9B900FDFDFD0000000000000000000000000000000000FBFBFB00B9B9
      B9000000000000000000000000000000000000000000959597008D8D9000E1E2
      E60000000000000000000000000000000000CCCCCC00EFEFEF00F7F7F7008F8F
      8F00A19EA000ACA9AC00ADADAD00B8B8B800000000000000000000000000DEC9
      C700C2938400DCBDA400FEE8D100FFF5DF00FFF5DF00FEE9D200DCBCA500C190
      8200DBC4C2000000000000000000000000000000000000000000000000000000
      0000D7D7D700DDDDDD00F8F8F800FEFEFE00FEFEFE00F8F8F800DBDBDB00D7D7
      D700000000000000000000000000000000000000000000000000000000000000
      0000D7D7D700DDDDDD00F8F8F800FEFEFE00FEFEFE00F8F8F800DBDBDB00D7D7
      D7000000000000000000000000000000000089898A00F4F4F400A7A8AA000000
      00000000000000000000000000000000000000000000ADADAD0000000000E4E4
      E40085848600FCFCFC00EFEFEF00F7F7F7000000000000000000000000000000
      0000FBF9F900E3CEC900CBA9A300C1948E00C1938D00CAA7A200E3CDC800FAF7
      F700000000000000000000000000000000000000000000000000000000000000
      0000FEFEFE00E3E3E300D0D0D000CCCCCC00CCCCCC00CFCFCF00E3E3E300FEFE
      FE00000000000000000000000000000000000000000000000000000000000000
      0000FEFEFE00E3E3E300D0D0D000CCCCCC00CCCCCC00CFCFCF00E3E3E300FEFE
      FE0000000000000000000000000000000000C4C3C400B0B0B200FBFBFB000000
      00000000000000000000000000000000000000000000F9F9F9009F9FA100C1C0
      C100B9B9B900D5D5D50000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000ECECF5008E90DE002226DB00181B
      DF001517D7006367CA00D2D3ED00000000000000000000000000000000000000
      000000000000E2CFB600CDA56500D1A15300D1A25300CDA56500E2D0B6000000
      000000000000000000000000000000000000FEFEFE00F3F4F400EBEDED00E0E2
      E300D9DBDC00D5D8D900D5D8D900D4D6D700D4D6D700D5D6D800D5D7D900DADC
      DC00E1E2E400EBEDED00F3F4F400FDFDFD00FDFDFD00F8F6F500F6F4F200F4F1
      EF00F2EFED00F2EEEC00F1EEEB00F0EDEB00F0EDEB00F0EDEB00F1EEEC00F1EE
      ED00F3F0EF00F5F3F200F8F6F500FDFDFD000000000000000000000000000000
      0000E1E1E100AAAAAA0087878600787878003B3DB5000D0DD8000F11E2001416
      DF000F12E200090AD2001A1BC200D1D2E800000000000000000000000000E0CD
      BC00C67F3500DD874300EE9B6800FFB08700FFB38A00F29E6D00DB874500C37A
      3100DFCBB90000000000000000000000000075BAD40028ACD7002AA6D20022A7
      D10025A5D10023A4D10021A5D2001DA4D10029B0D6002FB7D80028ADCE001494
      BC001493BC001DA2C8002CADD00079BDCD00DBC8B500C2823F00C4833B00C787
      3800C8893700CA8C3700CA8E3900CC903900CA8F3900C5893900C1843A00BC82
      3A00BA803B00B57E3D00B17B4200D7C8B900000000000000000000000000A7A7
      A70064636300A3A2A300CBCAC5008284BF000A0BBE000C0ED7001A1DBD004445
      63005D5F9A001819D2000A0BC4005E60C2000000000000000000CDAC9300D178
      2F00AF4A180093351100B0533000C96C4800CD6E4B00B75A3700993B1700A743
      1400C76C2700C9A58A0000000000000000007BD9FA0061D0F60060D0F70060D2
      F80061D1F90062D1F90066D4FA0066D3FB0067D9FA007CEFFD0093FAFF0093FA
      FE0069D9EB0047B6D50059CDE70084E0F000D3B69400DDC19300DDC19300DDC1
      9300DDC19300DDC19300DDC19300DDC19300DDC19300DDC19300DDC19300DDC1
      9300DDC19300DDC19300DDC19300C0AD98000000000000000000DFDFDF007A79
      7A00C0BFC10045434B003D3B3D00161691000809BD00181889002527DE003438
      D3004C4B6C00787ABA00181AC4001314C10000000000DECABF00C97230008E34
      0A00751B000086331300975A4000933B1800963A15008B2F0A0080240000771D
      0000872C0700BA632600DCC6BA000000000082DBF50060CFF20060D2F20060D6
      F30060D3F2005FD0F1005FCDF1005DCDF0005ACAF20059C8EF0060CFF20076E9
      FD0093FDFF0084F1FA003FB0CF0075D3E700D3B69400974C00008C3600009C4C
      00009F5100009F5200009F520000A35A0000A9620000AB660000A45F00009A55
      000089470000723A000066350000C0AD980000000000F5F4F400999697009190
      94004140470067656D000F0E090016168E001719D7001B1C5700222242004F50
      F4005053DF00696A8D002222BC002021C20000000000B66734008C3E13005A13
      0000701D00009D6C5B00E1E1E200BFADA6007F2706007E2100007C210000731E
      00005E1500007D320C00AA5B2A000000000081DAF60065D7F30063C4EE005DB5
      E60063C8ED0066DCF7006AE7F9006AE8FB0067E4FA0065DCF4005FCFEF005FCC
      EF006ED8F30095FBFF005AC7DF005FC5DE00C9B09600A0713700E4CFB700974F
      0000934E00009F5C00009B590000985400009D5500009F5600009A5200008F49
      00007E3E00006C35000063310000BDAB9A00F3F2F200C7C5C600949195003D3C
      440028272A00020202000000000021228B003B3CEE002A2EB90008081E001010
      2D005758E8005455D6002C2CC900393ACD00D8BEB700AC5B2800471200005215
      00006019000091665700DFDCDB00EEF0F200E0DFDF00772F16006A1A00006118
      00005515000045100000934A1D00D3B6AD0080DCF5006AD8F50068CFF00062B2
      E7005D9FDD005181D0004E7FCD005693D8005CAFE00066CEF1006EE9FB0073F3
      FD006DEDFD0079EFFF0079E4F60052B3D100C7B09600AE81450000000000B07C
      2B0090490000A15F0000A05F00009E5C00009F5D0000A8620000A95F0000A158
      0000914C0000773E000068370000BCAB9A00D9D8D700ACABAB003C3A41006261
      6800000000000A090D0038373600000018004A4CE0005E5FFF003E41C5001B1B
      53004343AC005E5EF4004A4BE3009296D700B2745F007A3D19002A0600003E0F
      00004A12000088625600DFDCDB00E8E8E900F5F5F600F4F7F8007E4E3E005214
      0000421000002C0700005D2C0E00A969560085E2F50071DDF6006EE0F50071EB
      FB0076F7FD007CF8FD007CF7FD0077ECFB0061B3E4005589D5004C66C0004569
      C3004D85D30054A7DD0087EFFE004FAFD000C9B49500A6670600C99E4C00AB6C
      0000A25C0000A8630000A26200009C5E00009C5E0000A9670000B0660000A95E
      0000964F00007D3F00006B380000B9AA9A00D1CECE00928E8F000E0D0F000A0A
      0C00000001000B0B0B00BAB9C3006E6D6C0037397A005D5FF3008F8FFF009B9C
      FF008C8DFF006465EA007070CA00DEDFEB00A55B420053270E002B080000541A
      01006E2505009F705D00E1DDDC00E8E8E900F1F1F100FBFBFB0000000000B491
      8200833D1E00571B02005C270B009B4F39008BE1F70076E6F8006ECCEE0067B4
      E4005D94D6005D92D9003F4EB8005795D80087FCFF007EF9FE008CFCFF008AFA
      FD0086F7FD0066B9E7008CF0FD0052B9D800CAB79500BB831800D5CCC500BE80
      0000C37C0000C07B0000B4710000A76900009F630000A6630000AC650000A75D
      0000954E00007F430000703C0000B8A99900D8D5D40083808100424245004240
      470026252B0033312E00100F9500CACADF00C8C7D6000E0D89006161AF006766
      AF006C6DBA004446740087848300FAF9F600A35842009B491A008B3610009E42
      1900A3461E00AF7C6600E1DDDC00E8E8E900F1F1F100FAFAFB0000000000D6B5
      A800AA5A37009D401700AB4D1C00A04F3A008FE6F80079EDFA006CB5E300535F
      C2006096D800587DD1008AF9FE00568FD30078E7F70061AADE007AEBF9002626
      A4005693D10082F8FE0089F3FE0062D1EB00D3C39500DEB94200DBFBFF00E7BD
      1F00E9B10000DFA60900CE920800BE840600AA710000A06100009F5B00009B56
      00008F4B00008748000085470000BCAC9800F1EEED00A8A4A400333139003F3D
      450033323A003C3A3D00312E0A0047443C00CDCDC80025220900383627002F2D
      2100383532003B393C00A29F9F00FEFEFD00A8645A00CD6E3600A94D2500B056
      2D00B4593000B6846E00E1DEDD00E8E8E900F2F2F300FDFFFF00C8917900B75C
      3400B4593100AE532B00C1653300A25D550094EAF7007EEBF9007EE3F60083F8
      FC007BDFF3007AD4F1006280D100596AC80072C5F000618DD4007FE9FA004854
      BD006BC1E90083F0FE0084E5F9007BE5F600CEC19900D7AD2700C8AA3F00E7BC
      1400F2C91B00F1C42400E5B32100D49F1B00C18C1800B57E1100AD6D0000A55C
      00009E560000944F000085470000B9A9980000000000E8E6E400353438006B69
      710038363F00403E470034323A0049474E00CBCBCD002A283100414046003837
      3D0069676F0045434B00E2E1E00000000000C9A8AA00DB865200D3784E00D377
      4F00D77B5300C6947D00E2DEDD00EAECED00F1F1F000D2886800DB7F5700D97E
      5500D77C5300D67B5300D27B4C00C5A2A50096EDF90082E9F80083EBF90083EB
      F90083F0F90089FBFE0080E8F90083F1FC0081ECF7006695D90070C0E8005D82
      D0007BD7F40086F5FE0084EAF90087EBFA00CEC29A00DBBE6400B8B7AE00DAB7
      4800DEA92100D9A22B00D19C2B00CA932B00C48F2C00BE8A2F00BD883000B679
      1B00A55E00009C50000093500000BBAB9800000000000000000089898D00504F
      560055555B00434048003B38400048474E00C8C8C90033313900413E46005351
      59005F5D6400908F9300000000000000000000000000B3614500FFAF7D00F79A
      7100F89D7300D4A28D00E6E6E700E3D2CB00F19C7700FCA07700FCA07600FCA0
      7500FA9E7500FFAC7D00AE553E00000000009AF1FA008AF0F9008AEEF90089EF
      F9008BEEFA008BEFF9008EF3FA008EF5FB008FFBFD0096FDFF0098FEFF0090FA
      FE0088EBF6008EF6FE008CF1F9008EF1F800CDC29A00E6D18700D5E4FB00E6CD
      7400E1BA4900D8AD4B00CFA24500CA9D4300CA9C4500C79B4400C5954400C596
      4900C4924400B2731A0098530100B9A994000000000000000000F7F7F7005D5B
      5F0049474E0084828800535057005B595F00B2B1B3004F4D5400848288005A59
      5F006C6B6F00F4F4F400000000000000000000000000CAACAD00EA9A6F00FFCB
      A200FFBC9600F4B49300E5B29900F6B69400FFBD9A00FFBD9A00FFBE9900FFBE
      9900FFCBA400E5926A00C7A7A9000000000099F0FA0087EEF90086ECF90088F0
      F90089EDF90088EEF90086F0FB0089ECF9008AECF9008BECF90089ECF90088F1
      F9008DF4F90088F0F9008BEDF90091EFFA00D8CFB000E3C97100E3CB7400E6CD
      7800E1CA7C00DAC27800D8B76F00D5B36C00D5B16C00D2AE6C00CDAB6A00CAA5
      6900CAA16700C89F6600BA8D5100CDC0AF00000000000000000000000000F6F6
      F60097979A005E5D620045434A0064626900706F75005453590066656A009E9D
      9F00F6F5F6000000000000000000000000000000000000000000CEAFAF00E8A7
      8100FFE7C800FFE0C500FFD9BF00FFD8BF00FFD9BF00FFDBC100FFE1C700FFE7
      C900E5A07E00CDAEAE0000000000000000007CE2F60075E0F70070DFF7006DDB
      F4006BDCF70068DBF70068DBF40065DDF10065DBF60065D8F20063D9F70065DA
      F30066D9F6006DDDF60071DEF50077E0F7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000EAEAEB00BEBEBF00B0B0B200B0B0B300C2C2C200EBEAEB000000
      000000000000000000000000000000000000000000000000000000000000DECB
      CC00C1877400F9CBAE00FFEFD600FFF7E200FFF7E200FFEFD600F8C9AD00BF83
      7300DECACB00000000000000000000000000BEF7FC00AEF6FC00B5F6FC00B8FA
      FE00BDFAFD00C1F8FC00C3FBFD00C4F9FC00C5FAFD00C7FBFD00C3FBFE00C4F7
      FE00BEF9FD00BCF8FD00B1F7FC00C2F8FD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FDFDFD00F2F2F200F1F1F100FBFBFB00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000DCC6C700C1959300BD8A8300BD8A8200C0949100DCC6C7000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F1F1F100D6D6D600CCCCCC00CCCCCC00D6D6D600F1F1F1000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E1E1E100AAAAAA0086868600747474007473740081818100A9A9A900E1E1
      E100000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000A7A7
      A70064636300A3A2A300C3C3C500C5C5C600B7B6B700A3A2A500605E61004A49
      4A00A4A4A4000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000800080808000808080000000000000000000000000000000
      0000000000008080800080808000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000DFDFDF007A79
      7A00C0BFC1008D8B8F0045434A004A494D00454549004D4C51008E8C91008482
      860055535500DEDFDE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000008000000000000000
      0000000000000000800000008000808080008080800000000000000000000000
      0000000000000000800080808000000000000000000000008000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F5F4F400999697009190
      940053525900151218000F0E1100100F1200101011000F0F1100212225006D6B
      72007E7C810085838300F3F2F200000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000008000000080000000
      0000000000008080800000008000000080008080800000000000000000000000
      0000808080000000800000000000000000000000000000008000000080000000
      0000000000000000000000000000000000000000000000000000000000008000
      000000000000000000000000000000000000F3F2F200C7C5C600949195004A49
      520028272A000202020000000000010005000201060002010500020203002F2E
      30004E4C550084828600C3C2C200F0EFEF000000000000000000000000000000
      0000000000000000000000000000000000000000000000FFFF00808080000000
      0000000000000000000000000000000000000000000000008000000080000000
      8000000000000000000000008000000080008080800080808000000000000000
      8000000080008080800000000000000000000000000000008000000080000000
      8000000000000000000000000000000000000000000080000000000000008000
      000000000000800000000000000000000000D9D8D700ACABAB0047454B004140
      42000000000009090D00413D3F00000000000000040005030800010006000000
      000039383C0045444900A2A0A000D3D2D1000000000000000000000000000000
      0000000000000000000000000000000000000000000000FFFF00C0C0C0000000
      0000000000000000000000000000000000000000000000008000000080000000
      8000000080000000000080808000000080000000800080808000808080000000
      8000000080000000000000000000000000000000000000008000000080000000
      8000000080000000000000000000000000000000000000000000800000008000
      000080000000000000000000000000000000D1CECE00928E8F000E0D0F000A0A
      0B00000001000B0B0B008280960081827C0015141700070514000B0916000000
      10000A090C000D0C0E0087858500CCCACA000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000FFFF008080
      8000000000000000000000000000000000000000000000008000000080000000
      8000000080000000800000000000000080000000800000008000000080000000
      8000000000000000000000000000000000000000000000008000000080000000
      8000000080000000800000000000000000008000000080000000800000008000
      000080000000800000008000000000000000D8D5D40083808100424245004341
      490026252B0033312E000F0E9600A2A2D0009D9CBF000C0B850023209900130F
      7B0047484A005454560084818200D6D3D1000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000FFFF00C0C0
      C000000000000000000000000000000000000000000000008000000080000000
      8000000080000000000000000000808080000000800000008000000080008080
      8000000000000000000000000000000000000000000000008000000080000000
      8000000080000000000000000000000000000000000000000000800000008000
      000080000000000000000000000000000000F1EEED00A8A4A400302D3500403E
      450033323A003C3A3D00312E0A0047443B00A3A39A0026230B00403D2B003736
      20003B383A002E2B3600A39FA000EFEBEA000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000000FF
      FF00808080000000000000000000000000000000000000008000000080000000
      8000000000008080800080808000000080000000800000008000000080008080
      8000808080000000000000000000000000000000000000008000000080000000
      8000000000000000000000000000000000000000000080000000000000008000
      00000000000080000000000000000000000000000000E8E6E400313134007372
      7B0032313A00403E470034323A0049474E00A1A0A30028262E00444149002F30
      3B00707178003F3D4800E2E1E000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000000FF
      FF00000000000000000000000000000000000000000000008000000080000000
      0000808080000000800000008000000000000000000080808000000080000000
      8000808080008080800000000000000000000000000000008000000080000000
      0000000000000000000000000000000000000000000000000000000000008000
      000000000000000000000000000000000000000000000000000089898D004D4B
      530057575C00434046003B38400047454E00ABA9AB0023272C003E3C4500514F
      59005E5B63008F8F920000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000080000000800000000000000000000000000000008000000000000000
      0000000000000000000000000000000000000000000000000000808080000000
      8000000080008080800080808000000000000000000000008000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F7F7F7005B59
      5E00403D46008C8A9100535057005B575F00807F8100414046008D8B92005759
      5C006C6B6E00F4F4F40000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000080000000800000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000F6F6
      F60096979A005D5C6000434149005E5961005B5C66003E3F4400646367009E9D
      9F00F6F5F6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000EAEAEB00BEBEBF00B0B1B200B1B0B500C2C3C200EBEAEB000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FDFDFD00F2F2F200F1F1F100FBFBFB00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000A9A9A900A6A6
      A600A3A4A300A3A3A300A3A4A300A3A4A300A4A5A400A4A5A400A4A5A400A4A5
      A400A5A5A500B0B0B00000000000000000000000000000000000D4D4D400A8A7
      A800BEBEBE00DCDCDC00EAEAEA00F7F7F7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FBFBFB0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000A5A5A5000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000A9AAA90000000000000000000000000000000000B6B6B6000000
      0000DEDDDB00BEBDBC00A7A6A6009B99990095959400B1B1B100BFBFBF00CECD
      CD00EAEAEA000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C3C3C2001E1B1900040000000D0C
      0B007D7C7B008C8B8A006C6968008B8989009C9C9C0099999900A4A5A5006F6B
      6B000A08070001000000070000000000000000000000000000008A8A8A00F5F5
      F500EEEEEE00EEEEEE00EEEEEE00EEEEEE00EEEEEE00EEEEEE00EEEEEE00EFEF
      EF00F2F2F20092919200000000000000000000000000FEFEFE00BABABA00FAF9
      F600C7C7C700B6B5B500B8B8B800BBBABA00B8B7B700ADACAC00A5A3A400A2A2
      A1009A9A9900A5A5A500A6A6A600DFDFDF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B0AFAF00191412001F1815002721
      1E00C5C6C600534E4D0010090800C5C6C600C5C6C600C5C6C600C5C6C6007F7B
      7B00251C1A001F1814002A221F0000000000C6C6C600A3A3A3006F707000BDBD
      BD00BEBFBE00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BFC0
      BF00B5B6B60072727200A4A4A400CFCFCF0000000000F7F7F700BFBFBF00F6F5
      F400BBBABB00ECECEC00ECEBEA00E9E8E800EBEAE900ECEBEB00EEEDEC00F0F0
      EF00F4F4F300FFFFFE00C1BFBF00F1F1F1000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B4B3B300201B1900241D19002C25
      2200C5C6C6005F5A59001C121000C5C6C600C5C6C600C5C6C600C5C6C6008381
      800029211E00221B18002B2320000000000085858400CCCACA005B5B5A006A69
      6B00747373007473730075737400767474007674750077747600777576007877
      77006D6D6E005E5E5E00C9C8C7008C8C8C0000000000E6E6E600CDCCCC00F3F2
      F200C3C2C200F2F2F200E7E6E400E4E3E200E4E3E200E4E3E200E5E3E200E4E3
      E200E3E2E100F0EFED00B6B6B600F4F4F4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B5B4B300241F1D002A221E00332C
      2800C5C6C60077747200352C2800C5C6C600C5C6C600C5C6C600C5C6C6009392
      90002F282400271E1B002C2521000000000098979700F6F4F3006C6C6C003F3D
      40004A484A0047464900464347004442450043414300403F42003F3E40003E3C
      3F002F2D30005E5E5E00F5F4F3009C9C9C0000000000D6D6D600DFDEDE00F1F0
      F000C6C5C300F3F2F200EAE9E800E7E6E500E7E6E500E7E6E500E7E6E500E7E6
      E500E7E6E500F2F1F000B8B8B700F4F4F400000000000000000000000000FFFF
      0000FFFFFF00FFFF0000FFFFFF00FFFF0000FFFFFF00FFFF0000FFFFFF00FFFF
      000000000000000000000000000000000000B5B4B40028232100372E2900372E
      2A00605E5E0086858400868481008F8D8C009392910093929200979697006965
      6400312925002B232000332A270000000000B2B2B100F4F5F300ACACAC00807F
      81007C7C80007271730068676A00656567005E5D6000535356004E4E50004949
      4C003333360084848400F6F6F400BDBDBC0000000000CDCDCD00E6E6E600F2F0
      F000C8C8C800F3F3F300EDECEB00EAE9E800EAE9E800EAE9E800EAE9E800EAE9
      E800EAE9E800F6F4F300B9B9B800F4F4F400000000000000000000000000FFFF
      FF007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B00FFFF
      FF0000000000000000000000000000000000B5B4B4002C27240039302B002D24
      2100231B1900241D1B002B22220028201F00261E1C00241E1C00221A1900241D
      1B002D252200342C29003C33300000000000B9B9B900E4E4E300E3E3E100ABAB
      AC00B3B3B400A3A3A300AFAFAE00B9B9BA00B8B7B800B0AFAF009E9D9E009595
      950075737600D1D1D100E2E3E000C6C6C60000000000BEBDBD00FAFAF900F1EF
      F000C9C9C900F3F3F300EEEDEC00EBEAE900EBEAE900EBEAE900EBEAE900EBEA
      E900EBEAE900F7F6F500BAB9B900F4F4F400000000000000000000000000FFFF
      0000FFFFFF00FFFF0000FFFFFF00FFFF0000FFFFFF00FFFF0000FFFFFF00FFFF
      000000000000000000000000000000000000B5B5B50029232100363330006562
      5F006F6A67006C6763006C6763006D6764006D6764006C6764006C676300706B
      670064605D0033302E00392F2C0000000000C4C4C400DFDFDE00FDFDFD00B5B4
      B500D0CFCD00BCBAB900B1B0AE00D5D4D200D5D5D200B6B5B400C7C6C400D4D3
      D100B3B0AF0000000000D8D8D700CBCBCB0000000000B2B2B20000000000F2F1
      F000CCC9C900F4F4F300F0EFEE00EDECEB00EDECEB00EDECEB00EDECEB00EDEC
      EB00EDECEB00F9F8F700BBBABA00F4F4F400000000000000000000000000FFFF
      FF007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B00FFFF
      FF0000000000000000000000000000000000B6B5B500231C1B005E595600EEE4
      DD00F2E8E100EEE3DC00EEE3DC00EEE3DC00EEE3DC00EEE3DC00EDE2DB00F5EB
      E300E8E0D800565250003228260000000000E7E7E700BDBCBC00B9B8B800A5A5
      A400BCBBBB00B2B1B000B2B1B100B6B6B400B4B4B300B2B1B100B3B2B200B6B6
      B6009C9C9B00B3B3B200C5C4C400EEEEEE00F7F7F700BCBCBC0000000000F3F3
      F300CDCCCC00F4F4F400F2F1F100EFEEEE00EFEEEE00EFEEEE00EFEEEE00EFEE
      EE00EFEEEE00FCFAFA00BCBCBC00F4F4F400000000000000000000000000FFFF
      0000FFFFFF00FFFF0000FFFFFF00FFFF0000FFFFFF00FFFF0000FFFFFF00FFFF
      000000000000000000000000000000000000B6B6B50025201D0064605C00EDE5
      DE00E4DCD600E1D9D300E2DAD500E2DAD500E2DAD500E2DAD500E1D9D300E8E0
      DA00E9E1DB005C575600372D2B000000000000000000FBFBFB00D3D3D300BFBE
      BE00FCFCFC00F2F2F200F3F2F200F2F1F100F2F1F100F3F2F200F3F2F200FDFC
      FC00B7B6B600CFCFCF00FCFCFC0000000000ECECEC00C3C3C30000000000F8F7
      F700CFCECE00F5F5F500F4F3F300F1F0F000F1F0F000F1F0F000F1F0F000F1F0
      F000F1F0F000FEFDFD00BDBDBD00F4F4F400000000000000000000000000FFFF
      FF007B7B7B007B7B7B007B7B7B00FFFFFF00FFFF0000FFFFFF00FFFF0000FFFF
      FF0000000000000000000000000000000000B7B6B6002823200066625F00F1ED
      E600ECE7E100E9E3DE00EAE4DF00EAE4DF00EAE4DF00EAE4DF00E9E3DE00F0EA
      E500ECE8E3005E5A58003B322F00000000000000000000000000EDEDED00BFBE
      BE0000000000F7F6F600F7F6F600F7F6F600F7F6F600F7F6F600F7F6F6000000
      0000B6B7B700DFDFDF000000000000000000DADADA00DDDDDD00FDFDFD00F7F6
      F600CFCFCF00F5F5F500F7F5F500F4F2F200F4F2F200F4F2F200F4F2F200F4F2
      F200F4F2F200FFFEFE00BEBDBD00F4F4F400000000000000000000000000FFFF
      0000FFFFFF00FFFF0000FFFFFF00FFFF0000FFFFFF00FFFF0000FFFFFF00FFFF
      000000000000000000000000000000000000B7B6B6002B25230068646300F3F2
      F000F2EDEB00EFEAE700F0EBE800F0EBE800F0EBE800F0EBE800EFEAE700F6F1
      EE00EDEDEB005F5D5B0040373300000000000000000000000000F7F7F700BABA
      BA0000000000F5F4F400F6F5F500F6F5F500F6F5F500F6F5F500F6F5F5000000
      0000B3B3B300F5F5F5000000000000000000BDBDBD000000000000000000FEFE
      FE00D6D5D500F6F6F600F9F7F700F6F4F400F6F4F400F6F4F400F6F4F400F6F4
      F400F6F4F40000000000C0BFBF00F4F4F4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B7B7B600312A28006C676500F4F3
      F400F8F6F500F5F3F100F6F3F100F6F3F100F6F3F100F6F3F100F5F2F000FBF9
      F700EEEEEF00625F5E0043393600000000000000000000000000F4F4F400B9B9
      B90000000000F4F3F300F5F4F400F5F4F400F5F4F400F5F4F400F5F4F4000000
      0000B3B2B200F4F4F4000000000000000000E3E3E300BCBBBB00B9B9B900C4C3
      C300BBBBBB00F7F7F700F9F9F900F5F4F400F5F4F400F5F4F400F5F4F400F5F4
      F400F5F3F30000000000BEBDBD00F4F4F4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B5B5B400282220006A686600F8F9
      F900000000000000000000000000000000000000000000000000000000000000
      0000EFEFF10062605F004A403B00000000000000000000000000F4F4F400BFBF
      BF00000000000000000000000000000000000000000000000000000000000000
      0000BCBCBC00F4F4F4000000000000000000000000000000000000000000FDFD
      FD00E3E3E300F7F7F70000000000000000000000000000000000000000000000
      00000000000000000000BDBDBD00F3F3F3000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C2C2C200343130006D6B6A00BDBD
      BD00BDBDBC00BCBBBB00BCBBBB00BCBBBB00BCBBBB00BCBBBB00BCBBBB00BDBD
      BD00BBBBBB00787675004F4A4800000000000000000000000000F7F7F700A5A5
      A500B7B7B600B0B0B000AFB0B000B0B0B000AFAFAF00AEAEAE00AEAEAE00B5B5
      B500A9A9A900F7F7F70000000000000000000000000000000000000000000000
      0000F1F1F100B8B8B800BCBBBB00BDBCBC00BDBCBC00BBBBBB00BABABA00BABA
      BA00BBBBBB00BBBBBB00B7B7B700E6E6E6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000007B7B7B007B7B7B000000
      0000000000000000000000000000000000000000000000000000000000000800
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000181818000000000000000000000000000000000000000000ADAD
      AD005A5A5A00292929006B6B6B009CA59C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000007B7B7B000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000A59CA500A59CA500A59CA500A59CA500A59CA500A5A5A500A59CA5009C9C
      9C00A5A5AD0000000000000000000000000000000000000000007B7B7B004A4A
      4A00394239002121210031393100737B7300A5ADA50000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00000000007B7B7B000000
      000000000000000000000000000000000000000000000000000000000000847B
      7B00B5ADB500B5ADB500B5ADAD00B5ADAD00A5A5A500A59C9C00ADA5A500BDBD
      BD00B5949400A58C8C000000000000000000000000004A4A4A00293129004A4A
      4A009C9CA500848484001010100031313100737B7300ADADAD00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000BDBDBD00FFFFFF00000000007B7B7B007B7B
      7B00000000000000000000000000000000000000000039393900393939002910
      100042393100393131005A525A0063525A003929290021101000211018003931
      310031212100392929003939390000000000181818004A5252009CA5A500D6D6
      DE00D6D6DE00CECED600848C8C002121210031393100737B7300ADADAD000000
      0000000000000000000000000000000000000000000000000000007B00007B7B
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000BDBDBD00FFFFFF00FFFFFF00FFFFFF00BDBDBD00000000000000
      00007B7B7B007B7B7B00000000000000000000000000BDB5AD00B5ADA500B5B5
      AD00ADADA500A59CA5009C9C9400949494009494940094948C008C8484008C84
      7B00737373006B7B6B006B6363000000000063636300D6DEDE00D6D6D600C6BD
      C600BDBDBD00C6BDC600D6DEDE007B8484001018100031313100737B7300ADAD
      AD00000000000000000000000000000000000000000000000000007B000000FF
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000BDBD
      BD00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDBD
      BD00000000007B7B7B007B7B7B000000000000000000EFEFE700ADADAD00C6B5
      B500C6BDBD00C6B5BD00C6B5B500BDB5B500BDB5B500B5ADAD00B5ADAD00B5AD
      AD00AD9C9C00B5B5AD00A5A5A50000000000736B73008C8C8C00BDC6C600CEC6
      C600BDC6C600B5BDC600B5BDBD00DEDEDE008C9494001818180031313100737B
      7300ADADAD000000000000000000000000000000000000000000007B000000FF
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000007B7B7B00FFFFFF00FFFF
      FF00FFFFFF00FF000000FF000000FF000000FF000000FF000000FFFFFF00FFFF
      FF00BDBDBD00000000007B7B7B000000000000000000F7F7EF00423939004A18
      2900391818003110180031181000311018003118180052293100522931005231
      31004A212900846B6B00ADADAD0000000000000000008484840084848400C6CE
      CE00C6C6C600C6C6C600C6BDBD0084848400B5BDBD0084848400101010003131
      31006B736B00ADADAD0000000000000000000000000000000000007B0000BDBD
      BD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000007B7B7B00BDBDBD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF007B7B7B00FF000000FF000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00BDBDBD00000000007B7B7B0000000000F7FFF700524A4A003910
      21009C949400C6C6C600BDBDBD00C6C6C6009C9C9C004A2931005A3139005A31
      42004A21310084636B00B5B5AD00000000000000000000000000848484008484
      8C00C6C6CE008C8C840094949400D6DEDE00A5ADAD00B5B5BD00848C8C001010
      100039393900737B7300ADADAD00000000000000000000000000007B0000FFFF
      FF007B7B00000000000000000000000000000000000000000000007B00000000
      0000000000000000000000000000000000007B7B7B00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF007B7B7B00FF000000FF000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00000000007B7B7B0000000000F7FFF7005A4A4A003110
      1800CECECE00FFFFFF00FFFFFF00FFFFFF00D6D6DE004A3139005A4242004A31
      3100523131007B6B6300BDB5B500000000000000000000000000000000008484
      84007B737B00D6DEDE00ADADB500A5A5A500ADADB5008C8C8C00ADADAD008C8C
      8C001010100031313100737B730000000000000000000000000000000000007B
      0000BDBDBD007B7B0000000000000000000000000000000000007B7B0000007B
      0000000000000000000000000000000000007B7B7B00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF007B7B7B00FF000000FF000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00000000007B7B7B0000000000F7FFF700524A4A003918
      2100C6BDC600FFFFFF00F7F7F700FFFFFF00C6C6C6007B7B7B00ADADB5004231
      3900634A4A007B737300BDB5B500000000000000000000000000000000000000
      00008484840084848C00B5B5BD00949494009C9C9C00CECECE008C8C8C00A5A5
      AD00848C8C00181818002929290000000000000000000000000000000000007B
      0000FFFFFF00BDBDBD0000FF0000007B0000007B00007B7B00007B7B00007B7B
      0000007B00000000000000000000000000007B7B7B00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF007B7B7B00FF000000FF000000FF000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00000000007B7B7B0000000000FFFFF700524A4A004218
      2100D6CED600FFFFFF00FFFFFF00FFFFFF00D6D6D6008C848C00CEC6CE005239
      4200634A4A007B736B00C6BDB500000000000000000000000000000000000000
      000000000000848484008C8C8C00C6C6C6008C8C8C009C9C9C00C6BDC600A5A5
      A500BDC6C600424A4A0031313100000000000000000000000000000000000000
      0000007B0000FFFFFF00FFFFFF00BDBDBD0000FF000000FF000000FF000000FF
      00007B7B0000007B000000000000000000007B7B7B00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00BDBDBD00000000000000000000000000F7FFF700524A4A004A29
      2900424239003942390052525A004A4A4A0029292900636363008C8C8C004229
      31005A4A4A0073736B00C6C6C600000000000000000000000000000000000000
      000000000000000000007B7B7B008C8C8C00C6C6C600A5A5A500B5B5B500949C
      94004A4A4A007B7B7B0000000000000000000000000000000000000000000000
      000000000000007B0000007B0000FFFFFF00FFFFFF00FFFFFF00BDBDBD0000FF
      000000FF0000000000000000000000000000000000007B7B7B00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF007B7B7B00FF000000FF000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00000000007B7B7B000000000000000000F7FFF700524A4A005A31
      3900523131004A2931005A3131004A2929001008080039292900312929004229
      29006B5A5A007B7B7300CEC6C600000000000000000000000000000000000000
      0000000000000000000000000000848484008C8C8C009C9C9C004A4A4A006B6B
      6B00B5B5B5000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000007B0000007B0000007B0000FFFFFF00BDBD
      BD0000000000000000000000000000000000000000007B7B7B00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FF000000FF000000FF000000FFFFFF00FFFFFF00FFFF
      FF00BDBDBD0000000000000000000000000000000000FFFFF700423939003110
      180042292900422929004A292900422929003921290039182100392129003918
      2100423131005A5A5200CECEC600000000000000000000000000000000000000
      000000000000000000000000000000000000848484006B6B6B00B5B5B5000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000007B0000FFFFFF000000
      00000000000000000000000000000000000000000000000000007B7B7B007B7B
      7B00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      00000000000000000000000000000000000000000000F7F7EF00C6C6B500B5AD
      AD00B5B5A500B5ADA500B5B5A500B5ADA500B5ADA500B5ADA500ADAD9C00A5A5
      9C00A59C9400A5A59C00CEC6BD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000007B0000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B000000
      00000000000000000000000000000000000000000000CEF7EF00D6FFFF00DEFF
      FF00DEFFFF00DEFFFF00DEFFFF00DEFFFF00DEFFFF00DEFFFF00DEFFFF00D6FF
      F700D6FFF700CEF7EF00C6E7DE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000007B0000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000EFE8E000D5C6BD00CBBCB500CBBCB500D5C6BD00EFE8E0000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000F0E8
      E4009B8BB3007B7CE300ADB3FF00DEE3FF00E1E5FF00AFB5FF007A7BE4009989
      B200F0E8E300000000000000000000000000FFFFFF00315A3100005A0000006B
      0000006B0000006B0000006B000000630000006B00000073000000730000006B
      0000006B00000063000029522900FFFFFF00FFFFFF008494DE000829B5001031
      B5001031B5001031B5001031B5001031B5000831BD000831BD000031BD000029
      BD000029BD000021B5007B8CCE00FFFFFF000000000000000000000000000000
      00007B7B7B00BDBDBD007B7B7B00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD0000000000000000000000000000000000E1D3D000504D
      C3003A48FF007880FF00B5B8FF00E2E3FF00E4E5FF00B7BBFF007880FF003543
      FC004A46BD00E1D3D0000000000000000000FFFFFF00007B00000094000000A5
      000000A5000000A5000000A50000638C6300638C6300009C000000A5000000A5
      0000009C0000009C000000630000FFFFFF00FFFFFF000831D6001842D600214A
      D600294AD600294AD600294AD600214ADE00214ADE00184ADE001042DE000842
      DE000039DE000031D6000021B500FFFFFF000000000000000000000000007B7B
      7B00FFFFFF00FFFFFF00FFFFFF007B7B7B00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00BDBDBD000000000000000000F0E8E5004540BA00212E
      E1003139E300575FFC00A2A6FF00D0D2FF00D0D2FF00A2A7FF00575EFC002C34
      DE001825D7003D38B200EFE6E30000000000FFFFFF000084000000A5000000A5
      000000A5000000A5000000A50000FFFFFF00FFFFFF0000A5000000A5000000B5
      000000B5000000A5000000730000FFFFFF00FFFFFF001039DE00294ADE003152
      DE004263E7007B94EF00DEE7F700FFFFFF00FFFFFF00DEE7F7006B94EF00084A
      E7000042E7000031DE000029BD00FFFFFF000000000000000000000000007B7B
      7B00FFFFFF00FFFFFF00FFFFFF00FFFFFF007B7B7B007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B00000000008572A6000E1CD1001A22
      CB002932DA00A2A6F700FCFCFF000000000000000000FCFCFF00A0A4F700242C
      D400141CC4000312C700806CA20000000000FFFFFF000094000000A5000000A5
      0000FFFFFF00BDBDBD0000940000FFFFFF00FFFFFF0000A50000BDBDBD00DEFF
      E70000B5000000A50000006B0000FFFFFF00FFFFFF001842DE00315ADE003963
      E7009CB5EF00FFFFFF00B5C6F7006B8CEF006B8CEF00B5CEF700FFFFFF0094AD
      F7000842E7000039DE000029BD00FFFFFF000000000000000000000000007B7B
      7B00FFFFFF00007B7B00FFFFFF00FFFFFF00FFFFFF00BDBDBD00BDBDBD00FFFF
      FF00BDBDBD00000000000000000000000000EBE0E0001719B000050FBA000E16
      C200A5A8EC0000000000B3B6F3006C72EF006C72EE00B2B5F20000000000A1A4
      E9000810BD000009B0000F119F00EAE0DF00FFFFFF0000A5000000A5000000A5
      0000BDBDBD00FFFFFF0000A5000000A5000000A5000000A50000FFFFFF00BDBD
      BD0000B5000000A50000006B0000FFFFFF00FFFFFF00294ADE00395AE700849C
      EF00FFFFFF007B94EF004263E7003963E7003163E700295AE7006B94EF00FFFF
      FF00638CEF000842DE000031BD00FFFFFF000000000000000000000000007B7B
      7B00FFFFFF00FFFFFF00007B7B00007B7B00007B7B00FFFFFF00BDBDBD00BDBD
      BD00BDBDBD00000000000000000000000000BDA8B9000008A2000002A4003C42
      C800000000009EA2EA00151ED0001E26D5001D26D400131CCE009EA1E8000000
      0000373EC3000001950000058500BBA6B500FFFFFF0000A5000000A5000000A5
      000000A5000000A5000000A50000008400000084000000A5000000A50000009C
      000000A50000009C000000730000FFFFFF00FFFFFF003152DE004263E700E7EF
      FF00B5C6F7004A6BE700426BE700FFFFFF00FFFFFF00295AE7002152E700B5C6
      F700D6E7F7001042DE000831BD00FFFFFF000000000000000000000000007B7B
      7B00FFFFFF00FFFFFF00FFFFFF00007B7B0000FFFF0000000000FFFFFF00BDBD
      BD00BDBDBD000000000000000000000000009C85A8000006820000008C007478
      D300000000003A41CF00131BC8001C24CC001B23CB001119C6003940CD000000
      00007276D1000000880000057B009B84A400FFFFFF0000A500008CB58C00FFFF
      FF00FFFFFF0000A500000084000000A5000000A500000084000000A50000FFFF
      FF00FFFFFF00638C6300006B0000FFFFFF00FFFFFF00395AE7004A6BE700FFFF
      FF007B94EF004A6BE7004263E700FFFFFF00FFFFFF002952E7001852E7006384
      EF00FFFFFF00184ADE001039BD00FFFFFF000000000000000000000000007B7B
      7B00FFFFFF00FFFFFF00FFFFFF00FFFFFF007B000000FF00000000000000FFFF
      FF00BDBDBD000000000000000000000000009B84AA000009A100000099007075
      D300000000003940CB000C15C300272FCD00272ECD000911C000393FC9000000
      00006E72CD00000095000008A4009A82A800FFFFFF0000A500008CB58C00FFFF
      FF00FFFFFF0000A500000084000000A5000000A500000084000000A50000FFFF
      FF00FFFFFF00638C6300006B0000FFFFFF00FFFFFF004263E7005273E700FFFF
      FF007B94EF004A6BE7004263E700FFFFFF00FFFFFF002952E700214AE7006384
      EF00FFFFFF00214ADE001839BD00FFFFFF000000000000000000000000007B7B
      7B00FFFFFF0000000000FFFFFF00000000007B7B7B007B000000FF0000000000
      0000BDBDBD00000000000000000000000000BBA4BA00020FBC000002A9003037
      BD00000000009B9FE7001720D400C4C6F500C1C3F5001A22D300AAADE900FEFE
      FD002C32BB000002AA00000CB800B9A2B800FFFFFF0000A5000000A5000000A5
      000000A5000000A5000000A50000008400000084000000A5000000A500000084
      00000094000000A50000006B0000FFFFFF00FFFFFF004A6BE7005A7BE700EFEF
      FF00B5C6F7004A6BE7004263E700FFFFFF00FFFFFF002952DE00214ADE00ADBD
      F700DEE7F700214ADE001839BD00FFFFFF000000000000000000000000007B7B
      7B00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007B000000FF00
      000000000000000000000000000000000000E7DBDF00191CB600050FBA000008
      B400A1A5E700000000008E93F800DCDEFF00DEDFFF00B5B8FA00000000008C90
      E1000006B4000610BA001619B300E6DADE00FFFFFF0000A50000739C730000A5
      0000BDBDBD00FFFFFF0000A5000000A5000000A5000000A50000FFFFFF00BDBD
      BD000094000000A50000006B0000FFFFFF00FFFFFF004A6BE7006B84E70094A5
      EF00FFFFFF007B94EF004A63E700395AE700315ADE002952DE006B84E700FFFF
      FF006B8CEF00294ADE001842BD00FFFFFF000000000000000000000000007B7B
      7B00FFFFFF000000000000000000FFFFFF0000000000FFFFFF007B7B7B007B00
      0000FF000000000000000000000000000000000000007C65A7000D1CCE00121A
      C200333BDF00A8ACFE009FA3FF00E5E6FF00E7E7FF00B6B9FF009A9EFC002932
      DD00121AC1000B1BCC007861A50000000000FFFFFF0000A5000000A5000000A5
      0000FFFFFF00BDBDBD0000A50000FFFFFF00FFFFFF0000840000BDBDBD00FFFF
      FF0000A5000000A50000006B0000FFFFFF00FFFFFF005A73E700738CEF006B84
      E700A5B5EF00FFFFFF00ADBDF7006B84E7006384E700ADBDF700FFFFFF0094A5
      EF002952DE002952D6001842BD00FFFFFF0000000000000000007B7B7B007B7B
      7B00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF007B000000FF000000000000000000000000000000EADEE1003933B8002230
      DE004149F2006269FF00969BFF00F3F4FF00F2F2FF009499FF00676EFF00464E
      F500222FDF003430B600E9DEE10000000000FFFFFF0000A5000000A5000000A5
      000000A5000000A5000000A50000FFFFFF00FFFFFF0000A5000000A5000000A5
      000000A5000000A50000006B0000FFFFFF00FFFFFF006384E7008C9CEF007B94
      EF006B84E70094A5EF00EFEFFF00FFFFFF00FFFFFF00E7EFFF00849CEF003963
      E700315ADE002952DE001839BD00FFFFFF00000000007B7B7B00FFFFFF007B7B
      7B00FFFFFF0000000000FFFFFF000000000000000000FFFFFF0000000000FFFF
      FF00BDBDBD007B000000FF000000000000000000000000000000D7C5CD004843
      C800505FFF00838AFF00AFB3FF00D8DAFF00D7DAFF00B0B3FF008890FF005866
      FF004844CA00D6C4CC000000000000000000FFFFFF00739C730000A5000000A5
      000000A5000000A5000000A5000094BD94008CB58C0000A5000000A5000000A5
      000000A5000000A5000000630000FFFFFF00FFFFFF00738CEF009CADEF008C9C
      EF00738CEF006B84E7006384E700637BE7005A7BE7005A73E7005273E7004A6B
      E7003963E7002952D6001031B500FFFFFF007B7B7B00FFFFFF00FFFFFF007B7B
      7B00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00BDBDBD00000000007B0000007B000000000000000000000000000000E8DC
      DF008C76B5007879E800A3ACFF00C1CAFF00C2CAFF00A6AFFF007C7EE9008D78
      B500E8DCDF00000000000000000000000000FFFFFF007BA57B0000A5000000A5
      000000A5000000A5000000A5000000A5000000A5000000A5000000A5000000A5
      000000A5000000A50000315A3100FFFFFF00FFFFFF00ADBDF700738CEF00637B
      E7005273E700526BE7004A6BE7004263E7004263E7004263E700395ADE00315A
      DE002952DE001842D600849CDE00FFFFFF007B7B7B00FFFFFF007B7B7B00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDBD
      BD00000000000000000000000000000000000000000000000000000000000000
      000000000000E5D8DD00C1AABC00B299B600B299B600C1A9BC00E5D8DD000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0000000000000000007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B
      7B0000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000A00000000100010000000000000500000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000E000F1FF00000000E000F0FF00000000
      C000F00F00000000C000C00700000000C000C003000000008000800100000000
      8000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008001000000000000C00100000000
      E007E00700000000FFFFF80F00000000800080008000FFFF000000000000FE3F
      000000000000FC1F000000000000FC1F000000000000F83F000000000000E043
      000000000000C00300000000000080030000000000008007000000000000801F
      00000000000080030000000000008001000000000000C001000000000000C003
      000000000000C0FF000080000000FFFFF8F1FC3FC7E3C3FFF8F1FC3F83C1C03F
      F801F00F0180000FF000E0070000000F0000C003000000000000C00380010000
      0000C003C003C0000000C003E007C0000000C003C003C0000000C0038001F003
      0000C0030000F0070000E3C70000E0030000E3C70180E0030000E3C783C1F003
      0000E3C7C7E3F8030000E3C7E7F3FF87F00FE007E0038001E007E00FE0010FF0
      C003F00FF00007E08001E007E00083C10000C003C000C1810240C003C000E003
      0240C003C000F0070240C003C001F81F0200C003C003FC1F0200C003C003FC01
      0200C003C003F9010000C003C003E3008001E187E187C700C003F3CFF3CF8F00
      E007F00FF00F1FA0F00FF00FF00F1F83FFFFFFFFFF01F81F00000000F000E007
      00000000E000C00300000000C000800100000000800080010000000000000000
      0000200000000000000000000000002000000000000000200000000000000000
      000000008001000000000000C003800100000000C003800100000000E007C003
      0000FFFFF81FE0070000FFFFFC3FF81FFFFFFFFFFFFFF81FFFFFFFFFFFFFF00F
      FFFFFFFFFFFFE007D57FF8F9FFFFC003FF3FB879BFFF8001FF1F98739FEF0000
      FF0F8C238FAB0000FF0F840787C70000FF87820F83010000FF87860F87C70000
      FFC388078FAB8001FFC391839FEFC003FFE3BFC1BFFFC003FFE7FFF3FFFFE007
      FFFFFFFFFFFFF81FFFFFFFFFFFFFFC3FFFFFC003C0FFFFFF7FFFDFFBD007FFFF
      0001C003800080030001000080007FFD00010000800040050001000080004005
      0001000080004005000100008000400500010004A00040050001000020004005
      00018001200040050001C813000040050001C813600440050001C81300047FFD
      0FF1CFF3E3FC80030001C003F000FFFFFF9FE003E0FFFFFFFF1FF007C07FF1FF
      FE1FE003803FE3FFF80F8001001FC7FFE0038001000FC7FFC00180010007C7BF
      800180018003C79F00008001C001C38F00008001E001E00700008001F001E003
      00008001F801F00100018001FC03F80380018001FE07FE0780038001FF1FFF8F
      C0078001FFFFFF9FF01F8001FFFFFFBFF81F80018001F803E00700000000F001
      C00300000000E000800100000000E000818100000000E003042000000000E003
      081000000000E003081000000000E003081000000000E003080000000000E003
      042000000000E003800100000000C0018001000000008000C003000000000000
      E007000000000007F81F80018001800F00000000000000000000000000000000
      000000000000}
  end
  object ImageList32x32: TImageList
    Height = 24
    Width = 24
    Left = 344
    Top = 272
    Bitmap = {
      494C010105000900040018001800FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      000000000000360000002800000060000000480000000100200000000000006C
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000BDC6
      E700BDBDE700C6BDDE00C6BDE700C6C6E700C6C6E700C6BDE700C6C6E700C6C6
      E700C6C6E700C6C6E700C6C6E700C6C6E700C6C6E700C6C6E700C6C6E700C6C6
      E700BDC6E700C6BDDE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000BDBDDE00425AD6002942
      CE003142CE002942CE002942CE002942CE002942CE002942CE002942CE002942
      CE002942CE002942CE002942CE002942CE002942CE002942CE002942CE002142
      CE002942CE00294AC6009CBDE700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000425AE7001842DE00395A
      F700395AE700395AE700395AE700395AE7004263E7004263E7004263EF004A6B
      F7004A6BE7004A6BF7004A6BF7004A6BF7004263F7004263F7004263F700395A
      F7003152EF002142D6002142C600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C6D6F700314AEF003952F7003952
      F7004A5AF7004A5AF7004A63FF005263FF005263FF005263FF005263FF00526B
      FF004A6BFF00526BFF005A73FF006384FF006384FF00637BFF005273FF004A6B
      F7004263F700395AEF001031CE00ADBDE7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C6CEFF003952F7004252FF004A5A
      FF005263FF005A6BFF005A6BFF00526BFF00526BFF007B94FF00A5B5FF00B5BD
      FF00B5C6FF00ADBDFF0094ADFF00738CFF006384FF006384FF006384FF005273
      F7004A6BF700425AFF001839D600ADB5E7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CECEFF00394AF700425AFF005263
      FF005263FF005A6BFF005A6BFF008494FF00D6DEFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F7FFFF00EFEFFF00A5BDF7006B84FF006B84FF006384
      FF005273FF00425AFF001839D600ADB5E7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CECEFF003952F7004A5AFF005A6B
      FF006373FF005A6BFF008CA5F700F7F7FF00F7FFFF00BDC6F7008494F7007B94
      FF008494FF008C9CFF00A5C6FF00E7EFFF00FFFFFF00BDCEFF006B84FF006384
      FF005A7BFF00425AFF001839D600ADB5E7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C6CEFF004252FF005263FF005A73
      FF005A73FF008494FF00F7FFFF00E7E7FF007B94F700637BFF007B8CFF007384
      FF008494FF007B8CFF007B8CFF00849CF700C6E7FF00FFFFFF00A5BDF7005A84
      FF005A7BFF00425AFF001839D600ADB5E7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C6CEFF004252FF00526BFF006373
      FF006373FF00DEDEFF00F7F7FF007B8CF7006373FF00738CFF00738CFF00E7E7
      FF00EFF7FF0094A5FF008494FF007BA5EF007B9CF700D6DEF700FFFFFF00738C
      FF005A7BFF004A5AFF001839D600ADB5E7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C6CEFF00425AFF006373FF006373
      FF008494FF00F7FFFF00B5BDFF006373FF007384FF007384FF00738CFF00F7F7
      FF00FFFFFF009CADFF007384FF007B94FF007384FF0094A5F700FFFFFF00A5B5
      FF005A73FF004A5AFF001839D600ADB5E7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CECEFF004A63FF006B7BFF005A6B
      FF00A5B5FF00FFFFFF007B8CFF007384FF007384FF007384FF00738CFF00F7F7
      FF00FFFFFF008C9CFF006B84FF00738CFF006B84FF006B8CF700E7EFFF00D6E7
      FF005273FF004A5AFF001839D600ADB5E7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CECEFF005263FF006B7BFF00637B
      FF00BDC6FF00FFFFFF007384FF006B7BFF00637BFF006B7BFF00738CFF00F7F7
      FF00FFFFFF0094A5FF005A7BFF006384FF00638CFF00526BFF00D6D6FF00E7EF
      FF00526BFF004A63FF001839D600ADB5E7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CECEFF005263FF006B84FF00637B
      FF00BDC6FF00FFFFFF007384FF007384FF006B7BFF007384FF007384FF00F7F7
      FF00FFFFFF008C9CFF005A7BFF006384FF006384FF00526BFF00D6DEFF00E7E7
      FF00526BFF004A63FF001839D600ADB5E7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CECEFF00526BFF00738CFF00637B
      FF00B5C6FF00FFFFFF007B8CFF006B84FF006B84FF006B7BFF006B7BFF00F7F7
      FF00FFFFFF008494FF006373FF00637BFF005A73FF00526BFF00D6DEFF00DEE7
      FF005263FF004A63FF001839D600ADB5E7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6FF005A6BFF007384FF007384
      FF009CB5FF00FFFFFF00A5BDF7006B7BFF007384FF006B7BFF006B7BFF00F7F7
      FF00FFFFFF007B8CFF00526BFF005A73FF005263FF006B7BFF00F7F7FF00ADC6
      FF004A5AFF004A5AFF001839D600ADB5E7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6FF005A73FF007B8CFF008C9C
      F7007B94FF00EFEFFF00E7EFFF00738CF7006B7BFF006B7BFF006B7BFF00F7F7
      FF00FFFFFF008494FF005263FF00526BFF004A5AFF00B5BDFF00FFFFFF006B7B
      FF005263FF00425AFF001839D600ADB5E7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CECEFF006373FF00849CF700849C
      F7008494FF00ADBDF700FFFFFF00C6CEFF007384F7006373FF006B7BFF007384
      FF007384FF006373FF004A5AFF004A5AFF008C9CFF00FFFFFF00B5C6FF004A63
      FF005263FF00425AFF001839D600ADB5E7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CECEFF006373FF008494F700949C
      FF008C9CFF007B94FF00BDD6FF00FFFFFF00D6E7F7008C9CFF006B7BFF00526B
      FF00425AFF00526BFF006B84FF00B5BDFF00FFFFFF00CED6F700526BFF004A5A
      FF005263FF00425AFF001839D600ADB5E7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6FF00637BFF0094A5F7009CAD
      FF0094A5FF008C9CF7007B94FF00B5C6F700FFFFF700FFFFFF00E7E7FF00D6DE
      FF00D6DEFF00DEDEFF00F7F7FF00FFFFFF00BDC6FF005A6BFF005263FF005263
      FF005263FF00425AFF001839D600ADB5E7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6FF007384FF009CADF7009CAD
      FF00A5B5F7009CADFF008C9CFF008494F7008C9CF700ADBDFF00DEE7FF00E7EF
      FF00E7EFFF00E7EFF700BDCEFF007B8CFF006373FF006373FF005A6BFF005A6B
      FF005263FF00425AFF001839D600ADB5E7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CED6FF007B8CFF00A5B5F700ADBD
      F700A5B5F7009CADFF009CADFF008C9CFF008494F7007B8CFF007B8CFF00738C
      FF007384FF006B7BFF006B7BFF007384FF007384FF006B7BFF006B7BFF005A6B
      FF005263FF004A63FF001831C600ADB5E7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000007384FF009CADF700ADBD
      F700A5ADFF0094A5F7008CA5FF008C9CFF008C9CF7008C9CFF008494FF007B94
      FF008494FF007B8CFF007B8CFF007B8CFF007384FF006B7BFF00637BFF006373
      FF005263FF00425AEF001831C600B5B5DE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000BDDEFF00738CFF007384
      FF006B7BFF00637BFF00526BFF005A6BFF005A6BFF005263FF005263FF004A63
      FF004A5AFF004A63FF004A5AFF00425AFF00425AFF004252FF003952FF00394A
      FF002942FF002139EF008CBDEF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000BDC6
      FF00BDC6FF00BDC6FF00BDC6FF00BDC6FF00BDC6FF00BDC6FF00BDC6FF00BDC6
      FF00BDC6FF00BDC6FF00BDC6FF00BDC6FF00BDC6FF00BDC6FF00B5BDFF00B5BD
      FF00B5BDFF00BDBDEF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FEFEFE00FEFEFE00FEFEFE00000000000000
      00000000000000000000FEFEFE00FEFEFE00FEFEFE0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FEFEFE00FEFEFE00FEFEFE00000000000000
      00000000000000000000FEFEFE00CFCFD30061628C0061618C007F7F95000000
      0000000000000000000000000000000000000000000000000000B5B5AD00B5CE
      B500BDCEBD00BDCEBD00BDCEBD00BDCEBD00BDCEBD00BDCEBD00BDCEBD00B5CE
      B500BDCEBD00BDCEBD00BDCEBD00B5CEB500B5CEB500B5CEB500BDCEBD00B5CE
      B500BDCEBD00C6DEBD0000000000000000000000000000000000000000000000
      000000000000F6F6F600ECECEC00F6F6F600F8F8F800FBFBFB00FDFDFD00FDFD
      FD00FDFDFD00FDFDFD00FBFBFB00F7F7F700F8F8F800E9E9E900FAFAFA000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F6F6F600ECECEC00F6F6F600F8F8F800FBFBFB00FDFDFD00FDFD
      FD00FDFDFD00BBBBC200101774002B2FD3008386FF008689FF00585DFF000C13
      7700AEAEB600000000000000000000000000000000006B846B00428442000063
      0000086B0800086B0800106B1000106B1000106B1000106B1000106B1000086B
      0800106B1000086B0800086B0800006B0000006B0000006B0000006B0000006B
      00000063000018731800639C6300000000000000000000000000000000000000
      00000000000000000000DEDEDE00CDCDCD00AAAAA900B0B0B000EDEDED00D2D1
      D200DAD8DA00D5D5D500ADADAC00B0B0B00086858500F3F3F300000000000000
      00000000000000000000000000000000000000000000D6DBDD00D0D5D600C6CB
      CD00ACB2B600A1AAAC009BA3A6009AA1A200979EA200989FA200989FA1009AA0
      A3009AA0A300989FA100989DA10098A0A2009BA2A7009AA4A700A0A9AD00B6BD
      C100C3CACC00CCD1D300EFEFEF00000000000000000000000000000000000000
      00000000000000000000DEDEDE00CDCDCD00AAAAA900B0B0B000EDEDED00D2D1
      D200454974000306FF000000D0000E14D4001C29D3001B29D900202BEB000000
      E2000002FF00181DF4000000000000000000ADBDA5003994390000630000107B
      1000187B18002184210021842100218421002184210021842100188418000884
      080008840800108C100010941000088C0800088C0800088C0800088C0800008C
      000000840000006300000873080094B594000000000000000000000000000000
      00000000000000000000000000009C9C9A00D0D0D000FBFBFB00FEFEFE00F1F0
      F100F5F3F500FCFCFD00FBFBFB00CACACA00A9A7A70000000000000000000000
      000000000000000000000000000000000000E0EAEF001DAADA001EA8D4001BA7
      D50018A9D60018A5D70018A8D80015A7D60013A7D80017A7D80015A9D80015A8
      D80012AAD90013AADB0014A6DB000D9FD000129FCF0017A3D5001AA8D4001AA6
      D2001AA7D2001DA6D000309BBE00C7D8DE000000000000000000000000000000
      00000000000000000000000000009C9C9A00D0D0D000FBFBFB00FEFEFE00A9AA
      B8001E23D1000000AA00212FCA005362D300A9A7A70000000000FEFEFE003441
      B2000B0EC9000000E000A0A1AE0000000000BDE7BD00007B0000188C1800188C
      1800218C21002994290031943100299429002194210029942900219421004AAD
      4A0052AD520029A52900189C180010A5100010A5100008A50800089C0800009C
      000000940000088C0800005A0000A5CEA5000000000000000000000000000000
      00000000000000000000A0A09E00F5F5F500CFCFCF00FCFCFC00F8F8F800FBFB
      FB00FBFBFB00FBFBFB00FBFBFB00D2D2D200B9B9B900ADABAB00000000000000
      000000000000000000000000000000000000B2EBFE005CCEF4005DCEF4005ECD
      F60060CEF5005ECFF7005ECFF7005FD2F7005DCFF7005ECEF80062CFF8005ECC
      F8006AE1FB0083F7FD008AF7FE0088F9FC0048BAD70030A2C3003AABCE0056CC
      E50059CBE3005FCCE50066DAEE00A2ECF8000000000000000000000000000000
      00000000000000000000A0A09E00F5F5F500CFCFCF00FCFCFC00F8F8F8002027
      85000F11E6001926AF000018B300001CDC00B9B9B900ADABAB0000000000CDCE
      DB00344199000001A1000F167F0000000000B5DEB500088C0800188C18002194
      210029942900319C3100319C3100399C3900399C3900319C310031A53100FFFF
      FF00FFFFFF005ABD5A0010AD100021AD210018B5180008B5080008B5080000A5
      0000009C000000940000006300009CBD9C000000000000000000000000000000
      0000D4D3D200B2B2B100F7F7F700F2F2F200F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F5F5F500F5F5F500F6F6F600FCFCFC00F9F9F900B3B3B2000000
      000000000000000000000000000000000000B7EAF9005CCDF1005CCDF1005CCD
      F1005CCDF1005CCDF1005CCDF1005CCDF1005CCDF1005CCDF1005CCDF1005CCD
      F10059CCF10061D1F40068D8F60071E2F90080F1FF008DFDFF0094FDFF0041B2
      D40039AACC004CBFDB0059CBE2009CE0ED000000000000000000000000000000
      0000D4D3D200B2B2B100F7F7F700F2F2F200F3F3F300F3F3F3009CA0B9001618
      C50000005100F5F5F500364887000B219E00031EC600313F9400B3B3B2000000
      0000FDFDFE001E2B55000E10AF008E92AB00BDDEBD0010841000219421002994
      2900319C3100399C39004AA54A00399C3900399C390039A5390031A53100EFF7
      EF00FFFFFF005ABD5A0018AD180021AD210018A5180021B5210008B5080008B5
      080000A500000094000000630000A5C69C000000000000000000000000000000
      0000AAA9A800C9C6C900C8C6C600F1F1F100F1F1F100F2F2F100F2F2F100F1F1
      F100F1F1F100F0F0F000B6B6B600F1F1F100F8F8F800E7E6E700DEDEDE000000
      000000000000000000000000000000000000BAEAF9005FCFF1005FCFF1005FCF
      F1005FCFF1005FCFF1005FCFF1005FCFF1005FCFF1005FCFF1005FCFF1005FCF
      F1005FCFF1005ACDF00061CFF00066D6F50075E4F9007CEDFC0085F5FF0094FD
      FF005AC9E2003CAACB0056C8E20099DFEE000000000000000000000000000000
      0000AAA9A800C9C6C900C8C6C600F1F1F100F1F1F100F2F2F1006C719C000E10
      9E0000003300F0F0F000B6B6B6001D31A3000018BB000824D20028366C000000
      0000000000002C386300090998006A70A000BDDEBD00108C1000299C2900399C
      3900399C390052A55200FFFFFF00B5D6B500319C3100399C390042AD4200EFF7
      EF00FFFFFF005ABD5A0021AD210010AD100063C66300FFFFFF005ACE5A0000AD
      000008AD0800089C0800006300009CC69C000000000000000000000000000000
      0000B1AFAF00F0F0F000EDEDED00EEEEEE00EEEEEE00F3F3F000C6C6E300F5F5
      F100F3F3F30089898900F5F5F500F0F0F000F0F0F000F7F7F800FCFCFC00EAEA
      EA0000000000000000000000000000000000BAEBF90061D1F20061D1F20061D1
      F20061D0F20061CFF20061D0F20061D1F20061D1F20061D2F20061D1F20061D1
      F20061D1F20061D1F20061D0F20060CEF0006BDCF60074E3F8007AE9FB008CFB
      FF008FFBFD003DB0D00053C7E20096DEEB000000000000000000000000000000
      0000B1AFAF00F0F0F000EDEDED00EEEEEE00EEEEEE00F3F3F000575D9C001010
      AF000100730089898900F5F5F500F0F0F0000B27C2000018C5000D29CF00EAEA
      EA0000000000334171000909BD00686FAA00BDDEBD00188C180029942900399C
      39004AA54A0042A54200B5D6B500FFFFFF00ADD6AD00319C310042AD4200F7FF
      F700FFFFFF0063C6630010AD100063C66300FFFFFF00CEEFCE0021B5210008B5
      080008A5080010941000006300009CC69C000000000000000000000000000000
      0000E8E8E800F0F0F000E9E9E900E9E9E900E9E9E900E9E9E900E7E7EC006C6B
      B50091918D00F3F3F100EDEDEB00ECECEB00EBEBE900ECECEC00F8F8F800BDBD
      BC0000000000000000000000000000000000BCECFA0066D4F30066D4F30068D7
      F600598DD5005AA3DD0062CAEE006FF6FC006EF4FD0071EEFC0066D6F30065D1
      F10065CFF30066D1F20066D3F30066D4F30065D4F30063D2F30069D8F40077E4
      F80082EBFD0089F6FD0045B9D70090DAEB000000000000000000000000000000
      0000E8E8E800F0F0F000E9E9E900E9E9E900E9E9E900E9E9E900D0D2DE001F22
      EA000000D100666C9800EDEDEB00ECECEB00EBEBE900354AFC002240E800203E
      DC00646F6D00151FA500161AF100DCDDE300BDDEBD00218C2100399C3900429C
      42004AA54A004AA54A00429C4200ADD6AD00FFFFFF00ADD6AD003194310052BD
      520052B5520029A5290063BD6300FFFFFF00CEEFCE0018AD180008AD080018B5
      180008B50800109C100000630000A5C6A5000000000000000000000000000000
      0000C2C2C300DCDBDC00E8E8E800E7E7E700E7E7E700ECECE8009090DA005857
      7C00747385007574BF007574BF007574BF007B7AC300EDEDED00E4E4E400B8B7
      B60000000000000000000000000000000000BCEDF90068D6F30068D6F3006BD7
      F3005E94D800547FD1004D59C300464FBD005072C80057A2DE0070F0FC0078F8
      FD0077F9FD006BE6FD006BD6F30065D1EE0064CFED0068D2EF0067D6F2006DDB
      F40073E0F7008AF5FF0038A7CA0089D7E8000000000000000000000000000000
      0000C2C2C300DCDBDC00E8E8E800E7E7E700E7E7E700ECECE8009090DA00232C
      BC001412FF001C2AC5005F5EA2007574BF007B7AC300EDEDED003C50FC000007
      FF00555DFF000206FF001E25C20000000000BDDEBD0021942100429C42004AA5
      4A004AA54A004AA54A0052A5520042A54200ADD6AD0094C69400399C3900399C
      390031A5310029A5290052BD5200A5DEA50029AD290018A5180018AD180010AD
      1000109C10001894180000630000A5C6A5000000000000000000000000000000
      0000C9C9CA00E2E2E200E4E4E400E4E4E400E6E6E600E7E7E600D8D8E9008B8B
      8D00EDEDED00E2E2E600E4E4E600E4E4E600ECECEC00EBEBEB00E8E8E800B4B2
      B20000000000000000000000000000000000BDEEFA006BD8F4006BD8F4006BD8
      F40071EFFD006FF6FC0073F5FD0069CDEF0061A1E1005169C9003828AB003826
      AE004056BD0068D4F1007DF8FE007CF8FD0073F7FE006FE7FD006CD8F30069D4
      F1006AD4F3007AE6FA002EA4C70082CDE1000000000000000000000000000000
      0000C9C9CA00E2E2E200E4E4E400E4E4E400E6E6E600E7E7E600D8D8E9005B5E
      86005A5EFF003A3FFF002330A10072728900ECECEC00EBEBEB00E8E8E8007C7D
      FF001A1CFF003033FF009EA0BB0000000000BDE7BD00299C290042A542004AA5
      4A0052AD520052AD520052AD520052A55200399C3900399C3900429C420039A5
      390031AD310031AD310029A5290010A5100021AD210021AD210018AD180018A5
      1800189C1800189C180000630000A5C6A5000000000000000000000000000000
      0000BEBEBE00E7E7E800E3E3E300E1E1E100E1E1E100E1E1E100E4E4E4009191
      9100EBEBEB00E2E2E200E7E7E700E9E9E900E9E9E900EDEDED00E3E3E300D2D1
      D10000000000000000000000000000000000BFEEFB0070DCF50070DCF50074DE
      F50067BFEB0074E4F70070DCF50071DDF80071E5F8007CF8FE0071E4F90074ED
      FE007EFAFF008DFBFE007EF8FD0072D6F4004B5BC2003535B1002C28A9003F5E
      BD005AA4DC0072DEF50059C6E60079C2DA000000000000000000000000000000
      0000BEBEBE00E7E7E800E3E3E300E1E1E100E1E1E100E1E1E100E4E4E4009191
      9100EBEBEB008689FF00B6B7FF00ACAEFF00A7ABFF00A8AAFF00A9ACFF00B2B3
      FF008C8FFF003B41BD000000000000000000BDDEBD00319C3100399C390073BD
      7300F7F7F700EFF7EF00EFF7EF00EFF7EF0063B5630042A5420042A54200399C
      39003194310031A5310029AD2900299C2900CEE7CE00EFF7EF00E7F7E700EFF7
      EF008CC68C000894080000630000A5C6A5000000000000000000000000000000
      0000B3B3B300CFCECF00E3E3E300DEDEDE00DEDEDE00DEDEDE00E1E1E1009292
      9200E9E9E900E8E8E800E9E9E900E9E9E900ECECEC00DADADA00C6C6C600F0F0
      F00000000000000000000000000000000000BEF0FA0073DEF50073DDF50076E9
      F8005681CF0084FBFD007FF8FD0087F9FD0079F1FC005B9FDB0085F9FE0089FB
      FE0071D5F00071DCF20076E9F8007BF3FE0082FCFE0085FBFE0081F9FD0065B7
      E5004E82CF0069CFEE0071D9F20079C3DB000000000000000000000000000000
      0000B3B3B300CFCECF00E3E3E300DEDEDE00DEDEDE00DEDEDE00E1E1E1009292
      9200E9E9E9009B9BCA003D42D8009E9FFF00D5D6FF00D5D6FF00C7C8FF00444A
      DA00A4A4D600000000000000000000000000BDE7BD00299C290042A542007BBD
      7B00FFFFFF00FFFFFF00FFFFFF00FFFFFF0063B5630042A5420042A54200399C
      3900319C310031A5310031A5310021A52100EFF7EF00FFFFFF00FFFFFF00FFFF
      FF009CCE9C001094100000630000A5C6A5000000000000000000000000000000
      0000B9B9B800ABABAE00DDDDDE00DCDCDC00DDDDDD00DDDDDD00E3E3E3008B8B
      8B00E6E6E600E8E8E800E8E8E800E8E8E800E9E9EB00BCBCBC00AEAEAE000000
      000000000000000000000000000000000000BFF0FB0075DFF60075DDF6007CEF
      FB006090D80085F8FE00474ABC0072D7F6002E1B9F002310960011097F005E9F
      E1008DFDFF0085F8FE0067B8E7007BF4FD0088FCFD008CFCFF007BF1FD007CF5
      FC007EF6FE007BE7FB007AE3F9007DC4DE000000000000000000000000000000
      0000B9B9B800ABABAE00DDDDDE00DCDCDC00DDDDDD00DDDDDD00E3E3E3008B8B
      8B00E6E6E600E8E8E800E8E8E800AEAED3004046C4003437B7004C4CA9000000
      000000000000000000000000000000000000BDDEBD00319C310052A552005AAD
      5A007BBD7B007BBD7B007BBD7B0073BD7300429C4200399C3900429C4200399C
      3900319C3100319C3100299C2900109410004AAD4A004AB54A0042AD420052AD
      520039A53900218C210000630000A5C6A500000000000000000000000000C4C4
      C300C3C1BF00B5B5B300A3A3A300F7F7F700DCDCDD00DBDBDB00E7E7E700E8E8
      E800E8E8E900E9E9E900E4E4E400DBDBDB00BEBFBF009D9C9C00ADADAC00E2E2
      E100CDCDCC00000000000000000000000000C2F3FC0079E3F70077E1F7007FF8
      FD004D36B70075DCF40097FCFE008AF6FB004342BC0098FDFF00AAFFFF004F6D
      C7005D92D9007CF0FB00352DAF00A4FEFF001B149A004F76C90014118C007BEF
      FD0078E4F70079E3F70080E8FA0088D8EE00000000000000000000000000C4C4
      C300C3C1BF00B5B5B300A3A3A300F7F7F700DCDCDD00DBDBDB00E7E7E700E8E8
      E800E8E8E900E9E9E900E4E4E400DBDBDB00BEBFBF009D9C9C00ADADAC00E2E2
      E100CDCDCC00000000000000000000000000C6DEC600399C390052AD52005AAD
      5A005AAD5A004AA54A0052A55200399C39007BBD7B006BB56B00399C3900399C
      390031943100299C290042A5420063B56300108C100018941800109410001894
      1800189418002994290000630000A5C6A500000000000000000000000000B8B8
      B700DCDCDA00DAD9D800BAB9B700D5D5D600E9E9EB00DEDDDE00D3D2D300DADA
      DA00DBDBDB00D6D6D600D6D6D600B7B6B70091909100ADACAC00DADAD900EBEB
      E900BDBCBB00000000000000000000000000C3F3FC007CE5F7007CE4F7007FF2
      FA007DE6FA0087FBFD007DE9F90095FEFF005054BF00638ED600A1FCFF003922
      AA006FC6ED007FE9F8004B65C5009BFDFF00190F930086EAF7009CFAFE0083F1
      FA007CE7F5007CE5F70082E9F90099E5F600000000000000000000000000B8B8
      B700DCDCDA00DAD9D800BAB9B700D5D5D600E9E9EB00DEDDDE00D3D2D300DADA
      DA00DBDBDB00D6D6D600D6D6D600B7B6B70091909100ADACAC00DADAD900EBEB
      E900BDBCBB00000000000000000000000000C6DEC600399C390063B5630063B5
      63006BB56B0063B563004AA54A008CC68C00FFFFFF00C6DEC60029942900399C
      3900319C3100218C210073BD7300FFFFFF009CCE9C001094100029942900219C
      2100299C2900298C290000630000A5C6A500000000000000000000000000C9C9
      C900E2E2E100F0F0EE00FCFCFC009E9E9E00B5B3B500D8D8DA00DADADB00CACA
      CB00CBCBCC00CECECE00BFBFC000A09FA000CFCFCE00FCFCFC00F0EEEE00ECEC
      EB00C5C5C500000000000000000000000000C5F4FC007FE7F8007FE7F80081E8
      F90081F0FA007EE4FA0082EFFA0085FBFE0087FBFE004F48BD0035139C00483F
      B90086F6FD004D56BD0072D1EE00B0FEFF005483D0006EC2EA003F48B70087F5
      FE007FE7F8007FE7F80081E8F900A6F0FB00000000000000000000000000C9C9
      C900E2E2E100F0F0EE00FCFCFC009E9E9E00B5B3B500D8D8DA00DADADB00CACA
      CB00CBCBCC00CECECE00BFBFC000A09FA000CFCFCE00FCFCFC00F0EEEE00ECEC
      EB00C5C5C500000000000000000000000000C6DEC600429C420063B5630073BD
      730063B563005AAD5A008CC68C00FFFFFF00D6EFD6004AA54A0042A54200D6EF
      D600E7F7E7005AAD5A00218C2100A5CEA500FFFFFF009CCE9C00219421002994
      290029942900298C290000630000A5C6A5000000000000000000000000000000
      0000C2C2C200FCFCFC00FEFEFE00C9C9C800EDEDEC0090908F00C6C5C500BBBA
      B900BBBBBA00DFDEDE008D8D8C00EDEDED00F8F8F800FEFEFE00FCFCFC000000
      000000000000000000000000000000000000C5F6FC0084EBF90084EBF90084EB
      F90084EBF90084EBF90084EBF90084EAF90083E7F90083E8F90088F1FE0082E8
      F90086F6FD009DFEFF0090FCFE0091FBFE006193D6004B51C3005770C90085F4
      FC0084EBF90084EBF90085ECF900A9F1FB000000000000000000000000000000
      0000C2C2C200FCFCFC00FEFEFE00C9C9C800EDEDEC0090908F00C6C5C500BBBA
      B900BBBBBA00DFDEDE008D8D8C00EDEDED00F8F8F800FEFEFE00FCFCFC000000
      000000000000000000000000000000000000C6DEC60042A542006BB56B0073BD
      73006BB56B006BB56B00FFFFFF00DEEFDE0052AD520042A542004AA54A00F7FF
      F700FFFFFF0063B5630029942900218C2100A5CEA500FFFFFF0073BD7300188C
      1800319C3100298C290000630000A5C6A5000000000000000000000000000000
      000000000000C3C3C300CECECE00DAD8D700F1F1F1009A9A9A00000000000000
      0000000000000000000096969600EEEDED00E4E4E400CACACA00C5C5C5000000
      000000000000000000000000000000000000C4F6FC0086ECF90086ECF90086EC
      F90086ECF90086ECF90086ECF90086ECF90086ECF90086ECF90086ECF90086E9
      F90085EAF70083EAF60087EDFA0087EFF90093FEFE0095FDFE0086E7F70086EE
      F90086ECF90086ECF90086ECF900AAF1FB000000000000000000000000000000
      000000000000C3C3C300CECECE00DAD8D700F1F1F1009A9A9A00000000000000
      0000000000000000000096969600EEEDED00E4E4E400CACACA00C5C5C5000000
      000000000000000000000000000000000000C6DEC6004AA54A007BBD7B007BC6
      7B0073BD730073BD730094CE94006BB56B0052A5520052AD520052A55200EFF7
      EF00FFFFFF006BB56B00319C3100399C3900319C310073BD7300429C42002994
      290031943100298C290000630000A5C6A5000000000000000000000000000000
      000000000000000000009A9A9A0095959500BEBEBE0000000000000000000000
      0000000000000000000000000000BDBDBD007B7A79009C9B9B00000000000000
      000000000000000000000000000000000000C8F7FC0089EEFA0089EEFA0088EE
      FA0089EEFA0089ECFA0089EEFA0088EDFA0089EDFA0087EEFA0089EEFA0085ED
      FA0089EEFA0087E9FA0088EBFA0087ECFA0089E9F90087EEFA008BF1FC0089EC
      FA0088EEFA0089EDFA008AEEFA00ACF2FB000000000000000000000000000000
      000000000000000000009A9A9A0095959500BEBEBE0000000000000000000000
      0000000000000000000000000000BDBDBD007B7A79009C9B9B00000000000000
      000000000000000000000000000000000000C6DEC60052AD520084CE84008CD6
      8C007BC67B0073BD730063B5630063B5630063B563005AAD5A005AAD5A00FFFF
      FF00FFFFFF007BBD7B00429C42004AA54A004AA54A00319C3100399C3900399C
      3900319C3100298C290000630000A5C6A5000000000000000000000000000000
      00000000000000000000DFDFDF00FBFBFB000000000000000000000000000000
      0000000000000000000000000000000000009B9A9A00DBDBDB00000000000000
      000000000000000000000000000000000000C5F5FC0080E8F80080E8F80080E8
      F80080E8F80080E8F80080E8F80080E8F80080E8F80080E8F80080E8F80080E8
      F80080E8F80080E8F80080E8F80080E8F80080E8F80080E8F80080E8F80080E8
      F80080E8F80080E8F80080E8F800A6EFFA000000000000000000000000000000
      00000000000000000000DFDFDF00FBFBFB000000000000000000000000000000
      0000000000000000000000000000000000009B9A9A00DBDBDB00000000000000
      000000000000000000000000000000000000C6E7C6005AAD5A008CCE8C00A5D6
      A50094D694007BBD7B007BBD7B0073BD730063B5630063B5630063B56300ADD6
      AD00B5DEB50073B573005AAD5A0052AD520052AD520052A552004AA54A00399C
      3900319C3100298C290000630000A5C6A5000000000000000000000000000000
      00000000000000000000E2E2E200F2F2F2000000000000000000000000000000
      000000000000000000000000000000000000A4A4A400E3E3E300000000000000
      000000000000000000000000000000000000BEEFFB0070DBF5006FDAF60070DA
      F6006EDBF6006CD8F40070D8F4006EDBF6006FD8F5006EDBF5006AD8F4006CD7
      F4006CD8F2006CDBF5006EDAF4006ED8F5006CD7F6006CDAF5006DD9F5006FDA
      F5006CDAF6006ED9F6006DDAF5009BE7F8000000000000000000000000000000
      00000000000000000000E2E2E200F2F2F2000000000000000000000000000000
      000000000000000000000000000000000000A4A4A400E3E3E300000000000000
      000000000000000000000000000000000000CEDEBD006BBD6B007BC67B00A5DE
      A50094D694007BC67B007BBD7B0073BD73006BB56B006BB56B006BB56B005AAD
      5A004AA54A005AAD5A0063AD63005AAD5A005AAD5A0052A552004AA54A00429C
      4200319C3100298C2900006300009CBD9C000000000000000000000000000000
      00000000000000000000FBFBFB00A8A8A800DADADA00EDEDED00FCFCFC00FEFE
      FE00FEFEFE00F6F6F600ECECEC00D7D6D600D8D8D800FEFEFE00000000000000
      000000000000000000000000000000000000C6F5FC0080E8F8007FE8F8007CE8
      F8007EE7F8007DE7F8007DE7F80079E7F8007BE7F80079E7F8007AE7F80076E7
      F80076E7F80078E7F8007AE7F80079E7F8007BE7F8007CE7F8007BE7F8007CE7
      F8007EE8F8007FE8F80083E8F800A7EEF9000000000000000000000000000000
      00000000000000000000FBFBFB00A8A8A800DADADA00EDEDED00FCFCFC00FEFE
      FE00FEFEFE00F6F6F600ECECEC00D7D6D600D8D8D800FEFEFE00000000000000
      0000000000000000000000000000000000000000000084B5840063BD630052A5
      52004AA54A00429C4200319C3100319C3100319C310031943100319431003194
      310031943100299429002994290021942100188C180021942100108C10001084
      1000007B0000087B08006BAD6B00000000000000000000000000000000000000
      000000000000000000000000000000000000FDFDFD00F3F3F300EBEBEB00E2E2
      E200E1E1E100EBEBEB00F4F4F400FDFDFD000000000000000000000000000000
      000000000000000000000000000000000000E3FCFE00BCF8FD00C8F9FD00CAF9
      FD00D1FAFD00D4F9FD00D7FBFE00E0FCFE00E3FBFE00E4FCFE00E9FCFE00EAFD
      FE00ECFCFE00E7FBFE00E7FCFE00E5FCFE00DEFDFE00D8FBFE00D4FBFD00CCF9
      FD00C7F8FD00C5F9FE00AAF6FC00CEF9FD000000000000000000000000000000
      000000000000000000000000000000000000FDFDFD00F3F3F300EBEBEB00E2E2
      E200E1E1E100EBEBEB00F4F4F400FDFDFD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000A5BDA500B5D6
      B500B5D6B500B5D6B500B5D6B500B5D6B500B5D6B500B5D6B500B5D6B500B5D6
      B500B5D6B500ADD6AD00ADD6AD00ADD6AD00ADD6AD00ADD6AD00ADD6AD00A5D6
      A500A5CEA500B5D6AD000000000000000000424D3E000000000000003E000000
      2800000060000000480000000100010000000000600300000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000E0000300000000000000000080000100
      0000000000000000800001000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000008000000000000000000000008000010000000000
      00000000E00003000000000000000000FE3C7FFFFFFFFE3C1FC00003F8001FFF
      FFFFF80007800001FC003F800001FC0003000000FE007F000000FE0041000000
      FC003F000000FC0021000000F0001F000000F00010000000F0001F000000F000
      18000000F0000F000000F00008000000F0000F000000F00000000000F0000F00
      0000F00001000000F0000F000000F00001000000F0000F000000F00003000000
      F0000F000000F00007000000F0001F000000F0001F000000E00007000000E000
      07000000E00007000000E00007000000E00007000000E00007000000F0001F00
      0000F0001F000000F83C1F000000F83C1F000000FC7E3F000000FC7E3F000000
      FCFF3F000000FCFF3F000000FCFF3F000000FCFF3F000000FC003F000000FC00
      3F800001FF00FF000000FF00FFC0000300000000000000000000000000000000
      000000000000}
  end
  object ControlActionList: TActionList
    Images = ImageList1
    Left = 248
    Top = 304
    object ModifyTimeCmd: TAction
      Caption = 'Modificar tiempo'
      Hint = 'Modificar tiempo'
      ImageIndex = 0
      ShortCut = 116
      OnExecute = ModifyTimeCmdExecute
      OnUpdate = ModifyTimeCmdUpdate
    end
    object SendMessageCmd: TAction
      Caption = 'Enviar mensaje'
      Hint = 'Enviar mensaje'
      ImageIndex = 1
      ShortCut = 117
      OnExecute = SendMessageCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object StopLockCmd: TAction
      Caption = 'Detener y cobrar'
      Hint = 'Deter y bloquear'
      ImageIndex = 2
      ShortCut = 118
      OnExecute = StopLockCmdExecute
      OnUpdate = ModifyTimeCmdUpdate
    end
    object RestartCmd: TAction
      Caption = 'Reiniciar'
      Hint = 'Reiniciar'
      ImageIndex = 3
      ShortCut = 16466
      OnExecute = RestartCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object PowerOffCmd: TAction
      Caption = 'Apagar'
      Hint = 'Apagar'
      ImageIndex = 4
      ShortCut = 16449
      OnExecute = PowerOffCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object ShowSistemInfoCmd: TAction
      Caption = 'Informaci'#243'n del sistema'
      OnExecute = ShowSistemInfoCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object ShowTimerCmd: TAction
      Caption = 'Mostrar reloj'
      ShortCut = 16500
      OnExecute = ShowTimerCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object HideTimerCmd: TAction
      Caption = 'Ocultar reloj'
      ShortCut = 24692
      OnExecute = HideTimerCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object GetVersionCmd: TAction
      Caption = 'Versi'#243'n del cliente'
      OnUpdate = UpdateClientCommandAction
    end
    object ShowControlTabCmd: TAction
      OnExecute = ShowControlTabCmdExecute
    end
    object ShowScreenTabCmd: TAction
      OnExecute = ShowScreenTabCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object ShowInfoTabCmd: TAction
      OnExecute = ShowInfoTabCmdExecute
    end
    object SlowUpdateClientStatusCmd: TAction
      ShortCut = 49237
      OnExecute = SlowUpdateClientStatusCmdExecute
      OnUpdate = ModifyTimeCmdUpdate
    end
    object SyncClientCmd: TAction
      Caption = 'Sincronizar'
      ShortCut = 16504
      OnExecute = SyncClientCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object GetScreenCmd: TAction
      Caption = 'Tomar pantalla'
      OnExecute = GetScreenCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object FreezyScreenCmd: TAction
      Caption = 'Congelar pantalla'
      OnExecute = FreezyScreenCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object UnFreezyScreenCmd: TAction
      Caption = 'Descongelar pantalla'
      OnExecute = UnFreezyScreenCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object ChangeWallpaperCmd: TAction
      Caption = 'Cambiar fondo de escritorio'
      OnExecute = ChangeWallpaperCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object ChangeLockBackgroundCmd: TAction
      Caption = 'Cambiar fondo bloqueado'
      OnExecute = ChangeWallpaperCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object PauseUnpauseClientCmd: TAction
      ShortCut = 16505
      OnExecute = PauseUnpauseClientCmdExecute
      OnUpdate = PauseUnpauseClientCmdUpdate
    end
    object AnularClientCmd: TAction
      Caption = 'Anular tiempo'
      ImageIndex = 2
      OnExecute = AnularClientCmdExecute
      OnUpdate = ModifyTimeCmdUpdate
    end
    object StartVNCCmd: TAction
      Caption = 'Escritorio remoto'
      ShortCut = 122
      OnExecute = StartVNCCmdExecute
      OnUpdate = StartVNCCmdUpdate
    end
    object PowerOnCmd: TAction
      Caption = 'Encender (WOL)'
      ShortCut = 16453
      OnExecute = PowerOnCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object PowerOfScreenCmd: TAction
      Caption = 'Apagar pantalla'
      OnExecute = PowerOnScreenCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object PowerOnScreenCmd: TAction
      Caption = 'Encender pantalla'
      OnExecute = PowerOnScreenCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object StatusReportCmd: TAction
      Caption = 'Imprimir reporte de estado...'
      ImageIndex = 9
      ShortCut = 16464
      OnExecute = StatusReportCmdExecute
    end
    object ProdCodEdtSetFocusCmd: TAction
      ShortCut = 123
      SecondaryShortCuts.Strings = (
        'Shift+F12')
      OnExecute = ProdCodEdtSetFocusCmdExecute
      OnUpdate = ProdCodEdtSetFocusCmdUpdate
    end
    object SendFileCmd: TAction
      Caption = 'Enviar archivo...'
      OnExecute = SendFileCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object SuspendClientCmd: TAction
      Caption = 'Suspender'
      ImageIndex = 29
      ShortCut = 16467
      OnExecute = HimbernateCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object HimbernateCmd: TAction
      Caption = 'Hibernar'
      ImageIndex = 29
      ShortCut = 16456
      OnExecute = HimbernateCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object LoggoutCmd: TAction
      Caption = 'Cerrar sesi'#243'n'
      ImageIndex = 30
      ShortCut = 16460
      OnExecute = LoggoutCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object UndoCmd: TAction
      Caption = 'Deshacer'
      ShortCut = 16474
      OnExecute = UndoCmdExecute
      OnUpdate = UndoCmdUpdate
    end
    object StartChatCmd: TAction
      Caption = 'Iniciar chat'
      ImageIndex = 33
      OnExecute = StartChatCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
  end
  object ListViewPopupMenu: TPopupMenu
    Images = ImageList1
    OnPopup = ListViewPopupMenuPopup
    Left = 312
    Top = 304
    object Modificartiempo1: TMenuItem
      Action = ModifyTimeCmd
      ImageIndex = 15
    end
    object Enviarmensaje1: TMenuItem
      Action = SendMessageCmd
      ImageIndex = 16
    end
    object Detenerybloquear1: TMenuItem
      Action = StopLockCmd
      ImageIndex = 18
    end
    object Pausar1: TMenuItem
      Action = PauseUnpauseClientCmd
      ShortCut = 119
    end
    object Sincronisar1: TMenuItem
      Action = SyncClientCmd
      ShortCut = 8311
    end
    object Enviararchivo1: TMenuItem
      Action = SendFileCmd
    end
    object Iniciarchat1: TMenuItem
      Action = StartChatCmd
    end
    object N8: TMenuItem
      Caption = '-'
    end
    object Mostrarreloj1: TMenuItem
      Action = ShowTimerCmd
      ImageIndex = 21
    end
    object Ocultarreloj1: TMenuItem
      Action = HideTimerCmd
      ImageIndex = 22
    end
    object N5: TMenuItem
      Caption = '-'
    end
    object Pantalla1: TMenuItem
      Caption = 'Pantalla'
      object Apagar2: TMenuItem
        Action = PowerOfScreenCmd
        ShortCut = 120
      end
      object EncenderWOL2: TMenuItem
        Action = PowerOnScreenCmd
        ShortCut = 16504
      end
      object N15: TMenuItem
        Caption = '-'
      end
      object Congelarpantalla1: TMenuItem
        Action = FreezyScreenCmd
        ShortCut = 16505
      end
      object Descongelarpantall1: TMenuItem
        Action = UnFreezyScreenCmd
        ShortCut = 121
      end
      object N3: TMenuItem
        Caption = '-'
      end
      object omarpantalla1: TMenuItem
        Action = GetScreenCmd
        ShortCut = 24697
      end
    end
    object Controlarcliente1: TMenuItem
      Action = StartVNCCmd
      ImageIndex = 24
    end
    object N6: TMenuItem
      Caption = '-'
    end
    object SetBackgroundMenuItem: TMenuItem
      Caption = 'Cambiar fondo'
      object BlockedBackGroundMenuItem: TMenuItem
        Action = ChangeLockBackgroundCmd
      end
      object DesktopBackgroundMenuItem: TMenuItem
        Action = ChangeWallpaperCmd
        ImageIndex = 17
      end
    end
    object N11: TMenuItem
      Caption = '-'
    end
    object Controldeenergia1: TMenuItem
      Caption = 'Control de energia'
      object EncenderWOL1: TMenuItem
        Action = PowerOnCmd
        ImageIndex = 25
      end
      object N20: TMenuItem
        Caption = '-'
      end
      object Suspender1: TMenuItem
        Action = SuspendClientCmd
      end
      object Hibernar1: TMenuItem
        Action = HimbernateCmd
      end
      object N22: TMenuItem
        Caption = '-'
      end
      object Reiniciar1: TMenuItem
        Action = RestartCmd
        ImageIndex = 1
      end
      object Apagar1: TMenuItem
        Action = PowerOffCmd
        ImageIndex = 2
      end
    end
    object Cerrarsesin1: TMenuItem
      Action = LoggoutCmd
    end
    object N7: TMenuItem
      Caption = '-'
    end
    object Vertipodesistema1: TMenuItem
      Action = ShowSistemInfoCmd
      ImageIndex = 4
    end
    object N12: TMenuItem
      Caption = '-'
    end
    object Keylog1: TMenuItem
      Caption = 'Keylog'
      object VerKeylog1: TMenuItem
        Caption = 'Ver Keylog'
        OnClick = VerKeylog1Click
      end
      object Borrarkeylog1: TMenuItem
        Caption = 'Borrar keylog'
        OnClick = Borrarkeylog1Click
      end
    end
  end
  object AdDataSourceTmp: TDataSource
    DataSet = qryVentas
    Left = 248
    Top = 336
  end
  object TabControlPopupMenu: TPopupMenu
    Left = 281
    Top = 305
    object ConfigLabMenuItem: TMenuItem
      OnClick = ShowOptionsMenuItemClick
    end
    object N14: TMenuItem
      Caption = '-'
    end
    object TabPositionMenuItem: TMenuItem
      object TabPosTopMenuItem: TMenuItem
        RadioItem = True
        OnClick = TabPosMenuItemClick
      end
      object TabPosBottomMenuItem: TMenuItem
        Tag = 1
        RadioItem = True
        OnClick = TabPosMenuItemClick
      end
      object TabPosLeftMenuItem: TMenuItem
        Tag = 2
        RadioItem = True
        OnClick = TabPosMenuItemClick
      end
      object TabPosRightMenuItem: TMenuItem
        Tag = 3
        RadioItem = True
        OnClick = TabPosMenuItemClick
      end
    end
    object N9: TMenuItem
      Caption = '-'
    end
    object AdminisLabs1: TMenuItem
      Caption = 'Adminis Labs'
      object NuevoLab1: TMenuItem
        Caption = 'Nuevo Lab'
        OnClick = NuevoLab1Click
      end
      object EliminarLab1: TMenuItem
        Caption = 'Eliminar Lab'
        OnClick = EliminarLab1Click
      end
    end
  end
  object GrindPopupMenu: TPopupMenu
    Images = ImageList1
    OnPopup = GrindPopupMenuPopup
    Left = 345
    Top = 302
    object Agregar1: TMenuItem
      Caption = 'Agregar'
      ImageIndex = 14
      OnClick = Agregar1Click
    end
    object Eliminar1: TMenuItem
      Caption = 'Eliminar'
      ImageIndex = 13
      OnClick = Eliminar1Click
    end
  end
  object dsPrintsDataSet: TDataSource
    DataSet = qryImpresiones
    Left = 312
    Top = 336
  end
  object ListViewImageList: TImageList
    Height = 32
    Width = 32
    Left = 348
    Top = 336
    Bitmap = {
      494C010105000900040020002000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      00000000000036000000280000008000000060000000010020000000000000C0
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F1F1F100C6C5C500CBCAC900DEDEDE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFEFE00FDFCFB00FCFA
      F800FBF8F500FCF7F400FDF8F400FEF9F400FEF9F400FCF7F400FBF7F400FBF8
      F500FCF9F800FDFCFC00ACABAA0051504F005857560065636300000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FCFBFA00F7F2F000F3EAE500EFE2DB00EDDE
      D400EFDED200F2E1D400F7E7D800FBECDC00FAEADA00F5E3D500EFDED100ECDB
      D000ECDCD400EEE2DC00B3AEAB00494746004F4C4B0073717000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FDFCFC00F7F2F000EBDED800DFCBC200DBC2B500DBBFB000DEC2
      B000E3C7B300E9D0BA00F1D8C200F7DFC800F5DDC600EED4BE00E5CAB500DFC2
      B000DABDAC00C5ADA200675F5A00222221002322220042424000E5E5E5000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FDFCFB00F2E9E600E1CEC600D1B5A900CCAB9C00CDAA9900CFAC9A00D5B1
      9C00DCB9A100E4C2A600EDCBAD00F1D1B100F0CFAE00E9C6A800AE907A004945
      41003232320034343400393939003A3A3A003A3A3A0039393900373737003434
      34004A494900BCB6AD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FEFE
      FE00F5EFEC00DECAC100CDB0A300C5A29300C29B8B00C39B8800C99F8400DCAE
      8900EDBE9100F4CC9D00FAD5A800FDDBB100FDDBAF00496C4D0051453A00504F
      4E00545454005656560054545400545454005454540054545400565656005555
      550051504F0052493B003B475B00E2EDFA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FCFB
      FB00EBDED800D1B5A900C6A49500BE988B00BB8E7A00D6A47D00F3C59B00F8CC
      9F00F8D4AE00F3C99A00F6CA9700FCD3A30088768C006E6549005D5C56005555
      5400555555005454540054545400545454005454540055555500555555005656
      5600595958005E5B5A006C605000706373000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FCFA
      FA00E6D7D000CCADA000C29E9400BE8E7600E4AC7A00F1B78000E4A97300E6B1
      8200F2D7C000F4DCC800F5D5B100F2C19300856C410073736C006C6B6B006261
      6200595958005555550054545400555555005656560057575700585858005959
      59005A5A5A005D5C5C0067666400797770000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FEFD
      FD00ECE0DA00D0B4AC00C3937A00EFB48000E4A87200D5925A00D6925B00D894
      5B00DB965C00DF9C6700E4AE7C00E9BB910086725E0076767700737474006F6E
      71006D6D6F006A6A6C00666466005F605F0059595900585858005A5A5A005D5D
      5D005E5E5E00626262006B6B6A00797979000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FDFBFB00D3AF9B00EBAA7200D6905500CE895400D3915F00D18D5800D189
      5000D7905700D8925A00DB975C00DB975F00816249007F7F80007F7E7F007877
      790077767700757576007676770076747500707072006D6B6D00666666006162
      610062626200636463006D6E6E007C7D7D000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EAE2DF00EBAC7100D4894A00C6793E00C77B4400CB814A00D3936200D89B
      6900D28F5600D8935A00DC996200DE9D6700816247008785860089898B008281
      82007F7F81007F7F80007E7E7F007D7D7D007B7B7C007B7C7B007A7A7B007675
      76007373740073747300757576007D7D7D000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F1CAA500D3844500C2703500C3743B00C6794000CB814900CD854B00D899
      6700E1AD8200DFA06900E2A27000E3A6730084684F008C8A8C00929392008A8A
      8B008787890086868700868485008383850083818200818081007E7E7F007D7E
      7D007D7C7D007F808100828285007F7E7F000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FDF1
      E600DD935300BF6B2E00BF6E3300C3733A00C87B4300CC844D00D4915C00DB9E
      6900E8B79000F1D8C300EABC8D00E1A76F0080685100C5C5C500CACACA00C3C4
      C400C2C2C200C3C2C300C1C1C200C1C1C000BFBFBF00BDBDBD00BCBCBC00B9B9
      B900B7B7B700B9BABD00BABBBB007F7F7E000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000F7D8
      BA00C7733200B9652900BC693000C2723700C97C4300CF884F00D6935C00DC9F
      6B00E5B68800F4DFC800F1D0B800E5AF800054402E004E4E4F00545456004C4C
      4D004D4D500050525400555557005757580056575700555555004E4E51004848
      4A004546480047494B004A494B00878787000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FEFAF500E5AB
      7700BA612200B9632900BC692F00C4743A00CB824900D18C5500D7955C00D796
      6000E0A97900E2AB7900DEA06A00E8BC9500E6B58A00DC9A6500684F3A00F8F2
      F000D3C4B600724C2E00C97E4800C3753C00B9642E00AE572300612E1000DDD8
      D100F2E7E0008583800000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FCEBDC00D386
      4800BA662D00B8602400BE6A3000C6773D00CD834A00D18B5200D38F5700D692
      5C00D99A6500DB9C6700D9986200D5935800E4B58D00EECCB2007A726B000000
      0000EEDECF00724A2C00C87C4500C5763D00BD6A3200B25C2500602F1000F8F2
      EA00FFFFFC008C837A0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F7D9BE00C26A
      2700BA693200C0733E00C0703600C87D4500CA824900CE864D00D18B5200D493
      5E00D6935D00D5925C00D8976400D5935C00DA9C6C00FCF2EC007B7977000000
      0000E0D2C600724A2C00C77C4400C3743A00BE6B3100B560260062301100EBE8
      E300FDF5F00086796C0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F2C59E00BA60
      1E00B2561900C6815000D8A57F00D9A57D00CF8C5600C8814700D08A5300D596
      6600D18A5400D18C5600D28D5600D5925F00D7966600EED2BD0079746F000000
      0000DED1C60070462500C4784000C47B4400C1713B00B55C230063311000E9E6
      E300FAF4F0008472620000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000EFC09800B659
      1800B2581A00C3784500E7CAB500FFFEFD00EBD0B800CA7A3F00CE854F00D592
      5F00CE854D00CE895200CF885100CF874C00CC864F00E2B49100694E36000000
      0000DED2C9006F412100C2723900C06F3200C57B4600C780520066341300EAE6
      E300FBF4F1008471600000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F1C8A600B557
      1600B0561700C1753F00DBAC8900E6C0A500EED6C400EBCCB600CF8D5B00C777
      3A00CB7F4700CB804A00CB7F4800CB7D4500D08C5A00D5996E00654227000000
      0000E2D7CC0078573F00BD6B2E00BE6B3000B75F2300C88352006B3F2100EAE8
      E500FEF8F40084766B0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F8E2D000B75A
      1800AF521300BB652900C4784100C77C4400C4713500D08F5E00DDB08C00D59A
      6C00C9834D00C77F4300D59B7000DFAF8B00E4BB9B00C9814A0067452B000000
      0000C8B7AA0078563B00CC895700BA642700B7612600B3571A0066310D000000
      0000EDE4DE008880790000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FEFCFA00C470
      3400AD4D0B00B65C1C00BD692A00C2723600C4783D00C67C4100C57A4300CF8D
      5B00D8A67E00E0B39400F1DACB00FBF8F200F3E4D700D39B6C00C67F4800744D
      2E0066493100C2733A00D2956A00CA855600B8612700B35B1E00AE5112006545
      2D0064503D00FDFAF70000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000DFAD
      8800A9450200B4591700BB652800C3753C00C77F4B00CB885600CB8A5700CD8B
      5800CD895700DCAB8600F8EBE00000000000FBF4EC00E1BB9C00CE8D5B00C986
      5200C8845300C7815200C3764200CE916500CA895B00C0754400B35C22009E3B
      0000DFB18D000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000F9ED
      E300A9450000B1531200BB672900C4794400CA895800CF906200CF936500D196
      6900D2976B00D6A17700EED3C000F9F0EB00EBCEBB00DFB59400DCB18F00DBAF
      8E00D8A58200D19B7100CD906500CC8F6300E2BFA700E3C1A700C7865C00AE4E
      1200FAF0E6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000CC865500AA460200B8612500C47C4800CD906500D1976E00D39E7600D5A2
      7B00D4A07800DDB09000E0B89B00DDB18F00DBAD8900D5A07800D39F7700D5A2
      7A00D7A68100D7A88400D6A17D00D7A78400E6C9B300EFDBCE00CA8E6700D295
      6B00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F7EBE200A53F0000B2571800C37A4600CF936A00D4A07900D8A88300D8A8
      8600DFB59700E9CFBC00DBAD8A00DBAE8D00DBAD8B00DBAE8D00DBAD8D00DAAC
      8900D7A58500D3A27D00D0987000CC906700D19C7600CB916900BA672F00F8EF
      E700000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000DDB09000A43F0000BE6F3700CE926700D5A27C00E0BB9F00E4C2
      A900F1DDD200E5C3AA00DFB99C00E0BB9F00E0BB9E00E0B99D00E1B89C00DEB6
      9B00DDB39600D9AB8B00D39F7A00CA8C6100BB6E3800A7440300E3BCA1000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000D5A17C00AD4D0C00C6825300D29D7700E0BA9E00F6EC
      E500E9CEBC00E4C1A900E5C6B000E5C7B100E5C7B100E5C7B000E3C4AD00E3C1
      A900E0BC9F00DAAF9200D19B7600C37C4D00A9470700D8A68400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FEFEFD00C8896300B3591D00C8885B00DDB59A00E8CB
      B900E4C3AB00E7CCB700E9CFBD00E9D1BD00E9D0BD00E9CEBB00E7CAB600E4C4
      AD00E0B99F00D5A58200C5825400B0581A00CC8F6A00FFFEFE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000DFBBA200BA6B3300C17A4900D39E
      7900DFB99E00E3C5AE00E7CCB900E9CFBC00E9D0BC00E7CCB700E3C2AD00DEB7
      9B00D29F7C00BF784600B7642D00DEBBA5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FAF5F200D9AE9100C078
      4500BF784700CB906600D5A37F00D7A98A00D7A98A00D5A27E00CB8F6600C077
      4600BF764600DBB19500FBF7F400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FEFC
      FB00F0DFD400E0BDA500D4A38100CC916900CC926A00D4A38200E1BEA700F1E2
      D800FEFDFC000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E8E8EB00C8C8CD00747593004C4C84004C4C83006E6E8E00C1C1C600E8E8
      EB00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FCFFFC00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C7C7
      C700F8F8F800FEFEFE00FEFEFE00FEFEFE00FEFEFE00FEFEFE00FEFEFE00F7F7
      F700C8C8C8000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FEFEFE00FEFEFE00FEFEFE000000
      000000000000000000000000000000000000000000000000000000000000D4D4
      D900232576001A22B600363CE9004C53F8004E54F800373EEA001E22B7001718
      6C00C4C4C8000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FEFEFE00FEFEFE00FEFEFE000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000048884B004B994E00FBFFFC000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FEFEFE00FEFEFE00FEFEFE000000
      000000000000000000000000000000000000000000000000000000000000FDFD
      FD00A2A2A200E2E2E200A4A4A400A1A1A100A1A1A100A3A3A200DFDFDF00A4A3
      A300000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FEFEFE00FEFEFE00FEFEFE000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000D54A6F00D87B4500EC986600FDB08800FFB38D00F19C6D00D67D4500D24A
      6800000000000000000000000000000000000000000000000000000000000000
      0000FDFDFD00FBFBFB00F8F8F800F4F4F400F2F2F200F2F2F200F6F6F600FBFB
      FB00000000000000000000000000000000000000000000000000AEAEBA000D12
      9600151DE4001A26E500323AF200404AF800464DF9003945F400222BEA00131F
      E1000B0F94009D9DA90000000000000000000000000000000000000000000000
      0000FDFDFD00FBFBFB00F8F8F800F4F4F400F2F2F200F2F2F200F6F6F600FBFB
      FB00000000000000000000000000000000000000000000000000000000000000
      00004785490052CC5B0077EE81003F874000FAFFFB0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FDFDFD00FBFBFB00F8F8F800F4F4F400F2F2F200F2F2F200F6F6F600FBFB
      FB00000000000000000000000000000000000000000000000000000000000000
      0000939292009E9C9C00F8F8F800F8F8F800FBFBFB00F8F8F8009E9E9E009797
      9600000000000000000000000000000000000000000000000000000000000000
      0000FDFDFD00FBFBFB00F8F8F800F4F4F400F2F2F200F2F2F200F6F6F600FBFB
      FB0000000000000000000000000000000000000000000000000000000000D66C
      4300B14B1B008F2B0900A9472400C8684600CD6B4B00B3512E0095331100A743
      1600CA6336000000000000000000000000000000000000000000FDFDFD00F8F8
      F800EFEFEF00E2E2E200D4D4D400CACACA00C4C6C700BEC1C300BEC0C300BFC2
      C400C3C7C900C8CBCD00CCCED100CFD2D400D5D7D900C6C7D1000C1192000A13
      E2000710C4002228C000171A9A003738A7003939AF001F22AC00262CBE000F17
      C8000810DD00080E9300C5C5CA00000000000000000000000000FDFDFD00F8F8
      F800EFEFEF00E2E2E200D4D4D400CACACA00C4C6C700BEC1C300BEC0C300BFC2
      C400C3C7C900C8CBCD00CCCED100CFD2D400D5D7D900ECEDED00000000004380
      45003CC1450060FE6F0069FF780058F0650032853500F8FEF900000000000000
      0000000000000000000000000000000000000000000000000000FDFDFD00F8F8
      F800EFEFEF00E2E2E200D4D4D400CACACA00C4C6C700BEC1C300BEC0C300BFC2
      C400C3C7C900C8CBCD00CCCED100CFD2D400D5D7D900ECEDED00000000009A9A
      9A00E9E9E900FBFBFB00F6F6F500F7F7F600F7F7F700F8F8F800FEFEFE00ECEC
      EC009D9C9C000000000000000000000000000000000000000000FDFDFD00F8F8
      F800EFEFEF00E2E2E200D4D4D400CACACA00C4C6C700BEC1C300BEC0C300BFC2
      C400C3C7C900C8CBCD00CCCED100CFD2D400D5D7D900D7C9C000CF6544009235
      0F00701500007F3013008B42260092381400933813008E432700803417007218
      0000862B0B00BF5B3500000000000000000000000000FCFCFC00F3F3F300E2E2
      E200C9C9C900AFAFAF00A6A7A800ACAFB200B3B6B900BEC1C400C9CCCF00D5D7
      DA00E0E2E400EAECEE00F2F3F500F4F5F700EEF0F2001B1D76000A12CB000004
      AF00010AB6001921CB005555AB000000000000000000000000008586B6002227
      9B00070EB500050DC600090C63000000000000000000FCFCFC00F3F3F300E2E2
      E200C9C9C900AFAFAF00A6A7A800ACAFB200B3B6B900BEC1C400C9CCCF00D5D7
      DA00E0E2E400EAECEE00F2F3F500F4F5F700EEF0F200D7D9DC003771390029B3
      35004FE95E0078EF840079F2840058F567004AE756002D803000F8FDF8000000
      00000000000000000000000000000000000000000000FCFCFC00F3F3F300E2E2
      E200C9C9C900AFAFAF00A6A7A800ACAFB200B3B6B900BEC1C400C9CCCF00D5D7
      DA00E0E2E400EAECEE00F2F3F500F4F5F700EEF0F200D7D9DC00C6C9CA009595
      9400EDEDED00F2F3F100F0F0F500E6E6F000EBEBE900ECECEB00F5F5F300F9F9
      F9009C9C9B00F9F9F900000000000000000000000000FCFCFC00F3F3F300E2E2
      E200C9C9C900AFAFAF00A6A7A800ACAFB200B3B6B900BEC1C400C9CCCF00D5D7
      DA00E0E2E400EAECEE00F2F3F500F4F5F700EBEBEC00BD85650091421800540D
      00006D1A0000CBB3A900E2D8D50091492D0090442800E1D7D400CCB9B2007122
      0900590F00007D330F00C039630000000000FCFCFC00F4F4F400E2E2E200C7C7
      C700A8A8A8009D9EA000ABAFB200ADB1B400B5B8BB00BFC2C500CACDD000D6D8
      DB00E2E4E700EDEFF100F6F7F900FAFBFD00C7C8DA000D129E0001059D001319
      95000A11AA000007B5000208C80059599D000000000000000000000000009293
      BC001822880000079C00080E9B00BABAC100FCFCFC00F4F4F400E2E2E200C7C7
      C700A8A8A8009D9EA000ABAFB200ADB1B400B5B8BB00BFC2C500CACDD000D6D8
      DB00E2E4E700EDEFF100F6F7F900FAFBFD00F4F5F7004378450028A3340053D7
      5F0088E491008EE596009FEAA50071E77C004AE759003FD64C0029772C00F5FA
      F60000000000000000000000000000000000FCFCFC00F4F4F400E2E2E200C7C7
      C700A8A8A8009D9EA000ABAFB200ADB1B400B5B8BB00BFC2C500CACDD000D6D8
      DB00E2E4E700EDEFF100F6F7F900FAFBFD00F4F5F700EBECEF009B9C9E00E8E8
      E800EEEEEE00EBEBEB00E7E7EB00E3E3F0008D8D8E00DDDDE200E3E3E900ECEC
      EE00EDEDED00B1B1B1000000000000000000FCFCFC00F4F4F400E2E2E200C7C7
      C700A8A8A8009D9EA000ABAFB200ADB1B400B5B8BB00BFC2C500CACDD000D6D8
      DB00E2E4E700EDEFF100F6F7F900FAFBFD00DCCAC500AD603000481303004E11
      00005A170200E4DEDC00FFFFFF009659440090523E00FFFFFF00ECE8E7006224
      1400521000004410010090461D0000000000FBFBFB00EFEFEF00DADADA00C0C0
      C000A6A6A600AAAEB000ABAFB200ACB0B300B1B4B700B8BBBE00C3C5C800D0D2
      D400DDDFE100E9EAED00F2F4F600F6F7F9007072A7000A10A000000370001014
      7400343A8100000799000008AA00040BB40052558900EEEEEE00EBEBEB00EAEA
      EA000E136000070D6D00050B94005E608700FBFBFB00EFEFEF00DADADA00C0C0
      C000A6A6A600AAAEB000ABAFB200ACB0B300B1B4B700B8BBBE00C3C5C800D0D2
      D400DDDFE100E9EAED00F2F4F600F6F7F900598B5C005EB467006FD179009DDF
      A30098DF9F002C883100388B3D0099E5A00069DB740039D8490031C23D00226B
      2400E8EBE800FBFBFB000000000000000000FBFBFB00EFEFEF00DADADA00C0C0
      C000A6A6A600AAAEB000ABAFB200ACB0B300B1B4B700B8BBBE00C3C5C800D0D2
      D400DDDFE100E9EAED00F2F4F600F6F7F900F1F3F500E9EBED0098989A00DADA
      DA00E8E8E800E8E8E700E3E3EB009A9AB60088888F00A3A2D2009F9ECE00E2E2
      E900E6E6E600A9A8A8000000000000000000FBFBFB00EFEFEF00DADADA00C0C0
      C000A6A6A600AAAEB000ABAFB200ACB0B300B1B4B700B8BBBE00C3C5C800D0D2
      D400DDDFE100E9EAED00F2F4F600F6F7F900C9A49A007C3E1B00250400003A0C
      0000410E0200DCD4D200FFFFFF008C533E00874D3800FFFFFF00E6E0DE005520
      1400410A0000260400005A29100000000000FCFCFC00F2F2F200E1E1E100CDCD
      CD00B9B9B900ABAFB200A9ADB000A4A8AB009DA0A3009A9D9F00A0A2A400ADAF
      B100BDBFC100CED0D200DFE0E200E8EAEC0042448F00070B8600020760004749
      8500D1D3D5002C339B00030BAA000109B6000911AF0036395C00A8A8A800A3A3
      A30037397200090F5F000308860031347500FCFCFC00F2F2F200E1E1E100CDCD
      CD00B9B9B900ABAFB200A9ADB000A4A8AB009DA0A3009A9D9F00A0A2A400ADAF
      B100BDBFC100CED0D200DFE0E200E8EAEC00D6E2DA0050955500B5DDBA00A9DA
      AE0035913B00ACD3B000C6CAC600358F3B00A5E2AA0060D06A0028C9370022B0
      2F001756180096959400CCCBCB0000000000FCFCFC00F2F2F200E1E1E100CDCD
      CD00B9B9B900ABAFB200A9ADB000A4A8AB009DA0A3009A9D9F00A0A2A400ADAF
      B100BDBFC100CED0D200DFE0E200E8EAEC00E9EBED00E3E5E700999A9B00DDDD
      DD00E4E4E400E1E1E100E4E4E300E8E8E60097979700EBEBE900ECECE900EEEE
      EE00DAD8DA0074717200CCCBCB0000000000FCFCFC00F2F2F200E1E1E100CDCD
      CD00B9B9B900ABAFB200A9ADB000A4A8AB009DA0A3009A9D9F00A0A2A400ADAF
      B100BDBFC100CED0D200DFE0E200E8EAEC00B98A7C00572B1200260600005819
      0100611F0600DFD6D300FFFFFF00A8664C00A3614500FFFFFF00EBE3E0008038
      1E0074240500551904005F290C0000000000FEFEFE00F9F9F900F0F0F000C6C6
      C600DCDEE000CDD0D100BEC1C400A9ACAF008B8D90007A7C7E0077797B007D7E
      800088898A00989A9C00AFB0B200C7C9CB00393C910006099400070B8700474A
      8400C9C9CA00B6B6B6002327B100070EBE000108C1000C15A80031344D008A8A
      8900383A7000050B7B000308A1002F328000FEFEFE00F9F9F900F0F0F000C6C6
      C600DCDEE000CDD0D100BEC1C400A9ACAF008B8D90007A7C7E0077797B007D7E
      800088898A00989A9C00AFB0B200C7C9CB00D7D9DB00C8D5CD003F9445004293
      470096BE9900B6B6B600A09FA000949D950027822E00B3E3B70055C4600015B7
      250013A320001D591E00BEBEBB0000000000FEFEFE00F9F9F900F0F0F000C6C6
      C600DCDEE000CDD0D100BEC1C400A9ACAF008B8D90007A7C7E0077797B007D7E
      800088898A00989A9C00AFB0B200C7C9CB00D7D9DB00D9DBDE00CDD0D200B4B5
      B400E4E4E400DDDDDE00E1E1E100E8E8E8009B9B9B00ECECEC00ECEDED00DEDE
      E0007B7B7B00BCB3B400C5C2C20000000000FEFEFE00F9F9F900F0F0F000C6C6
      C600DCDEE000CDD0D100BEC1C400A9ACAF008B8D90007A7C7E0077797B007D7E
      800088898A00989A9C00AFB0B200C7C9CB00B07F74009E4B1D0088320E00A241
      1500923B1700E3D9D500FFFFFF00BB785C00B5705300FEFFFF00EEE5E2009F4E
      2D00A34217009C3E1600AC4E1B000000000000000000FEFEFE00FBFBFB00C6C7
      C700E1E4E500DEDEE000DBDEDF00D8DADC00D4D6D800C3C6C800AEB0B2009A9D
      9E008A8C8D007F80820086888A009EA0A2004F529F000D11B4000D119B001315
      7D00B5B5B500A4A4A400919191002023CC000E15C800060EC7001520AB00383B
      590010155500060C93000B10B4005657920000000000FEFEFE00FBFBFB00C6C7
      C700E1E4E500DEDEE000DBDEDF00D8DADC00D4D6D800C3C6C800AEB0B2009A9D
      9E008A8C8D007F80820086888A009EA0A200BCBEC000CBCED000BBCAC2009FC1
      A300B5B5B500A4A4A400919191008C8D8C008D948D00267C2B00B4DCB70051B2
      5A00069E14000B95170029632B00EFF4F00000000000FEFEFE00FBFBFB00C6C7
      C700E1E4E500DEDEE000DBDEDF00D8DADC00D4D6D800C3C6C800AEB0B2009A9D
      9E008A8C8D007F80820086888A009EA0A200BCBEC000CBCED000A9AAAA007C7C
      7B00CCCCCE00EBEBEB00E2E2E200E7E7E700E9E9EB00E8E8E900DEDEE000BBB9
      BB0072706F00B0AAAA00CFC9CA000000000000000000FEFEFE00FBFBFB00C6C7
      C700E1E4E500DEDEE000DBDEDF00D8DADC00D4D6D800C3C6C800AEB0B2009A9D
      9E008A8C8D007F80820086888A009EA0A200A57F7A00CD6F3800AA4D2500B255
      2B00A34B2900E6DAD700FFFFFF00C9866A00C37D6000FDFFFF00F1E8E500B060
      3D00B4552C00AE532C00C165330000000000000000000000000000000000C8C8
      C900E3E5E700D2B2AE00B5706600B78C8700B9A9A800C0BCBD00CAC9CB00CCD0
      D200C9CDCF00C5C8CA00B7BABD00AFB2B400888AAC00262BC100292CB7002529
      B1007B7B8B009E9E9E00A3A3A300A2A2A2002A2BE5002C32DB00242AD3003A3F
      B400353A97002328BA002328BD00ADAECC00000000000000000000000000C8C8
      C900E3E5E700D2B2AE00B5706600B78C8700B9A9A800C0BCBD00CAC9CB00CCD0
      D200C9CDCF00C5C8CA00B7BABD00AFB2B400B6B8BB00CBCDCE00D4D4D500C8C8
      C800B8B8B8009E9E9E00A3A3A300A2A2A2009D9C9C008E948E00277B2C00B6D7
      B900529F5A003A994100499351004E7D4E00000000000000000000000000C8C8
      C900E3E5E700D2B2AE00B5706600B78C8700B9A9A800C0BCBD00CAC9CB00CCD0
      D200C9CDCF00C5C8CA00B7BABD00AFB2B400B6B8BB00CBCDCE00A8A7A600F8F8
      F8009695950093939300DADADB00D6D7D700D6D6D700CECECF00838383009898
      9700F8F8F800AAA5A500D8D0D10000000000000000000000000000000000C8C8
      C900E3E5E700D2B2AE00B5706600B78C8700B9A9A800C0BCBD00CAC9CB00CCD0
      D200C9CDCF00C5C8CA00B7BABD00AFB2B400A7939500D8835400DA7D5100D576
      4E00C3694400EDE2DE00FFFFFF00E2A18400DB977A00FDFFFF00F7F0EF00D07F
      5C00D8774D00DC805500D37A4D0000000000000000000000000000000000C7C8
      C900E5E7E800DC978E00D2442F00CE412C00C83E2C00BF423200B34E4200AF61
      5900B0807C00B29C9B00B6B4B500BDBFC100BEC2C4001C24AE004E52E1004D51
      D4001C239F0074758500A8A9A900A0A1A1009C9C9C003333BD003238CA00484D
      DD00484ED8004D51E2001D22A00000000000000000000000000000000000C7C8
      C900E5E7E800DC978E00D2442F00CE412C00C83E2C00BF423200B34E4200AF61
      5900B0807C00B29C9B00B6B4B500BDBFC100BEC2C400BBBFC100BABDBF00B7BA
      BC00AFB1B300ADAFB000A8A9A900A0A1A1009C9C9C00979797008D938D00287C
      2D00BAD7BD00569E5D004175400000000000000000000000000000000000C7C8
      C900E5E7E800DC978E00D2442F00CE412C00C83E2C00BF423200B34E4200AF61
      5900B0807C00B29C9B00B6B4B500BDBFC100BEC2C400BBBFC100989A9C00F9F9
      F900FEFEFE00C2C2BF00777676007E7D7D007C7C7C0073737300C6C6C400FEFE
      FE00F6F6F600B6ACAD00DCD4D40000000000000000000000000000000000C7C8
      C900E5E7E800DC978E00D2442F00CE412C00C83E2C00BF423200B34E4200AF61
      5900B0807C00B29C9B00B6B4B500BDBFC100BBBCBE00AE786600FFB48200F89A
      7200EA906700E7CDC000EBE3DE00F4AD8D00F1A68500E7DFDA00EBD3C700EE98
      7100F99D7300FFB38000B8796600000000000000000000000000FCFCFC00CACB
      CC00E7E9EA00DE8C8000D64C3700D2483400CD443100C9402E00C53C2A00C037
      2600BB312100B62A1C00B12A1D00A73A3000A5514A0079517600494FDC007277
      F6006A6FEB00373BB5001A1B700045466C00474866001B1F6E003D42CB00595E
      E8007076F800454DD9009590BA00000000000000000000000000FCFCFC00CACB
      CC00E7E9EA00DE8C8000D64C3700D2483400CD443100C9402E00C53C2A00C037
      2600BB312100B62A1C00B12A1D00A73A3000A5514A00A76F6B00AA8C8B00ADA5
      A600B1B3B500B1B5B800AFB3B600ACB0B300AAACAE00A0A0A0009B9B9B009198
      92002F7F33004A7E4800DCD4D400000000000000000000000000FCFCFC00CACB
      CC00E7E9EA00DE8C8000D64C3700D2483400CD443100C9402E00C53C2A00C037
      2600BB312100B62A1C00B12A1D00A73A3000A5514A00A76F6B00AA8C8B008F89
      8A0096979600B1B5B700AFB3B600ACB0B300AAACAE00A0A0A000A3A2A2009191
      90008C898900E0D2D300DCD4D400000000000000000000000000FCFCFC00CACB
      CC00E7E9EA00DE8C8000D64C3700D2483400CD443100C9402E00C53C2A00C037
      2600BB312100B62A1C00B12A1D00A73A3000A5514A0098595600D3936D00FFD4
      A900FFBB9700EDAB8A00E4A78900FAB49100FCB49100E2A48500E7A78700FFBA
      9600FFD5AB00D9957100BEA3A200000000000000000000000000F4F4F400D2D4
      D400E9EAEC00DE7C6D00DA594500D6554200D3513F00CF4D3B00CA493800C645
      3500C13C2D00B92D1D00B4291A00B0251700AC211400A81D1200551157005B61
      E800989EFE009B9EFD008388F3006B71D800686FD5007F84EA009499FC009A9E
      FE005B62E7006762AD00D8D0D000000000000000000000000000F4F4F400D2D4
      D400E9EAEC00DE7C6D00DA594500D6554200D3513F00CF4D3B00CA493800C645
      3500C13C2D00B92D1D00B4291A00B0251700AC211400A81D1200A41A1000A01C
      12009B2820009B423D009E605D00A4888800ABAEB000A6A6A600A3A2A300A1A0
      A000A7A5A300D8CACB00D8D0D000000000000000000000000000F4F4F400D2D4
      D400E9EAEC00DE7C6D00DA594500D6554200D3513F00CF4D3B00CA493800C645
      3500C13C2D00B92D1D00B4291A00B0251700AC211400A81D1200A41A1000A01C
      1200835E5C009A433E009E605D00A4888800ABAEB000A6A6A6009F9E9F008181
      8000AAA5A500D8CACB00D8D0D000000000000000000000000000F4F4F400D2D4
      D400E9EAEC00DE7C6D00DA594500D6554200D3513F00CF4D3B00CA493800C645
      3500C13C2D00B92D1D00B4291A00B0251700AC211400A81D1200991D1300CF95
      7400FFEBCA00FFE5CA00FFD9BF00FFD7BF00FFD7BF00FFDAC100FFE6CB00FFEB
      CD00D29D7F00B98F8B00D8D0D000000000000000000000000000ECECEC00DBDC
      DD00EAECED00DF736100DF685500DC645200D8614F00D45D4C00D1594900CC55
      4500C74C3D00BB2F1F00B72B1C00B3271900AE231600AA1F1300A81F14006C17
      48003E44D4008E93FB00B2B5FF00BEC2FF00BEC2FF00B3B7FF009095FB003E43
      D30067669F00CEC3C300D1CBCB00000000000000000000000000ECECEC00DBDC
      DD00EAECED00DF736100DF685500DC645200D8614F00D45D4C00D1594900CC55
      4500C74C3D00BB2F1F00B72B1C00B3271900AE231600AA1F1300A81F1400A722
      1800A21D14009E1810009A130B009F474200ADB0B200AFAFAF00AAAAAA00A7A7
      A700A7A5A400CEC3C300D1CBCB00000000000000000000000000ECECEC00DBDC
      DD00EAECED00DF736100DF685500DC645200D8614F00D45D4C00D1594900CC55
      4500C74C3D00BB2F1F00B72B1C00B3271900AE231600AA1F1300A81F1400A722
      18008B575400A45D59009D2B2400A0504B00ADB0B100AFAFAF00ACACAC008B8B
      8B00A7A5A400CEC3C300D1CBCB00000000000000000000000000ECECEC00DBDC
      DD00EAECED00DF736100DF685500DC645200D8614F00D45D4C00D1594900CC55
      4500C74C3D00BB2F1F00B72B1C00B3271900AE231600AA1F1300A81F14009A1F
      15009E5F4F00DABAA100FEE8D100FFF5DF00FFF5DF00FEE9D200DBBBA400A06E
      600099817E00CEC3C300D1CBCB00000000000000000000000000E4E4E400E4E5
      E600ECEEEF00E16A5600E4786600E1756400DD726100DA6E5E00D76A5B00D367
      5800CF625400BE322100B92D1E00B5291B00B1251800AD211500A91E1300AE32
      28009B2B2600631959003D239E00383ACC00383CCE004042C0006666AC009C9C
      9F00AAA8A800C8BCBC00CBC5C500000000000000000000000000E4E4E400E4E5
      E600ECEEEF00E16A5600E4786600E1756400DD726100DA6E5E00D76A5B00D367
      5800CF625400BE322100B92D1E00B5291B00B1251800AD211500A91E1300AE32
      2800AB2F2600A7292100A11F1800A35A5700AFB4B600B4B4B400B0B0B000AEAE
      AE00AAA8A800C8BCBC00CBC5C500000000000000000000000000E4E4E400E4E5
      E600ECEEEF00E16A5600E4786600E1756400DD726100DA6E5E00D76A5B00D367
      5800CF625400BE322100B92D1E00B5291B00B1251800AD211500A91E1300AE32
      2800AB3129008F4D4900946361009B8382009EA0A0009999990093939300ADAD
      AD00AAA8A800C8BCBC00CBC5C500000000000000000000000000E4E4E400E4E5
      E600ECEEEF00E16A5600E4786600E1756400DD726100DA6E5E00D76A5B00D367
      5800CF625400BE322100B92D1E00B5291B00B1251800AD211500A91E1300AE32
      2800A93028009049410090534C0099615C009A6D670093706B00947D7800AAA8
      A800AAA8A800C8BCBC00CBC5C500000000000000000000000000DBDBDB00EDEE
      F000EEEEEF00E4665000E8897900E6867700E3837400E0807200DD7D6F00DA79
      6C00D7766A00C23B2A00BC302000B82B1D00B3281900AF241700AB201400B033
      2800B4443B00B03E3700A72C2400A86F6C00B4B9B700B8B8B800B5B5B500B4B4
      B400ACABAC00C0B5B900C7C2C400000000000000000000000000DBDBDB00EDEE
      F000EEEEEF00E4665000E8897900E6867700E3837400E0807200DD7D6F00DA79
      6C00D7766A00C23B2A00BC302000B82B1D00B3281900AF241700AB201400B033
      2800B4443B00B03E3700A72C2400A86F6C00B4B9B700B8B8B800B5B5B500B4B4
      B400ACABAC00C0B5B900C7C2C400000000000000000000000000DBDBDB00EDEE
      F000EEEEEF00E4665000E8897900E6867700E3837400E0807200DD7D6F00DA79
      6C00D7766A00C23B2A00BC302000B82B1D00B3281900AF241700AB201400B033
      2800B4443B00B03E3700A72C2400A86F6C00B4B9B700B8B8B800B5B5B500B4B4
      B400ACABAC00C0B5B900C7C2C400000000000000000000000000DBDBDB00EDEE
      F000EEEEEF00E4665000E8897900E6867700E3837400E0807200DD7D6F00DA79
      6C00D7766A00C23B2A00BC302000B82B1D00B3281900AF241700AB201400B033
      2800B4443B00B03E3700A72C2400A86F6C00B4B9B700B8B8B800B5B5B500B4B4
      B400ACABAC00C0B5B900C7C2C400000000000000000000000000D7D8D800F2F3
      F400EEE3E200E7705B00ED9B8D00EA988B00E8968800E6938600E3908400E08D
      8100DE8A7E00C94A3A00BE322100BA2E1E00B62A1B00B1261800AD221500AC25
      1900BE5A5200BB564E00AB352C00AC838200B8BCBC00BCBCBC00BABABA00B8B8
      B800ABACAA00A0A9A100BCBFBA00000000000000000000000000D7D8D800F2F3
      F400EEE3E200E7705B00ED9B8D00EA988B00E8968800E6938600E3908400E08D
      8100DE8A7E00C94A3A00BE322100BA2E1E00B62A1B00B1261800AD221500AC25
      1900BE5A5200BB564E00AB352C00AC838200B8BCBC00BCBCBC00BABABA00B8B8
      B800ABACAA00A0A9A100BCBFBA00000000000000000000000000D7D8D800F2F3
      F400EEE3E200E7705B00ED9B8D00EA988B00E8968800E6938600E3908400E08D
      8100DE8A7E00C94A3A00BE322100BA2E1E00B62A1B00B1261800AD221500AC25
      1900BE5A5200BB564E00AB352C00AC838200B8BCBC00BCBCBC00BABABA00B8B8
      B800ABACAA00A0A9A100BCBFBA00000000000000000000000000D7D8D800F2F3
      F400EEE3E200E7705B00ED9B8D00EA988B00E8968800E6938600E3908400E08D
      8100DE8A7E00C94A3A00BE322100BA2E1E00B62A1B00B1261800AD221500AC25
      1900BE5A5200BB564E00AB352C00AC838200B8BCBC00BCBCBC00BABABA00B8B8
      B800ABACAA00A0A9A100BCBFBA00000000000000000000000000D8D8D800F3F4
      F600EFD5D100EB806D00F1ACA100EFAA9F00EDA89D00EBA69B00E9A39900E7A0
      9600E49E9400D05E4F00C1342300BC302000B82C1D00B4281A00B0241700AC20
      1400BD544B00C56D6600AE393000B0979700BEC0C200C0C2C200BDBEBE00BCBC
      BC00A1A6A2005077580082A68C00000000000000000000000000D8D8D800F3F4
      F600EFD5D100EB806D00F1ACA100EFAA9F00EDA89D00EBA69B00E9A39900E7A0
      9600E49E9400D05E4F00C1342300BC302000B82C1D00B4281A00B0241700AC20
      1400BD544B00C56D6600AE393000B0979700BEC0C200C0C2C200BDBEBE00BCBC
      BC00A1A6A2005077580082A68C00000000000000000000000000D8D8D800F3F4
      F600EFD5D100EB806D00F1ACA100EFAA9F00EDA89D00EBA69B00E9A39900E7A0
      9600E49E9400D05E4F00C1342300BC302000B82C1D00B4281A00B0241700AC20
      1400BD544B00C56D6600AE393000B0979700BEC0C200C0C2C200BDBEBE00BCBC
      BC00A1A6A2005077580082A68C00000000000000000000000000D8D8D800F3F4
      F600EFD5D100EB806D00F1ACA100EFAA9F00EDA89D00EBA69B00E9A39900E7A0
      9600E49E9400D05E4F00C1342300BC302000B82C1D00B4281A00B0241700AC20
      1400BD544B00C56D6600AE393000B0979700BEC0C200C0C2C200BDBEBE00BCBC
      BC00A1A6A2005077580082A68C00000000000000000000000000D8D9D900F4F6
      F700F0C7C000EF928100F4BDB400F3BCB200F1BAB100F0B8AF00EEB6AD00ECB3
      AB00EAB1A900D8776A00C3372500BF322200BA2E1F00B62B1C00B2271900AE23
      1600B3362B00CE837D00AF372E00B5ABAC00C4C5C700C3C5C500C0C2C200C0C1
      C100A6A7A600504C4D0086818000000000000000000000000000D8D9D900F4F6
      F700F0C7C000EF928100F4BDB400F3BCB200F1BAB100F0B8AF00EEB6AD00ECB3
      AB00EAB1A900D8776A00C3372500BF322200BA2E1F00B62B1C00B2271900AE23
      1600B3362B00CE837D00AF372E00B5ABAC00C4C5C700C3C5C500C0C2C200C0C1
      C100A6A7A600504C4D0086818000000000000000000000000000D8D9D900F4F6
      F700F0C7C000EF928100F4BDB400F3BCB200F1BAB100F0B8AF00EEB6AD00ECB3
      AB00EAB1A900D8776A00C3372500BF322200BA2E1F00B62B1C00B2271900AE23
      1600B3362B00CE837D00AF372E00B5ABAC00C4C5C700C3C5C500C0C2C200C0C1
      C100A6A7A600504C4D0086818000000000000000000000000000D8D9D900F4F6
      F700F0C7C000EF928100F4BDB400F3BCB200F1BAB100F0B8AF00EEB6AD00ECB3
      AB00EAB1A900D8776A00C3372500BF322200BA2E1F00B62B1C00B2271900AE23
      1600B3362B00CE837D00AF372E00B5ABAC00C4C5C700C3C5C500C0C2C200C0C1
      C100A6A7A600504C4D0086818000000000000000000000000000D8D9DA00F6F7
      F800F0B9AF00F3A69800F7CEC600F6CCC500F5CBC400F4C9C200F3C7C100F1C6
      BF00F0C4BD00E1948900C6392600C1352300BD312000B92D1D00B4291A00B025
      1700AC211400CD7C7600AE342A00BABCBE00C8C9CA00CACDCD00CDCFCF00D4D6
      D500CECFCF007C7C7C00A4A4A400000000000000000000000000D8D9DA00F6F7
      F800F0B9AF00F3A69800F7CEC600F6CCC500F5CBC400F4C9C200F3C7C100F1C6
      BF00F0C4BD00E1948900C6392600C1352300BD312000B92D1D00B4291A00B025
      1700AC211400CD7C7600AE342A00BABCBE00C8C9CA00CACDCD00CDCFCF00D4D6
      D500CECFCF007C7C7C00A4A4A400000000000000000000000000D8D9DA00F6F7
      F800F0B9AF00F3A69800F7CEC600F6CCC500F5CBC400F4C9C200F3C7C100F1C6
      BF00F0C4BD00E1948900C6392600C1352300BD312000B92D1D00B4291A00B025
      1700AC211400CD7C7600AE342A00BABCBE00C8C9CA00CACDCD00CDCFCF00D4D6
      D500CECFCF007C7C7C00A4A4A400000000000000000000000000D8D9DA00F6F7
      F800F0B9AF00F3A69800F7CEC600F6CCC500F5CBC400F4C9C200F3C7C100F1C6
      BF00F0C4BD00E1948900C6392600C1352300BD312000B92D1D00B4291A00B025
      1700AC211400CD7C7600AE342A00BABCBE00C8C9CA00CACDCD00CDCFCF00D4D6
      D500CECFCF007C7C7C00A4A4A400000000000000000000000000D9DADA00F7F8
      F900F1AB9F00F6BCB200FADCD700F9DCD600F8DAD500F8D9D400F7D8D300F6D6
      D100F5D5D000EBB4AC00C83B2800C4372500C0332200BB2F1F00B72B1C00B327
      1900AE231600BD504600AD3A3000BEC1C300DAD9DA00E3E4E400E9EBEB00F1F3
      F300F8FAFA00F2F2F200F7F7F700000000000000000000000000D9DADA00F7F8
      F900F1AB9F00F6BCB200FADCD700F9DCD600F8DAD500F8D9D400F7D8D300F6D6
      D100F5D5D000EBB4AC00C83B2800C4372500C0332200BB2F1F00B72B1C00B327
      1900AE231600BD504600AD3A3000BEC1C300DAD9DA00E3E4E400E9EBEB00F1F3
      F300F8FAFA00F2F2F200F7F7F700000000000000000000000000D9DADA00F7F8
      F900F1AB9F00F6BCB200FADCD700F9DCD600F8DAD500F8D9D400F7D8D300F6D6
      D100F5D5D000EBB4AC00C83B2800C4372500C0332200BB2F1F00B72B1C00B327
      1900AE231600BD504600AD3A3000BEC1C300DAD9DA00E3E4E400E9EBEB00F1F3
      F300F8FAFA00F2F2F200F7F7F700000000000000000000000000D9DADA00F7F8
      F900F1AB9F00F6BCB200FADCD700F9DCD600F8DAD500F8D9D400F7D8D300F6D6
      D100F5D5D000EBB4AC00C83B2800C4372500C0332200BB2F1F00B72B1C00B327
      1900AE231600BD504600AD3A3000BEC1C300DAD9DA00E3E4E400E9EBEB00F1F3
      F300F8FAFA00F2F2F200F7F7F700000000000000000000000000DADADB00F8F9
      FB00F19D8E00FAD3CC00FCEAE600FCE9E500FBE8E400FAE7E400FAE6E300F9E5
      E200F8E4E100F4D6D200CB3D2A00C6392700C2352400BE312100B92D1E00B529
      1B00B1251800AE241800AE443B00CACDCF00F6F7F700FAFAFA00FCFCFC00FEFE
      FE00000000000000000000000000000000000000000000000000DADADB00F8F9
      FB00F19D8E00FAD3CC00FCEAE600FCE9E500FBE8E400FAE7E400FAE6E300F9E5
      E200F8E4E100F4D6D200CB3D2A00C6392700C2352400BE312100B92D1E00B529
      1B00B1251800AE241800AE443B00CACDCF00F6F7F700FAFAFA00FCFCFC00FEFE
      FE00000000000000000000000000000000000000000000000000DADADB00F8F9
      FB00F19D8E00FAD3CC00FCEAE600FCE9E500FBE8E400FAE7E400FAE6E300F9E5
      E200F8E4E100F4D6D200CB3D2A00C6392700C2352400BE312100B92D1E00B529
      1B00B1251800AE241800AE443B00CACDCF00F6F7F700FAFAFA00FCFCFC00FEFE
      FE00000000000000000000000000000000000000000000000000DADADB00F8F9
      FB00F19D8E00FAD3CC00FCEAE600FCE9E500FBE8E400FAE7E400FAE6E300F9E5
      E200F8E4E100F4D6D200CB3D2A00C6392700C2352400BE312100B92D1E00B529
      1B00B1251800AE241800AE443B00CACDCF00F6F7F700FAFAFA00FCFCFC00FEFE
      FE00000000000000000000000000000000000000000000000000DBDBDC00FAFB
      FB00F18E7C00FDEAE600FEF5F300FEF4F200FDF4F200FDF3F100FCF2F100FCF2
      F000FCF1EF00FBF0EE00D04A3600C93C2900C5382600C0342200BC301F00B72C
      1C00B3281900AF241600B3585100D5D8D900FEFEFE0000000000000000000000
      0000000000000000000000000000000000000000000000000000DBDBDC00FAFB
      FB00F18E7C00FDEAE600FEF5F300FEF4F200FDF4F200FDF3F100FCF2F100FCF2
      F000FCF1EF00FBF0EE00D04A3600C93C2900C5382600C0342200BC301F00B72C
      1C00B3281900AF241600B3585100D5D8D900FEFEFE0000000000000000000000
      0000000000000000000000000000000000000000000000000000DBDBDC00FAFB
      FB00F18E7C00FDEAE600FEF5F300FEF4F200FDF4F200FDF3F100FCF2F100FCF2
      F000FCF1EF00FBF0EE00D04A3600C93C2900C5382600C0342200BC301F00B72C
      1C00B3281900AF241600B3585100D5D8D900FEFEFE0000000000000000000000
      0000000000000000000000000000000000000000000000000000DBDBDC00FAFB
      FB00F18E7C00FDEAE600FEF5F300FEF4F200FDF4F200FDF3F100FCF2F100FCF2
      F000FCF1EF00FBF0EE00D04A3600C93C2900C5382600C0342200BC301F00B72C
      1C00B3281900AF241600B3585100D5D8D900FEFEFE0000000000000000000000
      00000000000000000000000000000000000000000000FBFBFB00E1E1E200FAFB
      FD00F2867200F5A49400F7B7AC00F8CBC300FAE1DC00FDF5F400FEFCFB00FEFB
      FB00FEFBFA00FEFAFA00D8645400CB3E2A00C73A2700C3362400BE322100BA2E
      1E00B62A1B00B1261800B86C6600DFE1E2000000000000000000000000000000
      00000000000000000000000000000000000000000000FBFBFB00E1E1E200FAFB
      FD00F2867200F5A49400F7B7AC00F8CBC300FAE1DC00FDF5F400FEFCFB00FEFB
      FB00FEFBFA00FEFAFA00D8645400CB3E2A00C73A2700C3362400BE322100BA2E
      1E00B62A1B00B1261800B86C6600DFE1E2000000000000000000000000000000
      00000000000000000000000000000000000000000000FBFBFB00E1E1E200FAFB
      FD00F2867200F5A49400F7B7AC00F8CBC300FAE1DC00FDF5F400FEFCFB00FEFB
      FB00FEFBFA00FEFAFA00D8645400CB3E2A00C73A2700C3362400BE322100BA2E
      1E00B62A1B00B1261800B86C6600DFE1E2000000000000000000000000000000
      00000000000000000000000000000000000000000000FBFBFB00E1E1E200FAFB
      FD00F2867200F5A49400F7B7AC00F8CBC300FAE1DC00FDF5F400FEFCFB00FEFB
      FB00FEFBFA00FEFAFA00D8645400CB3E2A00C73A2700C3362400BE322100BA2E
      1E00B62A1B00B1261800B86C6600DFE1E2000000000000000000000000000000
      00000000000000000000000000000000000000000000F3F3F400E6E7E800FBFC
      FD00FAFBFC00F7EFEE00F4D9D400F0C2BB00EDACA100E9958700E78E7F00E78D
      7E00E78F8000EAA09400D9635100CE402C00C93C2900C5382600C1342300BC30
      2000B82C1D00B4281A00BC817C00E6E8E9000000000000000000000000000000
      00000000000000000000000000000000000000000000F3F3F400E6E7E800FBFC
      FD00FAFBFC00F7EFEE00F4D9D400F0C2BB00EDACA100E9958700E78E7F00E78D
      7E00E78F8000EAA09400D9635100CE402C00C93C2900C5382600C1342300BC30
      2000B82C1D00B4281A00BC817C00E6E8E9000000000000000000000000000000
      00000000000000000000000000000000000000000000F3F3F400E6E7E800FBFC
      FD00FAFBFC00F7EFEE00F4D9D400F0C2BB00EDACA100E9958700E78E7F00E78D
      7E00E78F8000EAA09400D9635100CE402C00C93C2900C5382600C1342300BC30
      2000B82C1D00B4281A00BC817C00E6E8E9000000000000000000000000000000
      00000000000000000000000000000000000000000000F3F3F400E6E7E800FBFC
      FD00FAFBFC00F7EFEE00F4D9D400F0C2BB00EDACA100E9958700E78E7F00E78D
      7E00E78F8000EAA09400D9635100CE402C00C93C2900C5382600C1342300BC30
      2000B82C1D00B4281A00BC817C00E6E8E9000000000000000000000000000000
      00000000000000000000000000000000000000000000FDFDFD00F4F4F400ECEC
      EC00EBEBEC00EAEAEB00E9EAEA00E7E7E800E4E5E600E4E5E700E9EBEC00EBED
      EE00E8E9EA00E4D6D600DFBEBA00DAA7A000D48F8500CE766B00C85E5100C144
      3500BB302000B62A1C00C1959200EDEFEF000000000000000000000000000000
      00000000000000000000000000000000000000000000FDFDFD00F4F4F400ECEC
      EC00EBEBEC00EAEAEB00E9EAEA00E7E7E800E4E5E600E4E5E700E9EBEC00EBED
      EE00E8E9EA00E4D6D600DFBEBA00DAA7A000D48F8500CE766B00C85E5100C144
      3500BB302000B62A1C00C1959200EDEFEF000000000000000000000000000000
      00000000000000000000000000000000000000000000FDFDFD00F4F4F400ECEC
      EC00EBEBEC00EAEAEB00E9EAEA00E7E7E800E4E5E600E4E5E700E9EBEC00EBED
      EE00E8E9EA00E4D6D600DFBEBA00DAA7A000D48F8500CE766B00C85E5100C144
      3500BB302000B62A1C00C1959200EDEFEF000000000000000000000000000000
      00000000000000000000000000000000000000000000FDFDFD00F4F4F400ECEC
      EC00EBEBEC00EAEAEB00E9EAEA00E7E7E800E4E5E600E4E5E700E9EBEC00EBED
      EE00E8E9EA00E4D6D600DFBEBA00DAA7A000D48F8500CE766B00C85E5100C144
      3500BB302000B62A1C00C1959200EDEFEF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FBFBFC00F3F3F300ECEC
      ED00E9EAEA00E6E7E700E2E3E400DCDEDF00D7D9DA00D4D6D800D6D8DA00D4D7
      D900D0CFD100CAB8B700C9C3C400F4F5F5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FBFBFC00F3F3F300ECEC
      ED00E9EAEA00E6E7E700E2E3E400DCDEDF00D7D9DA00D4D6D800D6D8DA00D4D7
      D900D0CFD100CAB8B700C9C3C400F4F5F5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FBFBFC00F3F3F300ECEC
      ED00E9EAEA00E6E7E700E2E3E400DCDEDF00D7D9DA00D4D6D800D6D8DA00D4D7
      D900D0CFD100CAB8B700C9C3C400F4F5F5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FBFBFC00F3F3F300ECEC
      ED00E9EAEA00E6E7E700E2E3E400DCDEDF00D7D9DA00D4D6D800D6D8DA00D4D7
      D900D0CFD100CAB8B700C9C3C400F4F5F5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FBFBFB00F2F2F200EBEB
      EC00E6E6E700DFE0E100DDDFDF00FBFBFC000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FBFBFB00F2F2F200EBEB
      EC00E6E6E700DFE0E100DDDFDF00FBFBFC000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FBFBFB00F2F2F200EBEB
      EC00E6E6E700DFE0E100DDDFDF00FBFBFC000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FBFBFB00F2F2F200EBEB
      EC00E6E6E700DFE0E100DDDFDF00FBFBFC000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000080000000600000000100010000000000000600000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FFFFFC3F000000000000000000000000
      FF80003F000000000000000000000000FE00003F000000000000000000000000
      F800001F000000000000000000000000F0000003000000000000000000000000
      E0000000000000000000000000000000E0000000000000000000000000000000
      E0000000000000000000000000000000E0000000000000000000000000000000
      F0000000000000000000000000000000F0000000000000000000000000000000
      F0000000000000000000000000000000E0000000000000000000000000000000
      E0000000000000000000000000000000C0000003000000000000000000000000
      C0001003000000000000000000000000C0001003000000000000000000000000
      C0001003000000000000000000000000C0001003000000000000000000000000
      C0001003000000000000000000000000C0001013000000000000000000000000
      C0000003000000000000000000000000E0010007000000000000000000000000
      E0000007000000000000000000000000F000000F000000000000000000000000
      F000000F000000000000000000000000F800001F000000000000000000000000
      FC00003F000000000000000000000000FC00003F000000000000000000000000
      FF0000FF000000000000000000000000FF8001FF000000000000000000000000
      FFE007FF000000000000000000000000FFFFF00FFFFFFDFFFFFFE007FFFFFFFF
      FF1FE007FF1FF8FFFF1FE00FFF1FF00FF00FC003F00FF07FF00FF00FF00FE007
      C0000001C000203FC0002007C0000003800001C18000001F8000000380000001
      000000E00000000F000000030000000100000000000000030000000300000001
      0000000000000001000000010000000100000000000000010000000100000001
      80000000800000008000000180000001E0000000E0000000E0000001E0000001
      E0000001E0000001E0000001E0000001C0000001C0000001C0000001C0000001
      C0000001C0000001C0000001C0000001C0000001C0000001C0000001C0000001
      C0000001C0000001C0000001C0000001C0000001C0000001C0000001C0000001
      C0000001C0000001C0000001C0000001C0000001C0000001C0000001C0000001
      C0000001C0000001C0000001C0000001C0000001C0000001C0000001C0000001
      C0000001C0000001C0000001C0000001C000000FC000000FC000000FC000000F
      C000007FC000007FC000007FC000007F800000FF800000FF800000FF800000FF
      800000FF800000FF800000FF800000FF800000FF800000FF800000FF800000FF
      FF8000FFFF8000FFFF8000FFFF8000FFFFFF80FFFFFF80FFFFFF80FFFFFF80FF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000
      000000000000}
  end
  object PopupMenu1: TPopupMenu
    Left = 384
    Top = 304
    object Detenerycobrar1: TMenuItem
      Action = StopLockCmd
    end
    object Anulartiempo1: TMenuItem
      Action = AnularClientCmd
    end
  end
  object ImageList32x32Dis: TImageList
    Height = 24
    Width = 24
    Left = 376
    Top = 272
    Bitmap = {
      494C010106000900040018001800FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      000000000000360000002800000060000000480000000100200000000000006C
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000D2D2
      D200D2D2D200CDCDCD00D2D2D200D6D6D600D6D6D600D2D2D200D6D6D600D6D6
      D600D6D6D600D6D6D600D6D6D600D6D6D600D6D6D600D6D6D600D6D6D600D6D6
      D600D2D2D200CDCDCD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CDCDCD008C8C8C007B7B
      7B00000000007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007777
      77007B7B7B0077777700C1C1C100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000949494007B7B7B009898
      980090909000909090009090900090909000949494009494940098989800A0A0
      A00098989800A0A0A000A0A0A000A0A0A0009C9C9C009C9C9C009C9C9C009898
      9800909090007B7B7B0073737300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000DEDEDE0090909000989898009898
      9800A0A0A000A0A0A000A4A4A400A8A8A800A8A8A800A8A8A800A8A8A800A8A8
      A800A4A4A400A8A8A800ACACAC00B1B1B100B1B1B100B1B1B100A8A8A800A0A0
      A0009C9C9C00949494006F6F6F00CACACA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E2E2E20098989800A0A0A000A4A4
      A400A8A8A800ACACAC00ACACAC00A8A8A800A8A8A800BDBDBD00D2D2D200DADA
      DA00DADADA00D6D6D600C9C9C900B9B9B900B1B1B100B1B1B100B1B1B100A4A4
      A400A0A0A000A0A0A00077777700CACACA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E6E6E60098989800A0A0A000A8A8
      A800A8A8A800ACACAC00ACACAC00C1C1C100EAEAEA00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FBFBFB00F7F7F700CECECE00B5B5B500B5B5B500B1B1
      B100A8A8A800A0A0A00077777700CACACA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E6E6E60098989800A4A4A400ACAC
      AC00B1B1B100ACACAC00C1C1C100FBFBFB00FBFBFB00DADADA00BDBDBD00BDBD
      BD00C1C1C100C5C5C500D2D2D200F3F3F300FFFFFF00DEDEDE00B5B5B500B1B1
      B100ACACAC00A0A0A00077777700CACACA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E2E2E200A0A0A000A8A8A800ACAC
      AC00ACACAC00C1C1C100FBFBFB00F3F3F300B9B9B900B1B1B100BDBDBD00B9B9
      B900C1C1C100BDBDBD00BDBDBD00BDBDBD00E2E2E200FFFFFF00CECECE00ACAC
      AC00ACACAC00A0A0A00077777700CACACA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E2E2E200A0A0A000A8A8A800B1B1
      B100B1B1B100EEEEEE00FBFBFB00B9B9B900B1B1B100B9B9B900B9B9B900F3F3
      F300F7F7F700C9C9C900C1C1C100B5B5B500B9B9B900E6E6E600FFFFFF00B9B9
      B900ACACAC00A4A4A40077777700CACACA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E2E2E200A0A0A000B1B1B100B1B1
      B100C1C1C100FBFBFB00DADADA00B1B1B100B9B9B900B9B9B900B9B9B900FBFB
      FB00FFFFFF00CDCDCD00B9B9B900BDBDBD00B9B9B900C5C5C500FFFFFF00D2D2
      D200ACACAC00A4A4A40077777700CACACA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E6E6E600A4A4A400B5B5B500ACAC
      AC00D2D2D200FFFFFF00BDBDBD00B9B9B900B9B9B900B9B9B900B9B9B900FBFB
      FB00FFFFFF00C5C5C500B5B5B500B9B9B900B5B5B500B1B1B100F3F3F300EAEA
      EA00A8A8A800A4A4A40077777700CACACA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E6E6E600A8A8A800B5B5B500B1B1
      B100DEDEDE00FFFFFF00B9B9B900B5B5B500B1B1B100B5B5B500B9B9B900FBFB
      FB00FFFFFF00C9C9C900ACACAC00B1B1B100B1B1B100A8A8A800EAEAEA00F3F3
      F300A8A8A800A4A4A40077777700CACACA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E6E6E600A8A8A800B5B5B500B1B1
      B100DEDEDE00FFFFFF00B9B9B900B9B9B900B5B5B500B9B9B900B9B9B900FBFB
      FB00FFFFFF00C5C5C500ACACAC00B1B1B100B1B1B100A8A8A800EAEAEA00F3F3
      F300A8A8A800A4A4A40077777700CACACA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E6E6E600A8A8A800B9B9B900B1B1
      B100DADADA00FFFFFF00BDBDBD00B5B5B500B5B5B500B5B5B500B5B5B500FBFB
      FB00FFFFFF00C1C1C100B1B1B100B1B1B100ACACAC00A8A8A800EAEAEA00EEEE
      EE00A8A8A800A4A4A40077777700CACACA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E6E6E600ACACAC00B9B9B900B9B9
      B900CDCDCD00FFFFFF00CECECE00B5B5B500B9B9B900B5B5B500B5B5B500FBFB
      FB00FFFFFF00BDBDBD00A8A8A800ACACAC00A8A8A800B5B5B500FBFBFB00D6D6
      D600A4A4A400A4A4A40077777700CACACA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E6E6E600ACACAC00BDBDBD00C1C1
      C100BDBDBD00F7F7F700F3F3F300B5B5B500B5B5B500B5B5B500B5B5B500FBFB
      FB00FFFFFF00C1C1C100A8A8A800A8A8A800A4A4A400DADADA00FFFFFF00B5B5
      B500A8A8A800A0A0A00077777700CACACA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E6E6E600B1B1B100BDBDBD00BDBD
      BD00C1C1C100D2D2D200FFFFFF00E2E2E200B5B5B500B1B1B100B5B5B500B9B9
      B900B9B9B900B1B1B100A4A4A400A4A4A400C5C5C500FFFFFF00DADADA00A4A4
      A400A8A8A800A0A0A00077777700CACACA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E6E6E600B1B1B100BDBDBD00C9C9
      C900C5C5C500BDBDBD00DEDEDE00FFFFFF00E6E6E600C5C5C500B5B5B500A8A8
      A800A0A0A000A8A8A800B5B5B500DADADA00FFFFFF00E2E2E200A8A8A800A4A4
      A400A8A8A800A0A0A00077777700CACACA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E6E6E600B1B1B100C5C5C500CDCD
      CD00C9C9C900C1C1C100BDBDBD00D6D6D600FBFBFB00FFFFFF00F3F3F300EAEA
      EA00EAEAEA00EEEEEE00FBFBFB00FFFFFF00DEDEDE00ACACAC00A8A8A800A8A8
      A800A8A8A800A0A0A00077777700CACACA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E6E6E600B9B9B900C9C9C900CDCD
      CD00CECECE00CDCDCD00C5C5C500BDBDBD00C1C1C100D6D6D600EEEEEE00F3F3
      F300F3F3F300EFEFEF00DEDEDE00BDBDBD00B1B1B100B1B1B100ACACAC00ACAC
      AC00A8A8A800A0A0A00077777700CACACA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E6E6E600BDBDBD00CECECE00D2D2
      D200CECECE00CDCDCD00CDCDCD00C5C5C500BDBDBD00BDBDBD00BDBDBD00B9B9
      B900B9B9B900B5B5B500B5B5B500B9B9B900B9B9B900B5B5B500B5B5B500ACAC
      AC00A8A8A800A4A4A4006F6F6F00CACACA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000B9B9B900C9C9C900D2D2
      D200D2D2D200C5C5C500C5C5C500C5C5C500C1C1C100C5C5C500C1C1C100BDBD
      BD00C1C1C100BDBDBD00BDBDBD00BDBDBD00B9B9B900B5B5B500B1B1B100B1B1
      B100A8A8A800989898006F6F6F00C9C9C9000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DEDEDE00B9B9B900B9B9
      B900B5B5B500B1B1B100A8A8A800ACACAC00ACACAC00A8A8A800A8A8A800A4A4
      A400A4A4A400A4A4A400A4A4A400A0A0A000A0A0A000A0A0A0009C9C9C009C9C
      9C009494940088888800BDBDBD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DADADA00DADA
      DA00DADADA00D6D6D60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FEFEFE00FEFEFE00FEFEFE00000000000000
      00000000000000000000FEFEFE00FEFEFE00FEFEFE0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FEFEFE00FEFEFE00FEFEFE00000000000000
      00000000000000000000FEFEFE00D1D1D10076767600767676008A8A8A000000
      0000000000000000000000000000000000000000000000000000B1B1B100C1C1
      C100C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C1C1
      C100C5C5C500C5C5C500C5C5C500C1C1C100C1C1C100C1C1C100C5C5C500C1C1
      C100C5C5C500CDCDCD0000000000000000000000000000000000000000000000
      000000000000F6F6F600ECECEC00F6F6F600F8F8F800FBFBFB00FDFDFD00FDFD
      FD00FDFDFD00FDFDFD00FBFBFB00F7F7F700F8F8F800E9E9E900FAFAFA000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F6F6F600ECECEC00F6F6F600F8F8F800FBFBFB00FDFDFD00FDFD
      FD00FDFDFD00BEBEBE004242420000000000C1C1C100C2C2C200ABABAB004141
      4100B2B2B2000000000000000000000000000000000077777700636363003131
      310039393900393939003D3D3D003D3D3D003D3D3D003D3D3D003D3D3D003939
      39003D3D3D003939390039393900353535003535350035353500353535003535
      3500313131004545450000000000000000000000000000000000000000000000
      00000000000000000000DEDEDE00CDCDCD00A9A9A900B0B0B000EDEDED00D1D1
      D100D9D9D900D5D5D500ACACAC00B0B0B00085858500F3F3F300000000000000
      00000000000000000000000000000000000000000000D9D9D900D3D3D300C9C9
      C900B1B1B100A6A6A600A0A0A0009E9E9E009C9C9C009D9D9D009C9C9C009E9E
      9E009E9E9E009C9C9C009C9C9C009D9D9D00A1A1A100A0A0A000A6A6A600BBBB
      BB00C7C7C700CFCFCF00EFEFEF00000000000000000000000000000000000000
      00000000000000000000DEDEDE00CDCDCD00A9A9A900B0B0B000EDEDED00D1D1
      D1005C5C5C00818181006868680071717100777777007A7A7A00858585007171
      710000000000868686000000000000000000B1B1B10066666600313131004545
      45004949490052525200525252005252520052525200525252004E4E4E004646
      4600464646004E4E4E00525252004A4A4A004A4A4A004A4A4A004A4A4A004646
      460042424200313131003D3D3D00A4A4A4000000000000000000000000000000
      00000000000000000000000000009B9B9B00D0D0D000FBFBFB00FEFEFE00F0F0
      F000F4F4F400FCFCFC00FBFBFB00CACACA00A8A8A80000000000000000000000
      000000000000000000000000000000000000E7E7E7007B7B7B00797979007878
      7800777777007777770078787800757575007575750077777700767676007676
      76007575750077777700777777006E6E6E007070700076767600777777007676
      7600767676007676760077777700D2D2D2000000000000000000000000000000
      00000000000000000000000000009B9B9B00D0D0D000FBFBFB00FEFEFE00B0B0
      B00077777700555555007575750093939300A8A8A80000000000FEFEFE007373
      73006A6A6A0070707000A7A7A70000000000D2D2D2003D3D3D00525252005252
      5200565656005E5E5E00626262005E5E5E005A5A5A005E5E5E005A5A5A007B7B
      7B0000000000676767005A5A5A005A5A5A005A5A5A0056565600525252004E4E
      4E004A4A4A004A4A4A002D2D2D00B9B9B9000000000000000000000000000000
      000000000000000000009F9F9F00F5F5F500CFCFCF00FCFCFC00F8F8F800FBFB
      FB00FBFBFB00FBFBFB00FBFBFB00D2D2D200B9B9B900ACACAC00000000000000
      000000000000000000000000000000000000D8D8D800A8A8A800A8A8A800AAAA
      AA00AAAAAA00AAAAAA00AAAAAA00ABABAB00AAAAAA00ABABAB00ADADAD00ABAB
      AB00B2B2B200C0C0C000C4C4C400C2C2C2008F8F8F0079797900848484009D9D
      9D009E9E9E00A2A2A200AAAAAA00CDCDCD000000000000000000000000000000
      000000000000000000009F9F9F00F5F5F500CFCFCF00FCFCFC00F8F8F8005252
      52007A7A7A0064646400595959006E6E6E00B9B9B900ACACAC0000000000D4D4
      D40066666600505050004747470000000000C9C9C9004A4A4A00525252005A5A
      5A005E5E5E0066666600666666006A6A6A006A6A6A00666666006B6B6B00FFFF
      FF00FFFFFF008B8B8B005E5E5E0067676700666666005E5E5E005E5E5E005252
      52004E4E4E004A4A4A0031313100ACACAC000000000000000000000000000000
      0000D3D3D300B1B1B100F7F7F700F2F2F200F3F3F300F3F3F300F3F3F300F3F3
      F300F3F3F300F5F5F500F5F5F500F6F6F600FCFCFC00F9F9F900B2B2B2000000
      000000000000000000000000000000000000D8D8D800A6A6A600A6A6A600A6A6
      A600A6A6A600A6A6A600A6A6A600A6A6A600A6A6A600A6A6A600A6A6A600A6A6
      A600A5A5A500AAAAAA00AFAFAF00B5B5B500BFBFBF00C6C6C600C9C9C9008A8A
      8A0082828200939393009D9D9D00C4C4C4000000000000000000000000000000
      0000D3D3D300B1B1B100F7F7F700F2F2F200F3F3F300F3F3F300AAAAAA006D6D
      6D0028282800F5F5F5005E5E5E00545454006464640062626200B2B2B2000000
      0000FDFDFD00393939005E5E5E009C9C9C00CDCDCD004A4A4A005A5A5A005E5E
      5E00666666006A6A6A00777777006A6A6A006A6A6A006F6F6F006B6B6B00F3F3
      F300FFFFFF008B8B8B0062626200676767005E5E5E006B6B6B005E5E5E005E5E
      5E00525252004A4A4A0031313100B1B1B1000000000000000000000000000000
      0000A9A9A900C7C7C700C7C7C700F1F1F100F1F1F100F1F1F100F1F1F100F1F1
      F100F1F1F100F0F0F000B6B6B600F1F1F100F8F8F800E6E6E600DEDEDE000000
      000000000000000000000000000000000000D9D9D900A8A8A800A8A8A800A8A8
      A800A8A8A800A8A8A800A8A8A800A8A8A800A8A8A800A8A8A800A8A8A800A8A8
      A800A8A8A800A5A5A500A8A8A800ADADAD00B7B7B700BCBCBC00C2C2C200C9C9
      C9009E9E9E00838383009C9C9C00C3C3C3000000000000000000000000000000
      0000A9A9A900C7C7C700C7C7C700F1F1F100F1F1F100F1F1F100848484005656
      560019191900F0F0F000B6B6B600606060005D5D5D006D6D6D004A4A4A000000
      000000000000474747005050500085858500CDCDCD004E4E4E00626262006A6A
      6A006A6A6A007B7B7B00FFFFFF00C5C5C500666666006A6A6A0077777700F3F3
      F300FFFFFF008B8B8B00676767005E5E5E0094949400FFFFFF00949494005656
      56005A5A5A005252520031313100B1B1B1000000000000000000000000000000
      0000B0B0B000F0F0F000EDEDED00EEEEEE00EEEEEE00F1F1F100D4D4D400F3F3
      F300F3F3F30089898900F5F5F500F0F0F000F0F0F000F7F7F700FCFCFC00EAEA
      EA0000000000000000000000000000000000D9D9D900A9A9A900A9A9A900A9A9
      A900A9A9A900A9A9A900A9A9A900A9A9A900A9A9A900A9A9A900A9A9A900A9A9
      A900A9A9A900A9A9A900A9A9A900A8A8A800B0B0B000B6B6B600BABABA00C5C5
      C500C6C6C600868686009A9A9A00C0C0C0000000000000000000000000000000
      0000B0B0B000F0F0F000EDEDED00EEEEEE00EEEEEE00F1F1F100797979005F5F
      5F003939390089898900F5F5F500F0F0F00066666600626262006E6E6E00EAEA
      EA0000000000525252006363630089898900CDCDCD00525252005E5E5E006A6A
      6A007777770073737300C5C5C500FFFFFF00C1C1C1006666660077777700FBFB
      FB00FFFFFF00949494005E5E5E0094949400FFFFFF00DEDEDE006B6B6B005E5E
      5E00565656005252520031313100B1B1B1000000000000000000000000000000
      0000E8E8E800F0F0F000E9E9E900E9E9E900E9E9E900E9E9E900E9E9E9009090
      90008F8F8F00F2F2F200ECECEC00EBEBEB00EAEAEA00ECECEC00F8F8F800BCBC
      BC0000000000000000000000000000000000DBDBDB00ACACAC00ACACAC00AFAF
      AF00979797009B9B9B00A8A8A800B5B5B500B5B5B500B6B6B600ACACAC00ABAB
      AB00ACACAC00ACACAC00ACACAC00ACACAC00ACACAC00ABABAB00AEAEAE00B7B7
      B700BFBFBF00C3C3C3008E8E8E00BDBDBD000000000000000000000000000000
      0000E8E8E800F0F0F000E9E9E900E9E9E900E9E9E900E9E9E900D7D7D7008484
      84006868680000000000ECECEC00EBEBEB00EAEAEA0098989800858585007E7E
      7E00696969005D5D5D0083838300DFDFDF00CDCDCD00565656006A6A6A006F6F
      6F0077777700777777006F6F6F00C1C1C100FFFFFF00C1C1C100626262008787
      8700838383006767670090909000FFFFFF00DEDEDE00626262005A5A5A006666
      66005E5E5E005656560031313100B5B5B5000000000000000000000000000000
      0000C2C2C200DBDBDB00E8E8E800E7E7E700E7E7E700EAEAEA00B5B5B5006969
      69007C7C7C009999990099999900999999009E9E9E00EDEDED00E4E4E400B7B7
      B70000000000000000000000000000000000DADADA00ADADAD00ADADAD00AFAF
      AF009B9B9B009292920088888800818181008C8C8C009A9A9A00B6B6B600BABA
      BA00BABABA00B4B4B400AFAFAF00A9A9A900A8A8A800ABABAB00ACACAC00B0B0
      B000B5B5B500C4C4C40081818100B8B8B8000000000000000000000000000000
      0000C2C2C200DBDBDB00E8E8E800E7E7E700E7E7E700EAEAEA00B5B5B5006F6F
      6F00888888007070700080808000999999009E9E9E00EDEDED009C9C9C000000
      0000AAAAAA00808080007070700000000000CDCDCD005A5A5A006F6F6F007777
      770077777700777777007B7B7B0073737300C1C1C100ADADAD006A6A6A006A6A
      6A006B6B6B006767670087878700C1C1C1006B6B6B005E5E5E00626262005E5E
      5E00565656005656560031313100B5B5B5000000000000000000000000000000
      0000C9C9C900E2E2E200E4E4E400E4E4E400E6E6E600E6E6E600E0E0E0008C8C
      8C00EDEDED00E4E4E400E5E5E500E5E5E500ECECEC00EBEBEB00E8E8E800B3B3
      B30000000000000000000000000000000000DBDBDB00AFAFAF00AFAFAF00AFAF
      AF00B7B7B700B5B5B500B8B8B800ACACAC00A1A1A1008D8D8D00696969006A6A
      6A007E7E7E00ACACAC00BDBDBD00BCBCBC00B8B8B800B6B6B600AFAFAF00ADAD
      AD00AEAEAE00BABABA007A7A7A00B1B1B1000000000000000000000000000000
      0000C9C9C900E2E2E200E4E4E400E4E4E400E6E6E600E6E6E600E0E0E0007070
      7000ACACAC009C9C9C00626262007D7D7D00ECECEC00EBEBEB00E8E8E800BDBD
      BD008C8C8C0097979700ACACAC0000000000D2D2D20062626200737373007777
      77000000000000000000000000007B7B7B006A6A6A006A6A6A006F6F6F006F6F
      6F006F6F6F006F6F6F00676767005A5A5A006767670067676700626262005E5E
      5E005A5A5A005A5A5A0031313100B5B5B5000000000000000000000000000000
      0000BEBEBE00E7E7E700E3E3E300E1E1E100E1E1E100E1E1E100E4E4E4009191
      9100EBEBEB00E2E2E200E7E7E700E9E9E900E9E9E900EDEDED00E3E3E300D1D1
      D10000000000000000000000000000000000DDDDDD00B2B2B200B2B2B200B4B4
      B400A9A9A900B5B5B500B2B2B200B4B4B400B4B4B400BDBDBD00B5B5B500B9B9
      B900BEBEBE00C5C5C500BDBDBD00B3B3B3008686860073737300686868007E7E
      7E009B9B9B00B3B3B3009F9F9F00A9A9A9000000000000000000000000000000
      0000BEBEBE00E7E7E700E3E3E300E1E1E100E1E1E100E1E1E100E4E4E4009191
      9100EBEBEB00C2C2C200DADADA00D5D5D500D3D3D300D3D3D300D4D4D400D8D8
      D800C5C5C5007C7C7C000000000000000000CDCDCD00666666006A6A6A009898
      9800F7F7F700F3F3F300F3F3F300F3F3F3008C8C8C0073737300737373006A6A
      6A00626262006B6B6B006B6B6B0062626200DADADA00F3F3F300EFEFEF00F3F3
      F300A9A9A9004E4E4E0031313100B5B5B5000000000000000000000000000000
      0000B3B3B300CECECE00E3E3E300DEDEDE00DEDEDE00DEDEDE00E1E1E1009292
      9200E9E9E900E8E8E800E9E9E900E9E9E900ECECEC00DADADA00C6C6C600F0F0
      F00000000000000000000000000000000000DCDCDC00B4B4B400B4B4B400B7B7
      B70092929200C0C0C000BEBEBE00C2C2C200BABABA009B9B9B00C1C1C100C3C3
      C300B0B0B000B1B1B100B7B7B700BCBCBC00C0C0C000C1C1C100BFBFBF00A5A5
      A5008E8E8E00ABABAB00B1B1B100AAAAAA000000000000000000000000000000
      0000B3B3B300CECECE00E3E3E300DEDEDE00DEDEDE00DEDEDE00E1E1E1009292
      9200E9E9E900B2B2B2008A8A8A00CECECE00EAEAEA00EAEAEA00E3E3E3008F8F
      8F00BDBDBD00000000000000000000000000D2D2D20062626200737373009C9C
      9C00FFFFFF00FFFFFF00FFFFFF00FFFFFF008C8C8C0073737300737373006A6A
      6A00666666006B6B6B006B6B6B0063636300F3F3F300FFFFFF00FFFFFF00FFFF
      FF00B5B5B5005252520031313100B5B5B5000000000000000000000000000000
      0000B8B8B800ACACAC00DDDDDD00DCDCDC00DDDDDD00DDDDDD00E3E3E3008B8B
      8B00E6E6E600E8E8E800E8E8E800E8E8E800EAEAEA00BCBCBC00AEAEAE000000
      000000000000000000000000000000000000DDDDDD00B5B5B500B5B5B500BBBB
      BB009C9C9C00C1C1C10081818100B4B4B4005D5D5D0053535300444444009F9F
      9F00C6C6C600C1C1C100A7A7A700BCBCBC00C2C2C200C5C5C500BCBCBC00BCBC
      BC00BEBEBE00BBBBBB00B9B9B900ADADAD000000000000000000000000000000
      0000B8B8B800ACACAC00DDDDDD00DCDCDC00DDDDDD00DDDDDD00E3E3E3008B8B
      8B00E6E6E600E8E8E800E8E8E800C0C0C00082828200757575007A7A7A000000
      000000000000000000000000000000000000CDCDCD00666666007B7B7B008383
      83009C9C9C009C9C9C009C9C9C00989898006F6F6F006A6A6A006F6F6F006A6A
      6A00666666006666660062626200525252007B7B7B0000000000777777000000
      00006F6F6F005656560031313100B5B5B500000000000000000000000000C3C3
      C300C1C1C100B4B4B400A3A3A300F7F7F700DCDCDC00DBDBDB00E7E7E700E8E8
      E800E8E8E800E9E9E900E4E4E400DBDBDB00BEBEBE009C9C9C00ACACAC00E1E1
      E100CCCCCC00000000000000000000000000DFDFDF00B8B8B800B7B7B700BEBE
      BE0076767600B4B4B400CACACA00C2C2C20000000000CBCBCB00D4D4D4008B8B
      8B009B9B9B00BBBBBB006E6E6E00D1D1D100575757008C8C8C004E4E4E00BCBC
      BC00B7B7B700B8B8B800BDBDBD00BBBBBB00000000000000000000000000C3C3
      C300C1C1C100B4B4B400A3A3A300F7F7F700DCDCDC00DBDBDB00E7E7E700E8E8
      E800E8E8E800E9E9E900E4E4E400DBDBDB00BEBEBE009C9C9C00ACACAC00E1E1
      E100CCCCCC00000000000000000000000000D2D2D2006A6A6A00000000008383
      830083838300777777007B7B7B006A6A6A009C9C9C00909090006A6A6A006A6A
      6A006262620062626200737373008C8C8C004E4E4E0056565600525252005656
      5600565656005E5E5E0031313100B5B5B500000000000000000000000000B7B7
      B700DBDBDB00D9D9D900B8B8B800D5D5D500EAEAEA00DDDDDD00D2D2D200DADA
      DA00DBDBDB00D6D6D600D6D6D600B6B6B60090909000ACACAC00D9D9D900EAEA
      EA00BCBCBC00000000000000000000000000DFDFDF00B9B9B900B9B9B900BCBC
      BC00BBBBBB00C2C2C200BBBBBB00CACACA00878787009C9C9C00D0D0D0006666
      6600AEAEAE00BBBBBB0088888800CDCDCD0051515100BEBEBE00CDCDCD00BEBE
      BE00B8B8B800B9B9B900BDBDBD00C7C7C700000000000000000000000000B7B7
      B700DBDBDB00D9D9D900B8B8B800D5D5D500EAEAEA00DDDDDD00D2D2D200DADA
      DA00DBDBDB00D6D6D600D6D6D600B6B6B60090909000ACACAC00D9D9D900EAEA
      EA00BCBCBC00000000000000000000000000D2D2D2006A6A6A008C8C8C008C8C
      8C00909090008C8C8C0077777700A9A9A900FFFFFF00D2D2D2005E5E5E006A6A
      6A00666666005656560098989800FFFFFF00B5B5B500525252005E5E5E005E5E
      5E00626262005A5A5A0031313100B5B5B500000000000000000000000000C9C9
      C900E1E1E100EFEFEF00FCFCFC009E9E9E00B4B4B400D9D9D900DADADA00CACA
      CA00CBCBCB00CECECE00BFBFBF009F9F9F00CECECE00FCFCFC00EFEFEF00EBEB
      EB00C5C5C500000000000000000000000000E0E0E000BBBBBB00BBBBBB00BDBD
      BD00BDBDBD00BCBCBC00BEBEBE00C1C1C100C2C2C20082828200575757007C7C
      7C00C1C1C10085858500B0B0B000D7D7D70092929200ACACAC007B7B7B00C2C2
      C200BBBBBB00BBBBBB00BDBDBD00D0D0D000000000000000000000000000C9C9
      C900E1E1E100EFEFEF00FCFCFC009E9E9E00B4B4B400D9D9D900DADADA00CACA
      CA00CBCBCB00CECECE00BFBFBF009F9F9F00CECECE00FCFCFC00EFEFEF00EBEB
      EB00C5C5C500000000000000000000000000D2D2D2006F6F6F008C8C8C009898
      98008C8C8C0083838300A9A9A900FFFFFF00E2E2E2007777770073737300E2E2
      E200EFEFEF008383830056565600B9B9B900FFFFFF00B5B5B5005A5A5A005E5E
      5E005E5E5E005A5A5A0031313100B5B5B5000000000000000000000000000000
      0000C2C2C200FCFCFC00FEFEFE00C8C8C800ECECEC008F8F8F00C5C5C500BABA
      BA00BABABA00DEDEDE008C8C8C00EDEDED00F8F8F800FEFEFE00FCFCFC000000
      000000000000000000000000000000000000E0E0E000BEBEBE00BEBEBE00BEBE
      BE00BEBEBE00BEBEBE00BEBEBE00BEBEBE00BEBEBE00BEBEBE00C3C3C300BDBD
      BD00C1C1C100CECECE00C7C7C700C7C7C7009B9B9B008787870090909000C0C0
      C000BEBEBE00BEBEBE00BFBFBF00D2D2D2000000000000000000000000000000
      0000C2C2C200FCFCFC00FEFEFE00C8C8C800ECECEC008F8F8F00C5C5C500BABA
      BA00BABABA00DEDEDE008C8C8C00EDEDED00F8F8F800FEFEFE00FCFCFC000000
      000000000000000000000000000000000000D2D2D20073737300909090009898
      98009090900090909000FFFFFF00E6E6E600000000007373730077777700FBFB
      FB00FFFFFF008C8C8C005E5E5E0056565600B9B9B900FFFFFF00989898005252
      5200666666005A5A5A0031313100B5B5B5000000000000000000000000000000
      000000000000C3C3C300CECECE00D8D8D800F1F1F1009A9A9A00000000000000
      0000000000000000000096969600EDEDED00E4E4E400CACACA00C5C5C5000000
      000000000000000000000000000000000000E0E0E000BFBFBF00BFBFBF00BFBF
      BF00BFBFBF00BFBFBF00BFBFBF00BFBFBF00BFBFBF00BFBFBF00BFBFBF00BFBF
      BF00BEBEBE00BCBCBC00C0C0C000C0C0C000C8C8C800C9C9C900BEBEBE00BFBF
      BF00BFBFBF00BFBFBF00BFBFBF00D2D2D2000000000000000000000000000000
      000000000000C3C3C300CECECE00D8D8D800F1F1F1009A9A9A00000000000000
      0000000000000000000096969600EDEDED00E4E4E400CACACA00C5C5C5000000
      000000000000000000000000000000000000D2D2D200777777009C9C9C00A0A0
      A0009898980098989800B1B1B100909090007B7B7B00000000007B7B7B00F3F3
      F300FFFFFF0090909000666666006A6A6A0066666600989898006F6F6F005E5E
      5E00626262005A5A5A0031313100B5B5B5000000000000000000000000000000
      000000000000000000009A9A9A0095959500BEBEBE0000000000000000000000
      0000000000000000000000000000BDBDBD007A7A7A009B9B9B00000000000000
      000000000000000000000000000000000000E2E2E200C1C1C100C1C1C100C1C1
      C100C1C1C100C1C1C100C1C1C100C1C1C100C1C1C100C0C0C000C1C1C100BFBF
      BF00C1C1C100C0C0C000C1C1C100C0C0C000C1C1C100C0C0C000C3C3C300C1C1
      C100C1C1C100C1C1C100C2C2C200D3D3D3000000000000000000000000000000
      000000000000000000009A9A9A0095959500BEBEBE0000000000000000000000
      0000000000000000000000000000BDBDBD007A7A7A009B9B9B00000000000000
      000000000000000000000000000000000000D2D2D20000000000A9A9A900B1B1
      B100A0A0A000989898008C8C8C008C8C8C008C8C8C008383830083838300FFFF
      FF00FFFFFF009C9C9C006F6F6F007777770077777700666666006A6A6A006A6A
      6A00666666005A5A5A0031313100B5B5B5000000000000000000000000000000
      00000000000000000000DFDFDF00FBFBFB000000000000000000000000000000
      0000000000000000000000000000000000009A9A9A00DBDBDB00000000000000
      000000000000000000000000000000000000E0E0E000BCBCBC00BCBCBC00BCBC
      BC00BCBCBC00BCBCBC00BCBCBC00BCBCBC00BCBCBC00BCBCBC00BCBCBC00BCBC
      BC00BCBCBC00BCBCBC00BCBCBC00BCBCBC00BCBCBC00BCBCBC00BCBCBC00BCBC
      BC00BCBCBC00BCBCBC00BCBCBC00D0D0D0000000000000000000000000000000
      00000000000000000000DFDFDF00FBFBFB000000000000000000000000000000
      0000000000000000000000000000000000009A9A9A00DBDBDB00000000000000
      000000000000000000000000000000000000D6D6D60083838300ADADAD00BDBD
      BD00B5B5B5009C9C9C009C9C9C00989898008C8C8C008C8C8C008C8C8C00C1C1
      C100C9C9C900949494008383830000000000000000007B7B7B00777777006A6A
      6A00666666005A5A5A0031313100B5B5B5000000000000000000000000000000
      00000000000000000000E2E2E200F2F2F2000000000000000000000000000000
      000000000000000000000000000000000000A4A4A400E3E3E300000000000000
      000000000000000000000000000000000000DCDCDC00B2B2B200B2B2B200B3B3
      B300B2B2B200B0B0B000B2B2B200B2B2B200B2B2B200B1B1B100AFAFAF00B0B0
      B000AFAFAF00B0B0B000B1B1B100B1B1B100B1B1B100B0B0B000B1B1B100B2B2
      B200B1B1B100B2B2B200B1B1B100C9C9C9000000000000000000000000000000
      00000000000000000000E2E2E200F2F2F2000000000000000000000000000000
      000000000000000000000000000000000000A4A4A400E3E3E300000000000000
      000000000000000000000000000000000000CDCDCD0094949400A0A0A000C1C1
      C100B5B5B500A0A0A0009C9C9C00989898009090900090909000909090008383
      830077777700838383008888880083838300838383007B7B7B00777777006F6F
      6F00666666005A5A5A0031313100ACACAC000000000000000000000000000000
      00000000000000000000FBFBFB00A8A8A800DADADA00EDEDED00FCFCFC00FEFE
      FE00FEFEFE00F6F6F600ECECEC00D6D6D600D8D8D800FEFEFE00000000000000
      000000000000000000000000000000000000E1E1E100BCBCBC00BBBBBB00BABA
      BA00BBBBBB00BABABA00BABABA00B8B8B800B9B9B900B8B8B800B9B9B900B7B7
      B700B7B7B700B8B8B800B9B9B900B8B8B800B9B9B900BABABA00B9B9B900BABA
      BA00BBBBBB00BBBBBB00BDBDBD00D0D0D0000000000000000000000000000000
      00000000000000000000FBFBFB00A8A8A800DADADA00EDEDED00FCFCFC00FEFE
      FE00FEFEFE00F6F6F600ECECEC00D6D6D600D8D8D800FEFEFE00000000000000
      000000000000000000000000000000000000000000009C9C9C00909090007B7B
      7B00777777006F6F6F0066666600666666006666660062626200626262006262
      6200626262005E5E5E005E5E5E005A5A5A00525252005A5A5A004E4E4E004A4A
      4A003D3D3D00414141008C8C8C00000000000000000000000000000000000000
      000000000000000000000000000000000000FDFDFD00F3F3F300EBEBEB00E2E2
      E200E1E1E100EBEBEB00F4F4F400FDFDFD000000000000000000000000000000
      000000000000000000000000000000000000F0F0F000DCDCDC00E2E2E200E3E3
      E300E7E7E700E8E8E800EAEAEA00EFEFEF00F0F0F000F1F1F100F3F3F300F4F4
      F400F5F5F500F2F2F200F2F2F200F1F1F100EEEEEE00EBEBEB00E8E8E800E4E4
      E400E2E2E200E1E1E100D3D3D300E5E5E5000000000000000000000000000000
      000000000000000000000000000000000000FDFDFD00F3F3F300EBEBEB00E2E2
      E200E1E1E100EBEBEB00F4F4F400FDFDFD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000B1B1B100C5C5
      C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5C500C5C5
      C500C5C5C500C1C1C100C1C1C100C1C1C100C1C1C100C1C1C100C1C1C100BDBD
      BD00B9B9B900C1C1C1000000000000000000424D3E000000000000003E000000
      2800000060000000480000000100010000000000600300000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000E00003FFFFFF000000000000880001FF
      FFFF000000000000800001FFFFFF000000000000000000FFFFFF000000000000
      000000FFFFFF000000000000000000FFFFFF000000000000000000FFFFFF0000
      00000000000000FFFFFF000000000000000000FFFFFF000000000000000000FF
      FFFF000000000000000000FFFFFF000000000000000000FFFFFF000000000000
      000000FFFFFF000000000000000000FFFFFF000000000000000000FFFFFF0000
      00000000000000FFFFFF000000000000000000FFFFFF000000000000000000FF
      FFFF000000000000000000FFFFFF000000000000000000FFFFFF000000000000
      000000FFFFFF000000000000800000FFFFFF000000000000800001FFFFFF0000
      00000000E00003FFFFFF000000000000FE3C7FFFFFFFFE3C1FC00003F8001FFF
      FFFFF80107800003FC003F800001FC000B000000FE007F000000FE0041000800
      FC003F000000FC0021000000F0001F000000F00010000000F0001F000000F000
      18000000F0000F000000F00008000000F0000F000000F00400000000F0000F00
      0000F00011000000F0000F000000F000010E0000F0000F000000F00003000000
      F0000F000000F00007000000F0001F000000F0001F000050E00007008000E000
      07200000E00007000000E00007000000E00007000000E00007000000F0001F00
      0000F0001F008000F83C1F000000F83C1F004000FC7E3F000000FC7E3F400000
      FCFF3F000000FCFF3F000180FCFF3F000000FCFF3F000000FC003F000000FC00
      3F800001FF00FF000000FF00FFC0000300000000000000000000000000000000
      000000000000}
  end
  object TrayIconMenu: TPopupMenu
    Images = ImageList1
    Left = 251
    Top = 271
    object Restaurarventana1: TMenuItem
      Caption = 'Restaurar ventana'
      Default = True
      OnClick = Restaurarventana1Click
    end
    object N19: TMenuItem
      Caption = '-'
    end
    object Acercade1: TMenuItem
      Caption = 'Acerca de...'
      OnClick = AboutMenuItemClick
    end
    object N18: TMenuItem
      Caption = '-'
    end
    object Cerrar2: TMenuItem
      Caption = 'Cerrar'
      ImageIndex = 26
      OnClick = Cerrar1Click
    end
    object Salir1: TMenuItem
      Caption = 'Salir'
      ImageIndex = 0
      OnClick = ExitMenuItemClick
    end
  end
  object qryVentas: TZQuery
    Connection = Modulo.DBConnection
    OnCalcFields = qryVentasCalcFields
    BeforeInsert = qryVentasBeforeInsert
    BeforeEdit = qryVentasBeforeEdit
    AfterPost = DataSetChangeUpdateLabels
    BeforeDelete = qryVentasBeforeDelete
    AfterDelete = DataSetChangeUpdateLabels
    OnNewRecord = qryVentasNewRecord
    Params = <>
    Left = 215
    Top = 336
    object qryVentasId: TIntegerField
      FieldName = 'Id'
    end
    object qryVentasMaquina: TStringField
      FieldName = 'Maquina'
      Size = 32
    end
    object qryVentasCajeroId: TIntegerField
      FieldName = 'CajeroId'
    end
    object qryVentasProdId: TStringField
      FieldName = 'ProdId'
      Size = 16
    end
    object qryVentasCantidad: TIntegerField
      FieldName = 'Cantidad'
    end
    object qryVentasDescripcion: TStringField
      FieldName = 'Descripcion'
      Size = 64
    end
    object qryVentasPrecio: TFloatField
      FieldName = 'Precio'
      currency = True
    end
    object qryVentasTotal: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Total'
      ReadOnly = True
      currency = True
      Calculated = True
    end
  end
  object qryImpresiones: TZQuery
    Connection = Modulo.DBConnection
    OnCalcFields = qryImpresionesCalcFields
    BeforeInsert = qryImpresionesBeforeInsert
    BeforeEdit = qryImpresionesBeforeEdit
    AfterPost = DataSetChangeUpdateLabels
    BeforeDelete = qryImpresionesBeforeDelete
    AfterDelete = DataSetChangeUpdateLabels
    OnNewRecord = qryImpresionesNewRecord
    Params = <>
    Left = 280
    Top = 336
    object qryImpresionesMaquina: TStringField
      FieldName = 'Maquina'
      Size = 32
    end
    object qryImpresionesCajeroId: TIntegerField
      FieldName = 'CajeroId'
    end
    object qryImpresionesPrintId: TIntegerField
      FieldName = 'PrintId'
    end
    object qryImpresionesFecha: TDateTimeField
      FieldName = 'Fecha'
    end
    object qryImpresionesImpresora: TStringField
      FieldName = 'Impresora'
      Size = 128
    end
    object qryImpresionesDocumento: TStringField
      FieldName = 'Documento'
      Size = 128
    end
    object qryImpresionesCopias: TIntegerField
      FieldName = 'Copias'
    end
    object qryImpresionesPaginas: TIntegerField
      FieldName = 'Paginas'
    end
    object qryImpresionesPrecio: TFloatField
      FieldName = 'Precio'
      currency = True
    end
    object qryImpresionesTotalPaginas: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'TotalPaginas'
      Calculated = True
    end
    object qryImpresionesTotal: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Total'
      currency = True
      Calculated = True
    end
    object qryImpresionesColor: TBooleanField
      FieldName = 'Color'
      ReadOnly = True
      OnGetText = qryImpresionesColorGetText
    end
  end
end
