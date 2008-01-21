object ServerMainForm: TServerMainForm
  Left = 23
  Top = 7
  Width = 998
  Height = 658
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
  Position = poScreenCenter
  ShowHint = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnHide = FormHide
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 193
    Top = 9
    Width = 5
    Height = 519
    AutoSnap = False
    ResizeStyle = rsUpdate
    OnMoved = Splitter1Moved
  end
  object StatusBar: TStatusBar
    Left = 0
    Top = 593
    Width = 990
    Height = 19
    Panels = <
      item
        Width = 100
      end
      item
        Width = 150
      end
      item
        Width = 100
      end
      item
        Width = 100
      end>
  end
  object BasePanel: TPanel
    Left = 198
    Top = 9
    Width = 792
    Height = 519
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
    TabOrder = 1
    object ClientIdPanel: TPanel
      Left = 1
      Top = 1
      Width = 790
      Height = 48
      Align = alTop
      BevelOuter = bvNone
      Caption = '*'
      FullRepaint = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -32
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Visible = False
      object Bevel1: TBevel
        Left = 0
        Top = 43
        Width = 790
        Height = 5
        Align = alBottom
        Shape = bsTopLine
        Visible = False
      end
    end
    object PageControl: TPageControl
      Left = 1
      Top = 49
      Width = 790
      Height = 469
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
          Top = 171
          Width = 782
          Height = 3
          Cursor = crVSplit
          Align = alBottom
          AutoSnap = False
          ResizeStyle = rsUpdate
        end
        object TimePanel: TPanel
          Left = 9
          Top = 113
          Width = 764
          Height = 49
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
            Top = 4
            Width = 762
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
            Width = 762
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
        object Panel1: TPanel
          Left = 0
          Top = 174
          Width = 782
          Height = 263
          Align = alBottom
          BevelOuter = bvLowered
          FullRepaint = False
          TabOrder = 1
          object Splitter3: TSplitter
            Left = 659
            Top = 14
            Height = 222
            Align = alRight
            AutoSnap = False
            ResizeStyle = rsUpdate
            OnMoved = Splitter3Moved
            OnPaint = Splitter3Paint
          end
          object VentasBtn: TLabel
            Left = 1
            Top = 1
            Width = 780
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
          object Memo1: TMemo
            Left = 662
            Top = 14
            Width = 119
            Height = 222
            Align = alRight
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'Courier'
            Font.Style = []
            ParentFont = False
            ScrollBars = ssVertical
            TabOrder = 0
            OnExit = Memo1Exit
          end
          object Panel6: TPanel
            Left = 1
            Top = 14
            Width = 658
            Height = 222
            Align = alClient
            BevelOuter = bvNone
            FullRepaint = False
            TabOrder = 1
            object Splitter4: TSplitter
              Left = 0
              Top = 99
              Width = 658
              Height = 3
              Cursor = crVSplit
              Align = alBottom
              AutoSnap = False
              ResizeStyle = rsUpdate
            end
            object VentasDBGrid: THMDBGrid
              Left = 0
              Top = 26
              Width = 658
              Height = 73
              Align = alClient
              DataSource = AdDataSourceTmp
              PopupMenu = GrindPopupMenu
              TabOrder = 0
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'MS Sans Serif'
              TitleFont.Style = []
              OnDblClick = VentasDBGridDblClick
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
              Top = 102
              Width = 658
              Height = 120
              Align = alBottom
              BevelOuter = bvNone
              FullRepaint = False
              TabOrder = 1
              object Label11: TLabel
                Left = 0
                Top = 9
                Width = 658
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
                Top = 22
                Width = 658
                Height = 98
                Align = alClient
                DataSource = dsPrintsDataSet
                PopupMenu = GrindPopupMenu
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'MS Sans Serif'
                TitleFont.Style = []
                OnDblClick = PrintsDBGridDblClick
                OnEditButtonClick = PrintsDBGridEditButtonClick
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
                    ButtonStyle = cbsEllipsis
                    Expanded = False
                    FieldName = 'PrecioCalc'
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
              object Dock978: TDock97
                Left = 0
                Top = 0
                Width = 658
                Height = 9
                OnRequestDock = Dock974RequestDock
              end
            end
            object Dock977: TDock97
              Left = 0
              Top = 0
              Width = 658
              Height = 26
              BoundLines = [blTop]
              OnRequestDock = Dock974RequestDock
              object Toolbar974: TToolbar97
                Left = 0
                Top = 0
                Caption = 'C'#243'digo de producto'
                DockableTo = [dpTop, dpBottom]
                DockPos = 0
                TabOrder = 0
                object ToolbarSep974: TToolbarSep97
                  Left = 185
                  Top = 0
                  Blank = True
                end
                object ShowLookupCodFrmBtn: TButton
                  Left = 191
                  Top = 0
                  Width = 19
                  Height = 21
                  Caption = '...'
                  TabOrder = 0
                  OnClick = ShowLookupCodFrmBtnClick
                end
                object ProdCodeEdt: TEdit97
                  Left = 0
                  Top = 1
                  Width = 185
                  Height = 19
                  TabOrder = 1
                  OnKeyDown = ProdCodeEdtKeyDown
                end
              end
            end
          end
          object Dock979: TDock97
            Left = 1
            Top = 236
            Width = 780
            Height = 26
            BoundLines = [blTop]
            Position = dpBottom
            OnRequestDock = Dock974RequestDock
            object Toolbar976: TToolbar97
              Left = 158
              Top = 0
              Caption = 'Totales'
              DockPos = 158
              TabOrder = 0
              object Label1: TLabel
                Left = 0
                Top = 4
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
                Left = 50
                Top = 4
                Width = 5
                Height = 13
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clMaroon
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object ToolbarSep975: TToolbarSep97
                Left = 55
                Top = 0
              end
              object Label8: TLabel
                Left = 61
                Top = 4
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
                Left = 141
                Top = 4
                Width = 5
                Height = 13
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clMaroon
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object ToolbarSep976: TToolbarSep97
                Left = 270
                Top = 0
              end
              object TotalPrintsCapLbl: TLabel
                Left = 152
                Top = 4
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
                Left = 265
                Top = 4
                Width = 5
                Height = 13
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clMaroon
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object ToolbarSep977: TToolbarSep97
                Left = 146
                Top = 0
              end
              object Label15: TLabel
                Left = 276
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
                Left = 332
                Top = 1
                Width = 5
                Height = 18
                Font.Charset = ANSI_CHARSET
                Font.Color = clMaroon
                Font.Height = -16
                Font.Name = 'Verdana'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object TotalPaginasLbl: TLabel
                Left = 260
                Top = 4
                Width = 5
                Height = 13
                Align = alCustom
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clMaroon
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsBold]
                ParentFont = False
              end
            end
            object Toolbar975: TToolbar97
              Left = 0
              Top = 0
              Caption = 'Tarifas'
              DockableTo = [dpTop, dpBottom]
              DockPos = 0
              TabOrder = 1
              object TarifaComboBox: TComboBox
                Left = 0
                Top = 0
                Width = 145
                Height = 21
                Style = csDropDownList
                ItemHeight = 13
                TabOrder = 0
                OnChange = TarifaComboBoxChange
              end
            end
          end
        end
        object Dock971: TDock97
          Left = 0
          Top = 0
          Width = 782
          Height = 113
          BoundLines = [blTop]
          OnRequestDock = Dock974RequestDock
          object TimeTB: TToolbar97
            Left = 0
            Top = 0
            Caption = 'Tiempo'
            DockPos = 0
            TabOrder = 0
            object ToolbarButton971: TToolbarButton97
              Left = 180
              Top = 0
              Width = 101
              Height = 52
              Action = StopLockCmd
              DropdownCombo = True
              DropdownMenu = PopupMenu1
              Glyph.Data = {00000000}
              GlyphMask.Data = {00000000}
              ImageIndex = 1
              Images = ImageList32x32
              Layout = blGlyphTop
            end
            object ToolbarButton972: TToolbarButton97
              Left = 0
              Top = 0
              Width = 90
              Height = 52
              Action = ModifyTimeCmd
              Glyph.Data = {00000000}
              GlyphMask.Data = {00000000}
              ImageIndex = 0
              Images = ImageList32x32
              Layout = blGlyphTop
            end
            object PauseTBtn: TToolbarButton97
              Left = 90
              Top = 0
              Width = 90
              Height = 52
              Action = PauseUnpauseClientCmd
              Glyph.Data = {00000000}
              GlyphMask.Data = {00000000}
              ImageIndex = 2
              Images = ImageList32x32
              Layout = blGlyphTop
            end
          end
          object MsgsCtrlTB: TToolbar97
            Left = 294
            Top = 0
            Caption = 'Mensajes y control'
            DockPos = 294
            TabOrder = 1
            object ToolbarButton973: TToolbarButton97
              Left = 270
              Top = 0
              Width = 90
              Height = 52
              Action = StartVNCCmd
              Glyph.Data = {00000000}
              GlyphMask.Data = {00000000}
              ImageIndex = 7
              Images = ImageList32x32
              Layout = blGlyphTop
            end
            object ToolbarButton974: TToolbarButton97
              Left = 0
              Top = 0
              Width = 90
              Height = 52
              Action = SendMessageCmd
              Glyph.Data = {00000000}
              GlyphMask.Data = {00000000}
              ImageIndex = 6
              Images = ImageList32x32
              Layout = blGlyphTop
            end
            object ToolbarButton975: TToolbarButton97
              Left = 90
              Top = 0
              Width = 90
              Height = 52
              Action = SendFileCmd
              Glyph.Data = {00000000}
              GlyphMask.Data = {00000000}
              ImageIndex = 5
              Images = ImageList32x32
              Layout = blGlyphTop
            end
            object ToolbarButton976: TToolbarButton97
              Left = 180
              Top = 0
              Width = 90
              Height = 52
              Action = StartChatCmd
              Glyph.Data = {00000000}
              GlyphMask.Data = {00000000}
              ImageIndex = 4
              Images = ImageList32x32
              Layout = blGlyphTop
            end
            object ToolbarButton9710: TToolbarButton97
              Left = 360
              Top = 0
              Width = 90
              Height = 52
              Action = OpenFTPCmd
              Glyph.Data = {00000000}
              GlyphMask.Data = {00000000}
              ImageIndex = 13
              Images = ImageList32x32
              Layout = blGlyphTop
            end
          end
          object PowerCtrlTB: TToolbar97
            Left = 0
            Top = 56
            Caption = 'Control de energ'#237'a'
            DockPos = 0
            DockRow = 1
            TabOrder = 2
            Visible = False
            object ToolbarButton977: TToolbarButton97
              Left = 372
              Top = 0
              Width = 90
              Height = 52
              Action = PowerOffCmd
              Glyph.Data = {00000000}
              GlyphMask.Data = {00000000}
              ImageIndex = 12
              Images = ImageList32x32
              Layout = blGlyphTop
            end
            object ToolbarButton978: TToolbarButton97
              Left = 0
              Top = 0
              Width = 90
              Height = 52
              Action = PowerOnCmd
              Glyph.Data = {00000000}
              GlyphMask.Data = {00000000}
              ImageIndex = 8
              Images = ImageList32x32
              Layout = blGlyphTop
            end
            object ToolbarButton979: TToolbarButton97
              Left = 96
              Top = 0
              Width = 90
              Height = 52
              Action = LoggoutCmd
              Glyph.Data = {00000000}
              GlyphMask.Data = {00000000}
              ImageIndex = 9
              Images = ImageList32x32
              Layout = blGlyphTop
            end
            object ToolbarButton9712: TToolbarButton97
              Left = 282
              Top = 0
              Width = 90
              Height = 52
              Action = RestartCmd
              Glyph.Data = {00000000}
              GlyphMask.Data = {00000000}
              ImageIndex = 11
              Images = ImageList32x32
              Layout = blGlyphTop
            end
            object ToolbarSep971: TToolbarSep97
              Left = 90
              Top = 0
            end
            object ToolbarSep973: TToolbarSep97
              Left = 276
              Top = 0
            end
            object ToolbarButton9713: TToolbarButton97
              Left = 186
              Top = 0
              Width = 90
              Height = 52
              Action = SuspendClientCmd
              Glyph.Data = {00000000}
              GlyphMask.Data = {00000000}
              ImageIndex = 10
              Images = ImageList32x32
              Layout = blGlyphTop
            end
          end
        end
        object Dock973: TDock97
          Left = 0
          Top = 162
          Width = 782
          Height = 9
          BoundLines = [blBottom]
          Position = dpBottom
          OnRequestDock = Dock974RequestDock
        end
        object Dock974: TDock97
          Left = 0
          Top = 113
          Width = 9
          Height = 49
          BoundLines = [blLeft]
          Position = dpLeft
          OnRequestDock = Dock974RequestDock
        end
        object Dock975: TDock97
          Left = 773
          Top = 113
          Width = 9
          Height = 49
          BoundLines = [blRight]
          Position = dpRight
          OnRequestDock = Dock974RequestDock
        end
      end
      object ScreenShotTabSheet: TTabSheet
        Caption = 'Pantalla'
        ImageIndex = 17
        object ScreenShotScrollBox: TScrollBox
          Left = 0
          Top = 28
          Width = 766
          Height = 465
          Align = alClient
          TabOrder = 0
          object ScreenShotImage: TImage
            Left = 0
            Top = 0
            Width = 762
            Height = 461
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
          Width = 766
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
          end
        end
      end
    end
  end
  object DockTop: TDock97
    Left = 0
    Top = 0
    Width = 990
    Height = 9
    BoundLines = [blTop]
  end
  object DockBottom: TDock97
    Left = 0
    Top = 528
    Width = 990
    Height = 65
    BoundLines = [blBottom]
    Position = dpBottom
    object EventLogTB: TToolWindow97
      Left = 0
      Top = 0
      Caption = 'Regitro de eventos'
      ClientAreaHeight = 60
      ClientAreaWidth = 977
      DockableTo = [dpTop, dpBottom]
      DockPos = 0
      FullSize = True
      HideWhenInactive = False
      TabOrder = 0
      OnDockChangingEx = EventLogTBDockChangingEx
      OnResize = EventLogTBResize
      object EventListView: TListView
        Left = 0
        Top = 3
        Width = 977
        Height = 57
        Align = alClient
        Columns = <
          item
            Width = 800
          end>
        ColumnClick = False
        HideSelection = False
        ReadOnly = True
        RowSelect = True
        ShowColumnHeaders = False
        SmallImages = ImageList1
        TabOrder = 0
        ViewStyle = vsReport
        OnDblClick = EventListViewDblClick
        OnKeyDown = EventListViewKeyDown
      end
      object EventLogTBSplitPanel: TPanel
        Left = 0
        Top = 0
        Width = 977
        Height = 3
        Cursor = crVSplit
        Align = alTop
        BevelOuter = bvNone
        FullRepaint = False
        TabOrder = 1
        OnMouseMove = EventLogTBSplitPanelMouseMove
      end
    end
  end
  object IconViewPanel: TPanel
    Left = 0
    Top = 9
    Width = 193
    Height = 519
    Align = alLeft
    BevelInner = bvLowered
    BevelOuter = bvNone
    FullRepaint = False
    PopupMenu = TabControlPopupMenu
    TabOrder = 4
    object Bevel2: TBevel
      Left = 1
      Top = 514
      Width = 191
      Height = 4
      Align = alBottom
      Shape = bsSpacer
    end
    object IconViewTabControl: TTabControl
      Left = 1
      Top = 1
      Width = 191
      Height = 504
      Align = alClient
      HotTrack = True
      PopupMenu = TabControlPopupMenu
      TabOrder = 0
      OnChange = IconViewTabControlChange
    end
    object DockClientsBottom: TDock97
      Left = 1
      Top = 505
      Width = 191
      Height = 9
      Position = dpBottom
      OnInsertRemoveBar = DockClientsBottomInsertRemoveBar
    end
  end
  object MainMenu1: TMainMenu
    Left = 216
    Top = 264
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
    object Aciones1: TMenuItem
      Caption = 'Acciones'
    end
    object ShowMenu: TMenuItem
      Caption = 'Ver'
      SubMenuImages = ImageList1
      object Barrasdeherramientas1: TMenuItem
        Caption = 'Barras de herramientas'
        OnClick = Barrasdeherramientas1Click
      end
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
      object Ventas1: TMenuItem
        Caption = 'Ventas'
        OnClick = Ventas1Click
      end
      object N26: TMenuItem
        Caption = '-'
      end
      object Caja1: TMenuItem
        Caption = 'Caja'
        object Abrircaja1: TMenuItem
          Caption = 'Abrir caja'
          OnClick = Abrircaja1Click
        end
        object Cerrarcaja1: TMenuItem
          Caption = 'Cerrar caja'
          OnClick = Cerrarcaja1Click
        end
        object N25: TMenuItem
          Caption = '-'
        end
        object Cierregeneral1: TMenuItem
          Caption = 'Cierre general'
          OnClick = Cierregeneral1Click
        end
        object N27: TMenuItem
          Caption = '-'
        end
        object Consultar1: TMenuItem
          Caption = 'Consultar'
          OnClick = Consultar1Click
        end
      end
      object Egresos1: TMenuItem
        Caption = 'Egresos'
        object Nuevoegreso1: TMenuItem
          Caption = 'Nuevo egreso'
          OnClick = Nuevoegreso1Click
        end
        object Consultaregresos1: TMenuItem
          Caption = 'Consultar egresos'
          OnClick = Consultaregresos1Click
        end
      end
      object N24: TMenuItem
        Caption = '-'
      end
      object Inventario1: TMenuItem
        Caption = 'Inventario de productos...'
        ImageIndex = 32
        OnClick = Inventario1Click
      end
      object Ajustesdeinventario1: TMenuItem
        Caption = 'Ajustes de inventario'
        OnClick = Ajustesdeinventario1Click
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
      object N28: TMenuItem
        Caption = '-'
      end
      object Consultarfacturas1: TMenuItem
        Caption = 'Consultar facturas...'
        OnClick = Consultarfacturas1Click
      end
      object Consultartiemposcanselados1: TMenuItem
        Caption = 'Consultar tiempos cancelados...'
        OnClick = Consultarfacturas1Click
      end
      object N29: TMenuItem
        Caption = '-'
      end
      object ConsolaSQL1: TMenuItem
        Caption = 'Consola SQL...'
        OnClick = ConsolaSQL1Click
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
      494C010126002700040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      000000000000360000002800000040000000A0000000010020000000000000A0
      0000000000000000000000000000000000000000000000000000FEFEFE00FCFC
      FC00FAFAFA00F7F7F700F5F5F500F4F4F400F4F4F400F5F5F500F7F7F700F9F9
      F900FCFCFC00FEFEFE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FEFEFE00F8F8F800EFEFEF00E5E5
      E500DCDCDC00D4D4D400CDCDCD00C3C3C700C2C2C600CBCBCB00D2D2D200DADA
      DA00E4E4E400EDEDED00F7F7F700FEFEFE000000000000000000EB660000EB66
      0000EB660000EB660000EB660000EB660000EB660000EB660000EB660000EB66
      0000EB660000EB66000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FEFE
      FE00EFEFFA008282E3002F2FCD000B0BC4000B0BC4002F2FCD008282E300EFEF
      FA00FEFEFE000000000000000000000000000000000000000000EB660000FFD1
      5500FFB24200FFA73000FFB12600FFBA2200FFB61C00FFA01700F5921C00EE92
      2300F57B0300EB66000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000D4D4
      F7002828CE000C0CD1000D0DE4000D0DEE000D0DEE000D0DE4000C0CD1002828
      CE00D4D4F7000000000000000000000000000000000000000000EB660000FFCF
      7000EEB45D00FFBC580000000000E4F4FF00E6F5FF0000000000FFAF4700DF9C
      4F00E69C4400EB66000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000EAEAFB002525
      D3001414ED001616FB001616FB001616FB001616FB001616FB001616FB001414
      ED002525D300EAEAFB0000000000000000000000000000000000EB660000FFD2
      7700FFC66900FFD96900E3AB5C005194FA0065ADFF00B6966C00FFC64F00EAA8
      5A00F0A75200EB66000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000006F6FE1001C1C
      EF001F1FF8001F1FF8001F1FF8001F1FF8001F1FF8001F1FF8001F1FF8001F1F
      F8001C1CEF006F6FE10000000000000000000000000000000000EB660000FFDD
      7B00FFC96C00FFDE7F0056441F005F49160061471000583E0E00FFCF6300FCBB
      5C00FFB64D00EB66000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F9F9FE002424DC003B3B
      F5003A3AE9003939EA003232EA003131EC003131ED003131EE003232EF002C2C
      F0002929F5002323DC00F9F9FE00000000000000000000000000EB660000FFE9
      7300FFE09D00FFF2C100FFF5BB00FFF5B000FFF6A800FFE69500FFD58000FFC9
      5000ADA8A300EB66000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D3D3F5003838E1006666
      F500AFAFEE00000000000000000000000000000000000000000000000000A8A8
      F6003F3FF2003A3AE100D3D3F500000000000000000000000000EB660000CAD4
      DB0000000000000000000000000000000000FFFFF300FFF5C500FFE9AD00FFD3
      7400E7BA8200EB66000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CCCCF3004343DF007B7B
      F400B3B3EF00000000000000000000000000000000000000000000000000B0B0
      F7007777F3004545DF00CCCCF300000000000000000000000000EB660000EB66
      0000EB660000EB660000EB660000EB660000EB660000EB660000EB660000EB66
      0000EB660000EB66000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000ECECFA002A2AD4008C8C
      F2007A7AEB007B7BEB007B7BED007C7CEE007C7CEF007C7CF0007B7BF1007A7A
      F1008C8CF2002D2DD400ECECFA00000000000000000000000000967A51000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008061440000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000004747D7007474
      E9009F9FF300A1A1F400A1A1F400A1A1F400A1A1F400A1A1F400A1A1F4009F9F
      F3007575E9004848D70000000000000000000000000000000000795A39000000
      0000552600005C554900552C0000100000000000000000000000000000000600
      0000000000006245210000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C3C3EF002B2B
      D8009191EE00A4A4F100AEAEF300B2B2F400B2B2F400AEAEF300A4A4F1009191
      EE002B2BD800C3C3EF00000000000000000000000000000000009F9A8B00FFFF
      F600FFFFF400FFFFF500FFFFFB0000000000FFFFFC00FFFFEE00FFFFE900FFFF
      E200FFFFDE00A0937C0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000009292
      E4003737DD009797F100A2A2F200A2A2F200A2A2F200A2A2F2009898F1003939
      DD009292E400000000000000000000000000000000000000000095662800FFCB
      5F00FFCD6300FFCF6B00FFD36F00FFCD6E00FFCE6800FFC65E00FFB54B00EB9E
      3F00E68F3200753F090000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000B6B6EB003A3AD6004D4DE1006D6DED006F6FED005252E2003B3BD600B6B6
      EB00000000000000000000000000000000000000000000000000A67E3D00FFED
      8F00FFF3AF00FFFACB00FFFFD900FFFED800FFFBC500FFE9AD00FFDD8400FFC3
      6700FFB554008A551C0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FEFEFF00CECEF100A4A4E500A4A4E500CECEF100FEFEFF000000
      0000000000000000000000000000000000000000000000000000A6A6A600988B
      7600847E73008080770080807800807B6F008078640080705300826B4300835F
      3300865C2800A6A6A60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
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
      000000000000F2F1F00022201E00515151000000000000000000000000000000
      000000000000000000000000000000000000FDFDFC00F5F2EE00FEFDFD000000
      000000000000000000000000000000000000000000000000000000000000D3D3
      D9003C5A85002B54810040506C005B5E6C00747478008D8D8D00A2A2A200B1B1
      B100BABABA00C2C2C200CBCBCB00DADADA000000000000000000000000000000
      0000ECE9E300D3C8B200EBE6DA00FBFAF9000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000E1E7F200B0BB
      DB008E9BC9009F9FAC0034312B003C3C3E000000000000000000000000000000
      000000000000000000000000000000000000FAF9F800C7B29C00DDD0C100FEFD
      FD00000000000000000000000000000000000000000000000000FCFCFC006473
      B20040DEFF004EB3C700308DAD001F96D1001388D600136EBF001A5396002A47
      7800404A6900595B6B0076767A00ABABAB000000000000000000000000000000
      0000FAFAF800DBD2BC00EEDDB600EAE4D100FAF8F500FBFAF800FDFCFB00FFFF
      FE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000B9C8E6007B93C4005171AE006588D2005F80
      D0004768BB00D1DAF50088837B00626061000000000000000000000000000000
      00000000000000000000000000000000000000000000CFBCA500AA824B00DDD0
      BF00000000000000000000000000000000000000000000000000ECECF000286E
      BF0060D3F400B37B5B00E2A98400C1947100A6987C0082A39D005FB0CC0043B8
      F6002FB1FF00239EFF001361D30060606C000000000000000000FFFFFE00F3F2
      EF00E6E1D500E3DAC100F8E9BE00F9ECC200E6D9B800E3D0B200E7D5BC00F3E8
      DC00FBF9F6000000000000000000000000000000000000000000000000000000
      0000F5F6F900A4B8D8007598CE0093B0DF00A9C9F400A8C5F600A9C7F4008FB4
      E90080A3DF00EEF3FB00D5D3D100B8B7B7000000000000000000000000000000
      00000000000000000000000000000000000000000000E3D8CC00A4753100AE85
      4B00ECE4DC000000000000000000000000000000000000000000A3A4C70031A9
      F4006AA3B400E4B48B00FFCFC400FFD6BD00FFDCB600FBC89D00E6B38400C4A0
      78009F9B7F007CAAAA0059CEFF003A4C80000000000000000000F2EFE900E1CE
      B000E7D2AA00F6E6BB00FBF0C500FCF5CB00FCF2C700F9E8BB00F4DAAA00EECA
      9F00E9CDB400FAF8F3000000000000000000E3E3E300F4F4F400F5F7F700D6DA
      DD00B6BCBF00ABA9A600A49E9400A19C9500EAE5DB00FCF7EF00E5E2DA00C5C5
      C200BAAEA200DFCFBD00E7EBF000F7F7F8000000000000000000000000000000
      0000FDFDFC00DBCEC000EDE6E0000000000000000000EAE3DC00A77A3A009F68
      1600C3A88400FCFBFB00000000000000000000000000FBFBFB004A60AE0051CF
      FF0097908000FDD5BA00F4BBB900FDDEBF00FEDDBF00FFE6CB00FFE7CB00FFE7
      C900FFD1AE00D1A062002789D20075798A0000000000F4EDE600EDCDA500F5D6
      A400F7E0B000F9EABD00FBF3C900FDF9D200FCF4CB00FAECC000F8E2B400F7D9
      A700F3C89300E6C4A000FAF5F10000000000ECEDED00C2C3C60097A0A7007573
      710065442D0079441D0065310A007F69570000000000F7F6F500F2F2F100EAED
      F000D2C8BC00C38A5000C1A18300F0EFEF000000000000000000000000000000
      0000DDCFB900B8955900E4DACD0000000000FCFCFC00D7C6B200A47329009E66
      1000A97D3E00EAE2D900000000000000000000000000DCDCE6001C64CF0072C9
      EB00C8A07D00FCD3D100F6CBC500FCE3CA00FDE0CA00AEA08100E2C5B000FFDD
      C500F4C9AC00F8D8AB003F466600CCCCCC00FCF9F700EED4B600F4D09E00F6D8
      A600F7DFAF00F9E8BB00FBEFC400FCF2C800FBEFC400F9E8BB00F7DFB000F6D6
      A400F4D09B00EFBE8800EACEB400FDFBFA000000000000000000A4A4A4006E25
      00008E3C0C00AE652B008E552100928B810000000000F3F4F400F5F5F500F0F5
      FA00E0D8D100DCAB7400DCA7700000000000000000000000000000000000E1D4
      C200C39C4600C4983300CDB79100D7C4A500C9AE8100B4893E00A67014009F67
      1000A26F2300D4C3AE000000000000000000FEFEFE008C8EC20039A0FD0095B0
      AD00EDC4A400F5C7D500F8E1D200FFE9DB00CFC3A7003AA44B0060915700DFBB
      AC00F5CBB400F8CEA0009B8B7800E5E5E500F4EBE000EDC89E00F6D6AB00F5D6
      A400F7DCAB00F8E3B400F9E8BB00FAEABD00F8E7BA00F8E2B300F6DBAA00F5D3
      9F00F3CB9600F1C28A00E8B98D00F6EEE60000000000ECEAE900762601009B38
      0B00CB682300D29F6400CBB69700D4CCC10000000000F8F9FA00F5F6F600EAEF
      F400DCD5CF00E2B48000E3B98900000000000000000000000000E3D8C900C59E
      4D00D3A21F00D6A62200CFA12A00C8992400C08E1D00B7821600AB751300A56F
      1A00A26E2000C8B092000000000000000000F9F9F9003652BD0069C8FF00B8A6
      8500F9D6D300F3CBD800F7EBDE00FCE4DE0081B178006AE89F005CDB8D006096
      5A00EBD6CB00A1867000C0C0C000EEEEEE00F0DCCB00EEC49600F7DAB600F4D1
      9D00F5D5A300F7DBAA00F7DEAF00F7E0B000F7DEAE00F6DAA800F5D4A100F3CD
      9800F2C68F00F0BF8600E8AF7900ECD5C10000000000A3806F00731F00009F4E
      1400C5925300ABC4C100E1CFAA00E5C89C00F9F2EC0000000000FEFFFF00E8EC
      F100E4D7C700EDCBA300E7BF90000000000000000000E6DCCF00C19C5200CF9E
      1F00DCAB1C00E2B21E00DDAC1C00D2A01A00C6921800BB871A00B3812400AA77
      2500A3702300C9B295000000000000000000C3C3DE001A5DE50095CEE200D8B6
      9100F7D3EC00F3E0E400FCEEEC00CAD0B8005BC6750069BA720066CF84005DE8
      9B005B9957006E6B6D00B5B5B500DCDCDC00F2E3D400EEC99E00F7DCBA00F3CE
      9B00F4CF9A00F5D4A100F5D6A400F5D7A500F5D6A200F5D29E00F3CD9800F2C7
      9000F1C18800EFBA8000E7AB7400ECD2BB00000000006F290B00A34F1600E0AF
      6C00CFDCD300CAEEFD00D7EBF100DCBE8000F8E1C2000000000000000000ECF1
      F500EEDCC700F5DCBD00EFD2AC0000000000F9F7F600C5AA8100C99E3B00D5A7
      2900DFB02400E6B82400E1B12300D6A62500CC9E2D00C4963600B98A3300AC7A
      2900A7783400DACBB9000000000000000000646EC800499EFF00B5BEAA00F2CE
      BE00F7D3EF00FCF3F100FFF1F40069BA6A0064BA6B00EBDED800C8D2B9006ECA
      780053EE950042815000A5A5A500C0C0C000F9F3EC00F2D6B700F8DBBA00F5D2
      A700F2C89200F3CC9700F3CE9900F3CE9A00F3CD9700F2CA9400F2C68F00F0C0
      8800EFBB8100EEB67A00E9B38200F2E2D6000000000094380D00DA7E2D00F2C1
      6B009FC5C700AED7E100B9E2DE00BAD3BB00F1EADB000000000000000000ECF0
      F400F2E2CF00FBE6C800F5E1C6000000000000000000E3D8C900CBAD7700DFBF
      6E00E5C36200E7C35800E4BE5400DCB65100D2AA4C00C69C4200B98B3700AC7D
      3400BB9D7600F5F1EE0000000000000000001246D80087CEFD00CEB99200FFDD
      F100FCDEEE00DEDBD400E6DBDB00C4D2B600F1EAE300FFF3F500FFF7EE009592
      A5004E80680045E67100448E5500B2B2B200FEFEFD00F5E6D900F7DBBF00F6D7
      B200F1C69200F1C48D00F1C48D00F2C58E00F1C38C00F1C18900F0BE8500EEB9
      7E00EDB37800EEB67D00EDC6A600FAF7F500000000009D471500E4913E00FCCF
      7B00CED9C500C3E2EE00E2F0E100CCE2D700F0F1EE000000000000000000ECEF
      F300F3E6D500FFEFD500F9EAD100000000000000000000000000E2D6C700CEB2
      7B00E1C37600E1C16F00D7B56200D1AD5900C8A15100BE974E00B8945A00C7AE
      8F00EFEAE4000000000000000000000000003D66E100BCE3E400E9C79200EED7
      D0005F9C52001A8A15001980120056834000EFDDCE00FFF2E000E7E1C200475A
      9700D9D9D900CEE3CD0051CF6000458A490000000000FAF7F500F3E2C600F6CE
      A600F2C99B00F3CEA200F1C28D00F0BD8400EFBC8200EEB98000EEB77C00ECB2
      7500EFB67C00EDB58800F5E8DE000000000000000000B38B6A00F7A44F00FDE8
      BB00CBE4EA00CEECF500EEF5E500DFD9B200F3F1EC000000000000000000F2F3
      F600F4E9D900FFF7E200FDF0DE0000000000000000000000000000000000E0D4
      C400CFB17800CFB06D00D0BC9E00DED0B900DDCEBA00E0D4C500EDE7E000FCFB
      FA0000000000000000000000000000000000BCC3F000738AE4007086E0006489
      830051CA4C0053DD510046D84000228C32008DACC500AACCD700608BEA00B0B5
      D300F4F4F400FEFEFE00FCFEFC00D3ECD3000000000000000000FCFAF600EFDA
      C500F6DABE00F5D6B500F5D2AC00F2C89A00EFBB8400EFB98200EEB67E00EEB6
      8300EABB9000F6E9E000FEFEFE000000000000000000E5E4E400E2852E00E4AB
      5E00BFCDBB00F2DB9F00F3E8C400DFDDCA00F3EFEB0000000000000000000000
      0000FFFCF500FFFFF100FFF9EC0000000000000000000000000000000000FEFE
      FE00DFD2C100C0A27500E5DCD000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000DCE0
      D7008ABF820093DE930076B86D009BA0A90097A9F60090A6F900D2D7F600FAFA
      FA00FEFEFE00000000000000000000000000000000000000000000000000FEFC
      FB00F3E9DF00F2DCC800F0D4B900EFCEAF00EDC09900ECC09700EEC6A200EFD7
      C100FAF5EF000000000000000000000000000000000000000000CEC8C300EBB3
      7400FFFAE900FBDFB100F7D9AD00FADAAF00FFEFD900E1D2C500D5D4D400F3F3
      F300EFEFF000EDECEC00F3EEE800000000000000000000000000000000000000
      0000FDFDFC00DDD1C500EDE7E100000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FDFBFA00F9F3ED00F8EEE700F8ECE500F8EEE700FBF6F200FFFE
      FE0000000000000000000000000000000000000000000000000000000000F7F6
      F50000000000FCFFFF00FBF5EC00EDE5DD0000000000F7F7F700000000000000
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
      000000000000000000000000FFFFFF00C003FFFF000000000000C00300000000
      E007C00300000000E007C24300000000C003C00300000000C003C00300000000
      8001C0030000000087E1CF030000000087E1C003000000008001DFFB00000000
      C003C00300000000C003C10300000000E007C00300000000F00FC00300000000
      F81FC00300000000FFFFFFFF00000000E000F1FFFFF8FF1FE000F0FFFFC0FF0F
      C000F00FFE00FF8FC000C007F000FF87C000C0030000F183800080010080F103
      80000000C081E003000000008081C00300000000804180030000000080610003
      0000000080618003000000008061C007000080018061E00F0000C0018071E1FF
      E007E007C001F1FFFFFFF80FE8BFFFFF800080008000FFFF000000000000FE3F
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
    Height = 32
    Width = 32
    Left = 344
    Top = 272
    Bitmap = {
      494C01010E001300040020002000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      000000000000360000002800000080000000A000000001002000000000000040
      0100000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FCFCFC00DFDFDF00BDC0C5006172
      D1000B299F00142B880007269D0007269D0007269D0007269D0007269D000726
      9D0007269D0007269D0007269D0007269D0007269D0007269D0007269D000726
      9D0007269D0007269D0007269D0007269D0007269D0007269D0007269D000726
      9D0007269D001834A400AFBACC00F2F2F2000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008E8B8A009EA8B9001B38A500082F
      C000082FC000082FC0001C3CBC001C3CBC001C3CBC001C3CBC001C3CBC001C3C
      BC001C3CBC001C3CBC001C3CBC001C3CBC00082FC000082FC000082FC000082F
      C000082FC000082FC000082FC000082FC000082FC000082FC000082FC000082F
      C000082FC00007269D000B299F009FA5B1000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FEFEFE00FEFEFE00FDFDFD00FDFDFD00FEFEFE00FEFEFE000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FAEEEA003148C300082FC000082F
      C0001E41C3001E41C3002348CD002348CD002348CD002348CD002348CD002348
      CD002348CD002348CD002348CD001E41C3002348CD002348CD002348CD002348
      CD000939DB002348CD000939DB000939DB000939DB000939DB000939DB000939
      DB00082FC000082FC00007269D002640A9000000000000000000000000000000
      00000000000000000000FCFCFC00F6F6F600EFEFEF00E7E7E700E0E0E000D9D9
      D900D3D3D300CDCDCD00CACACA00C7C7C700C6C6C600C6C6C600C8C8C800CACA
      CA00CFCFCF00D6D6D600DFDFDF00E9E9E900F3F3F300FBFBFB00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000082FC0000939DB002348
      CD001648E4002348CD002C51E2002C51E2002C51E2002C51E2002C51E2002C51
      E2002C51E2002C51E2002C51E2002C51E2002C51E2002C51E2001648E4001648
      E4001648E4001648E4001648E4001648E4000939DB000939DB000939DB000939
      DB000939DB000939DB00082FC00007269D000000000000000000000000000000
      0000FCFCFC00EEEEEE00D4D5D500C5C6C600B7B8B800ABACAC00A1A2A2009999
      9A00939494008E8F8F008A8B8B00878888008586860083838300848484008586
      8600898A8A008E8F8F00949595009E9E9F00ACACAD00C5C5C500E7E7E700FDFD
      FD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FEFEFE000939DB000939DB001648
      E4002348CD002C51E2002C51E2003959E4003959E4003959E4003959E4003959
      E4002C51E2003959E4002C51E2002C51E2002C51E2002C51E2002C51E2002C51
      E2002C51E2001648E4001648E4001648E4001648E4001648E4000939DB000939
      DB000939DB002348CD00082FC00007269D0000000000FEFEFE00FAFAFA00F4F4
      F400EAEAEA00DBDBDB002C414B00294554002845530028445300274452002743
      5100264250002642500025414F0024404F0024404E00243F4E00233F4D00233F
      4D00223E4D00223E4C00223E4C00223E4C00223E4C00535E6300CDCDCD00E4E4
      E400F1F1F100FAFAFA0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FEFEFE000939DB000939DB002C51
      E2002C51E2002C51E2003959E4003959E4003959E4003959E4003959E4004664
      E7008799FA00B3C8F100EAF3FD0000000000FEFEFE00FEFEFE00EAF3FD00B3C8
      F1007589FC002C51E2001648E4001648E4001648E4001648E4001648E4000939
      DB000939DB002348CD00082FC00007269D00FCFCFC00F2F2F200E9E9E900E0E0
      E000D7D7D700CECECE0036505C003A607200395F7100395E7000385D6F00375C
      6E00365B6D00355A6C0035596C0034596B0033586A0032576900315668003055
      6700305466002F5365002E5264002D5163002D51630053626800B3B3B300BDBD
      BD00CBCBCB00DDDDDD00EFEFEF00FEFEFE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000939DB001648E4002C51
      E2002C51E2003959E4003959E4003959E4004664E7004664E7008799FA00F5F6
      FE00F9FEFE00F9FEFE00F9FEFE00F9FEFE00F9FEFE00F9FEFE00F9FEFE000000
      000000000000F5F6FE008799FA001648E4001648E4001648E4001648E4001648
      E4000939DB002348CD00082FC00007269D00FAFAFA00EFEFEF00E5E5E500DADA
      DA00D0D0D000C7C7C7003E586400466D7F00466C7F00456C7E00446B7D00436A
      7C0042697B0042687A0041677900406678003F6578003E6477003E6476003D63
      75003C6274003B6173003A6072003A5F7100395E700052616700A6A6A600AFAF
      AF00BBBBBB00D0D0D000E7E7E700FCFCFC000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000939DB001648E4002C51
      E2003959E4003959E4004664E7004664E7004664E700B3C8F10000000000FEFE
      FE00EAF3FD009FACFA006882EA003959E4003959E4003959E4006486FE0078B9
      E500DAF0FB00F9FEFE00FEFEFE00B3C8F1001648E4001648E4001648E4000939
      DB000939DB002348CD00082FC00007269D0000000000FBFBFB00F3F3F300E8E8
      E800A4A7A800495A61003F5B6700537B8D00527A8C0051798B0050788B005077
      8A004F7789004E7688004D7587004C7486004C7385004B7284004A7183004970
      8200486F8200486F8100476E8000466D7F00456C7E00354C55003C4F57008D90
      9100D7D7D700EDEDED00FCFCFC00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000939DB002C51E2003959
      E4003959E4004664E7004664E700546FE700B3C8F10000000000000000009FAC
      FA004664E7004664E7004664E7004664E7003959E4003959E4003959E4003959
      E4002C51E2008799FA00F9FEFE00FEFEFE009FACFA001648E4001648E4001648
      E4000939DB002348CD001C3CBC0007269D00000000000000000000000000FEFE
      FE00AEB1B200668B9C00476573005F889B005E879A005E8799005D8698005C83
      95003C566200344B5600314852002F444E002C404A002A3D4600273A42003349
      5400557D8F00547C8E00537B8E00527A8D00517A8C00415F6C0064899A00ADB0
      B100000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FEFEFE000939DB002C51E2003959
      E4003959E4004664E700546FE7008799FA00FEFEFE00000000008698DE004664
      E7004664E7004664E7004664E7004664E7003959E4003959E4003959E4003959
      E4003959E4002C51E2007589FC00FEFEFE00F9FEFE008799FA001648E4001648
      E4001648E4002348CD001C3CBC0007269D000000000000000000000000000000
      0000B0B3B400608394004D6B79006B96A8006B95A8006A94A7006993A6006993
      A600749FB20075A0B300749FB200739EB100729CB000709AAD006E98AB006993
      A600618A9D00608A9C005F899B005F889B005E879A003D5A67005D819100B0B3
      B400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001648E4002C51E2003959
      E4004664E700546FE700546FE700F5F6FE00FEFEFE009FACFA00546FE7004664
      E700546FE7004664E7004664E700FEFEFE00FEFEFE00FEFEFE003959E4003959
      E4002C51E2002C51E2002C51E2008799FA00F9FEFE00F5F6FE002C51E2001648
      E4001648E4002348CD001C3CBC0007269D000000000000000000000000000000
      0000B0B3B4005C7E8E004F6E7C006F9AAD006F9AAD006F9AAD006F9AAD006F9A
      AD006F9AAD006F99AC006F99AC006E99AC006E99AC006E98AB006E98AB006D98
      AA006D97AA006C96A9006C96A9006B95A8006A94A700415F6C00597C8C00B0B3
      B400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001648E4002C51E2004664
      E7004664E7004664E7008799FA00FEFEFE00EAF3FD00546FE700546FE7004664
      E7004664E7004664E7004664E700FEFEFE0000000000000000003959E4003959
      E4002C51E2002C51E2002C51E2001648E400EAF3FD00F9FEFE007589FC001648
      E4001648E4002348CD001C3CBC0007269D000000000000000000000000000000
      0000B0B3B400587A89004F6E7C006F9AAD006F9AAD006F9AAD006F9AAD006F9A
      AD006F9AAD006F9AAD006F9AAD006F9AAD006F9AAD006F9AAD006F9AAD006F9A
      AD006F9AAD006F9AAD006F9AAD006F9AAD006F9AAD0043616F0056778600B0B3
      B400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000002348CD003959E4004664
      E700546FE700546FE700C6E1F900FEFEFE009FACFA00546FE700546FE700546F
      E700546FE7004664E7004664E70000000000F9FEFE00F9FEFE003959E4003959
      E4002C51E2002C51E2002C51E2001648E4008799FA0000000000B3C8F1001648
      E4001648E4002348CD001C3CBC0007269D000000000000000000000000000000
      0000B0B3B400557685004F6E7C006F9AAD006F9AAD006F9AAD006F9AAD006F9A
      AD006F9AAD006F9AAD006F9AAD006F9AAD006F9AAD006F9AAD006F9AAD006F9A
      AD006F9AAD006F9AAD006F9AAD006F9AAD006F9AAD004462700052738200B0B3
      B400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FEFEFE001648E4003959E4004664
      E700546FE700546FE700EAF3FD00000000006882EA00546FE700546FE7004664
      E7004664E7004664E7004664E70000000000F9FEFE00F9FEFE003959E4003959
      E4002C51E2002C51E2002C51E2001648E400546FE70000000000EAF3FD002C51
      E2001648E4002348CD001C3CBC0007269D000000000000000000000000000000
      0000B0B3B400527382003B5662002F3F440080755100878C9000898E9200898E
      92008A9094008A9194008A9094008B9195008D9498008D9397008D9397009098
      9C0090979B00969FA30097A0A400626352002A3C440041606F004F707F00B0B3
      B400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000002C51E2003959E400546F
      E700546FE700546FE7000000000000000000546FE700546FE700546FE700546F
      E7004664E7004664E7004664E700FEFEFE00FEFEFE00FEFEFE003959E4003959
      E4002C51E2002C51E2002C51E2002C51E2001648E40000000000000000001648
      E4001648E4002348CD001C3CBC0007269D000000000000000000000000000000
      0000B0B3B40050707F004D71820023333A007D683500D6CECB00DCD4D400DCD4
      D400DDD6D500DFD9D800E1DBDA00DED8D700E8E4E400E3DDDC00E2DCDB00F1EE
      EE00E6E0E000F7F5F500F9F8F8009B927B001E2D330050788A004D6D7C00B0B3
      B400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000002C51E2003959E400546F
      E700546FE700546FE7000000000000000000546FE700546FE700546FE700546F
      E7004664E7004664E7004664E700FEFEFE00FEFEFE00FEFEFE003959E4003959
      E4002C51E2002C51E2002C51E2002C51E2001648E40000000000000000001648
      E4001648E4002348CD001C3CBC0007269D000000000000000000000000000000
      0000B0B3B4004E6E7D004F7384001A262C001D232200BCAF9E00DAD3D200DCD5
      D400DAD2D100E0DAD900DDD6D600DFD8D800E7E2E200E2DCDC00E2DCDC00ECE9
      E800EDEAE900DCDBDA00797A7A0017191B0018242900527A8C004C6C7A00B0B3
      B400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000002C51E2004664E700546F
      E700546FE700546FE700FEFEFE00FEFEFE00546FE700546FE700546FE7004664
      E7004664E7004664E7004664E700FEFEFE0000000000000000003959E4002C51
      E2002C51E2002C51E2002C51E2001648E4001648E40000000000FEFEFE002C51
      E2002C51E2002348CD001C3CBC0007269D000000000000000000000000000000
      0000B0B3B4004D6D7B005075860010171A000B11130063605D00D8D1D000DBD4
      D300D9D2D100DFD8D800DCD5D400DFD9D800E2DDDC00E7E2E100E9E5E500C4C0
      BE005958580006060600000000000000000016202500547C8F004A6A7900B0B3
      B400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000002C51E2004664E700546F
      E700546FE700546FE700EAF3FD00FEFEFE006882EA00546FE700546FE700546F
      E7004664E7004664E7004664E70000000000FEFEFE00FEFEFE003959E4002C51
      E2002C51E2002C51E2002C51E2001648E4004664E70000000000F5F6FE001648
      E4002C51E2002348CD001C3CBC0007269D000000000000000000000000000000
      0000B0B3B4004C6C7A00567D8F003C5662003C5662003E4D5400D6CECD00D9D2
      D100DAD2D100DCD5D400DDD7D600E0D9D900E3DEDD00C5BEB100758485003A54
      5F003A535F003A535F0039535F0039535F003E5B6800567E910049697800B0B3
      B400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FEFEFE002C51E200546FE700546F
      E7006882EA00546FE700C6E1F900FEFEFE009FACFA00546FE700546FE7004664
      E7004664E7004664E7004664E70000000000FEFEFE00FEFEFE003959E4002C51
      E2002C51E2002C51E2001648E4002C51E2006882EA00FEFEFE00C6E1F9002C51
      E2002C51E2002348CD001C3CBC0007269D000000000000000000000000000000
      0000B0B3B4004C6C7A00547A8A0045626F0050718000435F6C00B6B1B100D8D0
      CF00DAD2D100DBD3D200DCD4D000CEBB9700898E79004E6D79004A6B7B004A6C
      7B004A6C7C004B6C7C004B6D7D004B6E7E003E5A6600588093004A697700B0B3
      B400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000003959E400546FE7006882
      EA006882EA006882EA009FACFA00FEFEFE00EAF3FD00546FE700546FE700546F
      E7004664E7004664E7003959E400FEFEFE00FEFEFE00FEFEFE003959E4002C51
      E2002C51E2002C51E2002C51E2002C51E200DAF0FB00FEFEFE008698DE002C51
      E2002C51E2002348CD001C3CBC0007269D000000000000000000000000000000
      0000B0B3B4004C6D7B00567C8C005173820060879A005A8193008A909500D5CD
      CC00D3C8BE00D0B47E009F92610064848C005C8597005C8497005B8497005B84
      97005B8496005B8396005B839600587F9200456472005A8395004A697800B0B3
      B400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000002C51E200546FE7006882
      EA006882EA006882EA006882EA00F9FEFE00FEFEFE009FACFA00546FE7004664
      E7004664E7004664E7004664E700FEFEFE00FEFEFE00FEFEFE003959E4002C51
      E2002C51E2002C51E2002C51E2008799FA00FEFEFE00F5F6FE003959E4002C51
      E2002C51E2002348CD001C3CBC0007269D000000000000000000000000000000
      0000B0B3B4004D6E7C00587D8E0055778600648D9F005F879A00657E8A00737F
      8400A5905000718883005E879A005E879A005E8799005D8799005D8699005D86
      99005D8699005D8698005C85980059809200466574005C8597004B6B7900B0B3
      B400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000003959E400546FE7006882
      EA006882EA006882EA006882EA009FACFA00FEFEFE00FEF6F6009FACFA00546F
      E7004664E7004664E7004664E7004664E7003959E4003959E4003959E4003959
      E4002C51E2002C51E200546FE700FEFEFE00FEFEFE008799FA002C51E2002C51
      E2002C51E2002348CD001C3CBC0007269D000000000000000000000000000000
      0000B0B3B4004F707E00597F9000587B8B006892A500618A9D0061899C005D85
      970060899B005C8395005B8193005A8192005A8092005A8092005C8396005F88
      9B005F889B005F889B005E889A005A819300486675005E879A004C6D7B00B0B3
      B400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FEFEFE003959E4006882EA006882
      EA007589FC006882EA006882EA006882EA00C6E1F90000000000FEFEFE009FAC
      FA00546FE7004664E7004664E7004664E7003959E4003959E4003959E4003959
      E4003959E4008799FA00FEFEFE00FEFEFE00B3C8F1002C51E2002C51E2002C51
      E2002C51E2002348CD001C3CBC0007269D000000000000000000000000000000
      0000B0B3B400517281005B8192005C7F8F006D97AB00638D9F00638C9F00638C
      9F0063899A005474820051707D004F6C79004C6876004964700048636F005F86
      9800618A9D00618A9D00608A9D005D8495004968760060899C004E6F7D00B0B3
      B400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000003959E4006882EA006882
      EA008698DE006882EA008698DE006882EA006882EA00B3C8F100FEFEFE00FEFE
      FE00EAF3FD009FACFA006882EA004664E7004664E7004664E700546FE7008698
      DE00EAF3FD00FEFEFE00FEFEFE00B3C8F1002C51E2002C51E2002C51E2002C51
      E2002C51E2002348CD001E41C30007269D000000000000000000000000000000
      0000B0B3B400537584005D8394005E829200709BAE00658FA200658FA100658E
      A100648EA100648EA100648EA100648EA000648DA000638DA000638DA000638D
      9F00638C9F00638C9F00628C9F00608798004A6A7800628B9E0050728100B0B3
      B400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000003959E4006882EA008799
      FA008698DE008799FA007589FC006882EA006882EA006882EA009FACFA00F9FE
      FE00FEFEFE00FEFEFE00FEFEFE00FEFEFE000000000000000000000000000000
      0000FEFEFE00F3FAFE008799FA003959E4003959E4003959E4002C51E2003959
      E4002C51E2002348CD002A3CC20007269D000000000000000000000000000000
      0000B0B3B400567988005E8496005F839300719CB0006791A4006791A4006791
      A3006690A3006690A3006690A3006690A3006690A200658FA200658FA200658F
      A200658FA100658EA100648EA100638B9D004C6B7A00648EA00053758500B0B3
      B400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000004664E7006882EA008698
      DE009FACFA008698DE008698DE007589FC006882EA006882EA006882EA006882
      EA009FACFA00C6E1F900F5F6FE00000000000000000000000000F5F6FE00C6E1
      F9009FACFA00546FE7004664E7004664E7004664E7004664E7003959E4003959
      E4003959E4002348CD001C3CBC0007269D000000000000000000000000000000
      0000B0B3B4005A7D8D0060869700618595007CA8BB00739FB200739EB100739E
      B100739EB100739EB100729EB100729CB000719BAE006F9AAC006E98AB006C96
      A9006B94A7006A93A6006992A4006991A2004D6D7B006690A300567A8A00B0B3
      B400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FEFEFE004664E7007589FC008698
      DE009FACFA009FACFA008799FA008698DE006882EA008698DE006882EA006882
      EA006882EA006882EA006882EA00546FE7006882EA006882EA00546FE700546F
      E700546FE700546FE700546FE700546FE7004664E7004664E7004664E7003959
      E4002C51E2002348CD001C3CBC0007269D000000000000000000000000000000
      0000B0B3B4005D819100668E9F004D6B78005879870058798700587987005879
      8700587987005879870058798700587887005878860056778500557683005474
      8200537381005272800051717F0051707E004C6A78006892A500597E8E00B0B3
      B400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000004664E7008698DE009FAC
      FA009FACFA009FACFA008698DE008799FA008698DE007589FC006882EA006882
      EA006882EA006882EA006882EA006882EA006882EA006882EA006882EA006882
      EA006882EA00546FE700546FE700546FE700546FE7004664E7004664E7003959
      E4002C51E2002348CD001C3CBC0007269D000000000000000000000000000000
      0000B0B3B400678C9C007CA8BB007CA8BB007CA8BB007BA8BB007CA7BB007CA8
      BB007BA7BB007BA7BB007BA7BB007BA7BB007BA7BB007BA7BA007BA7BB007BA7
      BA007BA7BB007BA7BA007BA7BA007BA6BA007BA7BA007BA7BA005D819100B0B3
      B400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CAC1BE005570E7006882EA008799
      FA009FACFA009FACFA008698DE007589FC006882EA006882EA006882EA006882
      EA006882EA006882EA006882EA00546FE7006882EA006882EA00546FE700546F
      E700546FE700546FE700546FE700546FE7004664E7004664E7003959E4002C51
      E2002C51E2002348CD001C3CBC00374DBD000000000000000000000000000000
      0000E6E7E8005A6A710092BED10085B2C6007FACBF007FACBF007FABBF007FAB
      BF007FABBE007EABBE007EAABE007EAABD007EAABD007DA9BD007DA9BD007DA9
      BC007DA8BC007DA8BC007CA8BB007CA8BB008DBBCF007FA6B80066707500F2F2
      F300000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A2A09F008C9AA7004765E7006882
      EA007589FC006882EA006882EA006882EA006882EA00546FE700546FE700546F
      E700546FE700546FE700546FE700546FE700546FE700546FE7004664E7004664
      E7004664E7004664E7004664E7003959E4003959E4003959E4002C51E2002C51
      E2002348CD001E41C3001C3698009298A4000000000000000000000000000000
      000000000000F4F4F4006B767A00759BAB007AA5B80079A3B60079A3B60079A3
      B60079A3B60079A4B60079A4B60079A4B60079A4B60079A4B60079A4B60079A4
      B60079A4B60079A3B60079A3B6007FAABD0065869400858C8F00FDFDFD000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D8D8D800AEC0D0006982
      EA004664E7004664E7003959E4003959E4002C51E2003959E4003959E4002C51
      E2002C51E2002C51E2002C51E2002C51E2002C51E2002C51E2002C51E2002C51
      E2002C51E2001648E4002C51E2001648E4002C51E2001648E4001648E4001648
      E4000939DB004C63C200969CA800D8D8D8000000000000000000000000000000
      00000000000000000000FEFEFE0091969900707D8400707E8400707E8400707E
      8400707E8400707E8400707E8400707E8400707E8400707E8400707F8400707F
      8400707F8400707F8400707F84006D7B8100ACAFB10000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000D0CBC900FAEF
      EB00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CAC6C600C0BFBF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EDE1E100F4EDED00EBDFDF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F5B59600FAE4D800B3C8F1003A78
      A10002528A0002528A000F5F970002528A000F5F970002528A000F5F97000252
      8A000F5F97000F5F97000F5F97000F5F97000F5F97000F5F9700025D9C00025D
      9C000F5F9700025D9C0002528A00025D9C00025D9C00025D9C00025D9C00025D
      9C0002528A003A78A100B3C8F100F6DED10000000000FAE4D800C6E1F900247F
      B9000D6EAE000262AB000D6EAE000D6EAE000D6EAE000D6EAE000D6EAE000D6E
      AE000D6EAE000D6EAE00087AB900087AB900087AB900087AB900087AB900087A
      B900087AB900087AB900087AB900087AB900037FC000037FC000037FC000087A
      B900026AB500247FB900B3C8F100FAE4D80000000000FAE4D800BFE1BF003E73
      3E00026202000E620E000E620E000E620E000E620E000E620E000E620E000E62
      0E000E620E000E620E000E620E00026202000E620E000E620E00026202000E62
      0E00026202000262020002620200026202000262020002620200026202000262
      02000262020026872600A4D9A400FAE4D8000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E5D4D400EFE6E600E3D1D10000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EFBFA700D3DCE6000262AB000D6E
      AE000D6EAE000D6EAE001776B4001776B4001776B4001776B4001776B4001776
      B4001776B4001776B4001776B4001776B4001776B4001776B400087AB9001776
      B400087AB900087AB900087AB900087AB900087AB900087AB900087AB900026A
      B500026AB500025D9C0002528A00B3C8F100EFBFA700C6E1F9000275CA000C84
      D1000C84D1001483D0001483D0001483D0001B8CD5001B8CD5001483D0001B8C
      D5001B8CD5001592D0001B8CD5001592D0001A9FDC001A9FDC001A9FDC000AA8
      E0000AA8E0000AA8E0000AA8E0000AA8E0000AA8E0000AA8E0000396D8000396
      D8000396D8000282CF00026AB500B3C8F100EFBFA700BFE1BF00026202000E62
      0E000D740D000D740D000D740D00197B1900197B1900197B1900197B1900197B
      1900197B1900197B1900197B1900197B1900197B1900197B19000C7D0C000C7D
      0C000C7D0C000C7D0C000C7D0C000C7D0C00027C0200027C0200027C02000272
      0200027202000262020002620200A4D9A4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000D9C1C100E8DADA00D8BFBF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FAEEEA002D8AC900087AB900157D
      BE00157DBE00157DBE002386C9002386C9002386C9002386C9002386C9002386
      C9002386C9002386C9002386C9002386C900208ECD00208ECD00208ECD001592
      D0001592D0001592D0001592D0000A91CF000A91CF000A91CF000289D3000282
      CF00037FC000087AB900025D9C003A78A100FAEEEA00269EEC000396D8001B8C
      D5001A9FDC00269EEC00269EEC00269EEC00269EEC002699DA00269EEC00269E
      EC00269EEC0026ACE50026ACE50019B1E60019B1E60019B1E60019B1E60019B1
      E60019B1E60009C5F60019B1E60009C5F60009C5F60009C5F60009C5F60009C5
      F6000AA8E0000396D800037FC000247FB900FAEEEA00339833000D740D001084
      1000197B1900197B190026872600268726002687260026872600268726002687
      26002687260026872600198B1900198B1900198B1900198B19001A981A001A98
      1A001A981A000E930E000E930E000E930E000E930E000E930E00028E0200028E
      0200028402000272020002620200268726000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000CCADAD00E1CECE00CBAAAA0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF000779C6001483D0001483
      D000208ECD00248FD6002D8AC9002D94D7002D94D7002D94D7002D94D7002D94
      D7002D94D7002D94D7002699DA002699DA002699DA002699DA002699DA001A9F
      DC001A9FDC001A9FDC000AA8E0001A9FDC000AA8E0000AA8E0000396D8000396
      D8000289D300037FC000026AB50002528A00FEFEFE000396D800139EFA00139E
      FA00139EFA00269EEC0026A9FD00269EEC0031AFFD0031AFFD0031AFFD0031AF
      FD0026A9FD0031AFFD0031AFFD0031AFFD0026A9FD0026A9FD0030CAFD0030CA
      FD0030CAFD0030CAFD001BDBFE001BDBFE0009C5F60009C5F60009C5F60009C5
      F60009C5F6000AA8E0000396D800026AB500FFFFFF00027C020010841000198B
      1900198B19002687260026982600269826003398330033983300269826002698
      2600269826002698260026982600269826002698260026982600269826001A98
      1A001A981A000FB30F001A981A000FB30F000E930E00029D0200029D0200029D
      0200028E02000284020002720200026202000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000BF979700D9C1C100BE96960000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00077DCD001483D0001B8C
      D500248FD6002D94D7002D94D7003599DA003599DA003599DA003599DA003599
      DA003599DA002FA2DE003599DA002FA2DE002FA2DE002FA2DE002FA2DE0026AC
      E5001A9FDC0019B1E6001A9FDC000AA8E0000AA8E0000AA8E0000AA8E0000AA8
      E0000396D8000282CF00087AB900025D9C00FEFEFE00139EFA00139EFA0026A9
      FD0026A9FD0026A9FD0031AFFD0031AFFD0031AFFD0031AFFD0031AFFD0031AF
      FD003DB4FE003DB4FE003DB4FE0030CAFD0030CAFD0030CAFD0030CAFD0030CA
      FD001BDBFE001BDBFE001BDBFE001BDBFE001BDBFE001BDBFE001BDBFE0009C5
      F60009C5F60009C5F6000396D800087AB900FFFFFF0008860800198B1900198B
      1900269826002698260033983300339833003398330033983300339833003398
      3300339833003398330033983300FEFEFE00FFFFFF00FFFFFF0022AD220022AD
      220022AD220022AD22000FB30F000FB30F000FB30F000FB30F00029D0200029D
      0200029D0200028E0200027C0200026202000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B5868600D3B7B700B486860000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF000C84D1001B8CD500248F
      D6002D94D7003599DA00F3FAFE00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B3C8
      F1002FA2DE003F9DDC0039A9E2002FA2DE002FA2DE002FA2DE0026ACE5002FA2
      DE0026ACE50019B1E60019B1E60019B1E60019B1E6000AA8E0000AA8E0000AA8
      E0000396D8000289D300087AB900025D9C00FFFFFF00139EFA00139EFA0026A9
      FD0026A9FD0031AFFD0031AFFD003DB4FE003DB4FE003DB4FE003DB4FE003DB4
      FE003DB4FE003DB4FE0030CAFD003DB4FE0030CAFD0030CAFD0030CAFD0030CA
      FD001BDBFE001BDBFE001BDBFE001BDBFE001BDBFE001BDBFE001BDBFE0009C5
      F60009C5F60009C5F6000AA8E000037FC000FFFFFF0008860800198B19002687
      26002698260033983300339833003FA03F003FA03F003FA03F003FA03F003FA0
      3F003FA03F0034A9340034A93400FFFFFF00FEFEFE00FEFEFE0034A9340022AD
      220022AD220022AD220022AD22000FB30F000FB30F000FB30F000FB30F00029D
      0200029D0200028E0200027C0200026202000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000AC787800CDAEAE00AC78780000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF000C84D1001B8CD500248F
      D6003599DA003599DA00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FEFE
      FE00C6E1F90061AEE200C6E1F90084C4EA0039A9E20039A9E20026ACE50026AC
      E50026ACE50026ACE50019B1E60019B1E60019B1E6000AA8E0000AA8E0000AA8
      E0000AA8E0000289D300087AB900025D9C00FFFFFF00139EFA00139EFA0026A9
      FD0031AFFD0031AFFD003DB4FE003DB4FE003DB4FE003DB4FE004ABBFE0063C3
      FE0098D6FA00F3FAFE00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00DAF0
      FB0098D6FA0030CAFD001BDBFE001BDBFE001BDBFE001BDBFE001BDBFE001BDB
      FE0009C5F60009C5F6000AA8E000037FC000FFFFFF0010841000198B19002698
      260033983300339833003FA03F003FA03F003FA03F003FA03F003FA03F003FA0
      3F003FA03F003FA03F0034A93400FFFFFF00FEFEFE00FEFEFE0034A934002ABC
      2A0022AD220022AD220022AD220022AD22000FB30F000FB30F000FB30F000FB3
      0F00029D0200028E0200197B1900026202000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000AA757500CCACAC00AA75750000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF000C84D100248FD6002D94
      D7003599DA003F9DDC00FFFFFF00FFFFFF0047A2DE0047A2DE0084C4EA00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0084C4EA0084C4EA0039A9E2003AB7
      E70026ACE50026ACE50026ACE50019B1E60019B1E60019B1E60019B1E6000AA8
      E0000396D8000A91CF00087AB900025D9C00FFFFFF00139EFA0026A9FD0031AF
      FD0031AFFD003DB4FE004ABBFE003DB4FE004ABBFE0056BDFE0098D6FA00F9FE
      FE00F9FEFE00F3FAFE00DAF0FB00DAF0FB00DAF0FB00DAF0FB00DAF0FB00F9FE
      FE00FEFEFE00DAF0FB0077CAFE001BDBFE001BDBFE001BDBFE001BDBFE001BDB
      FE0009C5F60009C5F6000AA8E000037FC000FFFFFF00108410001A981A003398
      3300339833003FA03F003FA03F004BA54B00FEFEFE00FFFFFF004BA54B003FA0
      3F003FA03F003FA03F003FA03F00FFFFFF00FFFFFF00FFFFFF0034A9340034A9
      34002ABC2A002ABC2A0022AD2200FEFEFE00FFFFFF000FB30F000FB30F000FB3
      0F00029D0200029D0200197B1900026202000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000AA757500CCACAC00AA75750000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF001483D000248FD6003599
      DA003F9DDC003F9DDC00FFFFFF00FFFFFF0058AAE20047A2DE0047A2DE0084C4
      EA00FEFEFE00FEFEFE00F3FAFE00F9FEFE00FFFFFF00FFFFFF0084C4EA0026AC
      E50026ACE50026ACE50019B1E60019B1E60019B1E60019B1E6000AA8E0000AA8
      E0000AA8E0000A91CF00087AB900025D9C00FFFFFF00139EFA0026A9FD0031AF
      FD003DB4FE003DB4FE003DB4FE004ABBFE0056BDFE0098D6FA00FFFFFF00FEFE
      FE00DAF0FB0098D6FA0063C3FE0030CAFD0030CAFD0030CAFD0077CAFE0098D6
      FA00DAF0FB00F9FEFE00F9FEFE0077CAFE001BDBFE001BDBFE001BDBFE001BDB
      FE0009C5F60009C5F6000AA8E000087AB900FFFFFF0010841000269826003398
      33003FA03F003FA03F004BA54B004BA54B00FFFFFF00FFFFFF00FFFFFF004BA5
      4B003FA03F003FA03F0044C34400FEFEFE00FFFFFF00FFFFFF0034A934002ABC
      2A0022AD220022AD2200FFFFFF00FFFFFF00FEFEFE000FB30F000FB30F000FB3
      0F00029D02000E930E00197B1900026202000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000AA757500CCACAC00AA75750000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF001483D0002D94D7003599
      DA003F9DDC0047A2DE00F3FAFE00FFFFFF00DAF0FB0058AAE20050A5DF0047A2
      DE0084C4EA0098D6FA0050A5DF00C6E1F900F9FEFE00F9FEFE00FFFFFF005DC1
      E80026ACE50026ACE50026ACE50019B1E60019B1E60019B1E6000AA8E0000AA8
      E0000AA8E0000A91CF00087AB900025D9C00FFFFFF00139EFA0026A9FD003DB4
      FE003DB4FE004ABBFE004ABBFE0056BDFE0098D6FA00FFFFFF00F9FEFE0098D6
      FA0056BDFE004ABBFE004ABBFE0030CAFD0056BDFE0056BDFE0030CAFD0030CA
      FD0063C3FE00C6E1F900FEFEFE00EAF3FD0030CAFD001BDBFE001BDBFE001BDB
      FE0009C5F60009C5F6000AA8E000037FC000FEFEFE00198B1900269826003398
      33003FA03F004BA54B004BA54B004BA54B004BA54B00FFFFFF00FFFFFF00FEFE
      FE004BA54B003FA03F003FA03F00FFFFFF00FFFFFF00FFFFFF0035BB350034A9
      34002ABC2A00FFFFFF00FFFFFF00FEFEFE0022AD22000FB30F000FB30F000FB3
      0F000E930E000E930E00197B1900026202000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000AA757500CCACAC00AA75750000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF001B8CD5002D94D7003F9D
      DC0047A2DE0047A2DE006BB3E400F3FAFE00FFFFFF00DAF0FB0058AAE20050A5
      DF0047A2DE0047A2DE0039A9E200DAF0FB00FFFFFF00FFFFFF00F3FAFE003AB7
      E70026ACE50026ACE50019B1E60026ACE50019B1E60019B1E60019B1E6001A9F
      DC000AA8E0001592D000087AB900025D9C00FFFFFF00139EFA0031AFFD003DB4
      FE003DB4FE004ABBFE004ABBFE0063C3FE00DAF0FB00FFFFFF0098D6FA004ABB
      FE004ABBFE004ABBFE004ABBFE004ABBFE0030CAFD0030CAFD0056BDFE0030CA
      FD0030CAFD0030CAFD00DAF0FB00FFFFFF0098D6FA001BDBFE001BDBFE001BDB
      FE0009C5F60019B1E6000AA8E000087AB900FFFFFF00198B1900339833003FA0
      3F003FA03F004BA54B004BA54B004BA54B0057AB57004BA54B00FEFEFE00FFFF
      FF00FEFEFE004BA54B003FA03F0035BB350034A9340034A9340034A9340034A9
      3400FFFFFF00FFFFFF00FEFEFE0022AD22000FB30F000FB30F0022AD22000FB3
      0F000FB30F000E930E00197B1900026202000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000AA757500CCACAC00AA75750000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF001B8CD5003599DA003F9D
      DC0047A2DE0050A5DF0050A5DF0078B9E500F3FAFE00FEFEFE00DAF0FB0058AA
      E20047A2DE0047A2DE0050A5DF00FFFFFF00FFFFFF00FFFFFF00C6E1F90050B5
      E4005DC1E8005DC1E8003AB7E70019B1E60019B1E60019B1E60019B1E60019B1
      E6001A9FDC001592D000157DBE00025D9C00FFFFFF00139EFA0031AFFD003DB4
      FE004ABBFE004ABBFE0056BDFE0098D6FA00FFFFFF00DAF0FB0063C3FE0056BD
      FE004ABBFE004ABBFE004ABBFE004ABBFE0030CAFD0030CAFD0030CAFD0030CA
      FD0030CAFD0030CAFD0077CAFE00F9FEFE00FFFFFF001BDBFE001BDBFE001BDB
      FE0030CAFD0009C5F6000AA8E000087AB900FFFFFF00198B1900339833003FA0
      3F004BA54B004BA54B0057AB57004BA54B0057AB57004BA54B0057AB5700FFFF
      FF00FEFEFE004BA54B004BA54B003FA03F003FA03F003FA03F0034A9340034A9
      3400FEFEFE00FEFEFE0022AD220022AD220022AD220022AD22000FB30F000FB3
      0F001A981A000E930E00197B19000E620E000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000A3696900A2686800A3696900A2686800A3696900000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF001B8CD5003599DA0047A2
      DE0050A5DF0050A5DF0050A5DF0058AAE2006BB3E400F3FAFE00FFFFFF00DAF0
      FB0058AAE20047A2DE0047A2DE0084C4EA00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FEFEFE00FEFEFE00FFFFFF00C6E1F9005DC1E80019B1E6001A9FDC001A9F
      DC001A9FDC001592D000157DBE000F5F9700FFFFFF0026A9FD0031AFFD003DB4
      FE004ABBFE0056BDFE0056BDFE0098D6FA00FFFFFF0098D6FA0056BDFE0056BD
      FE004ABBFE004ABBFE004ABBFE004ABBFE004ABBFE004ABBFE004ABBFE0030CA
      FD0030CAFD0030CAFD001BDBFE00EAF3FD00FEFEFE0063C3FE001BDBFE0030CA
      FD0009C5F60019B1E6001A9FDC00087AB900FFFFFF001A981A00339833004BA5
      4B004BA54B0057AB57004BA54B0057AB57004BA54B0057AB57004BA54B004BA5
      4B004BA54B004BA54B003FA03F003FA03F0034A9340034A9340034A9340034A9
      340022AD220022AD220022AD220022AD220022AD22000FB30F0022AD22001A98
      1A001A981A001A981A00197B19000E620E000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000B5868600C89F9F00C89F9F00C89F9F00C89F9F00C89F9F00B58686000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00248FD6003F9DDC0047A2
      DE0050A5DF0050A5DF0058AAE20050A5DF0058AAE20078B9E500F3FAFE00FFFF
      FF00DAF0FB0050A5DF0047A2DE0039A9E20084C4EA0084C4EA00F3FAFE00F3FA
      FE00C6E1F900DAF0FB00FEFEFE00FEFEFE00FFFFFF0098D6FA001A9FDC001A9F
      DC001A9FDC00208ECD00157DBE000F5F9700FFFFFF0026A9FD003DB4FE004ABB
      FE0056BDFE0056BDFE0056BDFE00DAF0FB00F9FEFE0098D6FA004ABBFE004ABB
      FE004ABBFE004ABBFE004ABBFE0063C3FE0030CAFD0030CAFD0030CAFD0030CA
      FD0030CAFD0030CAFD0030CAFD00C6E1F900FFFFFF0098D6FA001BDBFE0009C5
      F60026A9FD0019B1E6001A9FDC00087AB900FEFEFE00269826003FA03F004BA5
      4B004BA54B0057AB570057AB570057AB570057AB570057AB57004BA54B004BA5
      4B004BA54B003FA03F003FA03F003FA03F0034A9340034A9340034A9340034A9
      340034A9340022AD220022AD220022AD220022AD220022AD22001A981A0022AD
      22001A981A001A981A00197B19000E620E000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFEFE00C89E
      9E00CFA9A900E8D4D400FFFEFE00FFFEFE00FFFEFE00E8D4D400CFA9A900C89E
      9E00FFFEFE000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00248FD60047A2DE0050A5
      DF0050A5DF0058AAE20058AAE20058AAE20050A5DF0058AAE2006BB3E400F3FA
      FE00FFFFFF00DAF0FB0050A5DF003F9DDC002FA2DE002FA2DE002FA2DE002FA2
      DE002FA2DE002FA2DE002FA2DE0098D6FA00FFFFFF00FFFFFF0084C4EA001A9F
      DC002699DA00208ECD00157DBE000F5F9700FFFFFF0026A9FD003DB4FE0056BD
      FE0056BDFE0056BDFE0056BDFE00DAF0FB00F3FAFE0098D6FA0056BDFE0056BD
      FE004ABBFE004ABBFE004ABBFE004ABBFE003DB4FE003DB4FE003DB4FE0030CA
      FD0030CAFD0030CAFD0030CAFD0098D6FA00FFFFFF0077CAFE0030CAFD0030CA
      FD0030CAFD0026A9FD001A9FDC00157DBE00FEFEFE00269826003FA03F004BA5
      4B0057AB5700FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004BA5
      4B004BA54B004BA54B003FA03F003FA03F00339833003398330034A9340022AD
      220034A9340026982600FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FEFE
      FE00269826001A981A00197B19000E620E000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F2EAEA00AE78
      7800D6B5B500A2686800A2686800A2686800A2686800A2686800D6B5B500AE78
      7800F2EAEA000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00248FD60047A2DE0050A5
      DF0050A5DF0058AAE20058AAE20058AAE20050A5DF0058AAE2006BB3E400F3FA
      FE00FFFFFF00DAF0FB0050A5DF003F9DDC002FA2DE002FA2DE002FA2DE002FA2
      DE002FA2DE002FA2DE002FA2DE0098D6FA00FFFFFF00FFFFFF0084C4EA001A9F
      DC002699DA00208ECD00157DBE000F5F9700FFFFFF0026A9FD003DB4FE0056BD
      FE0056BDFE0056BDFE0056BDFE00DAF0FB00F3FAFE0098D6FA0056BDFE0056BD
      FE004ABBFE004ABBFE004ABBFE004ABBFE003DB4FE003DB4FE003DB4FE0030CA
      FD0030CAFD0030CAFD0030CAFD0098D6FA00FFFFFF0077CAFE0030CAFD0030CA
      FD0030CAFD0026A9FD001A9FDC00157DBE00FEFEFE00269826003FA03F004BA5
      4B0057AB5700FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF004BA5
      4B004BA54B004BA54B003FA03F003FA03F00339833003398330034A9340022AD
      220034A9340026982600FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FEFE
      FE00269826001A981A00197B19000E620E000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000DDC7C700B582
      8200DCC0BF00FFFEFE00FFFEFE00FFFEFE00FFFEFE00FFFEFE00DCC0BF00B582
      8200DDC7C7000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00248FD6003F9DDC0050A5
      DF0058AAE20058AAE20058AAE20058AAE20058AAE20050A5DF0050A5DF006BB3
      E400F5F6FE00FFFFFF00DAF0FB003F9DDC003F9DDC003F9DDC003599DA002FA2
      DE002FA2DE002FA2DE002699DA001A9FDC0078B9E500FEFEFE00FEFEFE003F9D
      DC002699DA00208ECD00157DBE000F5F9700FFFFFF0026A9FD003DB4FE0056BD
      FE0056BDFE0063C3FE0056BDFE00C6E1F900F9FEFE0098D6FA0056BDFE0056BD
      FE004ABBFE004ABBFE004ABBFE00F3FAFE00F9FEFE00F9FEFE0030CAFD003DB4
      FE0030CAFD0031AFFD0030CAFD00C6E1F900F9FEFE0098D6FA0009C5F60030CA
      FD0026A9FD0026ACE5001A9FDC00087AB900FFFFFF00269826003FA03F0057AB
      570057AB5700FFFFFF00FFFFFF00FEFEFE00FEFEFE00FEFEFE00FFFFFF004BA5
      4B004BA54B004BA54B003FA03F003FA03F0034A9340034A9340034A934003398
      330034A9340022AD2200FFFFFF00FEFEFE00FFFFFF00FFFFFF00FEFEFE00FFFF
      FF002698260026982600197B19000E620E000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C29D9D00C295
      9500E2C9C900A2686800A2686800A2686800A2686800A2686800E2C9C900C295
      9500C29D9D000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF002D94D70047A2DE0058AA
      E20058AAE20061AEE20058AAE20061AEE20058AAE20050A5DF0050A5DF0050A5
      DF0078B9E500FEFEFE00FEFEFE0061AEE2003599DA003599DA002FA2DE002FA2
      DE002699DA002699DA002699DA001A9FDC002699DA00C6E1F900FFFFFF0098D6
      FA002699DA00208ECD00247FB9000F5F9700FFFFFF0026A9FD004ABBFE0056BD
      FE0063C3FE0063C3FE0063C3FE00C6E1F900F9FEFE00C6E1F9004ABBFE0056BD
      FE004ABBFE004ABBFE004ABBFE00EAF3FD00F3FAFE00F3FAFE003DB4FE0030CA
      FD0030CAFD0030CAFD0030CAFD00EAF3FD00FEFEFE0056BDFE0030CAFD0026A9
      FD0031AFFD0026ACE5002699DA001776B400FFFFFF00269826004BA54B0057AB
      570057AB570057AB570057AB570067B4670057AB570057AB57004BA54B004BA5
      4B004BA54B003FA03F003FA03F003FA03F0033983300339833003398330034A9
      340026982600269826002698260022AD22001A981A001A981A00269826002698
      26002698260026872600197B19000E620E000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000AE7C7C00D4B2
      B200E7D2D200E7D3D200E7D2D200E7D2D300E7D2D200E7D2D300E7D2D200D4B2
      B200AE7C7C000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF002D94D70050A5DF0061AE
      E20061AEE20061AEE20061AEE20058AAE20058AAE20058AAE20050A5DF0050A5
      DF0078B9E500FEFEFE00DAF0FB003F9DDC003599DA003599DA003599DA003599
      DA002699DA002699DA002699DA002699DA002699DA0061AEE200FFFFFF00C6E1
      F9002D94D7002D8AC900247FB9000F5F9700FFFFFF0031AFFD004ABBFE0063C3
      FE0063C3FE0063C3FE0063C3FE0098D6FA00FEFEFE00EAF3FD0077CAFE0056BD
      FE004ABBFE004ABBFE004ABBFE00EAF3FD00F3FAFE00F3FAFE003DB4FE003DB4
      FE0031AFFD0031AFFD0077CAFE00FFFFFF00F3FAFE0031AFFD0026A9FD0031AF
      FD0031AFFD0026ACE5002699DA00087AB900FEFEFE00339833004BA54B0057AB
      570057AB570067B4670057AB570057AB570057AB570057AB57004BA54B004BA5
      4B004BA54B004BA54B003FA03F003FA03F00339833003398330034A934003398
      330026982600269826002698260026982600269826001A981A00269826002698
      26002698260026982600197B19000E620E000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000A56D6D00E3CB
      CB00EAD8D800EAD8D800EAD8D800EAD8D800EAD8D800EAD8D800EAD8D800E3CB
      CB00A56D6D000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF003599DA0050A5DF0061AE
      E20061AEE20061AEE20061AEE20061AEE20058AAE20050A5DF0050A5DF0047A2
      DE0078B9E500FEFEFE00C6E1F9003F9DDC003599DA003599DA003599DA003599
      DA002FA2DE0084C4EA0061AEE2002699DA002699DA003599DA00FFFFFF00FEFE
      FE002D94D700208ECD00247FB9000F5F9700FEFEFE0031AFFD0056BDFE0063C3
      FE0063C3FE0063C3FE0063C3FE0077CAFE00DAF0FB00F9FEFE00C6E1F90056BD
      FE004ABBFE004ABBFE003DB4FE00EAF3FD00EAF3FD00EAF3FD003DB4FE0031AF
      FD0031AFFD004ABBFE00DAF0FB00F9FEFE0098D6FA0026A9FD0031AFFD0026A9
      FD0031AFFD00269EEC002699DA001776B400FFFFFF00339833004BA54B0067B4
      670067B4670067B4670067B4670057AB570057AB570057AB570057AB5700FFFF
      FF00FEFEFE003FA03F003FA03F003FA03F003398330033983300339833003398
      3300FFFFFF00FFFFFF0026982600269826002698260026982600269826002698
      26002698260026872600197B19000E620E000000000000000000000000000000
      00000000000000000000000000000000000000000000C89E9E00A2686800C79D
      9D00C89E9E00C89E9E00C89E9E00C89E9E00C89E9E00C89E9E00C89E9E00C79D
      9D00A2686800C89E9E0000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF003599DA0058AAE2006BB3
      E4006BB3E4006BB3E40061AEE20061AEE20058AAE20058AAE20050A5DF0050A5
      DF0078B9E500FEFEFE00C6E1F9003F9DDC003599DA003599DA003599DA003599
      DA00B3C8F100FFFFFF00FFFFFF003599DA002699DA003F9DDC00FEFEFE00F3FA
      FE002D94D7002D8AC900247FB9000F5F9700FEFEFE0031AFFD0056BDFE0063C3
      FE0077CAFE0063C3FE0077CAFE0063C3FE0098D6FA00FEFEFE00F9FEFE00C6E1
      F90063C3FE004ABBFE004ABBFE00EAF3FD00F3FAFE00F3FAFE0031AFFD003DB4
      FE0063C3FE00DAF0FB00FEFEFE00DAF0FB003DB4FE0031AFFD0026A9FD0031AF
      FD0031AFFD00269EEC00248FD6001776B400FFFFFF003398330057AB570067B4
      670067B4670067B4670067B4670067B4670057AB570057AB5700FFFFFF00FFFF
      FF00FEFEFE004BA54B003FA03F003FA03F003FA03F003FA03F00339833003398
      3300FFFFFF00FFFFFF00FFFFFF00269826002698260026982600269826002698
      26003398330026872600197B19000E620E000000000000000000000000000000
      00000000000000000000000000000000000000000000A2686800EAD8D800EAD8
      D800EAD8D800EAD8D800EAD8D800EAD8D800EAD8D800EAD8D800EAD8D800EAD8
      D800EAD8D800A268680000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF003599DA0058AAE2006BB3
      E4006BB3E4006BB3E4006BB3E40061AEE20061AEE20058AAE20058AAE20050A5
      DF006BB3E400FEFEFE00F3FAFE003F9DDC003F9DDC003F9DDC003599DA003599
      DA00C6E1F900FEF6F600FFFFFF0047A2DE002699DA0078B9E500FFFFFF00C6E1
      F9002D94D7002D8AC900247FB9000F5F9700FFFFFF003DB4FE0056BDFE0077CA
      FE0077CAFE0077CAFE0077CAFE0063C3FE0077CAFE0098D6FA00FFFFFF00F9FE
      FE0098D6FA004ABBFE004ABBFE00EAF3FD00EAF3FD00EAF3FD003DB4FE0031AF
      FD0098D6FA00FFFFFF00DAF0FB0056BDFE0026A9FD0026A9FD0031AFFD0026A9
      FD0031AFFD00269EEC00248FD6001776B400FFFFFF003398330057AB570067B4
      670078BC780067B4670067B4670067B4670057AB5700FFFFFF00FFFFFF00FEFE
      FE004BA54B004BA54B003FA03F00FEFEFE00FFFFFF00FFFFFF00339833003398
      330033983300FFFFFF00FFFFFF00FFFFFF002698260033983300269826003398
      33002698260026872600197B19000E620E000000000000000000000000000000
      00000000000000000000000000000000000000000000A2686800FFFEFE00FFFE
      FE00FFFEFE00FFFEFE00FFFEFE00FFFEFE00FFFEFE00FFFEFE00FFFEFE00FFFE
      FE00FFFEFE00A268680000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF003599DA0061AEE2006BB3
      E40078B9E5006BB3E4006BB3E4006BB3E40061AEE20058AAE20058AAE20050A5
      DF0050A5DF00EAF3FD00FEFEFE0098D6FA003F9DDC003F9DDC003599DA003599
      DA003F9DDC0098D6FA0061AEE2002D94D7002699DA00EAF3FD00FEFEFE0084C4
      EA002D94D7002D8AC900247FB9000F5F9700FFFFFF0031AFFD0063C3FE0077CA
      FE0077CAFE0077CAFE0077CAFE0077CAFE0063C3FE0077CAFE0098D6FA00EAF3
      FD0098D6FA0056BDFE004ABBFE00EAF3FD00F3FAFE00F3FAFE003DB4FE003DB4
      FE00C6E1F900C6E1F90056BDFE0031AFFD0026A9FD0031AFFD0026A9FD0031AF
      FD0026A9FD00269EEC00248FD6001776B400FEFEFE003FA03F0057AB570067B4
      670078BC780078BC780067B4670067B46700FFFFFF00FEFEFE00FEFEFE0057AB
      57004BA54B004BA54B004BA54B00FFFFFF00FEFEFE00FEFEFE003FA03F003398
      33003398330033983300FFFFFF00FFFFFF00FFFFFF0026982600339833002698
      26003398330026872600197B19000E620E000000000000000000000000000000
      00000000000000000000000000000000000000000000C7A4A400A2686800A268
      6800A2686800A2686800A2686800A2686800A2686800A2686800A2686800A268
      6800A2686800C7A4A40000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF003F9DDC0061AEE20078B9
      E50078B9E50078B9E50078B9E5006BB3E40061AEE20061AEE20058AAE20058AA
      E20050A5DF0084C4EA00FEFEFE00FEFEFE0078B9E50078B9E5003F9DDC003599
      DA003599DA003599DA003599DA003599DA00B3C8F100FFFFFF00F3FAFE003F9D
      DC002D94D7002D8AC900247FB9000F5F9700FFFFFF003DB4FE0063C3FE0077CA
      FE0077CAFE0077CAFE0077CAFE0077CAFE0077CAFE0063C3FE0063C3FE0077CA
      FE0063C3FE0056BDFE004ABBFE00EAF3FD00F3FAFE00F3FAFE003DB4FE003DB4
      FE0056BDFE004ABBFE0031AFFD0031AFFD0031AFFD0031AFFD0031AFFD0031AF
      FD0031AFFD00269EEC00248FD6001776B400FFFFFF003398330067B4670078BC
      780078BC780078BC780078BC780067B46700FEFEFE00FEFEFE0057AB570057AB
      570057AB57004BA54B004BA54B00FFFFFF00FEFEFE00FEFEFE003FA03F003FA0
      3F00339833003398330033983300FFFFFF00FFFFFF0033983300339833003398
      33003398330026872600197B19000E620E000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007738
      3800F1E4E400BA88880000000000000000000000000077383800F1E4E400BA88
      8800000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF003F9DDC0061AEE20084C4
      EA0084C4EA0084C4EA0078B9E5006BB3E4006BB3E40061AEE20061AEE20061AE
      E20058AAE20050A5DF00C6E1F900FEFEFE00FEFEFE00FEFEFE00C6E1F90061AE
      E2003F9DDC0047A2DE0078B9E500DAF0FB00FFFFFF00FFFFFF0078B9E5003599
      DA002D94D7002D8AC900247FB9000F5F9700FEFEFE003DB4FE0077CAFE0077CA
      FE0098D6FA0098D6FA0077CAFE0077CAFE0077CAFE0077CAFE0063C3FE0063C3
      FE0063C3FE0056BDFE0056BDFE00EAF3FD00F3FAFE00F3FAFE004ABBFE003DB4
      FE003DB4FE003DB4FE003DB4FE003DB4FE003DB4FE0031AFFD0031AFFD0031AF
      FD0031AFFD00269EEC00248FD6001776B400FFFFFF003FA03F0067B4670078BC
      780088D1880078BC780078BC780078BC780067B4670067B4670067B4670057AB
      570057AB570057AB570057AB5700FEFEFE00FFFFFF00FFFFFF004BA54B003FA0
      3F003FA03F003FA03F003FA03F003FA03F003398330033983300339833003398
      33003398330026872600197B19000E620E000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007738
      3800F1E4E400BA88880000000000000000000000000077383800F1E4E400BA88
      8800000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF003F9DDC0078B9E50084C4
      EA0084C4EA0084C4EA0084C4EA0078B9E5006BB3E4006BB3E4006BB3E40061AE
      E20061AEE20061AEE20058AAE200C6E1F900FEFEFE00FEFEFE00FEFEFE00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00F9FEFE00F3FAFE0078B9E5003F9DDC003599
      DA002D94D7002D8AC9001776B4000F5F9700FFFFFF003DB4FE0077CAFE0098D6
      FA0098D6FA0098D6FA0098D6FA0077CAFE0077CAFE0077CAFE0077CAFE0063C3
      FE0063C3FE0063C3FE0063C3FE00F5F6FE00F5F6FE00F5F6FE0056BDFE0056BD
      FE0056BDFE004ABBFE004ABBFE003DB4FE003DB4FE003DB4FE003DB4FE0031AF
      FD0031AFFD00269EEC001B8CD5000D6EAE00FFFFFF003FA03F0078BC780088D1
      880088D1880088D1880078BC780078BC780078BC780067B4670067B4670067B4
      670067B4670057AB570057AB5700FEFEFE00FFFFFF00FFFFFF0057AB57004BA5
      4B004BA54B004BA54B004BA54B003FA03F003FA03F003FA03F003FA03F003398
      33003398330026872600197B19000E620E000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007738
      3800F1E4E400BA88880000000000000000000000000077383800F1E4E400BA88
      8800000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF0047A2DE0078B9E50098D6
      FA00B3C8F10084C4EA0084C4EA0084C4EA0078B9E5006BB3E4006BB3E4006BB3
      E4006BB3E40061AEE20061AEE20061AEE20084C4EA0084C4EA00C6E1F900F3FA
      FE00FFFFFF00FFFFFF00DAF0FB00B3C8F10058AAE20047A2DE003F9DDC003599
      DA002D94D7002D8AC9001776B4000F5F9700FFFFFF004ABBFE0077CAFE0098D6
      FA0098D6FA0098D6FA0098D6FA0077CAFE0077CAFE0077CAFE0077CAFE0077CA
      FE0063C3FE0063C3FE0063C3FE0063C3FE0063C3FE0063C3FE0063C3FE0056BD
      FE0056BDFE0056BDFE0056BDFE004ABBFE004ABBFE004ABBFE003DB4FE003DB4
      FE0031AFFD00269EEC001B8CD5000D6EAE00FEFEFE004BA54B0078BC780088D1
      8800A4D9A40088D1880088D1880078BC780078BC780078BC780067B4670067B4
      670067B4670067B4670067B46700FEFEFE00FFFFFF00FFFFFF0057AB570057AB
      570057AB570057AB570057AB57004BA54B004BA54B004BA54B003FA03F003FA0
      3F003398330026872600197B19000E620E000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007738
      3800F1E4E400BA88880000000000000000000000000077383800F1E4E400BA88
      8800000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF0047A2DE0078B9E50084C4
      EA0098D6FA00B3C8F10084C4EA0084C4EA0078B9E50078B9E50078B9E5006BB3
      E4006BB3E4006BB3E4006BB3E40061AEE20061AEE20061AEE20061AEE20061AE
      E20061AEE20058AAE20058AAE20050A5DF0050A5DF0047A2DE003F9DDC003599
      DA002D94D7002386C9001776B4000F5F9700FFFFFF004ABBFE0077CAFE0098D6
      FA0098D6FA0098D6FA0098D6FA0098D6FA0077CAFE0077CAFE0077CAFE0077CA
      FE0077CAFE0077CAFE0063C3FE0063C3FE0063C3FE0063C3FE0063C3FE0063C3
      FE0063C3FE0056BDFE0056BDFE0056BDFE004ABBFE004ABBFE003DB4FE0031AF
      FD0031AFFD00269EEC001B8CD5000D6EAE00FEFEFE004BA54B0078BC780088D1
      8800A4D9A400A4D9A40088D1880078BC780078BC780078BC780078BC780067B4
      670067B4670067B4670067B4670067B4670067B4670067B4670067B4670067B4
      670057AB570057AB570057AB570057AB57004BA54B004BA54B003FA03F003398
      33003398330026872600197B1900026202000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007738
      3800F7F0F000BA88880000000000000000000000000077383800F7F0F000BA88
      8800000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FAEEEA0061AEE20078B9E50084C4
      EA0098D6FA0084C4EA0084C4EA0078B9E50078B9E5006BB3E4006BB3E4006BB3
      E4006BB3E40061AEE20061AEE20061AEE20061AEE20061AEE20061AEE20058AA
      E20058AAE20058AAE20050A5DF0050A5DF0047A2DE0047A2DE003F9DDC003599
      DA002D94D7002386C9001776B4003A78A100FEF2EA0056BDFE0077CAFE0098D6
      FA0098D6FA0098D6FA0098D6FA0077CAFE0077CAFE0077CAFE0077CAFE0063C3
      FE0063C3FE0063C3FE0063C3FE0063C3FE0063C3FE0063C3FE0063C3FE0056BD
      FE0056BDFE0056BDFE0056BDFE004ABBFE004ABBFE003DB4FE003DB4FE0031AF
      FD0026A9FD00269EEC001483D0002D8AC900FEF2EA0067B4670078BC780088D1
      8800A4D9A40088D1880088D1880078BC780078BC780078BC780067B4670067B4
      670067B4670067B4670067B4670067B4670057AB570057AB570057AB570057AB
      570057AB570057AB570057AB57004BA54B004BA54B003FA03F003FA03F003398
      33002698260026872600197B1900026202000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000D2B1
      B10077383800D2B1B100000000000000000000000000D2B1B10077383800D2B1
      B100000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EFBFA700C6E1F90047A2DE006BB3
      E40078B9E50078B9E5006BB3E40061AEE20061AEE20058AAE20058AAE20050A5
      DF0050A5DF0050A5DF0050A5DF0050A5DF0050A5DF0050A5DF0047A2DE0047A2
      DE0047A2DE003F9DDC003F9DDC003F9DDC003F9DDC003599DA002D94D700248F
      D600208ECD00157DBE000D6EAE00B3C8F100EFBFA700C6E1F9004ABBFE0077CA
      FE0077CAFE0077CAFE0077CAFE0063C3FE0063C3FE0063C3FE0056BDFE0056BD
      FE0056BDFE0056BDFE0056BDFE004ABBFE0056BDFE0056BDFE004ABBFE004ABB
      FE004ABBFE003DB4FE003DB4FE003DB4FE003DB4FE0031AFFD0031AFFD0026A9
      FD0026A9FD001A9FDC001483D000B3C8F100EFBFA700BFE1BF004BA54B0067B4
      670078BC780078BC780067B4670067B4670057AB570057AB570057AB570057AB
      57004BA54B0057AB57004BA54B004BA54B004BA54B004BA54B004BA54B004BA5
      4B004BA54B003FA03F003FA03F003FA03F003FA03F0033983300339833002698
      260026872600197B19000E620E00BFE1BF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F6B69800FAE4D800C6E1F90061AE
      E20047A2DE003F9DDC003F9DDC003599DA003599DA003599DA003599DA002D94
      D7002D94D7003599DA003599DA002D94D7002D94D7002D94D7002D94D7002D94
      D700248FD600248FD600248FD600248FD600248FD6001B8CD5001B8CD5001B8C
      D5001483D0003D93D000B3C8F100FAE4D800E48B6900FAE4D800C6E1F90063C3
      FE003DB4FE003DB4FE003DB4FE003DB4FE0031AFFD0031AFFD0031AFFD0031AF
      FD0031AFFD0031AFFD0031AFFD0031AFFD0026A9FD0026A9FD0026A9FD0026A9
      FD0026A9FD0026A9FD0026A9FD0026A9FD0026A9FD0026A9FD00139EFA00139E
      FA00139EFA0039A9E200B3C8F100FAE4D800F3AF9000FAE4D800BFE1BF0067B4
      67003FA03F003FA03F003FA03F00339833003398330033983300339833003398
      3300339833003398330033983300339833003398330033983300269826002698
      26002698260026982600268726002698260026982600198B1900198B1900198B
      1900108410003FA03F00A4D9A400FAE4D8000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F6B79900F6B79900EFBFA700FAEE
      EA00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FEF6F600F3CBB900F2AE8F00E48B6900E38B6900EFBFA700FAEE
      EA00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FEF6F600F3CBB900E9977700F2AE8F00F2AE8F00EFBFA700FAEE
      EA00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FEF6F600F3CBB900EEA282000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000343335003130300037353600868587000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000009494
      94005B5B5B0055555500555555005C5C5C009696960000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000969696005C5C5C0055555500555555005B5B
      5B00949494000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F1F0EC00D3D1
      CF00383939002A28280038373700828283000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D3D3D3006B6B6B009191
      9100BDBABD00C5C2C400BBB7BB00B8B6B8009595950064656500F2F2F2000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F2F2F2006465650095959500B8B6B800BBB7BB00C5C2C400BCBA
      BC00919191006B6B6B00D3D3D300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FCFCFC00DEDE
      DE00B4B1B000A49D9800ACA7A400CCCCCC00F6F6F60000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FAFBFD00A6AABA00C2BD
      AD003A3B3A0008060A001B1A1D00828284000000000000000000000000000000
      000000000000FFFEFE00FEFEFE00FEFEFE00FEFDFD00FEFDFD00FEFDFD00FEFD
      FD00FDFEFD00FEFDFD00FEFDFD00FEFDFD00FEFDFD00FEFEFD00FEFDFD00FEFD
      FD00FEFDFD00FEFDFD00FEFDFD00FEFDFD00FEFEFE00FEFEFE00FEFEFE000000
      000000000000000000000000000000000000E3E3E3004F4F4F00A4A3A5005E33
      5B0071566C008B6383006F3D68004C1A47005D305A00A7A5A70068686800F6F6
      F600000000000000000000000000000000000000000000000000000000000000
      0000F6F6F60068686800A7A5A7005D305A004C1A47006F3D68008B6383007156
      6C005E335B00A3A2A4004F4F4F00E3E3E3000000000000000000000000000000
      0000000000000000000000000000FAFAFA00F1F1F100EFEFEF00A5A5A500A77E
      5000EDD18D00FEDE9C00F5D59900C9A87A0097827000D1D1D100000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000F9FA
      FC00D1D9EB00A0B2D7006F87C0004D65A90040579E002E489F005D6CA400D8D0
      C100504F4E000A080C00201F22008686880000000000F3F3F300D6DBDD00D0D5
      D600C6CBCD00BAC0C200ACB2B600A1AAAC009BA3A6009AA3A6009AA1A200979E
      A200989FA200979FA300989FA1009AA0A3009AA0A3009AA1A400989FA100989D
      A10098A0A2009CA4A6009BA2A7009AA4A700A0A9AD00AAB1B400B6BDC100C3CA
      CC00CCD1D300D3D8DA00EFEFEF0000000000666666007C7B7D00592D56007C41
      73008E4D8300D2B1CC009B598F00914E86007B3672005E2F5A00848484007575
      7500000000000000000000000000000000000000000000000000000000000000
      000075757500848484005E2F5A007B367200914E86009B598F00D1B1CB008E4D
      83007C4273005A2E56007A7A7B00686868000000000000000000000000000000
      000000000000FDFDFD00F4F4F400E6E6E600E3E3E300C9C9C90051555D00B39E
      8A00F8D89C00FEFED800FEFCC800FEFED000FEFECC00B7947000C9C8C8000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D4DBEB00949FBD005E6E9600536C
      9C005775B3005371BB00506DBA00506CB8004E67AC003D559D006B7CB0000000
      000083828200232124003D3A3D008A8A8C00E0EAEF002C9CC2001DAADA001EA8
      D4001BA7D5001AA7D50018A9D60018A5D70018A8D80016A6D90015A7D60013A7
      D80017A7D80015ABD80015A9D80015A8D80012AAD90017ABDB0013AADB0014A6
      DB000D9FD0000999CC00129FCF0017A3D5001AA8D4001AA9D5001AA6D2001AA7
      D2001DA6D0001FABD800309BBE00C7D8DE0049494A00989B9A004E234C008947
      80009A598F009C5D91009E5F93009B5B9000904F8600544653009F9A9F003C3D
      3C00B1B1B100BDBDBD00E4E4E4000000000000000000E4E4E400BDBDBD00B1B1
      B1003C3D3C009F9A9F0054465300904F86009B5B90009E5F93009C5D91009A59
      8F0088467F0053284F0092919300505050000000000000000000000000000000
      0000FAFAFA00EFEFEF00E7E7E700E6E6E600ECECEC007A839000779BD100FAFA
      FA00CCC2BB00FDE6BB00FEFCDD00FEF6CB00FEF7C000FEFED700B3906F00C0BF
      BF00D7D7D700DADADA00E6E6E600F5F5F5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F0F3F70089A2CE00688ACD006382BC005D7CAE006688C2007195
      DC007D9FE2007D9EE1007496DE006E90DA006A89D3005D7AC300849AD2000000
      0000BCBABA0057555600716E6F009E9E9F00B2EBFE005DD4F8005CCEF4005DCE
      F4005ECDF6005CCEF40060CEF5005ECFF7005ECFF7005ECFF8005FD2F7005DCF
      F7005ECEF8005FD0F70062CFF8005ECCF8006AE1FB0082EFFD0083F7FD008AF7
      FE0088F9FC006CE1F10048BAD70030A2C3003AABCE004FC2DD0056CCE50059CB
      E3005FCCE50063D0E50066DAEE00A2ECF800444444009F9EA0005A1C55008C48
      82009C5A90009E5D9200B27EAA00AB76A1007F3B7600564654009C959C002E2F
      2D00403F3F00474646005F5F5F00E2E2E200E2E2E2005F5F5F0047464600403F
      3F002E2F2D009C959C00564654007F3B760096548A009F5E9300B17DA800AF7B
      A6008A4780005F265A0092909400505050000000000000000000FDFDFD00F7F7
      F700F0F0F000ECECEC00ECECEC00F8F8F800BCBCBE004976C20098AECF00F9F9
      F90000000000B9987C00FEFEF600FEF8DB00FEF6CA00FEF5BC00FEF8C300CFA6
      7100B4905E00AE8C5D009D815C0091806C00A09A9600D1D1D100F9F9F9000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000E1E8
      F2008DADDE0079A3E9009FC0FF008FB9FF008FBFFF0092C2FF007FA9F2007A9D
      E1008AB0EE0091BAF8008CB6F9007FAAF000749CE6007C9DE3008DA9DA000000
      0000CBCAC700716F6D008C898800A2A1A100B4E7F8005BCBF0005ACAF1005ACB
      F1005ACBF0005ACAF1005ACBF0005ACBF1005ACBF10059CBF1005ACBF1005ACB
      F1005ACBF0005ACBF00059CBF0005AC9F00057C9EE0065D4F5006BDEF70074E6
      FA0081F4FF008AFDFF0093FEFF007AECF80048BBD80031A1C50041B3D00050C6
      DE0055C9E10059CBE2005DCDE2009EE3F00044454400ADB0AD001B051800914A
      8800914C88008F4A8400A56E9C00E2D2DF0063175A00493A470099969A003837
      3900615F5E00767373005E5D5B0047474700474747005E5D5B0076737300615F
      5E003837390099969A00493A470063175A0089447E008E4A8300A56F9D00E3D2
      E10089467E00300A2D00949495005959590000000000FCFCFC00F7F7F700F3F3
      F300F2F2F200F4F4F400FCFCFC00FAFAFA004D749D0066A0F000AEB4BE00DBDB
      DB00A29B9700AD8D7100FEFEF800FEFBE400FEF7D100FEF3BF00FEF2AE00FEF9
      AA00FEFB9A00FEF88C00FEF67F00FEEC7300F6C86100B88C530094847600D5D5
      D500000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FEFEFE00F6F7F800B7C4D9007A94BE00829C
      C6008AA6CA00768CAE008292AD0095A6C000B0C3DD00C8DAF400BACCEA00BECF
      ED00BBD0EF00ACC6E60097B6DE0083A7DC0082A5E3008AA8D900FBFCFD000000
      000000000000F2F1F100DDDDDD00ECECEC00B7EAF9005CCDF1005CCDF1005CCD
      F1005CCDF1005CCDF1005CCDF1005CCDF1005CCDF1005CCDF1005CCDF1005CCD
      F1005CCDF1005CCDF1005CCDF1005CCDF10059CCF1005CCCF20061D1F40068D8
      F60071E2F90076E8FB0080F1FF008DFDFF0094FDFF0077E9F50041B2D40039AA
      CC004CBFDB0056C8E10059CBE2009CE0ED0070706F0077797A0060535F000F05
      0E007E3E720084417800803D77007B3671004C054400694A68007A7A7A00504E
      4E0074727000716F6E007B78760081807F0081807F007B787600716F6E007472
      7000504E4E007A7A7A00694A68004C0545007A377100803D76007F3F7500753C
      6C00230A200061536000737374007F7F7F00FDFDFD00FAFAFA00F8F8F800F7F7
      F700FBFBFB000000000000000000C6C8CA00037BDC001DBDFE00769DA000A783
      6400F3D8B300FEFEF900FEFDF500FEF9E200FEF7D100FEF3BF00FEF1AE00FEED
      9C00FEEB8C00FEE77A00FEE46900FEE25900FEDD5400FED86100FEC66500AF7C
      4C00B3AFAE00000000000000000000000000000000000000000000000000ECEC
      EC0000000000E9E9E800D5D3D400CBC9C700C3C1BE00C2BDB500BAB5AB00ABA6
      9E00A3A19700A8A49A00A9A59B00BAB3AA00D0CAC000EFE8DF00FAF5EC00FFFC
      F400F8F2EB00DFD8CE00C0B9AF00A29B91008C8B8A00B3A29200E0D5CA00E9EC
      EE00F6F5F500000000000000000000000000BAEAF9005FCFF1005FCFF1005FCF
      F1005FCFF1005FCFF1005FCFF1005FCFF1005FCFF1005FCFF1005FCFF1005FCF
      F1005FCFF1005FCFF1005FCFF1005FCFF1005FCFF1005ECFF1005ACDF00061CF
      F00066D6F5006EDEF70075E4F9007CEDFC0085F5FF008EFDFF0094FDFF005AC9
      E2003CAACB0050C5DF0056C8E20099DFEE00F8F8F80034383B00CBD2D300594B
      5C00030005000D000C00170015002D0F29006B506800959697001A191C00403E
      3F0066646200696665006E6B6A0055525000555150006E6B6A00696665006664
      6200403E3F001A191C00959697006B5068002E102C001A001800110010000800
      080061536000A5A4A5005D5D5D00F4F4F400FEFEFE00FCFCFC00FCFCFC000000
      0000000000000000000000000000738EA300008FF70022C8FE00C3DDC400FEFE
      D500FEFEE800FEFBE700FEF9E300FEF8D800FEF6CA00FEF3BB00FEF0AA00FEED
      9900FEEB8900FEE77900FEE36800FEE05700FED54E00FEC34800FEB84700FEC0
      6200D4864300AFAAA7000000000000000000DADADB00D1D2D200F8F8F900E0E0
      E000D7D7D700D3D3D400D3D2D300CACBCE00BDC1C500AEB6BC00A5ABB000A4A6
      A600AAA8A700B0ACAC00989A9C0098999C00C5C6C700F1F1F000E3E2E100D7D6
      D600D2D2D200D4D2D200D7D6D500D7D7D700BFC4CC00C1A18300C9905A00D6CC
      C200DDE4EE00E7E8EA00EEEDED00FCFCFC00BAEBF90061D1F20061D1F20061D1
      F20061D1F20061D1F20061D0F20061CFF20061D0F20061D1F20061D1F20061D1
      F20061D2F20061D1F20061D1F20061D1F20061D1F20061D1F20061D1F20061D0
      F20060CEF00063D3F4006BDCF60074E3F8007AE9FB0081F0FD008CFBFF008FFB
      FD003DB0D00044B7D70053C7E20096DEEB00D3A48800D1946A00211F1F00E3E3
      E300CBCDCA00BDC0BF00BCBBBB00B3B5B5009898970020202200676768003837
      39004D4C4D00605E5E00676464003E3B3A003E3B3A0067646400605E5E004D4C
      4D0038373900676768002020220098989700B3B4B300B6B6B600B0B0B100B0B0
      B000B9B7B8004D464400F0F0F000000000000000000000000000000000000000
      00000000000000000000E6E6E6002177BA0000A0FC005CDAF300F8F3BC00FEF6
      C300FEF6CC00FEF7D300FEF7D200FEF6CB00FEF3BF00FEF2B100FEEEA200FEED
      9300FEED8600FEE87600FEE46B00FEE36900FEDA6D00FED07300FEC87400FEBB
      6D00FEBB6F00CE7A3E00CDCCCC0000000000DAD9DA00CFCFD000B9B9B900D1D1
      D100DEDFE000D4D5D700AAAEB3007B848A006B6865006E55450073472A007845
      21007C451D00693D1C0045200700B2ABA70000000000F5F6F600F5F5F500F4F4
      F400F1F1F100EBEBEB00E2E2E300C7C8CA008691A300AB8F7300C3894E00C290
      5D00C5B9AB00B8C5D500CCD4DD00EFEFF100BBEBF90063D2F20063D2F20063D2
      F20063D4F30067E1F60064E5FC0065E6FC0067DCF50063D3F10063CFF10061CD
      F00061D0F20062D0F10063D0F20063D2F20063D2F20063D2F20063D2F20063D2
      F20063D2F20062D1F20064D2F2006CD9F50072E0F70078E6F90080EDFC0097FB
      FF0066D6E90037A7CA004EC3DF0091DBEB00AB704C00BA753F00714E34004143
      4A0038373200A49E9F009C9D9B009A9A9A007C7B7C00676769002C2B2E003F3D
      3F00514F5100676565003E3D3D008A8683008A8583004645450067656500514F
      51003F3D3F002C2B2E00676769007C7B7C008180800082818000848181004E4E
      4C005A595900846D5F0000000000000000000000000000000000000000000000
      000000000000FBFBFB0097A3AB000082E70010B8FE00A0E3D200FEF1A300FEF2
      B500FEF3BD00FEF5C200FEF5C000FEF3BB00FEF1B100FEF2A700FEF5A000FEE2
      8800F9B86200FDDE8400FEED8E00FEE78800FEDD8600FED38300FECB8100FEC2
      8000FEB87C00FEAE6900A6765700FBFBFB0000000000FBFBFB00E9E9E900BFBF
      BF009C9C9C008C9397006063650062402A0067300E006A320C00723D1800844C
      24007F4D28005F3C2100582B0400C2B7AF0000000000F3F4F400F1F1F100F2F2
      F200F2F2F200F3F3F300F8F8F800E3E4E500BDC9D700C4A48900BE8A5200BA8A
      5900C0864C00D7BFA5000000000000000000BCECFA0066D4F30066D4F30066D4
      F30068D7F6005D9CDB00598DD5005AA3DD0062CAEE006DEAFB006FF6FC006EF4
      FD0071EEFC006BE1F90066D6F30065D1F10065CFF30065CCF10066D1F20066D3
      F30066D4F30067D5F40065D4F30063D2F30069D8F40070DDF60077E4F80082EB
      FD0089F6FD0039ABCA0045B9D70090DAEB00DCC3B300DABEB000E9C5AD00A3A1
      9900504E5300524F510046444400636263004F4F5100333134003F3E40004C4B
      4C0058555600545254003B3B3B008B8887008B88870041404000545254005855
      56004C4B4C003F3E4000333134004F4F51006363640049484800585757005B59
      5A0090848000C3A69C0000000000000000000000000000000000000000000000
      000000000000C4BDB8004E7E8D00008FF80039D0FD00DCE7A700FEEE9800FEF0
      A600FEF2AE00FEF2B000FEF1AC00FEF0A900FEF2A900FCD58B00F9BF7700F8BE
      7700F1874400F9C67600FEF39500FEE48800FEDB8700FED28600FECA8400FEC2
      8300FEBB8300FEB58300F17E3D00C9C6C5000000000000000000000000000000
      000000000000AFAFAF00672F0E006F310C0070361600824723009B5F3300AB6E
      3E009C683F008C5B30004B3E2C00B1BBBF0000000000F2F2F300F1F1F100F1F1
      F100F1F1F100F2F2F200F3F3F300E0E0E000C3CFDD00D0B29300DBA66D00E0B4
      8600DDAC7A00E0AC75000000000000000000BCEDF90068D6F30068D6F30068D6
      F3006BD7F30064B0E4005E94D800547FD1004D59C3004A47B800464FBD005072
      C80057A2DE0067D6F40070F0FC0078F8FD0077F9FD0074F6FE006BE6FD006BD6
      F30065D1EE0066CEEF0064CFED0068D2EF0067D6F20066D4F4006DDBF40073E0
      F7008AF5FF0057C6DE0038A7CA0089D7E800753A210065210E005E1508007137
      2D00C8C9CC005E5C5A007B787700625F5E006A676700716E6F00737172007977
      780042404200201F23001E1E2100605E5E00605E5E002A2A2C00201F23004240
      42007977780073717200716E6F006A676700625F5E0078757500625F5D00B1AD
      AC006E473D0082594E0000000000000000000000000000000000000000000000
      0000DBDBDB00BD9963001A90D10001A4FE0074DDE100FDE88200FEEB8E00FEED
      9600FDE39100FEED9E00FEF0A600FEF1AE00FEF8B700F1915100EE834000F5B0
      6900FCE19100F3BB6D00FDE08800FEE48F00FED88B00FED08B00FEC98900FEC2
      8800FEBB8700FEB78B00FE9E6500AC8F7F000000000000000000000000000000
      0000D9D9D9007E391400863A1300883C17009B4B2200B2602B00C0733A00B079
      4700A5754700AC733F0085705500BCC8CE0000000000F3F3F300F2F2F200F1F1
      F100F1F1F100F1F1F100F4F4F400E3E3E400C5D3DB00CBAC8E00DAA66D00DDB4
      8700DEB78B00DEB98E000000000000000000BDEEFA006CD8F4006BD8F4006BD8
      F4006BD8F4006CE6F90071EFFD006FF6FC0073F5FD006FEEFD0069CDEF0061A1
      E1005169C900433DB6003828AB003826AE004056BD005A9ADB0068D4F1007DF8
      FE007CF8FD007FF9FE0073F7FE006FE7FD006CD8F30068D5F40069D4F1006AD4
      F3007AE6FA007BE3F8002EA4C70082CDE1008E5437007D3017008D552C00944B
      2100A8968B00494848007E7F7E004B484700494645005B565500615E5E007978
      7800363537002D2C2F00525050006E6C6B006E6C6B00525050002D2C2F003635
      370079787800615E5E005B565500494645004B4848007E7C7B0055545300A08F
      890068302000885E53000000000000000000000000000000000000000000FDFD
      FD00B89F8500B1C29E000084F0001BC2FE00B6E1AB00FEE86E00FEE87D00FEF0
      8C00F9B76700F7B26C00FEF8B600FDEDAB00F3C28200E2743A00E9965600FEF8
      A800FEF39E00ECA25C00E4894B00FEE09300FED79100FECF8E00FEC88E00FEC2
      8D00FEBB8C00FEB88F00FEA97C00B6765900000000000000000000000000FEFE
      FE007C3A1400873A1400883612009F431900B95A2400C76F2F00CC864A00CD9B
      6200D2A16900BD9F7B00AEA49600D8D9D70000000000F6F6F600F2F2F200F1F1
      F100F2F2F200F2F2F200F5F5F500E4E4E500C5D2DE00CCA88900DDA96D00E0B6
      8800E0B88A00E0B78A000000000000000000BDEEFA006DDAF4006DDAF4006DDA
      F4006DDAF4006DDBF30070DFF8006CD7F40069D3F4006EDAF5006EE8FD0074F6
      FE0077FBFE007EFAFE0079F9FC0071D1F2005A8ED5004248B5002C1FA4002A1D
      A5003331AC004461C5005B9BD90069D6F30076F1FB0080F7FD007AF7FD0072EC
      FC006BDDF4007DEAFC0042B0D0007AC4D9008D553C0057100B00F6F6F4000000
      0000F8F2F1009C8F85003C3E3C00615F5E006A6767008D8B8B007E7D7D007977
      77003D3A3C0056463D006F4F3B005B5856005B585600704F3B0057463D003D3A
      3C00797777007E7D7D008D8B8B0069676700615F5E00403F3E00948680007441
      31006A322000895E53000000000000000000000000000000000000000000D3D1
      D000F5B367004DAEDE00008FF5004DD7F700EBE06F00FEE76700FEED8300FEF0
      9900FDE49900ED834200F6C27B00FEF7AC00ECAC6A00D76A3700DB774000FEED
      9A00FEF09A00FDE69500D76E3A00E6935B00FEDB9B00FECE9300FEC89200FEC2
      9200FEBC9100FEB89300FEAB8700C8744B00000000000000000000000000B692
      7F007E300B007F300F00913A1300AA521F00BC6A2C00D0843F00DD9B5400D0BE
      9F00D9D8CD00CAD0CB00DDBD9600E7DDD30000000000FCFCFD00FBFBFB00F8F8
      F800F6F6F600F3F3F300F1F1F100E0E0E100CED9E400CEB39700E1B07500E3B9
      8800E3BB8C00E2BB8D000000000000000000BFEEFB0070DDF50070DCF50070DC
      F50074DEF50070DEF70067BFEB0074E4F70070DCF50074E9FC0071DDF80071E5
      F8007CF8FE0079F3FE0071E4F90074EDFE007EFAFF0085FCFF008DFBFE007EF8
      FD0072D6F4005EA2DE004B5BC2003535B1002C28A9003138B1003F5EBD005AA4
      DC0072DEF5007CE8FC0059C6E60079C2DA008B593B0062180D00A5794C000000
      0000FFFFFE00A86B3D00865645003A2D23003634330033323200312F3100504D
      4D00434143007A492C008F522C00644F4200644F420093542D007D4B2D004341
      4300504D4D00312F31003332320036343300392B240082574500783F28007036
      22006C332100895E53000000000000000000000000000000000000000000B59F
      8B00F3D8A6000788E60006B0FE008DDBC400FEE35C00F7BE6200F5BC6E00FDE8
      9500FEF6A200F6C07700E26E3400F8D38800FEFDAB00F9E09200F6D28600FEF0
      9C00FEEB9B00FEE89F00F2BB7C00C6512900EEAA7700FED39F00FEC69700FEC0
      9700FEBC9700FEB99900FEAF8F00C7744F000000000000000000F5F4F300762E
      0A00742E0D00863410009F4B1B00AD632700BD783400D7934200859688008FB0
      B300D7BE9500D6C9AA00E4D3B700DCD8D100FCFFFF00FDFEFF00FAFAFB00FAFA
      FA00FCFCFC00FEFEFE00EDEDED00D1D4D600D5D8DC00E3C5A300EBCAA200E7C3
      9700E4BC8D00E5BD91000000000000000000BEF0FA0073DEF50073DEF50073DD
      F50076E9F8006BC5EB005681CF0084FBFD007FF8FD0067BFEA0087F9FD0079F1
      FC005B9FDB006BD3F10085F9FE0089FBFE0071D5F0006DD0EB0071DCF20076E9
      F8007BF3FE007BFBFE0082FCFE0085FBFE0081F9FD007BEBF90065B7E5004E82
      CF0069CFEE0079E6FA0071D9F20079C3DB008F593A00782C1E00AC7B5500FFFF
      FE00FFFEFE00B4896000823E250091522C00805B420039363500737170006A67
      670036313300814B2B0090512C008F512D0091542E0093562D0086502D003631
      33006A67670073717000393535007C534100844428007D3E2600753A24007036
      22006D342100885E520000000000000000000000000000000000F7F7F700D69B
      680098C8D5000084EB002CCEFE00C9D8A000FEE88200EEA05800DD642C00F7CC
      7A00FEF29900FEF59F00E8975500DD723900FBDE9000FEF5A100FEF0A000F5CF
      8B00F5CB8B00FEE09F00FEE1A300D5794F00C2502E00F7BB8E00FECBA100FEC2
      9B00FEBD9C00FEBCA000FEAF9000BB7B5F000000000000000000BCABA0006821
      010073290B007B310F00854416009F602400B77F3B00C2AB8500A7D0E600C1D1
      CB00F6CC8F00E9BF7F00D4C7A600E9B16300E0C7A40000000000FBFCFD00FBFB
      FB00FBFBFB00FEFEFE00F2F2F200D9DBE000DDD3CC00EFCDA200EFD5B300EFD7
      B800EAC59A00E8BF90000000000000000000BFF0FB0076DFF60075DFF60075DD
      F6007CEFFB006AB2E5006090D80085F8FE00474ABC001D0B820072D7F6002E1B
      9F00231096001E0F920011097F005E9FE1008DFDFF0071D3F60085F8FE0067B8
      E7007BF4FD0077E6FA0088FCFD008CFCFF007BF1FD0077E5FC007CF5FC007EF6
      FE007BE7FB0078E2F7007AE3F9007DC4DE00925E3E008B4A280090591C00EFE8
      D500F9F7F600B3895B008D4B2A0095592D0095592D0094664600423C37003E35
      3100613D270090532C008F532C0090532C0090522C0093562D0095562D00643E
      27003E343100423B37008F5F45008B492A00844428007D3E2600753A24007036
      22006D342100875E520000000000000000000000000000000000E0DFDF00F2AD
      710034A2E800009BF80064DAF200F3D18800FEDD8700F8C67800D7642F00F3BF
      7500FEF29C00FEEE9A00F7D28600D25E2E00DD804800FEE8A000FEECA600CE78
      5000AE3C2400EBB08000FEE2AB00EDAC8100AE351C00C65F4100FDC6A200FEC4
      A300FEBFA200FEC0A900FEA68300B9978600000000000000000085573F006824
      0600833C15009D592700BB824600DBAF7300E6C38E00BDCECF00C2E1EA00C1DC
      E300D8E9ED00D2E2E300D3D0B800F1AF5200E4C69D0000000000FDFDFF00FCFC
      FC00FCFCFC0000000000F1F1F100DADFE200E4DDD600F1D5B300F0D8B700F0DC
      BF00F1D7B800EBC493000000000000000000C1F1FB0077E1F60077E1F60075DE
      F6007DF6FD0069ADE2004527AF00412CAC0066A5DE004B59BF007CE6F5003A2E
      AF00A6FCFD00A1FEFE006DD8F10010097C0086F5FC0079F7FF008EFAFC00191B
      950090FBFE0082FAFC002824A6004E83D1007CEAFB008EFBFD007EECFB0077DD
      F30076DFF50075E1F50081EBFC007CCCE200915D3B009A5D31007E3415006310
      0A00731E0F008C492400975B2E00975C2E00995D2F00995C2F0097592E009558
      2D0093562D0091552C0090542C008E522B0090532C0093562D0095572D009758
      2E0097572E0095552D0092512D008D4B2B008746290080402700783C25007137
      220070362200865D510000000000000000000000000000000000D0CAC800CEAC
      8800018BF10010BEFE00A3D5CA00FECA7C00FED18800FEDA8F00D8733E00D367
      3700E2935900D87B4700D26A3900D8784700C9552B00E2925F00FEE6A800F8CF
      9800E19C7400EEB68900FED7A800FDD2A800CB6C5000A0271500D1765D00FECB
      AF00FEC0A800FEC5B500FD885B00D4CECC000000000000000000703011008232
      0C00B0582000C77A3700E3AF6B00FFE6B300D8D8C800C0E4F400CDE5E900D6EA
      EA00E4F1F400D5EEF900C1E3E800F2BC5E00EACC9D0000000000FCFDFE00FCFC
      FC00FCFCFC0000000000F2F2F200DBE0E500E7DED900F8DEBC00F3DDBD00F3DC
      C000F4E1C700EFCEA3000000000000000000C2F3FC0079E3F70079E3F70077E1
      F7007FF8FD00617AD1004D36B70075DCF40097FCFE004944BE008AF6FB004342
      BC0098FDFF0077F6FD00AAFFFF004F6DC7005D92D90088FDFE007CF0FB00352D
      AF00A4FEFF0086F7FC001B149A004F76C90014118C002E33AC007BEFFD0078E4
      F70079E3F70079E3F70080E8FA0088D8EE0092623F0099532C008B4C1300C9B3
      8800BE9D7700935224009B5F2F009C6330009D6330009D6130009D6130009A5E
      2F00985B2E00965A2E0094582D0091562C0092582D0095592D00975A2E009759
      2E0097582E0095542D0092512D008D4B2B008846290080402700783B25007136
      22006D352100865D510000000000000000000000000000000000CDC4C100748F
      95000091FB003FD6FE00DAC6A000FEC48100FECB8B00FED69300E38F5A00C247
      2100CB5B3100E08D5B00F3BD8400FEE4A700E2966600BD452200EDAF8000FEE0
      AE00FEDDAC00FED6AA00FECFA800FED0AB00FCC6A600DE907700E1937C00FEC8
      B000FEC5B100FEC4B100CD7A5600FDFDFD0000000000000000007D310E009E42
      1300C5642300D6883C00E9AF5B00F4C776008BA9AA00B9E1EE00C9E2E400BBD8
      D700C5E3E400C4DCCA00BDDFD600D4C99000ECCD9C0000000000FEFEFF00FDFD
      FD00FDFDFD0000000000F4F4F500DAE0E400E6DDD500FBE3C100FAE3C600F5E0
      C400F5E4CC00F3DBB9000000000000000000C3F3FC007FE5F7007CE5F7007CE4
      F7007FF2FA0076CEEE007DE6FA0087FBFD007DE9F900523DB80095FEFF005054
      BF00638ED60086F9FD00A1FCFF003922AA006FC6ED00ADFEFF007FE9F8004B65
      C5009BFDFF0076D4EE00190F930086EAF7009CFAFE007CE9F80083F1FA007CE7
      F5007CE5F7007CE5F70082E9F90099E5F60097664100994E2600AC846100FDFF
      FF00FFFEFE0097652200A86F3300A8723300A8733300A8703300A56D3200A469
      32009F6631009B622F00975E2E0094582D0093562D0093562D0094552D009455
      2D0096572E0095552D0091522C008D4D2B0089492A00824428007D3F2600763B
      240073392300885E510000000000000000000000000000000000D0CCCA001C79
      B20002AFFE007BD8E900FBB98600FEC08800FEC58E00FECB9200FDD19800D574
      4A00C65A3400FDD59E00FEDDA700FED7A300FDD7A600C65F3C00BF523200F9CB
      A100FED5AC00FED0AB00FECFAC00FECEAE00FECEB100FED2B900FECFB800FEC6
      B200FECFC200FE9C7500C9BCB7000000000000000000000000008A3C1300A64A
      1600CB712C00DF994800E5B46300EBC06B009DA88C0081B9C9009EC4C600A4C9
      C400AFD8D500C1DEC900BDE5E000AFD2CD00D9D8C90000000000FEFEFF00FDFD
      FD00FDFDFD0000000000F4F4F400DEE3E500E7DDD700FCE6C500FCE9CD00F8E6
      CB00F6E4CF00F6E3CA000000000000000000C5F4FC007FE7F8007FE7F8007FE7
      F80081E8F90081EFF90081F0FA007EE4FA0082EFFA0078C4E90085FBFE0087FB
      FE004F48BD003012990035139C00483FB90086F6FD00556DCB004D56BD0072D1
      EE00B0FEFF0062A9E3005483D0006EC2EA003F48B700578BD40087F5FE007FE7
      F8007FE7F8007FE7F80081E8F900A6F0FB00A9824A00B9832D00B58D4700E6E9
      FE00FDFDFE00A4732300BA8B3800B78C3A00B4893A00B1823800AD7B3700A973
      3500A36C32009F6731009A612F0093582D0090532C0092542D0092552D009154
      2C008F502C008B4A2A0086452900814027007D3E26007A3D2500793D2500793D
      25007D3F26009064530000000000000000000000000000000000A9B1B700018A
      F00020CCFE00B7C8BF00FEB58200FEBD8D00FEC09000FEC49300FECE9B00F8C0
      9000BB482900D1755100FED8AA00FED1A600FEDAAF00EBAA8500B3402700DE92
      7200FED8B700FECFB000FECFB200FECEB300FECCB500FECBB700FECAB800FECF
      C000FEC6B300C6856800000000000000000000000000000000008B401800AD50
      1800CE783000DE9B4900E7B76600EDC97C00E1CB9200A8C8D200C5DDE000CEDF
      D700CFEAE800D1ECE300C9E2D200B9D8D600DBDDD60000000000FEFEFE00FEFE
      FE00FEFEFE0000000000F5F5F500DDE2E500E5DDD800FEE9CB00FEEDD200FCEB
      D200F8E8D300F8E7CD000000000000000000C4F5FC0081E9F80081E9F80081E9
      F80081E9F80081E9F80081E9F80081E8F80081EDF90082F1FA0081E7F80088F8
      FD0090FEFF0093FAFD008BF8FE0097FDFF0087FAFE00679CDC004A44BF002C19
      A1006393DA00587BCA004437B600A3FDFE00A5FFFF0086F3FC0082F2FA0081E9
      F80081E9F80081E9F80082EAF800A8EFFA00AA855000BE942E00CFB68400E9F2
      FB00FBFCFD00A47C2D00B9913800B68E3D00B58C3D00B3873C00B0813A00AC7A
      3800A9763700A6723700A37036009F6B35009A633000955A2D0090532C009051
      2C008F512C008F502C008E4F2B008C4D2B0089492A0086472900844628008143
      27008243280092655400000000000000000000000000000000005482A60000A4
      FE0055DBFC00E6B39900FEB28800FEB99000FEBD9300FEC09700FEC49A00FED1
      A700E2926F00AA321D00E1957400FED5AF00FECFAB00FED3B200F7C2A200F6BF
      A200FED1B600FECFB600FECFB700FECFB900FECEBB00FECEBD00FED0C300FED5
      CB00E3825700ECEBEB00000000000000000000000000000000009A694800BB5D
      1D00CE772E00DF9F5100EDBF7400F9D58C00ECDFB800CCE6F000D9EAED00DAED
      F100F2F6E600FFEEC400DDEEE900D5E6E000E7E2D4000000000000000000FEFE
      FE00FEFEFE0000000000F5F5F500DDE2E600E5DDD600FFECCF00FFF0D600FFF0
      D900FBEEDA00F9E9D1000000000000000000C5F6FC0085EBF90084EBF90084EB
      F90084EBF90084EBF90084EBF90084EBF90084EBF90084EBF90084EAF90083E7
      F90083E8F90085EEF90088F1FE0082E8F90086F6FD0094FDFF009DFEFF0090FC
      FE0091FBFE008FFCFE006193D6004B51C3005770C9007DDDF40085F4FC0084EB
      F90084EBF90084EBF90085ECF900A9F1FB00A37A4E00B58936009E753A00997B
      8500A68B8C00A87E2F00B8943D00BA964400BB984600BC974500BB954600B990
      4400B78D4200B4894200AF823E00A8783C00A2703A009E6A37009B6330009A5F
      2F009B602F009A5D2F00975A2E0095552D0093542D0090502C008A4A2A008143
      27007D3F26008C605200000000000000000000000000DDDDDE00107DD30009B9
      FE0098EDFE00FEC5AE00FEAC8900FEB79500FEBB9800FEBF9C00FEC29F00FEC6
      A300FECEAB00C25D4500B1432F00FCC9AA00FED0B200FECFB200FED2B800FED2
      B900FECFB900FED0BC00FED0BD00FED0BF00FED0C200FED5C900FEDAD200F288
      5A00DBD5D3000000000000000000000000000000000000000000A9988C00D57C
      3300DA8F4500EBB97900F8E3B700FFF5CC00FDEDCA00BFDAE100C4E2E500D8EC
      EF00E6F5F300FBF4D900E7F1E700F4D79C00EEDCBF000000000000000000FEFE
      FE00FEFEFE0000000000F6F6F600DDE2E500E5DDD700FFEED500FFF2DC00FFF1
      DD00FDF2E100FAEBD6000000000000000000C4F6FC0086ECF90086ECF90086EC
      F90086ECF90086ECF90086ECF90086ECF90086ECF90086ECF90086ECF90086EC
      F90086ECF90086ECF90086ECF90086E9F90085EAF70082E6F60083EAF60087ED
      FA0087EFF9008AF2FF0093FEFE0095FDFE0086E7F70084E9F60086EEF90086EC
      F90086ECF90086ECF90086ECF900AAF1FB00A47D5200B6904F00B1802C00C896
      2800C99C2B00C19E3B00C0A24B00C1A44D00C3A54E00C2A34F00C09D4C00BC95
      4A00B78C4700B0824400AA793F00A7733E00A4703D00A5733E00A4713D00A068
      380097582E0093512D0091512C008F4F2C008C4B2B00864629007F4127007A3D
      25007D3E26008C60520000000000000000000000000092989C001D95DA0039D6
      FD00B6AC9A00FEE3D500FEBCA400FEB19300FEB99C00FEBDA100FEC0A300FEC4
      A700FEC9AC00F9BFA400EEAE9600FECBB200FECEB600FECFB800FED0BB00FED0
      BD00FED1BF00FED1C200FED2C400FED2C600FEDBD300FED8CF00EA8A5F00D9D2
      CF00000000000000000000000000000000000000000000000000F2F2F100DD88
      3D00D57F3100E0A05700FADDAC00E5E1C800CDD6CF00B9DBE900CAE5E800D8EC
      EA00E6F2EC00E3F1E800DDE2BB00CAC39B00DADFE1000000000000000000FEFE
      FE00FEFEFE00FEFEFE00FDFDFD00EEF1F400E6DED600FFF1DA00FFF5E200FFF4
      E400FEF5E700FAEEDC000000000000000000C8F7FC008AEEFA0089EEFA0089EE
      FA0088EEFA0089EEFA0089EEFA0089ECFA0089EEFA0089ECFA0088EDFA0089ED
      FA0087EEFA0087ECFA0089EEFA0085EDFA0089EEFA0089EEFA0087E9FA0088EB
      FA0087ECFA0085EBFA0089E9F90087EEFA008BF1FC0089EFFE0089ECFA0088EE
      FA0089EDFA0089EEFA008AEEFA00ACF2FB00A8845700CBAB5700AA864D00723B
      14007D512600B38E5200B78C4500B78E4C00B78E4B00B68C4A00B4884900B083
      4600AF7E4500AD7B4400AC7B4400AB784400A6724200A36D4100A0684000A16A
      4200A1694200985B3500904E2C008D4C2B0090502C008F502C008D4D2B00894A
      2A0086472900906353000000000000000000F8F8F80064616100C6C3C000B8CF
      D700C8C3BF00E68F6200FEF0EB00FEC2AF00FEB59C00FEBDA400FEC0A900FEC3
      AC00FEC6AF00FECBB500FED0BB00FECCB800FECEBB00FED0BE00FED1C000FED2
      C300FED3C600FED3C800FEDAD000FEE3E100FEC3AC00D1866600E5E2E2000000
      000000000000000000000000000000000000000000000000000000000000BB9B
      8100D97A2A00D5843200EBAA5600BEAB7B0089BECD00BCE2F000F2E1B100E7DF
      B600F5E5B900EADCA900E4CE9700CFDBDC00E0E8EA000000000000000000FEFF
      FF0000000000000000000000000000000000F5ECE600FEF1DE00FFF8E700FFF8
      E900FFF9EC00F9F1E1000000000000000000CAFAFC008EF4FA0090F6FA0090F3
      FA0092F4FA0091F3FA0092F4FA0090F7FA0093F6FA0092F4FA0094F7FA0092F4
      FA0093F7FA0094F9FA0094F7FA0097F4FA0090F7FA0094F5FA0093F5FA0092F6
      FA0092F5FA0095F9FA0091F7FA0091F6FA0091F4FA0091F7FA0091F6FA0090F9
      FA0092F5FA0092F7FA0092F4FA00AEF7FB00AA875C00BD9A4700E3DBEE00DBD7
      FB00E5EAFA00CFC0A400B2863A00B5894D00B3844C00B3844C00B2824B00B283
      4C00B0814B00AF804A00AE7E4B00AD7D4B00AC7B4B00AB7D4B00AC7D4C00AD7E
      4C00AE7F4F00B0825100AC7B4A009E63340094532D0092512D0090502C008B4B
      2A00894A2A00926553000000000000000000C7C7C70076736E00E7E4E000A7A3
      A30000000000DFDBDA00DF906600FEE6D800FEDAD100FEBFAE00FEBEAB00FEC3
      B000FEC6B500FECAB800FECCBC00FECEBE00FED0C200FED1C400FED3C600FED6
      CB00FEDDD600FEE6E200FED3C600EC916D00CDA69400FDFDFD00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C77E3D00E0873400DA893000E6A24600D5C29900D7C89600F9CD7700F8D8
      9300FAE7C000F4F5F400EDF9FF00F0E9D900ECDABF0000000000000000000000
      00000000000000000000000000000000000000000000FCF4EC00FEF5E800FFFB
      ED00FFFCF200FAF3E6000000000000000000C5F5FC0081E8F80080E8F80080E8
      F80080E8F80080E8F80080E8F80080E8F80080E8F80080E8F80080E8F80080E8
      F80080E8F80080E8F80080E8F80080E8F80080E8F80080E8F80080E8F80080E8
      F80080E8F80080E8F80080E8F80080E8F80080E8F80080E8F80080E8F80080E8
      F80080E8F80080E8F80080E8F800A6EFFA00AE8B6000BE9E4A00E4D6CD00F8FA
      FE00FAF9FF00D0B98400BD9B4B00C1A05F00BF9C5D00BD965A00BB925900B990
      5800B78D5700B48A5700B58A5600B3885600B3885600AF845400AF825300AE80
      5200AD7C5200AB7B5100AE7D5400B1815900A672490092532D008A472A008947
      2A00884A29009366530000000000000000008D92A800728CDB00CCD8EB00B9B9
      B9000000000000000000F1F1F100C5947D00F7AB8800FEDDD000FEDEDA00FED6
      CF00FED1C600FED1C600FED2C800FED6CC00FEDAD200FEE0DB00FEE3E100FEDE
      DA00FEC4B000EC926E00D29D8300E9E6E6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F2F1F100EAA25700EDA65700F0DABC0000000000F8D49B00F5D49B00F7E1
      B700FAE5C000F7DDB000F5DDB600F8DCB100F1D1A300EEDDC900EFE0D000FFF5
      E500EDE9E400EDEDEE00F7F6F700FBFBFB00000000000000000000000000FFFB
      F400FFFDF500FEF9EB000000000000000000BEEFFB0070DDF60070DBF5006FDA
      F60070DAF6006DDBF5006EDBF6006CD8F40070D8F4006DDAF5006EDBF6006FD8
      F5006EDBF5006DDAF2006AD8F4006CD7F4006CD8F2006DDBF5006CDBF5006EDA
      F4006ED8F5006FDAF3006CD7F6006CDAF5006DD9F5006ED8F5006FDAF5006CDA
      F6006ED9F6006EDAF5006DDAF5009BE7F800B3946900CCB26C00C4AC8C00C1AC
      BA00CDBDCC00C9AF7B00C6AA6A00C8AA7200C4A77100C09F6C00BD9A6600B992
      6000B68E5D00B48A5C00B3885B00B3875A00B3865A00B1845800AF825700AF80
      5800AE7F5700AD7D5700AD7D5700AF805900B3855F00B28560009F6942008947
      2A0084432800936754000000000000000000677CC70078AAFE007C9CE100F5F5
      F50000000000000000000000000000000000E7DEDB00CDA08900E0947000F5A6
      8700FEBCA400FDC3B500FEC4B700FDC3B600FEB9A400F7A68800EF977000DE97
      7300D1B7AA00F3F0EF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000EEEEEE00D1975700EEB66F00FBFCFD00FEFFFF00F6E6CE00F6DE
      B800F5D8AD00F1CE9900F3CF9C00F2D3AA00FBF4ED00F7EDE300FFFAE600D3C2
      B100FAFAFA00000000000000000000000000FCFCFC00F6F6F600F1F0F000EDED
      ED00E6E5E400EFEAE5000000000000000000C6F5FC0081E8F80080E8F8007FE8
      F8007CE8F8007CE8F8007EE7F8007DE7F8007DE7F80079E7F80079E7F8007BE7
      F80079E7F8007AE7F8007AE7F80076E7F80076E7F8007CE7F80078E7F8007AE7
      F80079E7F80078E7F8007BE7F8007CE7F8007BE7F8007AE7F8007CE7F8007EE8
      F8007FE8F80080E8F80083E8F800A7EEF900B3926800D2BC8200C5A86A00C6AB
      5F00C5AC6400CBB17200C9AF7700C8AD7800C4AA7600C2A67200BF9D6C00BB95
      6500B8916300B68E6000B68D6100B78D6100B88E6200B78E6300B68D6300B58B
      6200B38A6200B1876000B2856100B2866100B4876300B4876400B88F6E00B387
      650099603C0091624E000000000000000000CACDD60096AFFB00B9BED6000000
      000000000000000000000000000000000000000000000000000000000000F3E7
      E200E3CEC400F2C6AC00F4C3A700F4C6AB00EACDBF00F7E4DA00FCFAF9000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000FFF5E500FCFFFF00FBFFFF00F9F9FC00F8F4
      F100FBF9F500F5E5CF00F0D6B800FFF8EF00FDFFFF0000000000D7D8DA000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CCF9FD008BF0FA008CF0FA008FF1
      FA0091F3FA0092F1FB0092F1FB0092F1FB0091F2FB0094F1FB0094F1FB0093F1
      FB0095F4FB0096F5FB0093F4FB0092F4FB0091F2FB0092F4FB0094F3FB0094F2
      FB0091F1FB008FF1FB0091F1FB0091F3FB0090F1FB0092F3FB0090F3FB0090F1
      FA0091F0FA008CF2FA008CF0FA00ABF5FC00C7AF9300CAAF7D00C8AD7B00CBAF
      7C00CCB37F00CDB48200CDB38400CDB58700CBB58A00CAB38A00CAB08800C9AB
      8500C7A88200C6A78100C6A68100C6A58100C6A58100C5A48000C3A27F00C2A1
      7E00C09F7D00C09B7C00BE997A00BE987900BD967600BA927300B88F7200B78E
      7100B78D7100BFA2950000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FCFCFD00FAFCFD00FAFD
      FF00FCFFFF00FCFDFF00FAF9FA00D7DBDF00FBFBFB0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E3FCFE00B6F7FC00BCF8FD00C8F9
      FD00CAF9FD00CDF9FD00D1FAFD00D4F9FD00D7FBFE00DCFBFE00E0FCFE00E3FB
      FE00E4FCFE00E8FBFE00E9FCFE00EAFDFE00ECFCFE00E9FDFE00E7FBFE00E7FC
      FE00E5FCFE00E1FAFE00DEFDFE00D8FBFE00D4FBFD00CFF9FD00CCF9FD00C7F8
      FD00C5F9FE00B8F7FD00AAF6FC00CEF9FD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FEFEFE00FEFEFE00FEFE
      FE00FEFEFE00000000000000000000000000000000000000000000000000FEFE
      FE00FEFEFE00FEFEFE00FEFEFE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FEFEFE00FEFEFE00FEFE
      FE00FEFEFE00000000000000000000000000000000000000000000000000FEFE
      FE00CFCFD30085859B0061628C0061618C007F7F9500C9C9CD00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FEFDFC00F5F0E800EEE5D500EFE6D700F5F0E800FEFDFC000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FEFDFC00F5F0E800EEE5D500EFE6D700F5F0E800FEFD
      FC00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000F6F6F600ECECEC00F9F9F900F6F6F600F8F8
      F800FBFBFB00FDFDFD00FEFEFE00FEFEFE00FEFEFE00FEFEFE00FDFDFD00FBFB
      FB00F7F7F700F6F6F600F8F8F800E9E9E900FAFAFA0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000F6F6F600ECECEC00F9F9F900F6F6F600F8F8
      F800FBFBFB00FDFDFD00FDFDFD00FDFDFD00FDFDFD00FDFDFD00BBBBC2001017
      74002B2FD3005358FF008386FF008689FF00585DFF003339D7000C137700AEAE
      B600000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000EFE6DB00D4B8
      8F00CF9F5900D99F4900E6A74D00EEB15A00EEB15B00E6A84F00D99E4900CEA0
      5900D4B78E00EFE6DB0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000EFE6
      DB00D4B88F00CF9F5900D99F4900E6A74D00EEB15A00EEB15B00E6A84F00D99E
      4900CEA05900D4B78E00EFE6DB00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000F9F9F90084848400EBEBEA0000000000FDFD
      FD00ECECEC00CDCBCB00B3B3B200A8A7A400A0A0A000B0AFAE00C9C9C900EBEC
      EC00FDFDFD0000000000D9D9D8008B8B8A000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000F9F9F90085848400EBEBEA0000000000FCFC
      FC00EBEBEB00D0CFCF00BEBEBE00B7B6B600B3B3B300383D6300161BCA001015
      FF00050CFF00161FFF003941FF003B44FF00212AFF000B12FF001115FF001419
      D100393D6C000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E9DDD000C99E6600E0994100F9A8
      5D00FFB07300FFB88500FFC09500FFC8A300FFC9A400FFC39A00FFBB8B00FFB1
      7500F7A75C00DE953F00C89A6100E8DCCF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E9DDD000C99E6600E099
      4100F9A85D00FFB07300FFB88500FFC09500FFC8A300FFC9A400FFC39A00FFBB
      8B00FFB17500F7A75C00DE953F00C89A6100E8DCCF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000DEDEDE0086868400CECECE00A2A1
      A100AAAAAB00D7D3D300F6F6F800D3D1D300E1DEE200F6F6F600D7D8D700A4A6
      A400A8A7A800C9C9C90082818100F4F4F4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000DEDEDE0088878700CDCDCD00AAAA
      A900B0B0B000D5D3D300EDEDED00D2D1D200454974001E23F3000306FF000000
      D0000E14D400121EDC001C29D3001B29D900202BEB001C24F0000000E2000002
      FF00181DF4003E42720000000000000000000000000000000000000000000000
      0000000000000000000000000000C9A57F00DF943F00F2914400E07B4100D275
      4700D2785100DC825E00E88D6A00F2957200F3967300ED926E00E2886300D77E
      5800D3774D00DC7B4500EA894000DB8C3700C7A1790000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C9A57F00DF943F00F2914400E07B
      4100D2754700D2785100DC825E00E88D6A00F2957200F3967300ED926E00E288
      6300D77E5800D3774D00DC7B4500EA894000DB8C3700C7A17900000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000095949300999A9700D4D2
      D400FEFDFD00FEFFFE00FFFEFE00F1F1F300F7F4F900FEFEFF00FEFEFE00FDFD
      FD00CBCBCB00A4A3A300A6A5A500000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000989796009C9C9A00D0D0
      D000FBFBFB00FCFCFC00FEFEFE00A9AAB8001E23D1000001E3000000AA00212F
      CA005362D300A4A4A400A9A7A70000000000FEFEFE007D85AC003441B2000B0E
      C9000000E000181DD200A0A1AE00000000000000000000000000000000000000
      000000000000F7F2EF00C28D5500F39A4700DD6F2F00AE471600963911009F43
      1F00B1543200C3674300D0735100D87C5900D97E5A00D5785400CA6C4A00B95C
      3A00A74B28009B3E1700A5411300CE642800E98E3D00C2895100F4EEEA000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F7F2EF00C28D5500F39A4700DD6F2F00AE4716009639
      11009F431F00B1543200C3674300D0735100D87C5900D97E5A00D5785400CA6C
      4A00B95C3A00A74B28009B3E1700A5411300CE642800E98E3D00C2895100F4EE
      EA00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000009A9A9800CCCBCD00F8F8F900C8C9
      C900FDFDFD00F9F9F900F8F8F800FDFCFD00FCFDFC00F9F9F800FBFBFD00FDFD
      FE00CCCCCD00F9FAFA00B9B9BA00A9A7A7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A0A09E00C9C9C900F5F5F500CFCF
      CF00FCFCFC00F9F9F900F8F8F800202785000F11E60000008B001926AF000018
      B300001CDC003545D600B9B9B900ADABAB000000000000000000CDCEDB003441
      99000001A1000C0FDA000F167F00000000000000000000000000000000000000
      0000F6F1EE00C5894C00F3924300C5591F00953509007F2400007F2400008D31
      0D009F441F00AE522E00B85D3900BE623E00BF643F00BC603C00B3573300A64A
      260095391500842804007F2300008E2F0700B54C1800E5823800C07E4100F2EB
      E700000000000000000000000000000000000000000000000000000000000000
      000000000000F6F1EE00C5894C00F3924300C5591F00953509007F2400007F24
      00008D310D009F441F00AE522E00B85D3900BE623E00BF643F00BC603C00B357
      3300A64A260095391500842804007F2300008E2F0700B54C1800E5823800C07E
      4100F2EBE7000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000A5A5A300CDCDCD00FDFDFC00FBFAFB00FDFD
      FC00F7F5F600F5F6F600F6F6F600F6F6F600F6F6F600F7F7F700F7F7F700F9F8
      F900FEFDFD00FDFDFD00FDFEFD00C3C4C100A5A4A40000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000AAA9A800C9C9C900FBFBFB00F8F8F800FBFB
      FB00F5F5F500F6F6F600E5E5E9001C21BF00000099000D1185005A68AD00001B
      A2000018B4000523D600303FB300C2C2C000A9A8A80000000000000000006F76
      99002B348C00000093001518BA00DCDDE100000000000000000000000000FEFE
      FE00BE865400F0904300B64F1C00822903007A1F00007F230000812500008226
      01008A2E0900963B16009F441F00A4482400A5492500A24622009B3F1B008E33
      0E008428040081250000802400007D21000080250100A3401300DE7E3700BD7E
      4B00FEFEFE000000000000000000000000000000000000000000000000000000
      0000FEFEFE00BE865400F0904300B64F1C00822903007A1F00007F2300008125
      0000822601008A2E0900963B16009F441F00A4482400A5492500A24622009B3F
      1B008E330E008428040081250000802400007D21000080250100A3401300DE7E
      3700BD7E4B00FEFEFE0000000000000000000000000000000000000000000000
      00000000000000000000D5D5D400B5B5B400FAFBFB00F9F9F800F2EFF100F3F3
      F300F3F3F300F7F8F500F5F3F300F2F2F300F3F2F300F2F3F300F5F6F600F6F7
      F500F7F7F800F7F7F700FDFDFE00FBFBFB00B6B5B400DBDBDB00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000D4D3D200B2B2B100F7F7F700F6F6F600F2F2F200F3F3
      F300F3F3F300F6F6F5009CA0B9001618C5000000510007148900F5F5F5003648
      87000B219E0000179F00031EC600313F9400B3B3B200D9D9D80000000000FDFD
      FE001E2B550000005B000E10AF008E92AB00000000000000000000000000C096
      7A00ED934700B5521E00762603006C1B0000782000007E220000802906008235
      1A0083341A0087371800882F09008B2F0A008B2F0A00882D080088391C008136
      1D007F341B007D2907007F2400007B200000711D0000712100009E411500DD81
      3900C09276000000000000000000000000000000000000000000000000000000
      0000C0967A00ED934700B5521E00762603006C1B0000782000007E220000822B
      08008E492C009363500084300D00872C07008B2F0A008B2F0A00892D0800852A
      05008226010081250000802400007F2400007B200000711D0000712100009E41
      1500DD813900C092760000000000000000000000000000000000000000000000
      00000000000000000000A6A5A400CBC8CB00C1BFBF00FAFAFA00F1F1F100F1F1
      F100F7F6F200DCDDEB00F8F7F200F2F1F100F1F1F100F5F6F600F2F2F100B4B2
      B200F2F1F200F1F2F200F8F8F900E6E4E600E3E4E400A4A4A200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000AAA9A800C9C6C900C8C6C600F7F7F700F1F1F100F1F1
      F100F2F2F100DDDDEB006C719C000E109E000000330004139000F0F0F000B6B6
      B6001D31A3000723B6000018BB000824D20028366C00ADACAB00000000000000
      00002C38630005096000090998006A70A0000000000000000000E2D2CC00D987
      4100C7632B00742907005F1800006A1C0000711E0000781F0000975F4900C5B2
      AD00C2AFAB00BCA8A3008A412200812500008125000087391B00C4AFA900C1B1
      AE00BEB0AD00895C4A007A200000742000006E1D0000651900006A200200AA4F
      2000CE793600E1CFC8000000000000000000000000000000000000000000E2D2
      CC00D9874100C7632B00742907005F1800006A1C0000711E0000781F00009259
      4200D0C8C500E2E9ED00BCB6B500863B1D008125000081250000812500008125
      000081260000802500007E2300007A200000742000006E1D0000651900006A20
      0200AA4F2000CE793600E1CFC800000000000000000000000000000000000000
      000000000000E8E8E800B2B0B000F5F5F500EEEEEE00EEEEEF00EEEEEE00EEEE
      EE00F8F6F3006B6AC000C4C4E300F8F9F200F4F6F500DDDDDD0084868500F7F7
      F700F1F2F000F0F0F000F0F0F000F8F9FA00FDFEFD00C0BFBF00EFEFEF000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000E6E6E600B1AFAF00F0F0F000EDEDED00EEEEEE00EEEEEE00EEEE
      EE00F3F3F0008281C800575D9C001010AF00010073000918A30089898900F5F5
      F500F0F0F0002B3FC5000B27C2000018C5000D29CF001D2B5E00EAEAEA000000
      00003341710005098D000909BD00686FAA000000000000000000BC846000E182
      3E0083361000531500005D190000651B00006B1C0000701D0000BDA7A1000000
      0000FDFFFF0000000000A482750080250000802500009569600000000000FBFE
      FE0000000000B6A7A500731E00006D1D0000671B0000601A0000561600006C27
      0800C56B3000B97B57000000000000000000000000000000000000000000BC84
      6000E1823E0083361000531500005D190000651B00006B1C0000701D00008B53
      3E00D2C7C300E7E8E900EFF1F200D1D2D3008A50380080260100802500007F24
      00007E2200007C23000077200000731E00006D1D0000671B0000601A00005616
      00006C270800C56B3000B97B5700000000000000000000000000000000000000
      000000000000C1C1C000D9D8D800F6F7F700EDEDED00ECECEC00ECECEC00ECEC
      EC00EEEEED00F7F6EF005D5ABC00F0F0F200F0F1EF0089898B00E0DFE200F2F2
      F200EDEDED00EDECED00EDECED00EDEDEF00FEFEFE00E1E2E100CCCBCA000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000C2C1C100D6D6D600F5F5F500EDEDED00ECECEC00ECECEC00ECEC
      EC00ECECEC00F0F0ED00484BA4001313D50000008A001323BC00D6D6D900F0F0
      F000EDEDED00EDEDED003347E100102CCA000012CF000D29D8003B4668000000
      0000091C54000000A0000D0DD1009094B50000000000E7DAD600D3803F00B057
      2500541D02004B140000561700005E190000631B0000691C0000B59F9900FAFD
      FE00F5F6F50000000000A37D70007A2100007A2100008D615900FBFFFF00F4F4
      F40000000000B4A5A3006A1D0000661B0000601A000059180000501500004C15
      00008C411800C66F3200E5D6D200000000000000000000000000E7DAD600D380
      3F00B0572500541D02004B140000561700005E190000631B0000691C00008550
      3D00D0C5C100E5E6E700E7E7E700F2F3F300E4E8EB00957162007A2404007920
      0000771F0000721F00006F1D00006A1D0000661B0000601A0000591800005015
      00004C1500008C411800C66F3200E5D6D2000000000000000000000000000000
      000000000000ADABAB00EAEAEA00F1F1F100E9E9E900E9E9E900E9E9E900E9E9
      E900E9E9E900F5F3EC00EFEEF0006363B4008F8E8800DEDFD800F8F7F500F4F3
      ED00F3F3EE00F0F1EF00EFEFEB00EEEDEC00FBF9F900F1F0F100BABABA000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AEACAB00E8E8E800F0F0F000E9E9E900E9E9E900E9E9E900E9E9
      E900E9E9E900EEEEEB00D0D2DE001F22EA000000D1002128E700666C9800EDED
      EB00ECECEB00ECECEB00EBEBE900354AFC002240E800001EE800203EDC00646F
      6D00151FA5000000E800161AF100DCDDE30000000000C2998800DB8140007933
      12003D100000471300004E150000551700005B190000611A0000B19F9A00FAFC
      FD00F5F5F50000000000A07D7100711E0000711E000085605900FBFFFF00F4F4
      F40000000000B2A5A500631A00005D19000058180000511600004A1400003F11
      00005B220800BF692F00BF918100000000000000000000000000C2998800DB81
      4000793312003D100000471300004E150000551700005B190000611A00007E4E
      3C00CFC5C100E5E6E700E7E7E700EBEBEB00F4F4F500F4F8FB00AB9A94007026
      0A006D1D0000691C0000661B0000631A00005D19000058180000511600004A14
      00003F1100005B220800BF692F00BF9181000000000000000000000000000000
      000000000000ADADAC00C2C3C400DCDBDC00E8E8EA00E7E7E700E7E7E700E7E7
      E700ECECE800D2D1E1008B8BDC004C4B71006C6B7B006B69C9005959B4005555
      B4005957B5005C5AB6006B69BE00EFEEED00E4E4E400DEDEDF00B6B5B4000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AFAEAD00C2C2C300DCDBDC00E8E8E800E7E7E700E7E7E700E7E7
      E700ECECE800D2D2E2009090DA00232CBC001412FF000000FF001C2AC5005F5E
      A2007574BF007372BF007B7AC300EDEDED003C50FC003040FF000007FF00555D
      FF000206FF000D0DFF001E25C2000000000000000000BB7B5700C36B3400501E
      0600340C000040120000471400004C1500005215000057160000AD9F9A00FAFC
      FD00F5F5F500000000009D7C7200671B0000691B000081605900FCFFFF00F4F4
      F40000000000B2A7A60059170000541600004D1400004813000042110000390E
      00003D1301009C512400B36D4B00000000000000000000000000BB7B5700C36B
      3400501E0600340C000040120000471400004C1500005215000057160000774B
      3A00CDC4C100E6E6E700E7E7E700EBEBEB00EFEFEF00F6F6F60000000000C5C2
      C2006E331D00611900005E18000059170000541600004D140000481300004211
      0000390E00003D1301009C512400B36D4B000000000000000000000000000000
      000000000000ADABAB00CCCDCD00E3E2E300E4E4E400E4E4E400E4E4E400E6E6
      E600E8E7E600E2E2E400DEDEEE0084848400F5F5F400F4F3F500F0F1EC00F4F3
      EE00F4F4ED00F5F4EE00F2F4EF00EDEDEB00E8E8E900E0DFE300B2B1B1000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B1AFAF00C9C9CA00E2E2E200E4E4E400E4E4E400E4E4E400E6E6
      E600E7E7E600E1E1E400D8D8E9005B5E86005A5EFF003133FF003A3FFF002330
      A10072728900E8E8E800ECECEC00EBEBEB00E8E8E8005965D4007C7DFF001A1C
      FF003033FF005559FF009EA0BB0000000000F9F5F500C1713F00A15226003511
      00002C0A0000370E00003D10000041120000471300004E140000A99E9A00FAFC
      FC00F5F5F500000000009C7D7200681A0000691A000080605900FCFFFF00F4F4
      F40000000000B1AAA800551500004E140000471200003F110000380F0000310C
      00002A0B000076381800B35E3000F8F4F30000000000F9F5F500C1713F00A152
      2600351100002C0A0000370E00003D10000041120000471300004E1400007348
      3900CDC4C100E6E7E700E7E7E700EBEBEB00EFEFEF00F3F3F400F9F9F9000000
      0000DDDFE000774B3B005E190200551500004E140000471200003F110000380F
      0000310C00002A0B000076381800B35E30000000000000000000000000000000
      000000000000AEAFAD00DDDCDF00F3F2F300E0E1DF00E2E2E200E3E3E300E3E3
      E300E3E3E300E3E3E300F0EFEE0081818000F5F5F500EDECE900E3E1E200E2E2
      E000E6E6E400E8E9EC00E9E9EB00E9E9E900EFEEF000DDDEDD00B9B9B8000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000B5B5B400D3D3D500ECECEC00E1E1E100E2E2E200E3E3E300E3E3
      E300E3E3E300E3E3E300E9E9E80092929100454BB100898BFF00787AFF007274
      FF005962D6002B3889001E276300232B5900262D5900737ABF008285FF007274
      FF00888AFF00474BAE000000000000000000ECE1E000C8723A0084401D00220A
      00002207000029090000320C00003D0F00004A12000057180000AC9E9A00FAFC
      FC00F5F5F50000000000A8847700842D0900872E0A008C655B00FBFFFF00F4F4
      F40000000000B7ADAB00732403006A2001005D1C00004F1600003F1100002F0A
      00001E05000054270F00B35E2B00E8DBDA0000000000ECE1E000C8723A008440
      1D00220A00002207000029090000320C00003D0F00004A120000571800008450
      3C00D3C7C300E5E6E700E7E7E700EBEBEB00EFEFEF00F3F3F400F8F8F800FCFC
      FC0000000000EEF2F4009D7C6F00792A09006A2001005D1C00004F1600003F11
      00002F0A00001E05000054270F00B35E2B000000000000000000000000000000
      000000000000D2D2D100C3C5C200EFF1F100E3E3E700E0E0E000E1E3E100E1E1
      E100E1E1E100E1E1DF00EDEAED007E7C7E00F6F5F700E6E5E500DFDFE000E7E7
      E700EAE9EA00E9E9E900E9EAE900EFF2F000E6E6E800C7C7C900D1D0D0000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000D1D0CF00BEBEBE00E7E7E800E3E3E300E0E0E000E1E1E100E1E1
      E100E1E1E100E1E1E100E4E4E40091919100EBEBEB003A3FB3008689FF00B6B7
      FF00ACAEFF00A9ABFF00A7ABFF00A8AAFF00A9ACFF00A6A8FF00B2B3FF008C8F
      FF003B41BD00000000000000000000000000E1CFCE00C6713A006A3317001504
      0000280900004715000062200500782A090088320D0091381200B6A29D00F9FC
      FC00F5F5F50000000000B68D7F009E431D009E431D00956A6000FBFFFF00F4F4
      F40000000000C0B0AE009C4018009A3E1600963A13009036100088320D00792C
      09006220040072311000B45D2C00DECBCA0000000000E1CFCE00C6713A006A33
      170015040000280900004715000062200500782A090088320D00913812009B5F
      4600D4C8C400E5E6E700E7E7E700EBEBEB00EFEFEF00F3F3F400F8F8F800FCFC
      FC000000000000000000F9FEFF00B19285009C4B2800963A1300903610008832
      0D00792C09006220040072311000B45D2C000000000000000000000000000000
      000000000000F5F5F500BAB8BB00D4D1D400EBE9E700DADADB00DEDCDE00DEDE
      DE00DEDEDE00DBDCDE00EAE7EA007C807F00F2F4F300EDEDEB00E8E8E800EBEA
      EA00E9E9E900E7E9E900F1F2F200DADBDB00C8C7C700B1B1B100F3F3F3000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000ECECEB00B3B3B300CFCECF00E3E3E300DDDDDD00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00E1E1E10092929200E9E9E900EBEBEB009B9BCA003D42
      D8009E9FFF00C6C7FF00D5D6FF00D5D6FF00C7C8FF00A2A3FF00444ADA00A4A4
      D60000000000000000000000000000000000DDCACA00C6713A008F441B006E28
      070087310D00983A12009C3E15009D4017009D4119009E421A00B7A49D00F8FB
      FC00F5F5F50000000000B9918200A3482200A3482200966B6200FBFFFF00F4F4
      F40000000000C2B4AF00A0451E009F431C009D421B009B4019009C3F17009B3E
      150098391100B04E1C00C2652E00DDC9C90000000000DDCACA00C6713A008F44
      1B006E28070087310D00983A12009C3E15009D4017009D4119009E421A009E62
      4A00D4C9C400E5E6E700E7E7E700EBEBEB00EFEFEF00F3F3F400F8F8F800FCFC
      FC00000000000000000000000000D8C2B800A65938009D421B009B4019009C3F
      17009B3E150098391100B04E1C00C2652E000000000000000000000000000000
      00000000000000000000B8B8B600A3A3A800E4E4E600E5E5E600D7D8D900DDDB
      DA00DDDDDB00DCDCDC00F0EFEF006C6C6D00F0EFF100EDEDEC00E7E8E700E7E8
      E600E8E8E700EDEBEB00F3F0F700B4B4B200B0B0B000B4B3B200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B9B9B800ABABAE00DDDDDE00E4E4E400DCDCDC00DDDD
      DD00DDDDDD00DEDEE000E3E3E3008B8B8B00E6E6E600ECECEC00E8E8E800E8E8
      E800AEAED3006868C8004046C4003437B7004C4CA9008686AB00000000000000
      000000000000000000000000000000000000E9DCDD00CC743C00CD682B009D40
      13009B3F15009D4019009F431C00A0451E00A2472000A4492200B8A49F00F8FB
      FC00F5F5F50000000000BE958600A94E2800A94E2800986D6300FAFFFF00F4F4
      F40000000000C6B6B000A64B2400A54A2300A3482100A3482000A1461E009E43
      1B009A3F1800B5572400BE622F00E5D6D70000000000E9DCDD00CC743C00CD68
      2B009D4013009B3F15009D4019009F431C00A0451E00A2472000A44922009F64
      4B00D4C9C400E5E6E700E7E7E700EBEBEB00EFEFEF00F3F3F400F8F8F800FCFC
      FC000000000000000000E3D2CB00A8553200A54A2300A3482100A3482000A146
      1E009E431B009A3F1800B5572400BE622F000000000000000000000000000000
      0000DFDFDF00A7A8A500ECECEC00A4A6A500D6D7D600FDFDFD00E0E1E000E2E2
      E200E9E7EB00E7E6E700F2F1F3008B8A8C00F5F6F300E5E5E700E8E8E800EAEA
      EC00F0EEEF00E7E6E600DCDCDE00CFCFCC009B9D9C00E8E7E700B0B0B000D8D8
      D800000000000000000000000000000000000000000000000000000000000000
      0000DFDFDF00AFAFAE00DCDCDC00A9A9A800CECECE00F5F5F500E2E2E200E2E2
      E200E6E4E600E6E6E600E6E6E600A7A7A700E9E9E900E7E7E800E8E8E800E9E9
      EB00EBEBEB00E3E3E300D6D5D600C4C4C300A1A1A100DDDDDC00B3B3B200D9D9
      D90000000000000000000000000000000000F5F0F000BC683B00D6743800A347
      1E009F451D00A3482000A64B2300A84C2500A94E2700AA4F2800BEA69F00F7FB
      FC00F5F5F50000000000C59A8B00B0552F00B0552E009C6F6500FAFFFF00F4F4
      F40000000000CBB8B300AD522B00AC512A00AB502800A94E2600A74C2500A64B
      2300A3482000C3643000B1572D00F4EFEF0000000000F5F0F000BC683B00D674
      3800A3471E009F451D00A3482000A64B2300A84C2500A94E2700AA4F2800A468
      4F00D5C9C400E5E6E700E7E7E700EBEBEB00EFEFEF00F3F3F400F8F8F800FEFE
      FE0000000000CFAB9C00AD563100AD522B00AC512A00AB502800A94E2600A74C
      2500A64B2300A3482000C3643000B1572D000000000000000000000000000000
      0000C3C3C200E7E6E500C3C1BF00B6B7B50096959500E7E6E700FCFDFD00D7D5
      D800D7D7D700E7E9ED00F3F3F300F2F3F100F0EEF200EEEAEC00EEEEED00EAE7
      EA00DFDFDE00E0E3E400C0C0C20091909100AEADAD00C1C1BE00E5E7E400CCCC
      CC00000000000000000000000000000000000000000000000000000000000000
      0000C4C4C300E1E1E000C3C1BF00B5B5B300A3A3A300DDDDDD00F7F7F700DCDC
      DD00DBDBDB00E4E4E600E7E7E700E8E8E800E8E8E900E9E9E900E9E9E900E4E4
      E400DBDBDB00D5D5D500BEBFBF009D9C9C00ADADAC00C2C1BE00E2E2E100CDCD
      CC000000000000000000000000000000000000000000AE654D00E78B4B00B85C
      3100B0552D00B3583000B4593100B75C3400B95D3600B95E3700C4A8A100F6FB
      FC00F5F5F50000000000CEA49200BE633C00BE633C00A4756800F9FEFF00F4F5
      F40000000000D1BCB700BC613A00BB603800BA5F3800B95E3600B75C3400B55B
      3200B55A3200D67A4100A7594300000000000000000000000000AE654D00E78B
      4B00B85C3100B0552D00B3583000B4593100B75C3400B95D3600B95E3700AC71
      5700D6CAC500E5E6E700E7E7E700EBEBEB00EFEFEF00F3F3F300FCFDFD00FBFA
      FA00C48C7600BD633C00BD623B00BC613A00BB603800BA5F3800B95E3600B75C
      3400B55B3200B55A3200D67A4100A75943000000000000000000000000000000
      0000B7B7B700EDECEC00DCDCDC00DDDCDA00B4B5B20096959500DBDADB00F7F8
      F800E2E0E000C6C5C400CACBC900D9DAD700DBDBDA00D5D6D600D2D2D300DDDD
      DB00AFADAF00A9AAA8007D7A7C00A5A4A600DEDEDC00DCDCDC00EDEDEA00BCBC
      BA00000000000000000000000000000000000000000000000000000000000000
      0000B8B8B700EBEBEB00DCDCDA00DAD9D800BAB9B700A7A6A600D5D5D600E9E9
      EB00DEDDDE00D0D0D100D3D2D300DADADA00DBDBDB00D8D8D800D6D6D600D6D6
      D600B7B6B700AEAEAE0091909100ADACAC00DADAD900DCDBDA00EBEBE900BDBC
      BB000000000000000000000000000000000000000000B27F7C00ED985700D479
      4B00C3683F00C56A4200C66B4300C86D4500C96E4700CB704900C8ACA300F6FA
      FB00F5F5F50000000000D7AD9B00CE734D00CE734D00AC7C6C00F8FEFF00F4F4
      F40000000000D6C1BB00CD724B00CC724A00CB704800CB704800C96E4600C76C
      4300CD744A00DE864C00AE777500000000000000000000000000B27F7C00ED98
      5700D4794B00C3683F00C56A4200C66B4300C86D4500C96E4700CB704900B57A
      6000D7CBC600E5E6E700E7E7E700EBEBEB00EFEFF000FBFDFE00EEE7E400C780
      6100CF744D00CE734C00CE734B00CD724B00CC724A00CB704800CB704800C96E
      4600C76C4300CD744A00DE864C00AE7775000000000000000000000000000000
      0000C9C9C900EEEEED00E2E2E100F0F1EF00FCFEFD00CECDCE008E908E00B0AA
      B000E5E4E600F1F2F000E4E5E800CACACD00CFCECF00D6D8D900D5D5D500C3C4
      C5009A979B00827E8000D3D2D400FDFDFC00F1EEF000E2E1E000EDECEB00C5C5
      C500000000000000000000000000000000000000000000000000000000000000
      0000C9C9C900EDEDEC00E2E2E100F0F0EE00FCFCFC00CECECE009E9E9E00B5B3
      B500D8D8DA00E1E1E100DADADB00CACACB00CBCBCC00D2D2D200CECECE00BFBF
      C000A09FA000908E8E00CFCFCE00FCFCFC00F0EEEE00E2E1E000ECECEB00C5C5
      C5000000000000000000000000000000000000000000DBC8CA00D17F4900F19D
      6700D77D5300D67B5400D77C5400D97E5600DA7F5800DB7F5800CDB1A600F5FA
      FB00F5F5F500FEFFFF00E0B7A400DF835C00DE835C00B4837000F8FDFF00F4F5
      F40000000000DBC5BE00DD825A00DC815A00DC815900DC815900DA805700D97E
      5500E9926300C66D3F00D9C6C800000000000000000000000000DBC8CA00D17F
      4900F19D6700D77D5300D67B5400D77C5400D97E5600DA7F5800DB7F5800BD82
      6800D8CCC700E5E6E700E7E7E700ECECEC00F7FBFD00E0CAC100D5835F00DE83
      5C00DE835C00DE835C00DD825B00DD825A00DC815A00DC815900DC815900DA80
      5700D97E5500E9926300C66D3F00D9C6C8000000000000000000000000000000
      000000000000BCBCBC00F2F1F100FCFCFC00F7F8F600F4F4F300D1CECC00A9A8
      A800A2A1A000ACAEAC00B4B4B500B1B4B200B0AEAF00AFB0AF00AFADAD009FA0
      A000A9A8A800BFBDBB00F3F4F300F7F7F600FCFCFC00F1EEEE00BCBCBD000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000BCBCBC00F2F1F100FCFBFC00F7F7F600F2F1F100CFCECC00ACAB
      AB00A7A6A600ACABAB00B2B2B300B0B0B000AEAEAE00AEAEAE00AAA9AA00A4A4
      A400AAA9A900BFBEBD00F1F1F000F7F7F600FCFCFC00F0EEEE00BDBDBD000000
      0000000000000000000000000000000000000000000000000000A7625100FFB0
      7300EF996E00E98C6500EA8F6600EA8F6700EA8F6700EB8F6800D1B8AD00F8FF
      FF00F8FAFB0000000000E6C3B100EC916A00EC916A00BB8B7700FCFFFF00F7FA
      FB0000000000E2D0C900ED926A00EC916900EC916900EC916900EC916800F097
      6E00F6A26B00A05546000000000000000000000000000000000000000000A762
      5100FFB07300EF996E00E98C6500EA8F6600EA8F6700EA8F6700EB8F6800C589
      7000D8CDC800E4E5E600E9EAEB00F2F6F700D8AF9D00E78F6900EC916A00ED91
      6A00ED926B00EC916A00ED926A00ED926A00EC916900EC916900EC916900EC91
      6800F0976E00F6A26B00A0554600000000000000000000000000000000000000
      00000000000000000000C2C2C200FCFCFC00FEFEFE00F8F8F700C9C7C800EFF1
      EE008C8B8A00E3E3E300C4C4C400B9B8B700B8B8B700C8C8C700E3E3E3008786
      8600F0F1F100CAC6C900F8F8F900FEFEFE00FCFCFC00C3C2C100000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000C2C2C200FCFCFC00FEFEFE00F8F8F700C9C9C800EDED
      EC0090908F00DDDDDD00C6C5C500BBBAB900BBBBBA00C9C8C800DFDEDE008D8D
      8C00EDEDED00CAC9C900F8F8F800FEFEFE00FCFCFC00C3C3C100000000000000
      0000000000000000000000000000000000000000000000000000D1B8BA00D585
      5000FFBB8800FBA17800FB9F7600FBA07800FBA07700FB9F7700D79A7F00E0CE
      C600E4D2CA00E4CFC500DF9F8100FBA07800FBA07800D8917000DBC6BC00E1CD
      C400E4CEC400D39B8100FDA27A00FEA37900FDA27900FDA27A00FEA27900FFB5
      8600CC764600CDB3B4000000000000000000000000000000000000000000D1B8
      BA00D5855000FFBB8800FBA17800FB9F7600FBA07800FBA07700FB9F7700CA90
      7600DBD2CE00EFF4F600EAEAEA00DCA18600FBA07800FBA07800FBA07800FCA0
      7900FCA17900FCA17800FDA17900FDA27A00FEA37900FDA27900FDA27A00FEA2
      7900FFB58600CC764600CDB3B400000000000000000000000000000000000000
      0000000000000000000000000000C3C3C300CECECE00E4E4E400DCD8D800F2F2
      F200989898000000000000000000000000000000000000000000000000009292
      9000F0EEEE00DBDAD700E5E5E500CACACA00C4C5C50000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000C3C3C300CECECE00E4E4E400DAD8D700F1F1
      F1009A9A9A000000000000000000000000000000000000000000000000009696
      9600EEEDED00DADAD700E4E4E400CACACA00C5C5C50000000000000000000000
      000000000000000000000000000000000000000000000000000000000000A568
      6000FDB27600FFC19600FFB08600FFAF8700FFB08800FFAF8700F9AB8500E299
      7600E39A7700E39A7700F8A98300FFAE8800FFAE8800FBAB8500DB927000DC94
      7300DC957300F0A27C00FFB18A00FFB18900FFB28A00FFB18900FFBE9500F6A5
      6D009F6059000000000000000000000000000000000000000000000000000000
      0000A5686000FDB27600FFC19600FFB08600FFAF8700FFB08800FFAF8700F3A8
      8500DFAB9400D9BFB300E6A38500FFAE8700FFAE8800FFAE8800FFAE8800FFAE
      8900FFAE8900FFAF8A00FFB08900FFB18A00FFB18900FFB28A00FFB18900FFBE
      9500F6A56D009F60590000000000000000000000000000000000000000000000
      0000000000000000000000000000000000009A9A9A007C7B7A0095959500BDBE
      BE00000000000000000000000000000000000000000000000000000000000000
      0000BCBCBC00949393007A7978009C9B9A000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000009A9A9A007C7B7A0095959500BEBE
      BE00000000000000000000000000000000000000000000000000000000000000
      0000BDBDBD00959494007B7A79009C9B9B000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000F6F2
      F200A4573E00FFC69000FFCCA800FFBD9900FFBD9A00FFBD9B00FFBC9A00FFBC
      9B00FFBC9C00FFBC9B00FFBC9C00FFBC9C00FFBC9C00FFBC9C00FFBC9C00FFBD
      9D00FFBD9D00FFBE9E00FFBE9D00FFBF9D00FFBE9D00FFCBA800FFBB8B009F4C
      3400F4EFEF000000000000000000000000000000000000000000000000000000
      0000F6F2F200A4573E00FFC69000FFCCA800FFBD9900FFBD9A00FFBD9B00FFBC
      9A00FFBC9B00FFBC9C00FFBC9B00FFBC9C00FFBC9C00FFBC9C00FFBC9C00FFBC
      9C00FFBD9D00FFBD9D00FFBE9E00FFBE9D00FFBF9D00FFBE9D00FFCBA800FFBB
      8B009F4C3400F4EFEF0000000000000000000000000000000000000000000000
      000000000000000000000000000000000000DDDDDD0091909000FAFAFA000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F8F8F80096959400DAD9DA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000DDDDDD0091909000FAFAFA000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F6F6F60094949300D9D9D9000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E3D6D600A8553600FFCD9C00FFDABC00FFCBAE00FFC9AD00FFCAAE00FFCA
      AE00FFCAAE00FFCAAE00FFC9AF00FFCAAF00FFCAAF00FFCAAF00FFCBAF00FFCB
      AF00FFCBB000FFCCAF00FFCBAF00FFCCB000FFD9BC00FFC49700A24E3000E0D2
      D200000000000000000000000000000000000000000000000000000000000000
      000000000000E3D6D600A8553600FFCD9C00FFDABC00FFCBAE00FFC9AD00FFCA
      AE00FFCAAE00FFCAAE00FFCAAE00FFC9AF00FFCAAF00FFCAAF00FFCAAF00FFCB
      AF00FFCBAF00FFCBB000FFCCAF00FFCBAF00FFCCB000FFD9BC00FFC49700A24E
      3000E0D2D2000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000DFDFDF0099999700FBFBFB000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FAFAF9009B9A9B00DBDBDB000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000DFDFDF0099999700FBFBFB000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F7F7F7009B9A9A00DBDBDB000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000E0D2D200A3553B00FBC09000FFE8CC00FFDEC700FFD7BE00FFD6
      BE00FFD7BF00FFD7BF00FFD7BF00FFD7BF00FFD7BF00FFD7BF00FFD7C000FFD8
      C000FFD7C100FFD8C000FFDFC800FFE7CC00F6B88B009F4D3400E0D2D2000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E0D2D200A3553B00FBC09000FFE8CC00FFDEC700FFD7
      BE00FFD6BE00FFD7BF00FFD7BF00FFD7BF00FFD7BF00FFD7BF00FFD7BF00FFD7
      C000FFD8C000FFD7C100FFD8C000FFDFC800FFE7CC00F6B88B009F4D3400E0D2
      D200000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E2E2E200A3A3A300F2F2F2000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F7F7F700A5A6A600E4E3E4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E2E2E200A3A3A300F2F2F2000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000EEEEEE00A4A4A400E3E3E3000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000F3EEEE00A1625800D58F6100FFDFBB00FFF2DC00FFEB
      D900FFE6D200FFE3CE00FFE1CE00FFE2CE00FFE2CE00FFE1CE00FFE3D000FFE6
      D200FFECDA00FFF0DD00FFDAB800D0865C00A15F5600F3EDED00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000F3EEEE00A1625800D58F6100FFDFBB00FFF2
      DC00FFEBD900FFE6D200FFE3CE00FFE1CE00FFE2CE00FFE2CE00FFE1CE00FFE3
      D000FFE6D200FFECDA00FFF0DD00FFDAB800D0865C00A15F5600F3EDED000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FBFBFB00DBDBDB00A8A8A800DBDA
      DA00EEEEEE00F9F9F900FDFDFD000000000000000000FEFEFE00FDFDFD00F5F5
      F600D6D5D400A2A2A100DEDEDE00FEFEFE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FBFBFB00DBDBDB00A8A8A800DADA
      DA00EDEDED00F6F6F600FCFCFC00FEFEFE00FEFEFE00FCFCFC00F6F6F600ECEC
      EC00D7D6D600A8A8A700D8D8D800FEFEFE000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C9ACAC00A2574300D38F6600FCCF
      AB00FFEED300FFF7E400FFF9E900FFF7EA00FFF8EA00FFF9E900FFF7E400FFEC
      D300FACCA900D08961009F534100C8ABAB000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C9ACAC00A2574300D38F
      6600FCCFAB00FFEED300FFF7E400FFF9E900FFF7EA00FFF8EA00FFF9E900FFF7
      E400FFECD300FACCA900D08961009F534100C8ABAB0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FAFAFA00DEDEDE00AFAE
      AE00AEADAE00B2B1B100B1B0B000ABAAAB00A9AAAA00AFACAE00ADADAE00A9AA
      AA00A3A4A300E2E1E200FDFDFD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FAFAFA00DEDEDE00B0B0
      B000AEAEAE00B3B2B200B3B2B200B2B2B200B2B2B200B3B2B200B2B2B200ADAD
      AD00AEAEAE00E0E0E000FCFCFC00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000D2BBBB00A86D
      6700A75C4400BB714F00CE8D6A00D79B7800D79B7800CD8C6900BA6E4D00A559
      4200A76B6400D1BABA0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000D2BB
      BB00A86D6700A75C4400BB714F00CE8D6A00D79B7800D79B7800CD8C6900BA6E
      4D00A5594200A76B6400D1BABA00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FDFD
      FD00F4F4F400ECECEC00EDEEED00E3E3E300E1E2E200EFEFEF00EFF0EF00FAF9
      FA00FEFEFE000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FDFD
      FD00F3F3F300EBEBEB00EBEBEB00E2E2E200E1E1E100EBEBEA00EBEBEB00F4F4
      F400FDFDFD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000EBE2E200DAC8C800CEB4B400CDB3B300D9C6C600EBE2E2000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EBE2E200DAC8C800CEB4B400CDB3B300D9C6C600EBE2
      E200000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000080000000A00000000100010000000000000A00000000000000000000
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
      0000000000000000000000000000000000000000FFFFFFFF0000000000000000
      00000000FFF81FFF000000000000000000000000FC00003F0000000000000000
      80000000F000000F000000000000000000000000800000030000000000000000
      0001000000000000000000000000000080001800000000000000000000000000
      8020000080000001000000000000000080600000E000000F0000000000000000
      00400000F000000F000000000000000080000000F000000F0000000000000000
      8000C000F000000F000000000000000080010040F000000F0000000000000000
      01010040F000000F000000000000000083000060F000000F0000000000000000
      83000060F000000F00000000000000008000C040F000000F0000000000000000
      80010040F000000F000000000000000000010000F000000F0000000000000000
      80000000F000000F000000000000000080000000F000000F0000000000000000
      80000000F000000F000000000000000000400000F000000F0000000000000000
      80000000F000000F00000000000000008000F000F000000F0000000000000000
      8001C000F000000F000000000000000000000000F000000F0000000000000000
      80000000F000000F000000000000000000000000F000000F0000000000000000
      00000000F800001F000000000000000080000000FC00007F0000000000000000
      CFFFFFF9FFFFFFFF0000000000000000FFFC7FFF000000008000000080000000
      FFFC7FFF000000000000000000000000FFFC7FFF000000000000000000000000
      FFFC7FFF000000000000000000000000FFFC7FFF000000000000000000000000
      FFFC7FFF000000000000000000000000FFFC7FFF000000000000000000000000
      FFFC7FFF000000000000000000000000FFFC7FFF000000000000000000000000
      FFFC7FFF000000000000000000000000FFFC7FFF000000000000000000000000
      FFFC7FFF000000000000000000000000FFF83FFF000000000000000000000000
      FFF01FFF000000000000000000000000FFC007FF000000000000000000000000
      FFC007FF000000000000000000000000FFC007FF000000000000000000000000
      FFC007FF000000000000000000000000FFC007FF000000000000000000000000
      FFC007FF000000000000000000000000FF8003FF000000000000000000000000
      FF8003FF000000000000000000000000FF8003FF000000000000000000000000
      FF8003FF000000000000000000000000FFE38FFF000000000000000000000000
      FFE38FFF000000000000000000000000FFE38FFF000000000000000000000000
      FFE38FFF000000000000000000000000FFE38FFF000000000000000000000000
      FFE38FFF000000000000000000000000FFFFFFFF000000000000000000000000
      FFFFFFFF000000000000000000000000FFFFFFFFFFFFFFF0FFFFFFFFE07FFE07
      FFFFFFFFFFFFFFC0FFFFFFFF801FF801FFC07FFFFFFFFF80F800001F000FF000
      FE003FFFFFFFE00080000001000FF000F8001FFFFFFF00100000000000018000
      F00000FFFFF800100000000000000000C008001FFFE000100000000000000000
      8000000FFE000018000000000000000006000007E80000070000000000000000
      1E000003000000000000000000000001FC000001000080000000000000000003
      F8000000800080030000000000000003F8000000F80080030000000000000003
      F0000000F00080030000000000000003E0000000E00080030000000010000003
      E0000000E00080030000000010000003E0000000C00000030000000000000003
      C0000000C00040030000000000000003C0000000C00044030000000000000003
      C0000000C00044030000000000000003C0000000C00044030000000000000003
      C0000001C00044030000000000000003C0000003C00044030000000000000003
      C0000003C0006403000000000000000380000007C00064030000000000000003
      8000000FC000600300000000000000030000001FE0006F030000000000000003
      0800003FF0007F8300000000000000030C0000FFF08000E30000000000000003
      0F0003FFF800070300000000000000031FE01FFFFE005FFF0000000000000003
      FFFFFFFFFF807FFF00000000FFFFFFFFFF87E1FFFF87E03FFFF81FFFFFFC0FFF
      FE00007FFE00000FFFC003FFFFE001FFFE2004FFFE200007FF0000FFFF80007F
      FF0000FFFF000003FE00007FFF00003FFF8001FFFF800101F800001FFC00000F
      FF0000FFFF0000C1F000000FF8000007FE00007FFE000060E0000007F0000003
      FC00003FFC000020E0000007F0000003FC00003FFC000030C0000003E0000001
      F800001FF8000010C0142803E0000001F800001FF800001080040801C0000000
      F800001FF800000080040801C0000000F800001FF800000180040801C0002000
      F800001FF80000010004080080001000F800001FF80000030004080080000800
      F800001FF80000070004080080000C00F800001FF800000F0004080080000E00
      FC00003FFC00003F0004080080000C00F000000FF000000F0004080080000800
      F000000FF000000F80040801C0000000F000000FF000000F80040801C0000000
      F000000FF000000F80000801C0000000F800001FF800001FC0040803E0000001
      FC00003FFC00003FC0000003E0000001FE07E07FFE07E07FE0000007F0000003
      FF0FF0FFFF0FF0FFE0000007F0000003FF1FF8FFFF1FF8FFF000000FF8000007
      FF1FF8FFFF1FF8FFF800001FFC00000FFF1FF8FFFF1FF8FFFC00003FFE00001F
      FF0180FFFF0000FFFF0000FFFF80007FFF8001FFFF8001FFFFC003FFFFE001FF
      FFE007FFFFE007FFFFF81FFFFFFC0FFF00000000000000000000000000000000
      000000000000}
  end
  object ControlActionList: TActionList
    Images = ImageList1
    Left = 248
    Top = 304
    object PowerOnCmd: TAction
      Category = 'Power'
      Caption = 'Encender (WOL)'
      ImageIndex = 25
      ShortCut = 16453
      OnExecute = PowerOnCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object LoggoutCmd: TAction
      Category = 'Power'
      Caption = 'Cerrar sesi'#243'n'
      ImageIndex = 30
      ShortCut = 16460
      OnExecute = LoggoutCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object SuspendClientCmd: TAction
      Category = 'Power'
      Caption = 'Suspender'
      ImageIndex = 29
      ShortCut = 16467
      OnExecute = HimbernateCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object HimbernateCmd: TAction
      Category = 'Power'
      Caption = 'Hibernar'
      ImageIndex = 29
      ShortCut = 16456
      OnExecute = HimbernateCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object SendMessageCmd: TAction
      Category = 'Send'
      Caption = 'Enviar mensaje'
      Hint = 'Enviar mensaje'
      ImageIndex = 16
      ShortCut = 117
      OnExecute = SendMessageCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object ModifyTimeCmd: TAction
      Category = 'Time'
      Caption = 'Modificar tiempo'
      Hint = 'Modificar tiempo'
      ImageIndex = 15
      ShortCut = 116
      OnExecute = ModifyTimeCmdExecute
      OnUpdate = ModifyTimeCmdUpdate
    end
    object SendFileCmd: TAction
      Category = 'Send'
      Caption = 'Enviar archivo...'
      ImageIndex = 34
      OnExecute = SendFileCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object StartChatCmd: TAction
      Category = 'Send'
      Caption = 'Iniciar chat'
      ImageIndex = 33
      OnExecute = StartChatCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object PauseUnpauseClientCmd: TAction
      Category = 'Time'
      ImageIndex = 20
      ShortCut = 16505
      OnExecute = PauseUnpauseClientCmdExecute
      OnUpdate = PauseUnpauseClientCmdUpdate
    end
    object StopLockCmd: TAction
      Category = 'Time'
      Caption = 'Detener y cobrar'
      Hint = 'Deter y bloquear'
      ImageIndex = 18
      ShortCut = 118
      OnExecute = StopLockCmdExecute
      OnUpdate = ModifyTimeCmdUpdate
    end
    object RestartCmd: TAction
      Category = 'Power'
      Caption = 'Reiniciar'
      Hint = 'Reiniciar'
      ImageIndex = 1
      ShortCut = 16466
      OnExecute = RestartCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object PowerOffCmd: TAction
      Category = 'Power'
      Caption = 'Apagar'
      Hint = 'Apagar'
      ImageIndex = 2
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
      Category = 'GUI'
      OnExecute = ShowControlTabCmdExecute
    end
    object ShowScreenTabCmd: TAction
      Category = 'GUI'
      OnExecute = ShowScreenTabCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object SlowUpdateClientStatusCmd: TAction
      ShortCut = 49237
      OnExecute = SlowUpdateClientStatusCmdExecute
      OnUpdate = ModifyTimeCmdUpdate
    end
    object SyncClientCmd: TAction
      Category = 'Time'
      Caption = 'Sincronizar'
      ShortCut = 16504
      OnExecute = SyncClientCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object GetScreenCmd: TAction
      Category = 'Screen'
      Caption = 'Tomar pantalla'
      OnExecute = GetScreenCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object FreezyScreenCmd: TAction
      Category = 'Screen'
      Caption = 'Congelar pantalla'
      OnExecute = FreezyScreenCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object UnFreezyScreenCmd: TAction
      Category = 'Screen'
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
    object AnularClientCmd: TAction
      Category = 'Time'
      Caption = 'Anular tiempo'
      OnExecute = AnularClientCmdExecute
      OnUpdate = ModifyTimeCmdUpdate
    end
    object StartVNCCmd: TAction
      Category = 'Send'
      Caption = 'Escritorio remoto'
      ImageIndex = 24
      ShortCut = 122
      OnExecute = StartVNCCmdExecute
      OnUpdate = StartVNCCmdUpdate
    end
    object PowerOfScreenCmd: TAction
      Category = 'Screen'
      Caption = 'Apagar pantalla'
      OnExecute = PowerOnScreenCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object PowerOnScreenCmd: TAction
      Category = 'Screen'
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
    object UndoCmd: TAction
      Caption = 'Deshacer'
      ImageIndex = 35
      ShortCut = 16474
      OnExecute = UndoCmdExecute
      OnUpdate = UndoCmdUpdate
    end
    object OpenFTPCmd: TAction
      Category = 'Send'
      Caption = 'Abrir FTP'
      ImageIndex = 37
      OnExecute = OpenFTPCmdExecute
      OnUpdate = OpenFTPCmdUpdate
    end
  end
  object ListViewPopupMenu: TPopupMenu
    Images = ImageList1
    OnPopup = ListViewPopupMenuPopup
    Left = 312
    Top = 320
    object Modificartiempo1: TMenuItem
      Action = ModifyTimeCmd
    end
    object Pausar1: TMenuItem
      Action = PauseUnpauseClientCmd
      ShortCut = 119
    end
    object Detenerybloquear1: TMenuItem
      Action = StopLockCmd
    end
    object Sincronisar1: TMenuItem
      Action = SyncClientCmd
      ShortCut = 8311
    end
    object N23: TMenuItem
      Caption = '-'
    end
    object Deshacer1: TMenuItem
      Action = UndoCmd
    end
    object Anulartiempo2: TMenuItem
      Caption = '-'
    end
    object Enviarmensaje1: TMenuItem
      Action = SendMessageCmd
    end
    object Enviararchivo1: TMenuItem
      Action = SendFileCmd
    end
    object Iniciarchat1: TMenuItem
      Action = StartChatCmd
    end
    object Controlarcliente1: TMenuItem
      Action = StartVNCCmd
    end
    object Abriradministradordearchivos1: TMenuItem
      Action = OpenFTPCmd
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
    object Cerrarsesin1: TMenuItem
      Action = LoggoutCmd
    end
    object Controldeenergia1: TMenuItem
      Caption = 'Control de energia'
      object EncenderWOL1: TMenuItem
        Action = PowerOnCmd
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
      end
      object Apagar1: TMenuItem
        Action = PowerOffCmd
      end
    end
    object N7: TMenuItem
      Caption = '-'
    end
    object Vertipodesistema1: TMenuItem
      Action = ShowSistemInfoCmd
      ImageIndex = 4
    end
    object N12: TMenuItem
      Tag = -1
      Caption = '-'
    end
    object Keylog1: TMenuItem
      Tag = -1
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
    Left = 376
    Top = 384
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
    Height = 32
    Width = 32
    Left = 376
    Top = 272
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
    BeforePost = qryVentasBeforePost
    AfterPost = DataSetChangeUpdateLabels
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
      OnGetText = qryVentasDescripcionGetText
      Size = 64
    end
    object qryVentasPrecioCalc: TFloatField
      FieldKind = fkCalculated
      FieldName = 'PrecioCalc'
      OnGetText = qryVentasFormatCurrField
      Calculated = True
    end
    object qryVentasTotal: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Total'
      ReadOnly = True
      OnGetText = qryVentasFormatCurrField
      Calculated = True
    end
    object qryVentasPrecios: TStringField
      FieldName = 'Precios'
      Size = 256
    end
    object qryVentasPrecio: TFloatField
      FieldName = 'Precio'
      OnGetText = qryVentasPrecioGetText
    end
  end
  object qryImpresiones: TZQuery
    Connection = Modulo.DBConnection
    OnCalcFields = qryImpresionesCalcFields
    BeforeInsert = qryImpresionesBeforeInsert
    BeforeEdit = qryImpresionesBeforeEdit
    BeforePost = qryImpresionesBeforePost
    AfterPost = DataSetChangeUpdateLabels
    BeforeDelete = qryImpresionesBeforeDelete
    AfterDelete = DataSetChangeUpdateLabels
    OnNewRecord = qryImpresionesNewRecord
    Params = <>
    Left = 280
    Top = 336
    object qryImpresionesId: TIntegerField
      FieldName = 'Id'
    end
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
      OnChange = qryImpresionesCopiasChange
    end
    object qryImpresionesPaginas: TIntegerField
      FieldName = 'Paginas'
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
    object qryImpresionesPrecio: TFloatField
      FieldName = 'Precio'
    end
    object qryImpresionesPrecioCalc: TFloatField
      FieldKind = fkCalculated
      FieldName = 'PrecioCalc'
      OnGetText = qryVentasFormatCurrField
      Calculated = True
    end
  end
end
