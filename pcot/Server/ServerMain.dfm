object ServerMainForm: TServerMainForm
  Left = 47
  Top = 91
  Width = 1032
  Height = 746
  Caption = 'HM PCOT Server'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  ShowHint = True
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 185
    Top = 0
    Width = 5
    Height = 681
    AutoSnap = False
    ResizeStyle = rsUpdate
    OnMoved = Splitter1Moved
  end
  object StatusBar: TStatusBar
    Left = 0
    Top = 681
    Width = 1024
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
    Height = 681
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
      Height = 679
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
    Width = 834
    Height = 681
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
      Width = 832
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
        Width = 832
        Height = 5
        Align = alBottom
        Shape = bsTopLine
      end
    end
    object PageControl: TPageControl
      Left = 1
      Top = 49
      Width = 832
      Height = 631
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
        ImageIndex = 7
        object Splitter2: TSplitter
          Left = 0
          Top = 205
          Width = 824
          Height = 3
          Cursor = crVSplit
          Align = alBottom
          AutoSnap = False
          ResizeStyle = rsUpdate
        end
        object TimePanel: TPanel
          Left = 0
          Top = 50
          Width = 824
          Height = 155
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
            Top = 110
            Width = 822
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
            Width = 822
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
            Left = 232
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
            object Label12: TLabel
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
              Caption = 'Cancelar'
              TabOrder = 1
              OnClick = CommunicatingCancleBtnClick
            end
          end
        end
        object ToolBar2: TToolBar
          Left = 0
          Top = 0
          Width = 824
          Height = 50
          AutoSize = True
          BorderWidth = 1
          ButtonHeight = 44
          ButtonWidth = 86
          Caption = 'ToolBar1'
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
          Top = 208
          Width = 824
          Height = 391
          Align = alBottom
          BevelOuter = bvLowered
          FullRepaint = False
          TabOrder = 2
          object Splitter3: TSplitter
            Left = 701
            Top = 14
            Height = 352
            Align = alRight
            AutoSnap = False
            ResizeStyle = rsUpdate
            OnMoved = Splitter3Moved
            OnPaint = Splitter3Paint
          end
          object Label8: TLabel
            Left = 1
            Top = 1
            Width = 822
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
          object Label1: TLabel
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
            Top = 366
            Width = 822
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
            object Label10: TLabel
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
            Left = 704
            Top = 14
            Width = 119
            Height = 352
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
            Width = 700
            Height = 352
            Align = alClient
            BevelOuter = bvNone
            FullRepaint = False
            TabOrder = 2
            object Splitter4: TSplitter
              Left = 0
              Top = 141
              Width = 700
              Height = 3
              Cursor = crVSplit
              Align = alBottom
              AutoSnap = False
              ResizeStyle = rsUpdate
              OnMoved = Splitter4Moved
            end
            object VentasDBGrid: THMDBGrid
              Left = 0
              Top = 0
              Width = 700
              Height = 141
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
                  FieldName = 'CANTIDAD'
                  Title.Caption = 'Cantidad'
                  Width = 73
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'DESCRIPCIO'
                  Title.Caption = 'Descripcion'
                  Width = 232
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'PRECIO'
                  Title.Caption = 'Precio'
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
              Top = 144
              Width = 700
              Height = 208
              Align = alBottom
              BevelOuter = bvNone
              FullRepaint = False
              TabOrder = 1
              object Label11: TLabel
                Left = 0
                Top = 0
                Width = 700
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
                Width = 700
                Height = 176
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
                    FieldName = 'DOCUMENTO'
                    ReadOnly = True
                    Title.Caption = 'Documento'
                    Width = 146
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
                    FieldName = 'PAGINAS'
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
                    FieldName = 'PRECIO'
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
                Top = 189
                Width = 700
                Height = 19
                Align = alBottom
                BevelOuter = bvNone
                FullRepaint = False
                TabOrder = 1
                object Label2: TLabel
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
          end
        end
      end
      object ScreenShotTabSheet: TTabSheet
        Caption = 'Pantalla'
        ImageIndex = 6
        object ScreenShotScrollBox: TScrollBox
          Left = 0
          Top = 42
          Width = 664
          Height = 419
          Align = alClient
          TabOrder = 0
          object ScreenShotImage: TImage
            Left = 0
            Top = 0
            Width = 660
            Height = 415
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
          Width = 664
          Height = 42
          AutoSize = True
          BorderWidth = 1
          ButtonHeight = 36
          ButtonWidth = 90
          Caption = 'ToolBar3'
          Customizable = True
          Flat = True
          Images = ImageList1
          ParentShowHint = False
          ShowCaptions = True
          ShowHint = True
          TabOrder = 1
          object UpdateSSBtn: TToolButton
            Left = 0
            Top = 0
            Caption = 'Actualizar'
            ImageIndex = 8
            OnClick = UpdateSSBtnClick
          end
          object SaveSSBtn: TToolButton
            Left = 90
            Top = 0
            Caption = 'Guardar'
            ImageIndex = 9
            OnClick = SaveSSBtnClick
          end
          object CopySSBtn: TToolButton
            Left = 180
            Top = 0
            Caption = 'Copiar'
            ImageIndex = 11
            OnClick = CopySSBtnClick
          end
          object ToolButton11: TToolButton
            Left = 270
            Top = 0
            Width = 8
            Caption = 'ToolButton11'
            ImageIndex = 4
            Style = tbsSeparator
          end
          object AdjustSSBtn: TToolButton
            Left = 278
            Top = 0
            Caption = 'Ajustar a ventana'
            Down = True
            ImageIndex = 12
            OnClick = AdjustSSBtnClick
          end
          object FullSizeSSBtn: TToolButton
            Left = 368
            Top = 0
            Caption = 'Tama'#241'o  normal'
            ImageIndex = 12
            OnClick = FullSizeSSBtnClick
          end
          object FullScreenSSBtn: TToolButton
            Left = 458
            Top = 0
            Caption = 'Patalla completa'
            ImageIndex = 12
            OnClick = FullScreenSSBtnClick
          end
        end
      end
      object InfoTabSheet: TTabSheet
        Caption = 'Informaci'#243'n'
        ImageIndex = 5
        object Panel2: TPanel
          Left = 0
          Top = 137
          Width = 824
          Height = 462
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 0
          object Splitter5: TSplitter
            Left = 329
            Top = 28
            Height = 406
            AutoSnap = False
            ResizeStyle = rsUpdate
          end
          object ToolBar1: TToolBar
            Left = 0
            Top = 0
            Width = 824
            Height = 28
            AutoSize = True
            BorderWidth = 1
            Caption = 'ToolBar3'
            Flat = True
            Images = ImageList1
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            object PrintReportBtn: TToolButton
              Left = 0
              Top = 0
              Hint = 'Imprimir'
              Caption = 'Imprimir'
              ImageIndex = 10
              OnClick = PrintReportBtnClick
            end
            object ToolButton2: TToolButton
              Left = 23
              Top = 0
              Width = 8
              Caption = 'ToolButton2'
              ImageIndex = 1
              Style = tbsSeparator
            end
            object FilterByHostInfoChk: TCheckBox
              Left = 31
              Top = 0
              Width = 178
              Height = 22
              Caption = 'Filtrar por maquina seleccionada'
              Checked = True
              State = cbChecked
              TabOrder = 3
              OnClick = FilterByHostInfoChkClick
            end
            object ToolButton1: TToolButton
              Left = 209
              Top = 0
              Width = 8
              Caption = 'ToolButton1'
              ImageIndex = 2
              Style = tbsSeparator
            end
            object FilterByDateInfoChk: TCheckBox
              Left = 217
              Top = 0
              Width = 131
              Height = 22
              Caption = 'Filtrar por fecha desde:  '
              Checked = True
              State = cbChecked
              TabOrder = 0
              OnClick = FilterByDateInfoChkClick
            end
            object DatePicker1: THMDatePicker
              Left = 348
              Top = 0
              Width = 96
              Height = 22
              Date = 38481.364394513890000000
              OnDateChange = UpdateDataSetFiltered
            end
            object FilterToLbl: TLabel
              Left = 444
              Top = 0
              Width = 41
              Height = 13
              Caption = '  hasta:  '
              Layout = tlCenter
            end
            object DatePicker2: THMDatePicker
              Left = 485
              Top = 0
              Width = 96
              Height = 22
              Date = 38481.364394699070000000
              OnDateChange = UpdateDataSetFiltered
            end
          end
          object Panel4: TPanel
            Left = 0
            Top = 434
            Width = 824
            Height = 28
            Align = alBottom
            BevelOuter = bvNone
            Caption = ' '
            TabOrder = 1
            DesignSize = (
              824
              28)
            object _UsageTimeLbl: TLabel
              Left = 4
              Top = 8
              Width = 34
              Height = 13
              Caption = 'Total:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clMaroon
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object _TotalMoneyLbl: TLabel
              Left = 682
              Top = 8
              Width = 34
              Height = 13
              Anchors = [akTop, akRight]
              Caption = 'Total:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clMaroon
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object TotalFactLbl: TLabel
              Left = 48
              Top = 8
              Width = 6
              Height = 13
              Caption = '*'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object TotalFactDetailLbl: TLabel
              Left = 730
              Top = 8
              Width = 6
              Height = 13
              Anchors = [akTop, akRight]
              Caption = '*'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
          object FactdDBGrid: THMDBGrid
            Left = 0
            Top = 28
            Width = 329
            Height = 406
            Align = alLeft
            DataSource = Modulo.dsFacturas
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Options = [dgTitles, dgColumnResize, dgColLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
            ParentFont = False
            ReadOnly = True
            TabOrder = 2
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = [fsBold]
            Columns = <
              item
                Expanded = False
                FieldName = 'Id'
                Title.Caption = 'N'#250'mero'
                Width = 55
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Fecha'
                Width = 91
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Hora'
                Width = 90
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Maquina'
                Title.Caption = 'M'#225'quina'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'Total'
                Width = 61
                Visible = True
              end>
          end
          object DetailFactDBGrid: THMDBGrid
            Left = 332
            Top = 28
            Width = 492
            Height = 406
            Align = alClient
            DataSource = Modulo.dsDetalleFactura
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Options = [dgTitles, dgColumnResize, dgColLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
            ParentFont = False
            ReadOnly = True
            TabOrder = 3
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = [fsBold]
            Columns = <
              item
                Expanded = False
                FieldName = 'Cantidad'
                Width = 55
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Descripcion'
                Width = 202
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Precio'
                Width = 69
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Total'
                Width = 76
                Visible = True
              end>
          end
        end
        object Panel5: TPanel
          Left = 0
          Top = 0
          Width = 824
          Height = 137
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          DesignSize = (
            824
            137)
          object Bevel2: TBevel
            Left = 0
            Top = 0
            Width = 824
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
          object Button1: TButton
            Left = 849
            Top = 104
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
    Top = 88
    object FileMenu: TMenuItem
      Caption = 'Archivo'
      SubMenuImages = ImageList1
      object SendMsgAllMenuItem: TMenuItem
        Caption = 'Enviar mensaje a todas...'
        ImageIndex = 3
        OnClick = SendMsgAllMenuItemClick
      end
      object SetBackgroundAllMenuItem: TMenuItem
        Caption = 'Cambiar fondo a todas...'
        OnClick = SetBackgroundAllMenuItemClick
      end
      object SetDesctopWallpaperAllMenuItem: TMenuItem
        Caption = 'Cambiar fondo de escritorio a todas...'
        OnClick = SetBackgroundAllMenuItemClick
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object EncendertodasWOL1: TMenuItem
        Caption = 'Encender todas (WOL)'
        OnClick = EncendertodasWOL1Click
      end
      object N3: TMenuItem
        Caption = '-'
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
        OnClick = ShowOptionsMenuItemClick
      end
    end
    object Reportes1: TMenuItem
      Caption = 'Reportes'
      SubMenuImages = ImageList1
      object ShowReportDailyMenuItem: TMenuItem
        Caption = 'Por m'#225'quina...'
        ImageIndex = 4
        OnClick = ShowReportDailyMenuItemClick
      end
      object Ventasporrangodefechayhora1: TMenuItem
        Caption = 'Por horas...'
        ImageIndex = 4
        OnClick = ShowReportDateRangeMenuItemClick
      end
      object Ventasdiarias1: TMenuItem
        Caption = 'Diario...'
        ImageIndex = 4
        OnClick = Ventasdiarias1Click
      end
      object Ventasmensuales1: TMenuItem
        Caption = 'Mensual...'
        ImageIndex = 4
        OnClick = Ventasmensuales1Click
      end
      object Ventasanuales1: TMenuItem
        Caption = 'Anual...'
        ImageIndex = 4
        OnClick = Ventasanuales1Click
      end
      object N13: TMenuItem
        Caption = '-'
      end
      object Opcionesdereportes1: TMenuItem
        Caption = 'Opciones de reportes...'
        OnClick = Opcionesdereportes1Click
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
  object SysImageList: TImageList
    ShareImages = True
    Left = 248
    Top = 88
  end
  object RexecServer: TIdRexecServer
    Bindings = <
      item
        IP = '127.0.0.1'
        Port = 512
      end>
    OnCommand = RexecServerCommand
    Left = 280
    Top = 88
  end
  object IdAntiFreeze1: TIdAntiFreeze
    Left = 312
    Top = 88
  end
  object ImageList1: TImageList
    Left = 216
    Top = 120
    Bitmap = {
      494C010113001800040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000006000000001002000000000000060
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001737BA001C3CBC001A3C
      BD00153AC1000C35C400032EC3004862C2000000000000000000000000000000
      00000000000000000000000000000000000000000000107010001B771B001979
      1900147E14000B7F0B00037D030080B080000000000000000000000000000000
      00000000000000000000000000000000000000000000F6F4F40091909600BBAC
      9E00C5B0A300DCB2B700A9A8A800000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D4C8CD0090686F00AE8A
      8C00B8969600B7929200966A6F00815C6800AF99A3002F52E1005976E8003A5F
      E5002F5CE7002C5EEA001149E800022CC20000000000D4C8CD0090686F00AE8A
      8C00B8969600B7929200966A6F00815C6800AF99A3002D962D003E9F3E003AA1
      3A00000000001DB11D000BAD0B00037A030000000000D4C8CD0090686F00AE8A
      8C00B8969600B7929200966A6F00815C6800AF99A30094929000FFFFD100FDEB
      D000FFF6EB00FFFFFE00B49E9600C5C5C5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C0A5A900DDDCDC00DDDCDC00DCD7
      D700D9CFCF00BE9B9B00AF838300D1ADAD00AC7C7D004363E400BCC7F500B5C3
      F5003863E800000000002457EA000B35C300C0A5A900DDDCDC00DDDCDC00DCD7
      D700D9CFCF00BE9B9B00AF838300D1ADAD00AC7C7D0043A0430050A7500047A7
      4700000000000000000015AF15000C810C00C0A5A900DDDCDC00DDDCDC00DCD7
      D700D9CFCF00BE9B9B00AF838300D1ADAD00AC7C7D00FFFFC400FFEDB900FFEB
      B800FFE3AE00FFD49F00FFFFF800D8AFB4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000DDDADA00EBEBEB00EDEDED00E3E3
      E300DBD6D600DAC6C600A58E8E00A7888800CFA4A400536FE7005470E700B9C5
      F500000000002453E6001D4DE500183DC200DDDADA00EBEBEB00EDEDED00E3E3
      E300DBD6D600DAC6C600A58E8E00A7888800CFA4A40054A95400000000000000
      000000000000000000000000000019811900DDDADA00EBEBEB00EDEDED00E3E3
      E300DBD6D600DAC6C600A58E8E00A7888800CFA4A400FEFFD800FFFFD000E6E3
      B500F2C49400FBD6A100FFFFF800C5ABA7000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E3DFDF00F6F6F600F9F9F900EAEA
      EA00DAD4D400DDC3C300B2818100B57E7E00CFA6A600617BE8005F77E800FAFB
      FE00B3C0F400A8B9F400254DE2002142C000E3DFDF00F6F6F600F9F9F900EAEA
      EA00DAD4D400DDC3C300B2818100B57E7E00CFA6A60064B164005AAB5A0049A2
      4900379C37000000000027992700227F2200E3DFDF00F6F6F600F9F9F900EAEA
      EA00DAD4D400DDC3C300B2818100B57E7E00CFA6A600FBFFFF00FFFFE700D1C8
      B0001E202500FFEFB700FFFCE000B0A2A0000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F4EAEA00E2D2D200BF747400DCC8
      C800CAA4A400C9919100C0737300C4707000C3949400768EEC00EBEEFC005771
      E700405FE400B3C0F4004E6DE6002443BF00F4EAEA00E2D2D200BF747400DCC8
      C800CAA4A400C9919100C0737300C4707000C39494007BBD7B0064B0640053A6
      5300000000003499340031983100247E2400F4EAEA00E2D2D200BF747400DCC8
      C800CAA4A400C9919100C0737300C4707000C3949400FFF5E50000000000FFFE
      F200FFFFE10015161D00FFF6C0008F8E91000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D5B1B200FFA11000FBC5
      7700D9A8A800C66D6D00C8646400C56A6A00DFC9C90097A9F000758DEB006780
      E900617BE9005672E7004363E4002141BF0000000000D5B1B200FFA11000FBC5
      7700D9A8A800C66D6D00C8646400C56A6A00DFC9C9009DCF9D007ABC7A006BB4
      6B0063B0630057AB570042A142001A781A0000000000D5B1B200FFA11000FBC5
      7700D9A8A800C66D6D00C8646400C56A6A00DFC9C900DCCCCD00FCEAD4000000
      000000000000FFF8BA009A9DA300775361000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CEA2A200FFAC2700FFB0
      2E00FFB23300FDB33C00E4B29200C9787800CC939300D6B2B200D9B9B900CEAB
      AB00A3797900AB8383009B6A6A00734E5D0000000000CEA2A200FFAC2700FFB0
      2E00FFB23300FDB33C00E4B29200C9787800CC939300D6B2B200D9B9B900CEAB
      AB00A3797900AB8383009B6A6A00734E5D0000000000CEA2A200FFAC2700FFB0
      2E00FFB23300FDB33C00E4B29200C9787800CC939300D6B2B200D9B9B900CEAB
      AB00A3797900AB8383009B6A6A00734E5D000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D3AFAF00FFB73E00FFBC
      4600FFBE4B00FFBF4C00FFBD4900FFB94200F0AE5A00CB696900D9B9B900CFA9
      A900BF8C8C00CC999900A8787800734E5D0000000000D3AFAF00FFB73E00FFBC
      4600FFBE4B00FFBF4C00FFBD4900FFB94200F0AE5A00CB696900D9B9B900CFA9
      A900BF8C8C00CC999900A8787800734E5D0000000000D3AFAF00FFB73E00FFBC
      4600FFBE4B00FFBF4C00FFBD4900FFB94200F0AE5A00CB696900D9B9B900CFA9
      A900BF8C8C00CC999900A8787800734E5D000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FEFDFD00C7A19A00FFC35400FFC7
      5E00FFCA6200FFCB6500FFC96100FFC55900FFBF4E00CC7B7B00D9B9B900D0A7
      A700A6747400B9868600B3818100734E5D00FEFDFD00C7A19A00FFC35400FFC7
      5E00FFCA6200FFCB6500FFC96100FFC55900FFBF4E00CC7B7B00D9B9B900D0A7
      A700A6747400B9868600B3818100734E5D00FEFDFD00C7A19A00FFC35400FFC7
      5E00FFCA6200FFCB6500FFC96100FFC55900FFBF4E00CC7B7B00D9B9B900D0A7
      A700A6747400B9868600B3818100734E5D000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D9CCCD00CFA47600FFCD6900FFD3
      7500FFD67C00FFD77C00FFD57800FFD06F00FFC96200CD8C8C00D9B9B900D1A5
      A500B9868600A6747400AF7D7D00734E5D00D9CCCD00CFA47600FFCD6900FFD3
      7500FFD67C00FFD77C00FFD57800FFD06F00FFC96200CD8C8C00D9B9B900D1A5
      A500B9868600A6747400AF7D7D00734E5D00D9CCCD00CFA47600FFCD6900FFD3
      7500FFD67C00FFD77C00FFD57800FFD06F00FFC96200CD8C8C00D9B9B900D1A5
      A500B9868600A6747400AF7D7D00734E5D000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C8B8B800E9BE7500FFD77D00FFDE
      8A00FFE29200FFE39400FFE08F00FFDA8300FFD27400D2A2A200D9B9B900CD95
      9500A8757500C9969600B3818100734E5D00C8B8B800E9BE7500FFD77D00FFDE
      8A00FFE29200FFE39400FFE08F00FFDA8300FFD27400D2A2A200D9B9B900CD95
      9500A8757500C9969600B3818100734E5D00C8B8B800E9BE7500FFD77D00FFDE
      8A00FFE29200FFE39400FFE08F00FFDA8300FFD27400D2A2A200D9B9B900CD95
      9500A8757500C9969600B3818100734E5D000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E0D5D500FFD67A00FFE08D00FFE8
      9F00FFEEAA00FFEFAD00FFEBA500FFE49600FFDA8300D6B2B200D9B9B900CF91
      9100C7717100C7717100B66D6D00734E5D00E0D5D500FFD67A00FFE08D00FFE8
      9F00FFEEAA00FFEFAD00FFEBA500FFE49600FFDA8300D6B2B200D9B9B900CF91
      9100C7717100C7717100B66D6D00734E5D00E0D5D500FFD67A00FFE08D00FFE8
      9F00FFEEAA00FFEFAD00FFEBA500FFE49600FFDA8300D6B2B200D9B9B900CF91
      9100C7717100C7717100B66D6D00734E5D000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EFEAEA00E7C88700FFE69A00FFF1
      AF00FFF9C000FFFBC400FFF5B800FFEBA400EDC78900F3E7E700F3E7E700F3E7
      E700F3E7E700EDD6D600D48787009B808B00EFEAEA00E7C88700FFE69A00FFF1
      AF00FFF9C000FFFBC400FFF5B800FFEBA400EDC78900F3E7E700F3E7E700F3E7
      E700F3E7E700EDD6D600D48787009B808B00EFEAEA00E7C88700FFE69A00FFF1
      AF00FFF9C000FFFBC400FFF5B800FFEBA400EDC78900F3E7E700F3E7E700F3E7
      E700F3E7E700EDD6D600D48787009B808B000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000DFDEDE00E4DEDE00C7BABA00A48E
      8E00A78B8B00CAB5A200EADDB300FFEEAB00DAB08900DDBCBC00DDBCBC00CBA4
      A400CCADAE00E2D3D400FEFDFD0000000000DFDEDE00E4DEDE00C7BABA00A48E
      8E00A78B8B00CAB5A200EADDB300FFEEAB00DAB08900DDBCBC00DDBCBC00CBA4
      A400CCADAE00E2D3D400FEFDFD0000000000DFDEDE00E4DEDE00C7BABA00A48E
      8E00A78B8B00CAB5A200EADDB300FFEEAB00DAB08900DDBCBC00DDBCBC00CBA4
      A400CCADAE00E2D3D400FEFDFD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000E0DA
      DA00CDBFBF00C9B2B200E0C7C700D0AFAF00B4858500D8CED200000000000000
      000000000000000000000000000000000000000000000000000000000000E0DA
      DA00CDBFBF00C9B2B200E0C7C700D0AFAF00B4858500D8CED200000000000000
      000000000000000000000000000000000000000000000000000000000000E0DA
      DA00CDBFBF00C9B2B200E0C7C700D0AFAF00B4858500D8CED200000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000800080808000808080000000000000000000000000000000
      0000000000008080800080808000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000008000000000000000
      0000000000000000800000008000808080008080800000000000000000000000
      0000000000000000800080808000000000000000000000008000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      0000FFFFFF00FFFF0000FFFFFF00FFFF0000FFFFFF00FFFF0000FFFFFF00FFFF
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000008000000080000000
      0000000000008080800000008000000080008080800000000000000000000000
      0000808080000000800000000000000000000000000000008000000080000000
      0000000000000000000000000000000000000000000000000000000000008000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000FFFF00808080000000
      0000000000000000000000000000000000000000000000008000000080000000
      8000000000000000000000008000000080008080800080808000000000000000
      8000000080008080800000000000000000000000000000008000000080000000
      8000000000000000000000000000000000000000000080000000000000008000
      000000000000800000000000000000000000000000000000000000000000FFFF
      0000FFFFFF00FFFF0000FFFFFF00FFFF0000FFFFFF00FFFF0000FFFFFF00FFFF
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000FFFF00C0C0C0000000
      0000000000000000000000000000000000000000000000008000000080000000
      8000000080000000000080808000000080000000800080808000808080000000
      8000000080000000000000000000000000000000000000008000000080000000
      8000000080000000000000000000000000000000000000000000800000008000
      000080000000000000000000000000000000000000000000000000000000FFFF
      FF007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000FFFF008080
      8000000000000000000000000000000000000000000000008000000080000000
      8000000080000000800000000000000080000000800000008000000080000000
      8000000000000000000000000000000000000000000000008000000080000000
      8000000080000000800000000000000000008000000080000000800000008000
      000080000000800000008000000000000000000000000000000000000000FFFF
      0000FFFFFF00FFFF0000FFFFFF00FFFF0000FFFFFF00FFFF0000FFFFFF00FFFF
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000FFFF00C0C0
      C000000000000000000000000000000000000000000000008000000080000000
      8000000080000000000000000000808080000000800000008000000080008080
      8000000000000000000000000000000000000000000000008000000080000000
      8000000080000000000000000000000000000000000000000000800000008000
      000080000000000000000000000000000000000000000000000000000000FFFF
      FF007B7B7B007B7B7B007B7B7B00FFFFFF00FFFF0000FFFFFF00FFFF0000FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000000FF
      FF00808080000000000000000000000000000000000000008000000080000000
      8000000000008080800080808000000080000000800000008000000080008080
      8000808080000000000000000000000000000000000000008000000080000000
      8000000000000000000000000000000000000000000080000000000000008000
      000000000000800000000000000000000000000000000000000000000000FFFF
      0000FFFFFF00FFFF0000FFFFFF00FFFF0000FFFFFF00FFFF0000FFFFFF00FFFF
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000000FF
      FF00000000000000000000000000000000000000000000008000000080000000
      0000808080000000800000008000000000000000000080808000000080000000
      8000808080008080800000000000000000000000000000008000000080000000
      0000000000000000000000000000000000000000000000000000000000008000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000080000000800000000000000000000000000000008000000000000000
      0000000000000000000000000000000000000000000000000000808080000000
      8000000080008080800080808000000000000000000000008000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000080000000800000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000007B7B00007B
      7B00000000000000000000000000000000000000000000000000BDBDBD00BDBD
      BD0000000000007B7B0000000000000000000000000000000000BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD000000
      0000BDBDBD000000000000000000000000000000000000000000000000000000
      00000000000000000000000000007B0000007B0000007B0000007B0000007B00
      00007B0000007B0000007B0000007B0000000000000000000000007B00007B7B
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000007B7B00007B
      7B00000000000000000000000000000000000000000000000000BDBDBD00BDBD
      BD0000000000007B7B0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000BDBDBD0000000000000000000000000000000000000000000000
      00000000000000000000000000007B000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF007B0000000000000000000000007B000000FF
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000007B7B00007B
      7B00000000000000000000000000000000000000000000000000BDBDBD00BDBD
      BD0000000000007B7B00000000000000000000000000BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD0000FFFF0000FFFF0000FFFF00BDBDBD00BDBD
      BD00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000007B000000FFFFFF0000000000000000000000
      00000000000000000000FFFFFF007B0000000000000000000000007B000000FF
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000007B7B00007B
      7B00000000000000000000000000000000000000000000000000000000000000
      000000000000007B7B00000000000000000000000000BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD007B7B7B007B7B7B007B7B7B00BDBDBD00BDBD
      BD0000000000BDBDBD0000000000000000000000000000000000000000000000
      00000000000000000000000000007B000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF007B0000000000000000000000007B0000BDBD
      BD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000007B7B00007B
      7B00007B7B00007B7B00007B7B00007B7B00007B7B00007B7B00007B7B00007B
      7B00007B7B00007B7B0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000BDBDBD00BDBDBD00000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF007B000000FFFFFF0000000000000000000000
      00000000000000000000FFFFFF007B0000000000000000000000007B0000FFFF
      FF007B7B00000000000000000000000000000000000000000000007B00000000
      0000000000000000000000000000000000000000000000000000007B7B00007B
      7B00000000000000000000000000000000000000000000000000000000000000
      0000007B7B00007B7B00000000000000000000000000BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD000000
      0000BDBDBD0000000000BDBDBD00000000000000000000000000FFFFFF000000
      00000000000000000000000000007B000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF007B000000000000000000000000000000007B
      0000BDBDBD007B7B0000000000000000000000000000000000007B7B0000007B
      0000000000000000000000000000000000000000000000000000007B7B000000
      0000BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD0000000000007B7B0000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000BDBD
      BD0000000000BDBDBD0000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF007B000000FFFFFF000000000000000000FFFF
      FF007B0000007B0000007B0000007B000000000000000000000000000000007B
      0000FFFFFF00BDBDBD0000FF0000007B0000007B00007B7B00007B7B00007B7B
      0000007B00000000000000000000000000000000000000000000007B7B000000
      0000BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD0000000000007B7B000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000BDBDBD0000000000BDBDBD00000000000000000000000000FFFFFF000000
      00000000000000000000000000007B000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF007B000000FFFFFF007B000000000000000000000000000000000000000000
      0000007B0000FFFFFF00FFFFFF00BDBDBD0000FF000000FF000000FF000000FF
      00007B7B0000007B000000000000000000000000000000000000007B7B000000
      0000BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD0000000000007B7B0000000000000000000000000000000000000000000000
      0000FFFFFF000000000000000000000000000000000000000000FFFFFF000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF007B000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF007B0000007B00000000000000000000000000000000000000000000000000
      000000000000007B0000007B0000FFFFFF00FFFFFF00FFFFFF00BDBDBD0000FF
      000000FF00000000000000000000000000000000000000000000007B7B000000
      0000BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD0000000000007B7B0000000000000000000000000000000000000000000000
      0000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000FFFFFF000000
      000000000000FFFFFF00000000007B0000007B0000007B0000007B0000007B00
      00007B0000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000007B0000007B0000007B0000FFFFFF00BDBD
      BD00000000000000000000000000000000000000000000000000007B7B000000
      0000BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF000000000000000000000000000000000000000000FFFF
      FF00000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000007B0000FFFFFF000000
      0000000000000000000000000000000000000000000000000000007B7B000000
      0000BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD0000000000BDBDBD0000000000000000000000000000000000000000000000
      000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000007B0000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000007B0000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000007B7B7B007B7B7B000000
      0000000000000000000000000000000000000000000000000000000000000800
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000181818000000000000000000000000000000000000000000ADAD
      AD005A5A5A00292929006B6B6B009CA59C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007B7B7B00BDBDBD007B7B7B00BDBDBD00BDBDBD00BDBDBD00BDBDBD00BDBD
      BD00BDBDBD00BDBDBD0000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000007B7B7B000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000A59CA500A59CA500A59CA500A59CA500A59CA500A5A5A500A59CA5009C9C
      9C00A5A5AD0000000000000000000000000000000000000000007B7B7B004A4A
      4A00394239002121210031393100737B7300A5ADA50000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      7B00FFFFFF00FFFFFF00FFFFFF007B7B7B00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00BDBDBD00000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00000000007B7B7B000000
      000000000000000000000000000000000000000000000000000000000000847B
      7B00B5ADB500B5ADB500B5ADAD00B5ADAD00A5A5A500A59C9C00ADA5A500BDBD
      BD00B5949400A58C8C000000000000000000000000004A4A4A00293129004A4A
      4A009C9CA500848484001010100031313100737B7300ADADAD00000000000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      7B00FFFFFF00FFFFFF00FFFFFF00FFFFFF007B7B7B007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B000000000000000000000000000000
      0000000000000000000000000000BDBDBD00FFFFFF00000000007B7B7B007B7B
      7B00000000000000000000000000000000000000000039393900393939002910
      100042393100393131005A525A0063525A003929290021101000211018003931
      310031212100392929003939390000000000181818004A5252009CA5A500D6D6
      DE00D6D6DE00CECED600848C8C002121210031393100737B7300ADADAD000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      7B00FFFFFF00007B7B00FFFFFF00FFFFFF00FFFFFF00BDBDBD00BDBDBD00FFFF
      FF00BDBDBD000000000000000000000000000000000000000000000000000000
      000000000000BDBDBD00FFFFFF00FFFFFF00FFFFFF00BDBDBD00000000000000
      00007B7B7B007B7B7B00000000000000000000000000BDB5AD00B5ADA500B5B5
      AD00ADADA500A59CA5009C9C9400949494009494940094948C008C8484008C84
      7B00737373006B7B6B006B6363000000000063636300D6DEDE00D6D6D600C6BD
      C600BDBDBD00C6BDC600D6DEDE007B8484001018100031313100737B7300ADAD
      AD00000000000000000000000000000000000000000000000000000000007B7B
      7B00FFFFFF00FFFFFF00007B7B00007B7B00007B7B00FFFFFF00BDBDBD00BDBD
      BD00BDBDBD00000000000000000000000000000000000000000000000000BDBD
      BD00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDBD
      BD00000000007B7B7B007B7B7B000000000000000000EFEFE700ADADAD00C6B5
      B500C6BDBD00C6B5BD00C6B5B500BDB5B500BDB5B500B5ADAD00B5ADAD00B5AD
      AD00AD9C9C00B5B5AD00A5A5A50000000000736B73008C8C8C00BDC6C600CEC6
      C600BDC6C600B5BDC600B5BDBD00DEDEDE008C9494001818180031313100737B
      7300ADADAD000000000000000000000000000000000000000000000000007B7B
      7B00FFFFFF00FFFFFF00FFFFFF00007B7B0000FFFF0000000000FFFFFF00BDBD
      BD00BDBDBD00000000000000000000000000000000007B7B7B00FFFFFF00FFFF
      FF00FFFFFF00FF000000FF000000FF000000FF000000FF000000FFFFFF00FFFF
      FF00BDBDBD00000000007B7B7B000000000000000000F7F7EF00423939004A18
      2900391818003110180031181000311018003118180052293100522931005231
      31004A212900846B6B00ADADAD0000000000000000008484840084848400C6CE
      CE00C6C6C600C6C6C600C6BDBD0084848400B5BDBD0084848400101010003131
      31006B736B00ADADAD0000000000000000000000000000000000000000007B7B
      7B00FFFFFF00FFFFFF00FFFFFF00FFFFFF007B000000FF00000000000000FFFF
      FF00BDBDBD000000000000000000000000007B7B7B00BDBDBD00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF007B7B7B00FF000000FF000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00BDBDBD00000000007B7B7B0000000000F7FFF700524A4A003910
      21009C949400C6C6C600BDBDBD00C6C6C6009C9C9C004A2931005A3139005A31
      42004A21310084636B00B5B5AD00000000000000000000000000848484008484
      8C00C6C6CE008C8C840094949400D6DEDE00A5ADAD00B5B5BD00848C8C001010
      100039393900737B7300ADADAD00000000000000000000000000000000007B7B
      7B00FFFFFF0000000000FFFFFF00000000007B7B7B007B000000FF0000000000
      0000BDBDBD000000000000000000000000007B7B7B00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF007B7B7B00FF000000FF000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00000000007B7B7B0000000000F7FFF7005A4A4A003110
      1800CECECE00FFFFFF00FFFFFF00FFFFFF00D6D6DE004A3139005A4242004A31
      3100523131007B6B6300BDB5B500000000000000000000000000000000008484
      84007B737B00D6DEDE00ADADB500A5A5A500ADADB5008C8C8C00ADADAD008C8C
      8C001010100031313100737B7300000000000000000000000000000000007B7B
      7B00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007B000000FF00
      0000000000000000000000000000000000007B7B7B00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF007B7B7B00FF000000FF000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00000000007B7B7B0000000000F7FFF700524A4A003918
      2100C6BDC600FFFFFF00F7F7F700FFFFFF00C6C6C6007B7B7B00ADADB5004231
      3900634A4A007B737300BDB5B500000000000000000000000000000000000000
      00008484840084848C00B5B5BD00949494009C9C9C00CECECE008C8C8C00A5A5
      AD00848C8C001818180029292900000000000000000000000000000000007B7B
      7B00FFFFFF000000000000000000FFFFFF0000000000FFFFFF007B7B7B007B00
      0000FF0000000000000000000000000000007B7B7B00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF007B7B7B00FF000000FF000000FF000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00000000007B7B7B0000000000FFFFF700524A4A004218
      2100D6CED600FFFFFF00FFFFFF00FFFFFF00D6D6D6008C848C00CEC6CE005239
      4200634A4A007B736B00C6BDB500000000000000000000000000000000000000
      000000000000848484008C8C8C00C6C6C6008C8C8C009C9C9C00C6BDC600A5A5
      A500BDC6C600424A4A00313131000000000000000000000000007B7B7B007B7B
      7B00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF007B000000FF00000000000000000000007B7B7B00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00BDBDBD00000000000000000000000000F7FFF700524A4A004A29
      2900424239003942390052525A004A4A4A0029292900636363008C8C8C004229
      31005A4A4A0073736B00C6C6C600000000000000000000000000000000000000
      000000000000000000007B7B7B008C8C8C00C6C6C600A5A5A500B5B5B500949C
      94004A4A4A007B7B7B000000000000000000000000007B7B7B00FFFFFF007B7B
      7B00FFFFFF0000000000FFFFFF000000000000000000FFFFFF0000000000FFFF
      FF00BDBDBD007B000000FF00000000000000000000007B7B7B00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF007B7B7B00FF000000FF000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00000000007B7B7B000000000000000000F7FFF700524A4A005A31
      3900523131004A2931005A3131004A2929001008080039292900312929004229
      29006B5A5A007B7B7300CEC6C600000000000000000000000000000000000000
      0000000000000000000000000000848484008C8C8C009C9C9C004A4A4A006B6B
      6B00B5B5B5000000000000000000000000007B7B7B00FFFFFF00FFFFFF007B7B
      7B00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00BDBDBD00000000007B0000007B000000000000007B7B7B00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FF000000FF000000FF000000FFFFFF00FFFFFF00FFFF
      FF00BDBDBD0000000000000000000000000000000000FFFFF700423939003110
      180042292900422929004A292900422929003921290039182100392129003918
      2100423131005A5A5200CECEC600000000000000000000000000000000000000
      000000000000000000000000000000000000848484006B6B6B00B5B5B5000000
      0000000000000000000000000000000000007B7B7B00FFFFFF007B7B7B00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDBD
      BD000000000000000000000000000000000000000000000000007B7B7B007B7B
      7B00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      00000000000000000000000000000000000000000000F7F7EF00C6C6B500B5AD
      AD00B5B5A500B5ADA500B5B5A500B5ADA500B5ADA500B5ADA500ADAD9C00A5A5
      9C00A59C9400A5A59C00CEC6BD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B
      7B00000000000000000000000000000000000000000000000000000000000000
      00007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B000000
      00000000000000000000000000000000000000000000CEF7EF00D6FFFF00DEFF
      FF00DEFFFF00DEFFFF00DEFFFF00DEFFFF00DEFFFF00DEFFFF00DEFFFF00D6FF
      F700D6FFF700CEF7EF00C6E7DE00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000003131
      2900292929002929290021212100292921002929210029292100292921002929
      2100212121000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00315A3100005A0000006B
      0000006B0000006B0000006B000000630000006B00000073000000730000006B
      0000006B00000063000029522900FFFFFF00FFFFFF008494DE000829B5001031
      B5001031B5001031B5001031B5001031B5000831BD000831BD000031BD000029
      BD000029BD000021B5007B8CCE00FFFFFF000000000000000000293129001818
      210039393900423939004242520039394A0042424A0042424A00424252004A4A
      520039394200101010000000000000000000000000000000000000000000007B
      7B00007B7B000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00007B00000094000000A5
      000000A5000000A5000000A50000638C6300638C6300009C000000A5000000A5
      0000009C0000009C000000630000FFFFFF00FFFFFF000831D6001842D600214A
      D600294AD600294AD600294AD600214ADE00214ADE00184ADE001042DE000842
      DE000039DE000031D6000021B500FFFFFF00000000000000000018211800ADA5
      840073736B004A525200EFE7AD00FFFFDE00F7F7CE00F7F7D600F7F7D600FFFF
      DE00D6D6B500080808000000000000000000007B7B00007B7B00007B7B00007B
      7B00007B7B0000000000007B7B00007B7B00007B7B00007B7B00007B7B00007B
      7B0000000000000000000000000000000000FFFFFF000084000000A5000000A5
      000000A5000000A5000000A50000FFFFFF00FFFFFF0000A5000000A5000000B5
      000000B5000000A5000000730000FFFFFF00FFFFFF001039DE00294ADE003152
      DE004263E7007B94EF00DEE7F700FFFFFF00FFFFFF00DEE7F7006B94EF00084A
      E7000042E7000031DE000029BD00FFFFFF004A524A006B737300293139004A52
      4200312918005229000039422900DEE7C600F7F7D600E7E7C600EFEFCE00FFFF
      DE00D6D6BD00080808000000000000000000007B7B00007B7B00007B7B00007B
      7B00007B7B000000000000FFFF0000FFFF0000FFFF0000000000000000000000
      000000000000000000000000000000000000FFFFFF000094000000A5000000A5
      0000FFFFFF00BDBDBD0000940000FFFFFF00FFFFFF0000A50000BDBDBD00DEFF
      E70000B5000000A50000006B0000FFFFFF00FFFFFF001842DE00315ADE003963
      E7009CB5EF00FFFFFF00B5C6F7006B8CEF006B8CEF00B5CEF700FFFFFF0094AD
      F7000842E7000039DE000029BD00FFFFFF001818180029181000181000000800
      000031210800FFBD31005231000042421800EFE7B500F7F7D600F7F7C600FFFF
      DE00D6D6AD00080808000000000000000000007B7B00007B7B00007B7B00007B
      7B00007B7B000000000000FFFF0000FFFF0000FFFF000000000000000000FF00
      000000000000000000000000000000000000FFFFFF0000A5000000A5000000A5
      0000BDBDBD00FFFFFF0000A5000000A5000000A5000000A50000FFFFFF00BDBD
      BD0000B5000000A50000006B0000FFFFFF00FFFFFF00294ADE00395AE700849C
      EF00FFFFFF007B94EF004263E7003963E7003163E700295AE7006B94EF00FFFF
      FF00638CEF000842DE000031BD00FFFFFF0039210800DEAD2900EFAD1800EFAD
      2100EFAD2100F7B54A00FFC6390042210000525A3900FFFFDE00F7F7D600FFFF
      E700CECEAD00080808000000000000000000007B7B00007B7B00007B7B00007B
      7B00007B7B000000000000FFFF0000FFFF0000FFFF0000000000FF000000FF00
      000000000000000000000000000000000000FFFFFF0000A5000000A5000000A5
      000000A5000000A5000000A50000008400000084000000A5000000A50000009C
      000000A50000009C000000730000FFFFFF00FFFFFF003152DE004263E700E7EF
      FF00B5C6F7004A6BE700426BE700FFFFFF00FFFFFF00295AE7002152E700B5C6
      F700D6E7F7001042DE000831BD00FFFFFF0021181800635A31007B5A2100735A
      18008C6B2900FFC64A00B58C390031292900ADAD7B00FFFFD600F7F7D600FFFF
      D600CECEAD00080808000000000000000000007B7B00007B7B00007B7B00FFFF
      FF00007B7B000000000000FFFF0000FFFF0000FFFF00FF000000FF000000FF00
      000000000000000000000000000000000000FFFFFF0000A500008CB58C00FFFF
      FF00FFFFFF0000A500000084000000A5000000A500000084000000A50000FFFF
      FF00FFFFFF00638C6300006B0000FFFFFF00FFFFFF00395AE7004A6BE700FFFF
      FF007B94EF004A6BE7004263E700FFFFFF00FFFFFF002952E7001852E7006384
      EF00FFFFFF00184ADE001039BD00FFFFFF004A524A004A525200181821001018
      290031211800BD8C390018180000A5A57300FFFFEF00FFFFCE00F7F7CE00FFFF
      D600CECEAD00080808000000000000000000007B7B00007B7B00007B7B00007B
      7B00007B7B000000000000FFFF0000FFFF00FF000000FF000000FF000000FF00
      0000FF000000FF000000FF00000000000000FFFFFF0000A500008CB58C00FFFF
      FF00FFFFFF0000A500000084000000A5000000A500000084000000A50000FFFF
      FF00FFFFFF00638C6300006B0000FFFFFF00FFFFFF004263E7005273E700FFFF
      FF007B94EF004A6BE7004263E700FFFFFF00FFFFFF002952E700214AE7006384
      EF00FFFFFF00214ADE001839BD00FFFFFF000000000000000000293121008C84
      7B003939290021180000ADAD9400FFFFE700FFFFDE00FFFFDE00EFEFCE00F7F7
      D600CECEAD00080808000000000000000000007B7B00007B7B00007B7B00007B
      7B00007B7B000000000000000000FF000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF00000000000000FFFFFF0000A5000000A5000000A5
      000000A5000000A5000000A50000008400000084000000A5000000A500000084
      00000094000000A50000006B0000FFFFFF00FFFFFF004A6BE7005A7BE700EFEF
      FF00B5C6F7004A6BE7004263E700FFFFFF00FFFFFF002952DE00214ADE00ADBD
      F700DEE7F700214ADE001839BD00FFFFFF000000000000000000102110009494
      7B00A5A5A5009C9C6300FFFFD600F7F7CE00FFFFCE00FFFFCE00FFFFCE00FFFF
      DE00DEDEB500080808000000000000000000007B7B00007B7B00007B7B00007B
      7B00007B7B00000000000000000000000000FF000000FF000000FF000000FF00
      0000FF000000FF000000FF00000000000000FFFFFF0000A50000739C730000A5
      0000BDBDBD00FFFFFF0000A5000000A5000000A5000000A50000FFFFFF00BDBD
      BD000094000000A50000006B0000FFFFFF00FFFFFF004A6BE7006B84E70094A5
      EF00FFFFFF007B94EF004A63E700395AE700315ADE002952DE006B84E700FFFF
      FF006B8CEF00294ADE001842BD00FFFFFF000000000000000000182118008C84
      7300D6D6FF00EFEFCE00EFEFC600FFFFD600D6D6D6005A5A63004A4A52005252
      5A0042424200101010000000000000000000007B7B00007B7B00007B7B00007B
      7B00007B7B0000000000FFFFFF00FFFFFF0000000000FF000000FF000000FF00
      000000000000000000000000000000000000FFFFFF0000A5000000A5000000A5
      0000FFFFFF00BDBDBD0000A50000FFFFFF00FFFFFF0000840000BDBDBD00FFFF
      FF0000A5000000A50000006B0000FFFFFF00FFFFFF005A73E700738CEF006B84
      E700A5B5EF00FFFFFF00ADBDF7006B84E7006384E700ADBDF700FFFFFF0094A5
      EF002952DE002952D6001842BD00FFFFFF000000000000000000182118008C84
      7300CECEFF00DEDEBD00EFEFC600FFFFE700A5A5A50018181800949494009494
      940073737300080808000000000000000000007B7B00007B7B00007B7B00007B
      7B00007B7B0000000000FFFFFF00FFFFFF00FFFFFF0000000000FF000000FF00
      000000000000000000000000000000000000FFFFFF0000A5000000A5000000A5
      000000A5000000A5000000A50000FFFFFF00FFFFFF0000A5000000A5000000A5
      000000A5000000A50000006B0000FFFFFF00FFFFFF006384E7008C9CEF007B94
      EF006B84E70094A5EF00EFEFFF00FFFFFF00FFFFFF00E7EFFF00849CEF003963
      E700315ADE002952DE001839BD00FFFFFF000000000000000000182118008C84
      7300C6C6FF00DEDEB500EFEFBD00F7F7D600A5A59C004A4A4A00FFFFFF00F7F7
      F70073737300101010000000000000000000007B7B00007B7B00007B7B00007B
      7B00007B7B0000000000FFFFFF00FFFFFF00FFFFFF000000000000000000FF00
      000000000000000000000000000000000000FFFFFF00739C730000A5000000A5
      000000A5000000A5000000A5000094BD94008CB58C0000A5000000A5000000A5
      000000A5000000A5000000630000FFFFFF00FFFFFF00738CEF009CADEF008C9C
      EF00738CEF006B84E7006384E700637BE7005A7BE7005A73E7005273E7004A6B
      E7003963E7002952D6001031B500FFFFFF000000000000000000182118009494
      8400DEDEFF00EFEFD600FFFFDE00FFFFF700B5B5B5004A4A4A00F7F7F7005A5A
      5A001010100000000000000000000000000000000000007B7B00007B7B00007B
      7B00007B7B0000000000007B7B00007B7B00007B7B00007B7B00000000000000
      000000000000000000000000000000000000FFFFFF007BA57B0000A5000000A5
      000000A5000000A5000000A5000000A5000000A5000000A5000000A5000000A5
      000000A5000000A50000315A3100FFFFFF00FFFFFF00ADBDF700738CEF00637B
      E7005273E700526BE7004A6BE7004263E7004263E7004263E700395ADE00315A
      DE002952DE001842D600849CDE00FFFFFF000000000000000000182118004242
      290063636B006B6B4A006B6B420073734A004A4A4200101018004A4A4A001818
      180000000000000000000000000000000000000000000000000000000000007B
      7B00007B7B00007B7B0000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000003129
      3100393931003131390031313900313131003939390042424200313131000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000600000000100010000000000000300000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FF80FF80FF8100008000800880000000
      0004000C000000000008003E0000000000000004000000000000000800200000
      8000800080180000800080008000000080008000800000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0001000100010000E03FE03FE03F0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      8003FFFFFFFFFFFF7FFDD57FF8F9FFFF4005FF3FB879BFFF4005FF1F98739FEF
      4005FF0F8C238FAB4005FF0F840787C74005FF87820F83014005FF87860F87C7
      4005FFC388078FAB4005FFC391839FEF4005FFE3BFC1BFFF7FFDFFE7FFF3FFFF
      8003FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1FFC001C007FFFF
      E3FF80018003FE00C7FF80010001FE00C7FF80010001FE00C7BF800100018000
      C79F800100008000C38F800100008000E007800180008000E0038001C0008001
      F0018001E0018003F8038001E0078007FE078001F007807FFF8F8001F00380FF
      FF9F8001F80381FFFFBFFFFFFFFFFFFFF803FF9FE003E0FFF001FF1FF007C07F
      E000FE1FE003803FE000F80F8001001FE003E0038001000FE003C00180010007
      E003800180018003E00300008001C001E00300008001E001E00300008001F001
      E00300008001F801C00100018001FC03800080018001FE07000080038001FF1F
      0007C0078001FFFF800FF01F8001FFFFFFFF80018001E007E3FF00000000C003
      83FF00000000C003000F000000000003003F000000000003002F000000000003
      000F000000000003000F000000000003000100000000C003020100000000C003
      030100000000C003008F00000000C003000F00000000C003002F00000000C007
      803F00000000C00FE3FF80018001E01F00000000000000000000000000000000
      000000000000}
  end
  object ImageList32x32: TImageList
    Height = 24
    Width = 24
    Left = 344
    Top = 88
    Bitmap = {
      494C010105000900040018001800FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      000000000000360000002800000060000000480000000100200000000000006C
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000C6CED600FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF007B7B7B00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007B7B7B00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00C6CED600C6CED600FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007B7B7B00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007B7B
      7B00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF007B7B7B00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007B7B7B00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF007B7B7B00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00C6CED600C6CED600FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF007B7B7B00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007B7B7B00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00C6CED600C6CED600FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007B7B7B00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007B7B
      7B00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF007B7B7B00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF007B7B7B00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF007B7B7B00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED6007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B
      7B007B7B7B00C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED6007B0000007B0000007B0000007B00
      00007B0000007B0000007B0000007B0000007B0000007B0000007B0000007B00
      00007B000000C6CED600C6CED600C6CED6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED6007B7B00007B7B00007B7B00007B7B00007B7B00007B7B0000C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED6007B7B7B0000007B007B7B
      7B00C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF007B7B7B00C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED6000000
      0000C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED60000000000C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED6007B0000007B0000007B0000007B00
      00007B0000007B0000007B0000007B0000007B0000007B0000007B0000007B00
      00007B000000C6CED600C6CED600C6CED60000000000C6CED6007B7B7B00C6CE
      D60000000000007B000000FF000000007B00C6CED60000FF000000FF00000000
      00007B7B7B00C6CED6007B7B7B0000000000C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000C6CED600C6CED600C6CED600C6CED60000000000000000000000
      000000000000000000007B7B0000000000000000000000000000000000000000
      000000000000000000000000000000000000C6CED60000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C6CED60000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C6CED60000000000000000000000
      00007B7B00000000000000000000000000000000000000000000000000007B7B
      000000000000000000000000000000000000C6CED60000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C6CED6007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B00C6CED600C6CED600C6CED600C6CED600C6CED6007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B00C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED60000007B0000007B007B7B
      7B00FFFFFF007B7B7B00C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600000000000000
      000000000000000000000000000000000000C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED60000000000000000000000
      0000000000000000000000000000C6CED600C6CED600C6CED600C6CED6007B00
      00007B0000007B000000C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED6007B0000007B0000007B000000C6CE
      D600C6CED600C6CED600C6CED600C6CED6007B0000007B0000007B000000C6CE
      D600C6CED600C6CED600C6CED600C6CED6007B000000C6CED600C6CED6000000
      0000000000000000000000000000C6CED600000000000000000000000000C6CE
      D600000000000000000000000000C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED60000000000000000000000000000000000000000000000
      0000000000000000000000000000C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600000000000000000000000000000000000000
      000000000000000000000000000000000000C6CED600C6CED600000000000000
      FF0000000000C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED6000000FF00C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED6000000
      000000000000C6CED600000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED6007B0000007B000000C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED6000000000000000000C6CED6007B7B
      7B0000000000007B000000FF0000FF00FF0000007B0000FF000000FF00000000
      0000C6CED6007B7B7B000000000000000000C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED60000000000C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED6000000
      0000C6CED60000000000C6CED600C6CED6007B7B7B00007B7B00007B7B00007B
      7B00007B7B007B7B0000000000007B7B0000007B7B00007B7B00007B7B00007B
      7B00007B7B00007B7B00007B7B00000000007B7B7B00007B7B00007B7B00007B
      7B00007B7B00007B7B00007B7B00007B7B00007B7B007B7B00007B7B0000007B
      7B00007B7B00007B7B00007B7B00000000007B7B7B00007B7B00007B7B00007B
      7B00007B7B00007B7B00007B7B00007B7B00007B7B00007B7B00007B7B00007B
      7B00007B7B00007B7B00007B7B00000000007B7B7B00007B7B00007B7B007B7B
      00000000000000000000FFFF0000FFFF0000FFFF0000FFFF0000000000000000
      00007B7B0000007B7B00007B7B00000000007B7B7B00007B7B00007B7B00007B
      7B00007B7B00007B7B00007B7B00007B7B00007B7B00007B7B00007B7B00007B
      7B00007B7B00007B7B00007B7B00000000000000000000000000000000000000
      0000000000007B7B7B00C6CED600C6CED600C6CED600C6CED600000000000000
      00000000000000000000000000007B7B7B00C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED6007B7B7B0000007B0000007B00C6CE
      D600FFFFFF007B7B7B00C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED6007B00
      0000FFFFFF007B000000C6CED600000000000000000000000000C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED6007B000000FFFFFF007B000000C6CE
      D600000000000000000000000000C6CED6007B000000FFFFFF007B000000C6CE
      D600000000000000000000000000C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED6007B7B7B007B7B
      7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B7B007B7B
      7B007B7B7B007B7B7B00C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED60000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED60000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0000000000C6CED600C6CED6000000FF000000
      FF000000FF0000000000C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED60000000000C6CED600C6CED6007B7B00007B7B00007B7B00007B7B
      00007B7B00007B7B00007B7B00007B7B00007B7B00007B7B00007B7B00007B7B
      00007B7B000000000000C6CED600C6CED60000000000FFFFFF00000000000000
      0000FFFFFF000000000000000000000000000000000000000000FFFFFF000000
      0000C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600000000000000
      000000000000C6CED600C6CED600C6CED600C6CED600C6CED600C6CED6000000
      00000000000000000000C6CED600C6CED6007B0000007B000000C6CED600C6CE
      D600C6CED600FFFFFF00C6CED600FFFFFF00C6CED600FFFFFF00C6CED600FFFF
      FF00C6CED600FFFFFF007B0000007B00000000000000C6CED600000000000000
      000000000000FFFF0000FF000000FFFF000000FFFF0000FFFF00FFFF00000000
      00000000000000000000C6CED60000000000C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED6007B7B7B0000000000000000007B7B7B00C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000C6CED60000000000C6CED6007B7B7B00C6CED60000FFFF00C6CE
      D6007B7B000000000000000000007B7B000000FFFF00C6CED60000FFFF00C6CE
      D60000FFFF00C6CED600007B7B00000000007B7B7B00C6CED60000FFFF00C6CE
      D60000FFFF00C6CED60000FFFF00C6CED6007B7B0000000000007B7B00007B7B
      000000FFFF00C6CED600007B7B00000000007B7B7B00C6CED60000FFFF00C6CE
      D60000FFFF00C6CED6007B7B00007B7B00007B7B00007B7B00007B7B00007B7B
      000000FFFF00C6CED600007B7B00000000007B7B7B00C6CED60000FFFF000000
      0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF
      0000000000007B7B0000007B7B00000000007B7B7B00C6CED60000FFFF00C6CE
      D60000FFFF00C6CED60000FFFF00C6CED60000FFFF00C6CED60000FFFF00C6CE
      D60000FFFF00C6CED600007B7B000000000000000000C6CED600000000000000
      0000000000007B7B7B00C6CED600C6CED600C6CED600C6CED60000000000C6CE
      D6000000000000000000000000007B7B7B00000000000000000000000000BDC6
      E700BDBDE700C6BDDE00C6BDE700C6C6E700C6C6E700C6BDE700C6C6E700C6C6
      E700C6C6E700C6C6E700C6C6E700C6C6E700C6C6E700C6C6E700C6C6E700C6C6
      E700BDC6E700C6BDDE000000000000000000C6CED600C6CED6007B7B7B000000
      00000000000000000000000000007B7B7B00C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED6007B0000007B00
      00007B0000007B000000C6CED600C6CED600C6CED600C6CED600C6CED6007B00
      00007B000000C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED6007B0000007B000000C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600FFFFFF0010081000B5B5AD00B5CE
      B500BDCEBD00BDCEBD00BDCEBD00BDCEBD00BDCEBD00BDCEBD00BDCEBD00B5CE
      B500BDCEBD00BDCEBD00BDCEBD00B5CEB500B5CEB500B5CEB500BDCEBD00B5CE
      B500BDCEBD00C6DEBD0021212100FFFFFF0000000000BDBDDE00425AD6002942
      CE003142CE002942CE002942CE002942CE002942CE002942CE002942CE002942
      CE002942CE002942CE002942CE002942CE002942CE002942CE002942CE002142
      CE002942CE00294AC6009CBDE700000000000000000000000000000000000000
      000000000000FFFFFF0000000000C6CED60000000000C6CED60000000000C6CE
      D60000000000C6CED6000000000000000000FFFFFF0000000000000000000000
      00000000000000000000FFFFFF0000000000C6CED600C6CED6000000FF000000
      FF000000FF000000FF00C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600000000000000FF00C6CED600C6CED6007B7B0000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF007B7B0000FFFFFF007B7B0000181018006B846B00428442000063
      0000086B0800086B0800106B1000106B1000106B1000106B1000106B1000086B
      0800106B1000086B0800086B0800006B0000006B0000006B0000006B0000006B
      00000063000018731800639C63001018100000000000425AE7001842DE00395A
      F700395AE700395AE700395AE700395AE7004263E7004263E7004263EF004A6B
      F7004A6BE7004A6BF7004A6BF7004A6BF7004263F7004263F7004263F700395A
      F7003152EF002142D6002142C60000000000C6CED600C6CED60000000000FFFF
      FF00FFFFFF00FFFFFF0000000000C6CED6007B0000007B000000FFFFFF00C6CE
      D600FFFFFF00C6CED600FFFFFF00C6CED600FFFFFF00C6CED600FFFFFF00C6CE
      D600FFFFFF00C6CED6007B0000007B00000000000000C6CED600C6CED600C6CE
      D60000000000FFFF0000FFFF0000FFFF000000FFFF0000FFFF00FFFF00000000
      00007B7B7B00C6CED600C6CED60000000000C6CED6007B7B7B00000000000000
      000000000000000000000000000000000000ADBDA5003994390000630000107B
      1000187B18002184210021842100218421002184210021842100188418000884
      080008840800108C100010941000088C0800088C0800088C0800088C0800008C
      000000840000006300000873080094B59400C6D6F700314AEF003952F7003952
      F7004A5AF7004A5AF7004A63FF005263FF005263FF005263FF005263FF00526B
      FF004A6BFF00526BFF005A73FF006384FF006384FF00637BFF005273FF004A6B
      F7004263F700395AEF001031CE00ADBDE7007B7B000000000000000000007B7B
      00007B7B000000FFFF00007B7B00000000007B7B7B00C6CED600C6CED60000FF
      FF00C6CED6007B7B000000000000000000000000000000000000000000007B7B
      00007B7B000000FFFF00007B7B00000000007B7B7B00C6CED6007B7B0000FFFF
      0000FFFF0000FFFF00007B7B00007B7B00007B7B00007B7B0000FFFF0000FFFF
      0000FFFF0000000000007B7B0000000000007B7B7B00C6CED600C6CED60000FF
      FF00C6CED60000FFFF00C6CED6007B007B00BDE7BD00007B0000188C1800188C
      1800218C21002994290031943100299429002194210029942900219421004AAD
      4A0052AD520029A52900189C180010A5100010A5100008A50800089C0800009C
      000000940000088C0800005A0000A5CEA500C6CEFF003952F7004252FF004A5A
      FF005263FF005A6BFF005A6BFF00526BFF00526BFF007B94FF00A5B5FF00B5BD
      FF00B5C6FF00ADBDFF0094ADFF00738CFF006384FF006384FF006384FF005273
      F7004A6BF700425AFF001839D600ADB5E700C6CED600C6CED60000000000007B
      0000007B0000FFFFFF00FFFFFF0000000000C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED6007B000000FFFF
      FF00FFFFFF007B000000C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600B5DEB500088C0800188C18002194
      210029942900319C3100319C3100399C3900399C3900319C310031A53100FFFF
      FF00FFFFFF005ABD5A0010AD100021AD210018B5180008B5080008B5080000A5
      0000009C000000940000006300009CBD9C00CECEFF00394AF700425AFF005263
      FF005263FF005A6BFF005A6BFF008494FF00D6DEFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00F7FFFF00EFEFFF00A5BDF7006B84FF006B84FF006384
      FF005273FF00425AFF001839D600ADB5E700FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000C6CED600C6CED600C6CED600FFFFFF00C6CE
      D600FFFFFF00C6CED600FFFFFF0000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0000000000C6CED600C6CED600C6CED6000000
      FF000000FF000000FF0000000000C6CED600C6CED600C6CED600C6CED6000000
      00000000FF00C6CED600C6CED600C6CED6007B7B0000FFFFFF007B7B00007B7B
      0000FFFFFF007B7B00007B7B00007B7B0000BDDEBD0010841000219421002994
      2900319C3100399C39004AA54A00399C3900399C390039A5390031A53100EFF7
      EF00FFFFFF005ABD5A0018AD180021AD210018A5180021B5210008B5080008B5
      080000A500000094000000630000A5C69C00CECEFF003952F7004A5AFF005A6B
      FF006373FF005A6BFF008CA5F700F7F7FF00F7FFFF00BDC6F7008494F7007B94
      FF008494FF008C9CFF00A5C6FF00E7EFFF00FFFFFF00BDCEFF006B84FF006384
      FF005A7BFF00425AFF001839D600ADB5E700C6CED60000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000007B0000007B000000C6CED600FFFF
      FF00C6CED6000000000000000000000000000000000000000000000000007B7B
      7B007B7B7B00FFFFFF007B0000007B00000000000000C6CED600C6CED600C6CE
      D600000000000000000000000000000000000000000000000000000000000000
      0000C6CED600C6CED600C6CED60000000000C6CED600000000007B7B7B007B7B
      7B0000000000000000007B7B7B007B7B7B00BDDEBD00108C1000299C2900399C
      3900399C390052A55200FFFFFF00B5D6B500319C3100399C390042AD4200EFF7
      EF00FFFFFF005ABD5A0021AD210010AD100063C66300FFFFFF005ACE5A0000AD
      000008AD0800089C0800006300009CC69C00C6CEFF004252FF005263FF005A73
      FF005A73FF008494FF00F7FFFF00E7E7FF007B94F700637BFF007B8CFF007384
      FF008494FF007B8CFF007B8CFF00849CF700C6E7FF00FFFFFF00A5BDF7005A84
      FF005A7BFF00425AFF001839D600ADB5E7007B7B0000000000007B7B00000000
      00007B7B00007B7B0000007B7B00000000007B7B7B00C6CED60000FFFF00C6CE
      D60000FFFF0000000000FFFF0000FFFF0000FFFF0000FFFF0000FFFF00000000
      00007B7B0000C6CED600007B7B00000000007B7B7B00C6CED6007B7B0000FFFF
      0000FFFF00007B7B00007B7B0000C6CED60000FFFF00C6CED6007B7B0000FFFF
      0000FFFF0000000000007B7B0000000000007B7B7B00C6CED60000FFFF00C6CE
      D60000FFFF007B007B0000FFFF007B007B00BDDEBD00188C180029942900399C
      39004AA54A0042A54200B5D6B500FFFFFF00ADD6AD00319C310042AD4200F7FF
      F700FFFFFF0063C6630010AD100063C66300FFFFFF00CEEFCE0021B5210008B5
      080008A5080010941000006300009CC69C00C6CEFF004252FF00526BFF006373
      FF006373FF00DEDEFF00F7F7FF007B8CF7006373FF00738CFF00738CFF00E7E7
      FF00EFF7FF0094A5FF008494FF007BA5EF007B9CF700D6DEF700FFFFFF00738C
      FF005A7BFF004A5AFF001839D600ADB5E700C6CED600C6CED60000000000007B
      000000FF000000FF0000FFFFFF0000000000C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED6007B000000FFFF
      FF00FFFFFF007B000000C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600BDDEBD00218C2100399C3900429C
      42004AA54A004AA54A00429C4200ADD6AD00FFFFFF00ADD6AD003194310052BD
      520052B5520029A5290063BD6300FFFFFF00CEEFCE0018AD180008AD080018B5
      180008B50800109C100000630000A5C6A500C6CEFF00425AFF006373FF006373
      FF008494FF00F7FFFF00B5BDFF006373FF007384FF007384FF00738CFF00F7F7
      FF00FFFFFF009CADFF007384FF007B94FF007384FF0094A5F700FFFFFF00A5B5
      FF005A73FF004A5AFF001839D600ADB5E7000000000000000000000000000000
      000000000000FFFFFF0000000000C6CED60000000000FFFFFF00C6CED600FFFF
      FF00C6CED600FFFFFF00C6CED60000000000FFFFFF0000000000000000000000
      00000000000000000000FFFFFF0000000000C6CED600C6CED600C6CED600C6CE
      D6000000FF000000FF000000FF0000000000C6CED600C6CED600000000000000
      FF000000FF00C6CED600C6CED600C6CED6007B7B00007B7B0000FFFFFF00FFFF
      FF00FFFFFF007B7B00007B7B00007B7B0000BDDEBD0021942100429C42004AA5
      4A004AA54A004AA54A0052A5520042A54200ADD6AD0094C69400399C3900399C
      390031A5310029A5290052BD5200A5DEA50029AD290018A5180018AD180010AD
      1000109C10001894180000630000A5C6A500CECEFF004A63FF006B7BFF005A6B
      FF00A5B5FF00FFFFFF007B8CFF007384FF007384FF007384FF00738CFF00F7F7
      FF00FFFFFF008C9CFF006B84FF00738CFF006B84FF006B8CF700E7EFFF00D6E7
      FF005273FF004A5AFF001839D600ADB5E700C6CED60000000000FFFFFF00FFFF
      FF000000000000000000FFFFFF00000000007B0000007B000000FFFFFF000000
      00000000000000FF000000FF000000FF0000FFFFFF00FFFFFF00FFFFFF007B7B
      7B007B7B7B00C6CED6007B0000007B00000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000000000FFFF0000FFFF00000000007B7B7B007B7B
      7B007B7B7B00FFFFFF00FFFFFF0000000000C6CED600000000007B7B7B007B7B
      7B00000000007B7B7B007B7B7B007B7B7B00BDE7BD00299C290042A542004AA5
      4A0052AD520052AD520052AD520052A55200399C3900399C3900429C420039A5
      390031AD310031AD310029A5290010A5100021AD210021AD210018AD180018A5
      1800189C1800189C180000630000A5C6A500CECEFF005263FF006B7BFF00637B
      FF00BDC6FF00FFFFFF007384FF006B7BFF00637BFF006B7BFF00738CFF00F7F7
      FF00FFFFFF0094A5FF005A7BFF006384FF00638CFF00526BFF00D6D6FF00E7EF
      FF00526BFF004A63FF001839D600ADB5E7000000000000000000FFFF00007B7B
      0000000000007B7B00007B7B0000000000007B7B7B00C6CED600C6CED60000FF
      FF00C6CED60000000000FFFF00000000000000000000000000000000000000FF
      FF00C6CED60000FFFF00007B7B00000000007B7B7B007B7B0000FFFF0000FFFF
      0000000000007B7B0000C6CED60000FFFF00C6CED60000FFFF00C6CED6007B7B
      0000FFFF0000FFFF0000000000007B7B00007B7B7B00C6CED600C6CED60000FF
      FF00C6CED60000FFFF007B007B007B007B00BDDEBD00319C3100399C390073BD
      7300F7F7F700EFF7EF00EFF7EF00EFF7EF0063B5630042A5420042A54200399C
      39003194310031A5310029AD2900299C2900CEE7CE00EFF7EF00E7F7E700EFF7
      EF008CC68C000894080000630000A5C6A500CECEFF005263FF006B84FF00637B
      FF00BDC6FF00FFFFFF007384FF007384FF006B7BFF007384FF007384FF00F7F7
      FF00FFFFFF008C9CFF005A7BFF006384FF006384FF00526BFF00D6DEFF00E7E7
      FF00526BFF004A63FF001839D600ADB5E700C6CED600C6CED60000000000FFFF
      FF0000FF000000FF0000FFFF000000000000C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED6007B000000FFFF
      FF007B0000007B000000C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED6007B0000007B0000007B000000C6CE
      D600C6CED600C6CED600C6CED600C6CED6007B0000007B0000007B000000C6CE
      D600C6CED600C6CED600C6CED600C6CED600BDE7BD00299C290042A542007BBD
      7B00FFFFFF00FFFFFF00FFFFFF00FFFFFF0063B5630042A5420042A54200399C
      3900319C310031A5310031A5310021A52100EFF7EF00FFFFFF00FFFFFF00FFFF
      FF009CCE9C001094100000630000A5C6A500CECEFF00526BFF00738CFF00637B
      FF00B5C6FF00FFFFFF007B8CFF006B84FF006B84FF006B7BFF006B7BFF00F7F7
      FF00FFFFFF008494FF006373FF00637BFF005A73FF00526BFF00D6DEFF00DEE7
      FF005263FF004A63FF001839D600ADB5E700FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000C6CED600C6CED600C6CED600FFFFFF00C6CE
      D600FFFFFF00C6CED600FFFFFF0000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0000000000C6CED600C6CED600C6CED600C6CE
      D600C6CED6000000FF000000FF000000FF0000000000000000000000FF000000
      FF00C6CED600C6CED600C6CED600C6CED6007B7B00007B7B00007B7B00007B7B
      0000FFFFFF007B7B00007B7B00007B7B0000BDDEBD00319C310052A552005AAD
      5A007BBD7B007BBD7B007BBD7B0073BD7300429C4200399C3900429C4200399C
      3900319C3100319C3100299C2900109410004AAD4A004AB54A0042AD420052AD
      520039A53900218C210000630000A5C6A500CED6FF005A6BFF007384FF007384
      FF009CB5FF00FFFFFF00A5BDF7006B7BFF007384FF006B7BFF006B7BFF00F7F7
      FF00FFFFFF007B8CFF00526BFF005A73FF005263FF006B7BFF00F7F7FF00ADC6
      FF004A5AFF004A5AFF001839D600ADB5E700C6CED60000000000FFFFFF00FFFF
      FF000000000000000000FFFFFF00000000007B0000007B00000000000000007B
      000000FF0000007B0000000000000000000000FF000000000000000000000000
      00007B7B7B00FFFFFF007B0000007B0000000000000000000000000000000000
      000000000000000000000000000000FFFF0000FFFF0000000000000000000000
      000000000000000000000000000000000000C6CED600000000007B7B7B007B7B
      7B00000000007B7B7B00C6CED6007B7B7B00C6DEC600399C390052AD52005AAD
      5A005AAD5A004AA54A0052A55200399C39007BBD7B006BB56B00399C3900399C
      390031943100299C290042A5420063B56300108C100018941800109410001894
      1800189418002994290000630000A5C6A500CED6FF005A73FF007B8CFF008C9C
      F7007B94FF00EFEFFF00E7EFFF00738CF7006B7BFF006B7BFF006B7BFF00F7F7
      FF00FFFFFF008494FF005263FF00526BFF004A5AFF00B5BDFF00FFFFFF006B7B
      FF005263FF00425AFF001839D600ADB5E7007B7B0000FFFF00007B7B0000FFFF
      00007B7B0000000000007B7B00007B7B00007B7B7B00C6CED60000FFFF007B7B
      00007B7B000000000000FFFF0000000000007B7B00007B7B00007B7B0000C6CE
      D60000FFFF00C6CED600007B7B00000000007B7B7B007B7B0000FFFF0000FFFF
      0000000000007B7B000000FFFF00C6CED60000FFFF00C6CED60000FFFF007B7B
      0000FFFF0000FFFF0000000000007B7B00007B7B7B00C6CED60000FFFF00C6CE
      D6007B007B007B007B007B007B00C6CED600C6DEC600399C390063B5630063B5
      63006BB56B0063B563004AA54A008CC68C00FFFFFF00C6DEC60029942900399C
      3900319C3100218C210073BD7300FFFFFF009CCE9C001094100029942900219C
      2100299C2900298C290000630000A5C6A500CECEFF006373FF00849CF700849C
      F7008494FF00ADBDF700FFFFFF00C6CEFF007384F7006373FF006B7BFF007384
      FF007384FF006373FF004A5AFF004A5AFF008C9CFF00FFFFFF00B5C6FF004A63
      FF005263FF00425AFF001839D600ADB5E700C6CED600C6CED60000000000FFFF
      FF00FFFFFF00FFFF0000FFFF000000000000C6CED60000000000000000000000
      0000000000000000000000000000C6CED600C6CED600C6CED6007B0000007B00
      00007B000000C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED6007B000000FFFFFF007B000000C6CE
      D600000000000000000000000000C6CED6007B000000FFFFFF007B000000C6CE
      D600000000000000000000000000C6CED600C6DEC600429C420063B5630073BD
      730063B563005AAD5A008CC68C00FFFFFF00D6EFD6004AA54A0042A54200D6EF
      D600E7F7E7005AAD5A00218C2100A5CEA500FFFFFF009CCE9C00219421002994
      290029942900298C290000630000A5C6A500CECEFF006373FF008494F700949C
      FF008C9CFF007B94FF00BDD6FF00FFFFFF00D6E7F7008C9CFF006B7BFF00526B
      FF00425AFF00526BFF006B84FF00B5BDFF00FFFFFF00CED6F700526BFF004A5A
      FF005263FF00425AFF001839D600ADB5E7000000000000000000FFFFFF000000
      0000000000000000000000000000C6CED60000000000FFFFFF00C6CED600FFFF
      FF00C6CED600FFFFFF00C6CED60000000000FFFFFF000000000000000000FFFF
      FF0000000000000000000000000000000000C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED6000000FF000000FF000000FF000000FF000000FF00C6CE
      D600C6CED600C6CED600C6CED600C6CED6007B7B0000FFFFFF00FFFFFF00FFFF
      FF007B7B00007B7B00007B7B00007B7B0000C6DEC60042A542006BB56B0073BD
      73006BB56B006BB56B00FFFFFF00DEEFDE0052AD520042A542004AA54A00F7FF
      F700FFFFFF0063B5630029942900218C2100A5CEA500FFFFFF0073BD7300188C
      1800319C3100298C290000630000A5C6A500CED6FF00637BFF0094A5F7009CAD
      FF0094A5FF008C9CF7007B94FF00B5C6F700FFFFF700FFFFFF00E7E7FF00D6DE
      FF00D6DEFF00DEDEFF00F7F7FF00FFFFFF00BDC6FF005A6BFF005263FF005263
      FF005263FF00425AFF001839D600ADB5E700C6CED60000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000007B0000007B000000000000000000
      000000FF000000000000000000000000000000FF000000000000000000007B7B
      7B00FFFFFF00C6CED6007B0000007B000000C6CED600C6CED60000000000C6CE
      D6007B7B7B00000000000000000000FFFF0000FFFF0000000000000000007B7B
      7B00C6CED60000000000C6CED600C6CED600C6CED600000000007B7B7B007B7B
      7B00000000007B7B7B00C6CED600C6CED600C6DEC6004AA54A007BBD7B007BC6
      7B0073BD730073BD730094CE94006BB56B0052A5520052AD520052A55200EFF7
      EF00FFFFFF006BB56B00319C3100399C3900319C310073BD7300429C42002994
      290031943100298C290000630000A5C6A500CED6FF007384FF009CADF7009CAD
      FF00A5B5F7009CADFF008C9CFF008494F7008C9CF700ADBDFF00DEE7FF00E7EF
      FF00E7EFFF00E7EFF700BDCEFF007B8CFF006373FF006373FF005A6BFF005A6B
      FF005263FF00425AFF001839D600ADB5E700FFFF0000FFFF0000FFFF0000FFFF
      0000FFFF0000FFFF000000000000000000007B7B7B00C6CED600C6CED6000000
      00000000000000000000FFFF00000000000000000000000000007B7B000000FF
      FF00C6CED60000FFFF00007B7B00000000007B7B7B007B7B0000FFFF0000FFFF
      0000000000007B7B0000C6CED60000FFFF00C6CED60000FFFF00C6CED6007B7B
      0000FFFF0000FFFF0000000000007B7B00007B7B7B00C6CED600C6CED60000FF
      FF00C6CED60000FFFF007B007B007B007B00C6DEC60052AD520084CE84008CD6
      8C007BC67B0073BD730063B5630063B5630063B563005AAD5A005AAD5A00FFFF
      FF00FFFFFF007BBD7B00429C42004AA54A004AA54A00319C3100399C3900399C
      3900319C3100298C290000630000A5C6A500CED6FF007B8CFF00A5B5F700ADBD
      F700A5B5F7009CADFF009CADFF008C9CFF008494F7007B8CFF007B8CFF00738C
      FF007384FF006B7BFF006B7BFF007384FF007384FF006B7BFF006B7BFF005A6B
      FF005263FF004A63FF001831C600ADB5E700C6CED600C6CED60000000000FF00
      FF00FF00FF00FF00FF00FFFFFF0000000000C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED6007B0000007B000000C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED6007B0000007B000000C6CED600C6CE
      D600C6CED600C6CED600C6CED600C6CED600C6E7C6005AAD5A008CCE8C00A5D6
      A50094D694007BBD7B007BBD7B0073BD730063B5630063B5630063B56300ADD6
      AD00B5DEB50073B573005AAD5A0052AD520052AD520052A552004AA54A00399C
      3900319C3100298C290000630000A5C6A500000000007384FF009CADF700ADBD
      F700A5ADFF0094A5F7008CA5FF008C9CFF008C9CF7008C9CFF008494FF007B94
      FF008494FF007B8CFF007B8CFF007B8CFF007384FF006B7BFF00637BFF006373
      FF005263FF00425AEF001831C600B5B5DE00FFFFFF00FFFFFF00FFFFFF000000
      0000FFFFFF0000000000C6CED600C6CED600C6CED600C6CED600FFFFFF00C6CE
      D600FFFFFF00C6CED600FFFFFF0000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF0000000000FFFFFF0000000000C6CED600C6CED600C6CED600C6CED600C6CE
      D600C6CED600C6CED600000000000000FF000000FF000000FF0000000000C6CE
      D600C6CED600C6CED600C6CED600C6CED6007B7B00007B7B00007B7B00007B7B
      00007B7B00007B7B00007B7B00007B7B0000CEDEBD006BBD6B007BC67B00A5DE
      A50094D694007BC67B007BBD7B0073BD73006BB56B006BB56B006BB56B005AAD
      5A004AA54A005AAD5A0063AD63005AAD5A005AAD5A0052A552004AA54A00429C
      4200319C3100298C2900006300009CBD9C0000000000BDDEFF00738CFF007384
      FF006B7BFF00637BFF00526BFF005A6BFF005A6BFF005263FF005263FF004A63
      FF004A5AFF004A63FF004A5AFF00425AFF00425AFF004252FF003952FF00394A
      FF002942FF002139EF008CBDEF0000000000C6CED60000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00000000007B0000007B000000000000000000
      00000000000000000000000000000000000000000000000000007B7B7B00FFFF
      FF00C6CED600FFFFFF007B0000007B000000C6CED600C6CED60000000000C6CE
      D6000000000000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF000000
      0000C6CED60000000000C6CED600C6CED600C6CED60000000000C6CED600C6CE
      D60000000000000000007B7B7B007B7B7B003131310084B5840063BD630052A5
      52004AA54A00429C4200319C3100319C3100319C310031943100319431003194
      310031943100299429002994290021942100188C180021942100108C10001084
      1000007B0000087B08006BAD6B0039393900000000000000000000000000BDC6
      FF00BDC6FF00BDC6FF00BDC6FF00BDC6FF00BDC6FF00BDC6FF00BDC6FF00BDC6
      FF00BDC6FF00BDC6FF00BDC6FF00BDC6FF00BDC6FF00BDC6FF00B5BDFF00B5BD
      FF00B5BDFF00BDBDEF00000000000000000000000000FFFF0000FFFF0000FFFF
      0000FFFF000000000000007B7B00000000007B7B7B00C6CED60000FFFF000000
      0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF00000000000000FFFF00C6CE
      D60000FFFF00C6CED600007B7B0000000000000000007B7B0000FFFF0000FFFF
      0000000000007B7B000000FFFF00C6CED600000000000000000000FFFF007B7B
      0000FFFF0000FFFF0000000000007B7B00007B7B7B00C6CED60000FFFF00C6CE
      D60000FFFF007B007B0000FFFF007B007B000000000018181800A5BDA500B5D6
      B500B5D6B500B5D6B500B5D6B500B5D6B500B5D6B500B5D6B500B5D6B500B5D6
      B500B5D6B500ADD6AD00ADD6AD00ADD6AD00ADD6AD00ADD6AD00ADD6AD00A5D6
      A500A5CEA500B5D6AD0029312900FFFFFF000000000000000000000000000000
      000000000000000000000000000000000000948C8C00948C8C00948C8C00948C
      8C00948C8C00948C8C00948C8C00948C8C000000000000000000000000000000
      00000000000000000000000000000000000000000000000000008C8C8C009C9C
      9C00525252006363630063636300636363006363630063636300636363006363
      6300636363006363630063636300636363006363630063636300636363005252
      5200B5B5B5006363630000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000009C0000009C0000009C000008
      A5000008A50000009C0000009C0000009C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000B5B5AD00B5CE
      B500BDCEBD00BDCEBD00BDCEBD00BDCEBD00BDCEBD00BDCEBD00BDCEBD00B5CE
      B500BDCEBD00BDCEBD00BDCEBD00B5CEB500B5CEB500B5CEB500BDCEBD00B5CE
      B500BDCEBD00C6DEBD0000000000000000000000000000000000000000000000
      000000000000000000008C8C8C00948C8C00BDBDBD00D6D6D600D6D6D600CECE
      CE00CECECE00D6CECE00D6CECE00BDB5B500948C8C00948C8C00000000000000
      00000000000000000000000000000000000000000000000000005A5A52004A4A
      4A00080808000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000808
      08004A4A4A009C9C9C0073737300000000000000000000000000000000000000
      0000000000000000000000009C000008A5000018B5000029C6000031C6000031
      C6000031C6000031C6000029C6000018B5000008A50000009C00000000000000
      000000000000000000000000000000000000000000006B846B00428442000063
      0000086B0800086B0800106B1000106B1000106B1000106B1000106B1000086B
      0800106B1000086B0800086B0800006B0000006B0000006B0000006B0000006B
      00000063000018731800639C6300000000000000000000000000000000000000
      0000948C8C00948C8C00BDB5B500E7E7E700CECECE00ADADAD00948C8C008C84
      7B008C847B008C8C8400A59C9C00C6BDBD00DECECE00B5ADAD00948C8C00948C
      8C000000000000000000000000000000000000000000000000004A4A4A002121
      21001010100073737B006363630063635A0084848C008C8C9C0084848C008C8C
      94008C8C94008C8C94008C8C9C0094949C0094949C009C9CA50094949C000000
      080018181800B5B5B50094949400000000000000000000000000000000000000
      000000009C0000009C000021BD000031C6000031C6000031C6000031C6000031
      C6000031C6000031C6000031C6000031C6000031C6000021BD0000009C000000
      9C0000000000000000000000000000000000ADBDA5003994390000630000107B
      1000187B18002184210021842100218421002184210021842100188418000884
      080008840800108C100010941000088C0800088C0800088C0800088C0800008C
      000000840000006300000873080094B59400000000000000000000000000948C
      8C00948C8C00EFEFEF00DEDEDE00949494008C8C7B00ADAD9400CEC6AD00BDBD
      BD00A5ADBD00CEC6B500B5AD94008C8473008C7B7B00CEBDBD00E7CECE00948C
      8C00948C8C0000000000000000000000000000000000000000004A4A4A001818
      21004A4A3900FFFFD6005252520031395200949C7300FFFFB500FFFFE700FFFF
      CE00FFFFD600FFFFD600FFFFDE00FFFFDE00FFFFD600FFFFE700FFFFDE001818
      100021212100ADADAD0084848400000000000000000000000000000000000000
      9C000010A5000029C6000031C6000031C6000031C6000031C6000031C6000031
      C6000031C6000031C6000031C6000031C6000031C6000031C6000029C6000010
      A50000009C00000000000000000000000000BDE7BD00007B0000188C1800188C
      1800218C21002994290031943100299429002194210029942900219421004AAD
      4A0052AD520029A52900189C180010A5100010A5100008A50800089C0800009C
      000000940000088C0800005A0000A5CEA5000000000000000000948C8C00948C
      8C00F7F7F700D6D6D60084847B00ADAD9400F7F7DE00FFFFF700FFFFF700ADB5
      F7005273F700FFFFFF00FFFFFF00FFFFEF00BDB5A5006B635A00BDA5A500F7D6
      D600948C8C00948C8C00000000000000000031313100313131007B7B73002121
      290042422900CECE94000000000029100000211800007B843100EFEFBD00F7FF
      C600EFEFBD00F7F7BD00EFEFB500F7F7BD00F7F7BD00FFFFC600FFFFC6001818
      100021212100ADADAD008484840000000000000000000000000000009C000010
      AD000031D6000031CE000031CE000031C6000031C6000031C6000031C6000031
      C6000031C6000031C6000031C6000031C6000031C6000031C6000031C6000031
      C6000010A50000009C000000000000000000B5DEB500088C0800188C18002194
      210029942900319C3100319C3100399C3900399C3900319C310031A53100FFFF
      FF00FFFFFF005ABD5A0010AD100021AD210018B5180008B5080008B5080000A5
      0000009C000000940000006300009CBD9C000000000000000000948C8C00F7F7
      F700D6D6D6004A7B4A0052944A00FFFFF700FFEFD600F7D6B500F7CE9C00EFBD
      9400EFBD9400F7CEA500FFE7CE00FFFFF700FFFFFF00DEDECE007B736300BDA5
      A500EFCECE00948C8C0000000000000000007B7B7B0073737B007B848C002929
      29000008080031394A0000000000E79C0800634200000000210084848400E7E7
      D600EFEFE700E7E7E700E7E7DE00F7F7EF00FFFFF700FFFFFF00FFFFFF001818
      180018182100ADADAD008484840000000000000000000000000000009C000031
      D6000031DE000031D6000031D6000031CE000031C6000031C6000031C6000031
      C6000031C6000031C6000031C6000031C6000031C6000031C6000031C6000031
      C6000029C60000009C000000000000000000BDDEBD0010841000219421002994
      2900319C3100399C39004AA54A00399C3900399C390039A5390031A53100EFF7
      EF00FFFFFF005ABD5A0018AD180021AD210018A5180021B5210008B5080008B5
      080000A500000094000000630000A5C69C0000000000948C8C00C6C6C600F7F7
      F7006B84630008841800088418008CB57300F7DEAD00F7D6A500F7CE9C00F7C6
      8C00F7BD8400EFBD8400F7CE9C00FFEFC600FFFFEF00FFFFFF00DEDECE006B63
      5A00DEBDBD00BDADAD00948C8C00000000000000000000000000000000000000
      0000000000000000000000000000DE9C4200FFBD18005A310000000000009494
      1000FFFFB500FFFFB500FFFFAD00FFFFAD00FFFFAD00FFFFB500FFFFB5001818
      100021212100B5B5AD0084848400000000000000000000009C000021CE000031
      E7000031DE000031DE000029D6001039D6004A6BDE000029C6000031C6000031
      C6000031C6000031C6000029C600395AD6001842CE000029C6000031C6000031
      C6000031C6000021BD0000009C0000000000BDDEBD00108C1000299C2900399C
      3900399C390052A55200FFFFFF00B5D6B500319C3100399C390042AD4200EFF7
      EF00FFFFFF005ABD5A0021AD210010AD100063C66300FFFFFF005ACE5A0000AD
      000008AD0800089C0800006300009CC69C0000000000948C8C00FFFFFF0094A5
      9400088418004AD673005AE78C00088418009CBD7B00FFF7C600FFEFBD00FFDE
      B500F7D6A500F7C69400F7CE9400F7DEAD00FFE7BD00FFF7E700FFFFFF00B5AD
      94008C737300F7CECE00948C8C000000000000000000945A0000C67B0000AD73
      0000B5730000B5730000B5730000F7AD3900FFC65200EFA518006B4200001010
      000084848400F7F7EF00FFFFFF00FFFFF700FFFFF700FFFFFF00E7E7E7001010
      100021212100ADADAD008484840000000000000000000008AD000031EF000031
      EF000031E7000031E7001039DE00B5C6F700FFFFFF007B94E7000029C6000029
      C6000031C6000021BD005A7BD600FFFFFF00CED6F7002142CE000031C6000031
      C6000031C6000031C6000008A50000000000BDDEBD00188C180029942900399C
      39004AA54A0042A54200B5D6B500FFFFFF00ADD6AD00319C310042AD4200F7FF
      F700FFFFFF0063C6630010AD100063C66300FFFFFF00CEEFCE0021B5210008B5
      080008A5080010941000006300009CC69C00948C8C00CECECE00C6DEC6000884
      180039C65A0052E784005AE78C0052D67B0008841800B5D69C00FFFFD600FFF7
      CE00FFEFBD00F7D6AD00F7CE9C00F7CE9400F7CE9C00F7D6A500FFF7EF00FFF7
      E7007B736300DEBDBD00CEB5B500948C8C0000000000F7C66B00FFEF5A00FFC6
      3100FFCE3900FFD63900FFCE3900FFBD4200EFA54A00FFDE4A00C68C29000000
      000052520000EFEFAD00FFFFCE00F7F7BD00FFFFC600FFFFCE00F7F7BD001818
      100021212100ADADAD00848484000000000000009C000021CE000031F7000031
      F7000031EF000031E700214AE700EFF7FF00FFFFFF00FFFFFF007B94E7000029
      CE000021C6005A7BD600FFFFFF00FFFFFF00FFFFFF004263D6000031C6000031
      C6000031C6000031C6000018B50000009C00BDDEBD00218C2100399C3900429C
      42004AA54A004AA54A00429C4200ADD6AD00FFFFFF00ADD6AD003194310052BD
      520052B5520029A5290063BD6300FFFFFF00CEEFCE0018AD180008AD080018B5
      180008B50800109C100000630000A5C6A500948C8C00FFFFFF000884180042D6
      6B0042D66B004AD6730052DE7B005AE78C004ACE730008841800D6EFBD00FFFF
      DE00FFFFDE00FFF7C600F7DEAD00F7C69400EFBD8C00EFBD8400F7D6B500FFFF
      FF00A5948C00A5948C00F7CECE00948C8C0000000000524A39006B5A29007352
      18007B5A2900734A18007B5A2900E7A54200FFD65200C6943900422921003939
      4200BDBD7B00F7F7CE00FFFFDE00FFFFD600F7F7CE00F7F7CE00F7F7CE001818
      100021212100ADADAD00848484000000000000009C000031EF000031FF000031
      F7000031F7000031EF000029E7004263EF00EFEFFF00FFFFFF00FFFFFF00738C
      E7005A73DE00FFFFFF00FFFFFF00FFFFFF006384DE000029C6000031C6000031
      C6000031C6000031C6000029C60000009C00BDDEBD0021942100429C42004AA5
      4A004AA54A004AA54A0052A5520042A54200ADD6AD0094C69400399C3900399C
      390031A5310029A5290052BD5200A5DEA50029AD290018A5180018AD180010AD
      1000109C10001894180000630000A5C6A500948C8C000884180029C64A0029C6
      4A0031C6520039CE630042D66B0052DE7B005AE78C0042BD630008841800D6DE
      B500CECEB500FFFFD600FFFFD600FFE7AD00FFCE9400F7BD8400F7C69400FFFF
      F700C6BDA5008C7B7B00F7CECE00948C8C003131310018181800101821000000
      0000000000000008180000000000EFAD3900D6B54A003118000018210000C6BD
      A500FFFFFF00FFFFEF00FFFFE700FFFFEF00F7F7E700EFEFDE00EFEFD6001010
      100021212100ADADAD00848484000000000000009C000031F7000839FF000031
      FF000031F7000031F7000031EF000029E7004263EF00EFEFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF006384DE000021BD000031C6000031C6000031
      C6000031C6000031C6000031C60000009C00BDE7BD00299C290042A542004AA5
      4A0052AD520052AD520052AD520052A55200399C3900399C3900429C420039A5
      390031AD310031AD310029A5290010A5100021AD210021AD210018AD180018A5
      1800189C1800189C180000630000A5C6A5000884180008841800088418000884
      180029BD420031C6520039CE630031B54A000884180008841800088418000884
      1800636B630073736B00A5A58C009C947B009C846B00CEA57B00F7C68C00ADB5
      F700A5ADBD008C7B6B00F7CECE00948C8C007B7B7B00847B7B00A5A59C003931
      3100312929008C8C940000000000CE9431004229180010181000CECE5200FFFF
      CE00FFFFB500FFFFB500FFFFB500FFFFB500F7F7AD00FFFFBD00FFFFB5001818
      100021212100ADADAD0084848400000000000008AD001042FF00184AFF000839
      FF000031FF000031FF000031F7000031EF000021E700395AEF00EFEFFF00FFFF
      FF00FFFFFF00FFFFFF005A7BDE000021C6000031C6000031C6000031C6000031
      C6000031C6000031C6000031C6000008A500BDDEBD00319C3100399C390073BD
      7300F7F7F700EFF7EF00EFF7EF00EFF7EF0063B5630042A5420042A54200399C
      39003194310031A5310029AD2900299C2900CEE7CE00EFF7EF00E7F7E700EFF7
      EF008CC68C000894080000630000A5C6A500948C8C00FFFFFF00739C6B00187B
      180018AD290029BD420031C65200189429009CC68400DEEFC600BDCEA5006373
      63007B84840029292900313131003131310031313100CEA57B00F7C694005273
      F7007B84BD0094847300F7CECE00948C8C000000000000000000525252002121
      210031313100ADADAD00000000000000000042424200B5B5B500F7F7F700FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00F7F7F700DEDEDE00EFEFEF00E7E7E7001010
      100021212100ADADAD0084848400000000000008AD00214AFF00426BFF00214A
      FF000031FF000031FF000031FF000031F7000029EF005273F700EFF7FF00FFFF
      FF00FFFFFF00FFFFFF00738CE7000029CE000031CE000031C6000031C6000031
      C6000031C6000031C6000031C6000008A500BDE7BD00299C290042A542007BBD
      7B00FFFFFF00FFFFFF00FFFFFF00FFFFFF0063B5630042A5420042A54200399C
      3900319C310031A5310031A5310021A52100EFF7EF00FFFFFF00FFFFFF00FFFF
      FF009CCE9C001094100000630000A5C6A500948C8C00FFFFFF00C6C6C6004A8C
      42000884180018B5310029BD4200108C2100CEE7C600FFFFDE00FFFFDE00BDBD
      A500848473003131310073736B00EFEFCE00EFDEAD00EFC69400F7C69400FFF7
      EF00BDBDA50094848400F7CECE00948C8C000000000000000000525252001818
      21004A4A2900FFFFBD0073736B00424A0000BDC66300FFFFC600FFFFB500FFFF
      B500FFFFB500FFFFB500FFFFB500FFFFB500F7F7AD00FFFFBD00FFFFB5001818
      100021212100ADADAD00848484000000000000009C002952FF006384FF003963
      FF000039FF000031FF000031FF000029FF005A7BFF00FFFFFF00FFFFFF00F7F7
      FF00EFF7FF00FFFFFF00FFFFFF007B94EF000029CE000031CE000031C6000031
      C6000031C6000031C6000031C60000009C00BDDEBD00319C310052A552005AAD
      5A007BBD7B007BBD7B007BBD7B0073BD7300429C4200399C3900429C4200399C
      3900319C3100319C3100299C2900109410004AAD4A004AB54A0042AD420052AD
      520039A53900218C210000630000A5C6A500948C8C00FFF7FF00DEDEDE00739C
      63000884180010AD210018B53100108C1800ADD6B500FFFFF700FFFFDE00FFFF
      DE00FFFFE700BDBDA500313131007B7B6B00FFEFBD00FFD69C00F7D6AD00FFFF
      EF00ADA59400AD949400F7CECE00948C8C000000000000000000525252002121
      290029292100D6D6CE00ADADE700ADAD9400E7E7C600EFEFE700EFEFD600FFFF
      EF00FFFFE700F7F7D600F7F7D600FFFFDE00FFFFDE00FFFFE700FFFFDE001818
      100021212100ADADAD00848484000000000000009C00214AF7007394FF006B8C
      FF001842FF000031FF000031FF005A7BFF00FFFFFF00FFFFFF00FFFFFF005A7B
      F700395AEF00EFEFFF00FFFFFF00FFFFFF007B94EF000031D6000031CE000031
      CE000031C6000031C6000029C60000009C00C6DEC600399C390052AD52005AAD
      5A005AAD5A004AA54A0052A55200399C39007BBD7B006BB56B00399C3900399C
      390031943100299C290042A5420063B56300108C100018941800109410001894
      1800189418002994290000630000A5C6A500948C8C00CECECE00FFF7FF009CA5
      94000884180008A5180010AD2100109418005AA56300FFFFFF00FFFFFF00FFFF
      E700FFFFDE00FFFFE700C6C6AD00293131006B635A00EFCE9C00FFEFCE00FFF7
      DE008C847B00DEBDBD00CEB5B500948C8C000000000000000000525252002121
      290031311800E7E7CE00B5B5FF00EFEFDE00F7F7C600EFEFC600F7F7CE00FFFF
      DE00E7E7EF0073737B004A4A52004242520042424A0042425200424252000000
      080029292900ADADAD00848484000000000000009C001029D6006B8CFF009CAD
      FF00426BFF000839FF00214AFF00FFFFFF00FFFFFF00FFFFFF006384FF000029
      F7000021EF004263EF00EFEFFF00FFFFFF00FFFFFF004263E7000031D6000031
      CE000031CE000031C6000018B50000009C00C6DEC600399C390063B5630063B5
      63006BB56B0063B563004AA54A008CC68C00FFFFFF00C6DEC60029942900399C
      3900319C3100218C210073BD7300FFFFFF009CCE9C001094100029942900219C
      2100299C2900298C290000630000A5C6A50000000000948C8C00FFFFFF00CECE
      CE004A8C42000894100008A5180008A5180008841800CEE7CE00FFFFFF00FFFF
      FF00FFFFF700FFFFE700FFFFE700D6CEB50031313100736B6300FFFFEF00BDBD
      A50094848400F7CECE00948C8C00000000000000000000000000525252001818
      290039391800EFEFCE00ADADFF00E7E7BD00F7F7B500F7F7BD00FFFFBD00FFFF
      CE00C6C6C6000000000018181800393931003131310039393100292929000000
      000031313100ADADAD008484840000000000000000000010B500426BFF00ADBD
      FF008CA5FF00295AFF000831FF0094A5FF00F7F7FF006384FF000029FF000031
      FF000031F7000029EF004263EF00E7EFFF00ADBDF7001039DE000031DE000031
      D6000031CE000031CE000008A50000000000C6DEC600429C420063B5630073BD
      730063B563005AAD5A008CC68C00FFFFFF00D6EFD6004AA54A0042A54200D6EF
      D600E7F7E7005AAD5A00218C2100A5CEA500FFFFFF009CCE9C00219421002994
      290029942900298C290000630000A5C6A50000000000948C8C00C6C6C600EFF7
      F7009CAD9400107B100008A5180008AD18000894180008841800B5D6B500FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFEF00CECEB500CECEBD00EFEFCE008484
      7B00DEBDBD00BDADAD00948C8C00000000000000000000000000525252002121
      290029292100CECED600B5B5FF00CECED600E7E7D600E7E7E700EFEFEF00FFFF
      FF00CECECE0000000000B5B5B500FFFFFF00FFFFFF00FFFFFF00DEDEDE001010
      100018181800B5B5B5008C8C8C00000000000000000000009C001839E7007B94
      FF00BDCEFF008CA5FF002952FF000031FF002152FF000031FF000031FF000031
      FF000031FF000031F7000029F700184AEF000839E7000031E7000031DE000031
      DE000031D6000021BD0000009C0000000000C6DEC60042A542006BB56B0073BD
      73006BB56B006BB56B00FFFFFF00DEEFDE0052AD520042A542004AA54A00F7FF
      F700FFFFFF0063B5630029942900218C2100A5CEA500FFFFFF0073BD7300188C
      1800319C3100298C290000630000A5C6A5000000000000000000948C8C00F7F7
      F700DEDEDE0073946B00087B0800089C180008AD1800089C180008841800429C
      4A008CBD8C00B5D6BD00D6E7D600DEEFD600E7F7D600F7F7D60094948C00C6AD
      AD00EFCECE00948C8C0000000000000000000000000000000000525252001818
      290042421800FFFFCE00B5B5FF00EFEFBD00FFFFA500FFFFB500FFFFAD00FFFF
      BD00CECECE00000000009C9C9C00FFFFFF00EFEFEF00C6C6C6007B7B7B000000
      000029292900ADADAD00848484000000000000000000000000000008A5002952
      F70094ADFF00CED6FF0094ADFF00426BFF001042FF000031FF000031FF000031
      FF000031FF000031FF000031F7000031F7000031EF000031EF000031E7000031
      DE000031D60000009C000000000000000000C6DEC6004AA54A007BBD7B007BC6
      7B0073BD730073BD730094CE94006BB56B0052A5520052AD520052A55200EFF7
      EF00FFFFFF006BB56B00319C3100399C3900319C310073BD7300429C42002994
      290031943100298C290000630000A5C6A5000000000000000000948C8C00948C
      8C00EFF7F700D6D6DE00849C7B000884180008841800089C180008A51800109C
      1800108C1800088418000884180008841800639C52009C9C9400BDADAD00EFCE
      CE00948C8C00948C8C0000000000000000000000000000000000525252002121
      290029291800C6C6CE00ADADFF00C6C6CE00DEDECE00E7E7DE00DEDEDE00E7E7
      E700CECECE0000000000A5A5A500FFFFFF00BDBDBD0073737300000000002929
      2900B5B5B500737373000000000000000000000000000000000000009C000010
      BD003963FF0094ADFF00CEDEFF00B5C6FF007B94FF00426BFF002152FF001042
      FF001039FF001039FF001042FF00184AFF001842F7000839EF000031EF000031
      DE000010AD0000009C000000000000000000C6DEC60052AD520084CE84008CD6
      8C007BC67B0073BD730063B5630063B5630063B563005AAD5A005AAD5A00FFFF
      FF00FFFFFF007BBD7B00429C42004AA54A004AA54A00319C3100399C3900399C
      3900319C3100298C290000630000A5C6A500000000000000000000000000948C
      8C00948C8C00EFEFEF00DEDEDE00ADB5AD007394630008841800088418000884
      1800088418000884180073A56B008CA58400A5A59C00D6C6C600E7CECE00948C
      8C00948C8C0000000000000000000000000000000000000000005A5A52002121
      290042422100FFFFEF00C6C6FF00FFFFDE00FFFFD600FFFFDE00FFFFD600FFFF
      E700E7E7E70000000800A5A59C00F7F7F700636363000808080029292900ADAD
      AD00737373000000000000000000000000000000000000000000000000000000
      9C000010BD00315AF700849CFF00C6CEFF00CED6FF00BDC6FF009CADFF007B94
      FF006B8CFF006384FF00637BFF005273FF00295AFF000839F7000031E7000010
      AD0000009C00000000000000000000000000C6E7C6005AAD5A008CCE8C00A5D6
      A50094D694007BBD7B007BBD7B0073BD730063B5630063B5630063B56300ADD6
      AD00B5DEB50073B573005AAD5A0052AD520052AD520052A552004AA54A00399C
      3900319C3100298C290000630000A5C6A5000000000000000000000000000000
      0000948C8C00948C8C00BDBDBD00E7E7E700D6D6D600BDBDBD00BDB5B500BDB5
      AD00BDB5AD00B5ADAD00B5B5AD00CEBDBD00DECECE00B5ADAD00948C8C00948C
      8C000000000000000000000000000000000000000000000000004A4A4A001818
      2100181800007B7B5A004A4A7300737352007B7B420073734200737342007373
      4A005A5A5A000000000031313100525252000808080031313100ADADAD007B7B
      7B00000000000000000000000000000000000000000000000000000000000000
      000000009C000008AD001842E7005273FF00849CFF00A5B5FF00ADBDFF00ADBD
      FF009CADFF00849CFF006384FF003963FF001042FF000029DE000000A5000000
      9C0000000000000000000000000000000000CEDEBD006BBD6B007BC67B00A5DE
      A50094D694007BC67B007BBD7B0073BD73006BB56B006BB56B006BB56B005AAD
      5A004AA54A005AAD5A0063AD63005AAD5A005AAD5A0052A552004AA54A00429C
      4200319C3100298C2900006300009CBD9C000000000000000000000000000000
      000000000000000000008C8C8C00948C8C00B5B5B500D6D6D600CECECE00CECE
      CE00C6C6C600CEC6C600CEC6C600B5B5B500948C8C00948C8C00000000000000
      00000000000000000000000000000000000000000000000000005A5A5A005A5A
      5A00080810000000000000000000000000000000080000000800000008000000
      0000000000001818180010101000000000003131310094949400848484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000009C000010B5001031DE002952F7003963FF004263
      FF003963FF002952FF001042F7000821D6000008AD0000009C00000000000000
      0000000000000000000000000000000000000000000084B5840063BD630052A5
      52004AA54A00429C4200319C3100319C3100319C310031943100319431003194
      310031943100299429002994290021942100188C180021942100108C10001084
      1000007B0000087B08006BAD6B00000000000000000000000000000000000000
      000000000000000000000000000000000000948C8C00948C8C00948C8C00948C
      8C00948C8C00948C8C00948C8C00948C8C000000000000000000000000000000
      00000000000000000000000000000000000000000000000000008C8C8C00ADAD
      AD005A5A5A007373730073737300737373007373730073737300737373007373
      7300737373006B6B6B00737373006363630094949400A5A5A500000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000009C0000009C000000A5000008
      B5000008B5000000A50000009C0000009C000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000A5BDA500B5D6
      B500B5D6B500B5D6B500B5D6B500B5D6B500B5D6B500B5D6B500B5D6B500B5D6
      B500B5D6B500ADD6AD00ADD6AD00ADD6AD00ADD6AD00ADD6AD00ADD6AD00A5D6
      A500A5CEA500B5D6AD000000000000000000424D3E000000000000003E000000
      2800000060000000480000000100010000000000600300000000000000000000
      000000000000000000000000FFFFFF00CE0F800CFFFFFFFFFFFFFFFF01180000
      F7649CFFFFFF000000000000FFFFFFFFFFFFFFFF000000000000000000000000
      000000000000000000000000FFFFFFFFFFFFFFFF000000000100180000000000
      E40C00000000FFFFFFFFFFFF2100000000000000000000000000000000000000
      0000000000000000FFFF0000000000000000000096099209CE0F0118FFFFFFFF
      FFFFFFFF00000000A04771000000000000000000000000000000000000000000
      0000000000000000000000000000000020011010FFFFFFFF00000000176F3F03
      000000007F54E2330000000000000000FFFFFFFF000000000000000000000000
      000000000000000000000000FFFFFFFF00000000000000000000000000000000
      00000000000000000000FFFF00000000E0000300000000000000000080000100
      000000000000000080000100000000000000000000000000CE0F800CFFFF0000
      000000FF0118000027679CFF0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FFFF00000000000000000000
      0100180000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000096099209
      CE0F011800000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000332001101000000000
      00000000176F3F03000000008000000000000000000000008000010000000000
      00000000E00003000000000000000000FF00FFC00003FF00FFC00003FC003FC0
      0001FC003F800001F0000FC00001F0000F000000E00007C00001E00007000000
      C00003000001C00003000000C00003000001C000030000008000010000018000
      0100000080000100000180000100000000000000000100000000000000000000
      0001000000000000000000000001000000000000000000000001000000000000
      000000C00001000000000000000000C00001000000000000000000C000010000
      00000000000000C00001000000000000800001C00001800001000000800001C0
      0001800001000000C00003C00001C00003000000C00003C00003C00003000000
      E00007C00007E00007000000F0000FC0000FF0000F000000FC003FC0001FFC00
      3F800001FF00FFC0003FFF00FFC0000300000000000000000000000000000000
      000000000000}
  end
  object ControlActionList: TActionList
    Images = ImageList32x32
    Left = 248
    Top = 120
    object ModifyTimeCmd: TAction
      Caption = 'Modificar tiempo'
      Hint = 'Modificar tiempo'
      ImageIndex = 0
      OnExecute = ModifyTimeCmdExecute
      OnUpdate = ModifyTimeCmdUpdate
    end
    object SendMessageCmd: TAction
      Caption = 'Enviar mensaje'
      Hint = 'Enviar mensaje'
      ImageIndex = 1
      OnExecute = SendMessageCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object StopLockCmd: TAction
      Caption = 'Detener y cobrar'
      Hint = 'Deter y bloquear'
      ImageIndex = 2
      OnExecute = StopLockCmdExecute
      OnUpdate = ModifyTimeCmdUpdate
    end
    object RestartCmd: TAction
      Caption = 'Reiniciar'
      Hint = 'Reiniciar'
      ImageIndex = 3
      OnExecute = RestartCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object PowerOffCmd: TAction
      Caption = 'Apagar'
      Hint = 'Apagar'
      ImageIndex = 4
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
      OnExecute = ShowTimerCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object HideTimerCmd: TAction
      Caption = 'Ocultar reloj'
      OnExecute = HideTimerCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
    object GetVersionCmd: TAction
      Caption = 'Versi'#243'n del cliente'
      OnExecute = GetVersionCmdExecute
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
      OnExecute = StartVNCCmdExecute
      OnUpdate = StartVNCCmdUpdate
    end
    object PowerOnCmd: TAction
      Caption = 'Encender (WOL)'
      OnExecute = PowerOnCmdExecute
      OnUpdate = UpdateClientCommandAction
    end
  end
  object ListViewPopupMenu: TPopupMenu
    Images = ImageList1
    OnPopup = ListViewPopupMenuPopup
    Left = 312
    Top = 120
    object Modificartiempo1: TMenuItem
      Action = ModifyTimeCmd
      ImageIndex = -2
    end
    object Enviarmensaje1: TMenuItem
      Action = SendMessageCmd
      ImageIndex = -2
    end
    object Detenerybloquear1: TMenuItem
      Action = StopLockCmd
      ImageIndex = -2
    end
    object Pausar1: TMenuItem
      Action = PauseUnpauseClientCmd
    end
    object Sincronisar1: TMenuItem
      Action = SyncClientCmd
    end
    object N8: TMenuItem
      Caption = '-'
    end
    object Mostrarreloj1: TMenuItem
      Action = ShowTimerCmd
    end
    object Ocultarreloj1: TMenuItem
      Action = HideTimerCmd
    end
    object N5: TMenuItem
      Caption = '-'
    end
    object omarpantalla1: TMenuItem
      Action = GetScreenCmd
    end
    object Congelarpantalla1: TMenuItem
      Action = FreezyScreenCmd
    end
    object Descongelarpantall1: TMenuItem
      Action = UnFreezyScreenCmd
    end
    object Controlarcliente1: TMenuItem
      Action = StartVNCCmd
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
      end
    end
    object N11: TMenuItem
      Caption = '-'
    end
    object EncenderWOL1: TMenuItem
      Action = PowerOnCmd
    end
    object Reiniciar1: TMenuItem
      Action = RestartCmd
      ImageIndex = 1
    end
    object Apagar1: TMenuItem
      Action = PowerOffCmd
      ImageIndex = 2
    end
    object N7: TMenuItem
      Caption = '-'
    end
    object Vertipodesistema1: TMenuItem
      Action = ShowSistemInfoCmd
      ImageIndex = 5
    end
    object Versindelcliente1: TMenuItem
      Action = GetVersionCmd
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
  object VentasDataSet: TDbf
    IndexDefs = <>
    OpenMode = omAutoCreate
    StoreDefs = True
    TableName = 'test.db'
    TableLevel = 7
    FieldDefs = <
      item
        Name = 'CANTIDAD'
        DataType = ftSmallint
      end
      item
        Name = 'DESCRIPCIO'
        DataType = ftString
        Size = 128
      end
      item
        Name = 'PRECIO'
        DataType = ftFloat
      end>
    AfterPost = DataSetChangeUpdateLabels
    AfterDelete = DataSetChangeUpdateLabels
    OnCalcFields = VentasDataSetCalcFields
    Left = 214
    Top = 152
    object VentasDataSetCANTIDAD: TSmallintField
      FieldName = 'CANTIDAD'
    end
    object VentasDataSetDESCRIPCIO: TStringField
      FieldName = 'DESCRIPCIO'
      Size = 128
    end
    object VentasDataSetPRECIO: TFloatField
      FieldName = 'PRECIO'
      currency = True
    end
    object VentasDataSetTotal: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Total'
      currency = True
      Calculated = True
    end
  end
  object AdDataSourceTmp: TDataSource
    DataSet = VentasDataSet
    Left = 248
    Top = 152
  end
  object TabControlPopupMenu: TPopupMenu
    Left = 281
    Top = 121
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
    Top = 118
    object Agregar1: TMenuItem
      Caption = 'Agregar'
      ImageIndex = 15
      OnClick = Agregar1Click
    end
    object Eliminar1: TMenuItem
      Caption = 'Eliminar'
      ImageIndex = 14
      OnClick = Eliminar1Click
    end
  end
  object PrintsDataSet: TDbf
    IndexDefs = <>
    OpenMode = omAutoCreate
    StoreDefs = True
    TableName = 'test.db'
    TableLevel = 7
    FieldDefs = <
      item
        Name = 'ID'
        DataType = ftInteger
      end
      item
        Name = 'FECHA'
        DataType = ftDateTime
      end
      item
        Name = 'Impresora'
        DataType = ftString
        Size = 128
      end
      item
        Name = 'DOCUMENTO'
        DataType = ftString
        Size = 128
      end
      item
        Name = 'Copias'
        DataType = ftSmallint
      end
      item
        Name = 'PAGINAS'
        DataType = ftInteger
      end
      item
        Name = 'PRECIO'
        DataType = ftFloat
        Precision = 8
      end>
    AfterPost = DataSetChangeUpdateLabels
    AfterDelete = DataSetChangeUpdateLabels
    OnCalcFields = PrintsDataSetCalcFields
    Left = 280
    Top = 152
    object PrintsDataSetID: TIntegerField
      FieldName = 'ID'
    end
    object PrintsDataSetFecha: TDateTimeField
      FieldName = 'Fecha'
    end
    object PrintsDataSetImpresora: TStringField
      FieldName = 'Impresora'
      Size = 128
    end
    object PrintsDataSetDOCUMENTO: TStringField
      FieldName = 'DOCUMENTO'
      Size = 128
    end
    object PrintsDataSetCopias: TSmallintField
      FieldName = 'Copias'
    end
    object PrintsDataSetPAGINAS: TIntegerField
      FieldName = 'PAGINAS'
    end
    object PrintsDataSetTotalPaginas: TSmallintField
      FieldKind = fkCalculated
      FieldName = 'TotalPaginas'
      Calculated = True
    end
    object PrintsDataSetPRECIO: TFloatField
      FieldName = 'PRECIO'
      currency = True
    end
    object PrintsDataSetTotal: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Total'
      currency = True
      Calculated = True
    end
  end
  object dsPrintsDataSet: TDataSource
    DataSet = PrintsDataSet
    Left = 312
    Top = 152
  end
  object ListViewImageList: TImageList
    Height = 32
    Width = 32
    Left = 348
    Top = 152
    Bitmap = {
      494C010104000900040020002000FFFFFFFFFF00FFFFFFFFFFFFFFFF424D3600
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
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000516BD0001737
      BA00193ABC001C3CBC001B3BBB001A3CBD00193BBF00153AC1001038C3000C35
      C4000831C200032EC300052CBC004862C2000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000085B785001070
      1000177517001B771B001B771B0019791900187A1800147E14000E800E000B7F
      0B00087D0800037D03000171010080B080000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFDFC00F6F4
      F40085888B0091909600A79C9B00BBAC9E00CCB8A000C5B0A300CCAEAB00DCB2
      B700BEA0A100A9A8A800FAFAFA00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FDFC
      FD00F0EDEE00DCD2D500BAA6AE009B808B008462700076515F00734E5D00734E
      5D0076526000896976009C828D00BAA6AE00DCD2D500F3EFF000173ED6002146
      D8002B4EDA002F52DB002E51DB002D52DC002951DD002450DF001D4CE0001547
      E1000E42E100073CE0000133D700052CBB00000000000000000000000000FDFC
      FD00F0EDEE00DCD2D500BAA6AE009B808B008462700076515F00734E5D00734E
      5D0076526000896976009C828D00BAA6AE00DCD2D500F3EFF00012831200208C
      20002B912B00309330002F942F002D962D002A9A2A00259E25001DA31D0016A4
      16000EA40E00069F06000291020001700100000000000000000000000000FDFC
      FD00F0EDEE00DCD2D500BAA6AE009B808B008462700076515F00734E5D00734E
      5D0076526000896976009C828D00BAA6AE00DCD2D500F3EFF000F1EFEE00C8CD
      D00085888B00B6AD9300FBEFB800F4EAC7006181EA00F2EFD400EDEFBE00A2A3
      8A00C5A3A400F2C1C500A5A4A400FAFAFA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EAEAEA00DCDCDC00DCDCDC00E9E9
      E900F9F9F9000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F6F3F400D4C8
      CD00A489910090686F009D777A00AE8A8C00B9989800B8969600B8949400B792
      9200A2777900966A6F00875D6500815C680089697600AF99A3001D44DE002F52
      E1003F5FE4005976E8004969E6003A5FE500365EE5002F5CE7002658E8002C5E
      EA003766EC001149E800053AE000022CC2000000000000000000F6F3F400D4C8
      CD00A489910090686F009D777A00AE8A8C00B9989800B8969600B8949400B792
      9200A2777900966A6F00875D6500815C680089697600AF99A3001A8D1A002D96
      2D00389C38003E9F3E003D9F3D003AA13A00A3D6A3000000000025AF25001DB1
      1D0014B214000BAD0B00059F0500037A03000000000000000000F6F3F400D4C8
      CD00A489910090686F009D777A00AE8A8C00B9989800B8969600B8949400B792
      9200A2777900966A6F00875D6500815C680089697600AF99A3009BA0A9009492
      9000E9D7A800FFFFD100FFFBD400FDEBD000A1A3DA00FFF6EB0000000000FFFF
      FE00CDD0AD00B49E9600F0C0C400C5C5C5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000BABABA00838383007B7B7B009D9D
      9D00CECECE00E2E2E200E6E6E600E7E7E700EAEAEA00EFEFEF00F6F6F6000000
      00000000000000000000000000000000000000000000F5F2F300BCA5AB00A27A
      7E00C4AEAE00D7CFCF00DBD4D400DAD1D100D9CECE00D8CACA00D7C6C600D6C0
      C000D5BBBB00D3B6B600CBA8A800B487870092656A007F5A6600254BE0003A5C
      E300607BE800E7EBFC00B7C4F5004A6CE7003D64E7003662E8003564EA00ACC0
      F700E0E8FC003263EC000A3FE1000630C30000000000F5F2F300BCA5AB00A27A
      7E00C4AEAE00D7CFCF00DBD4D400DAD1D100D9CECE00D8CACA00D7C6C600D6C0
      C000D5BBBB00D3B6B600CBA8A800B487870092656A007F5A660023912300399C
      390044A2440049A4490046A5460043A6430000000000000000000000000022B5
      220019B619000FB10F0009A30900067F060000000000F5F2F300BCA5AB00A27A
      7E00C4AEAE00D7CFCF00DBD4D400DAD1D100D9CECE00D8CACA00D7C6C600D6C0
      C000D5BBBB00D3B6B600CBA8A800B487870092656A007F5A6600ABA9AC00E7D1
      A500FFFDC700FFEFC300FFE2AE00FFDFA500FFE49F00FFD79E00FFE1B900FFFC
      F90000000000CDCEAB00CDA8AA00B29899000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FDE7C200F8CC9E00AA8972006160
      6000787878008B8B8B0093939300999999009F9F9F00ABABAB00BDBDBD00F2F2
      F200FEFEFE00000000000000000000000000FCFAFB00C0A5A900BFA5A500DDDC
      DC00DDDCDC00DDDCDC00DCDADA00DCD7D700DAD3D300D9CFCF00D8CACA00BE9B
      9B00A8818100AF838300C19B9B00D1ADAD00CDA4A400AC7C7D002E52E1004363
      E4005874E700BCC7F50000000000B5C3F5003F67E7003863E800ADC0F6000000
      0000A7BCF7002457EA001044E1000B35C300FCFAFB00C0A5A900BFA5A500DDDC
      DC00DDDCDC00DDDCDC00DCDADA00DCD7D700DAD3D300D9CFCF00D8CACA00BE9B
      9B00A8818100AF838300C19B9B00D1ADAD00CDA4A400AC7C7D002D962D0043A0
      43004CA54C0050A750004DA74D0047A7470041AA410000000000000000000000
      00001BB31B0015AF150010A310000C810C00FCFAFB00C0A5A900BFA5A500DDDC
      DC00DDDCDC00DDDCDC00DCDADA00DCD7D700DAD3D300D9CFCF00D8CACA00BE9B
      9B00A8818100AF838300C19B9B00D1ADAD00CDA4A400AC7C7D00B9AC9800FFFF
      C400FFF2BE00FFEDB900FFEEBA00FFEBB800FFE8B400FFE3AE00FFD89F00FFD4
      9F00FFFFFD00FFFFF8009A998500D8AFB4000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EBCAAB00FFE5BD00FBD8AE00D7B1
      8F00BE9C7F00B4947A00AF8F7700A5887300967F6F00827369006E6C6B00C1C1
      C100F2F2F200000000000000000000000000E1D2D300C3A9A900E0E0E000E4E4
      E400E5E5E500E5E5E500E2E2E200DEDDDD00DCD8D800DAD3D300CEB8B800CBB1
      B100C4C1C1009E9292009E7F7F00A87C7C00CDA5A500CFA3A3003759E2004B69
      E500526FE7005975E800BAC5F500FAFBFE00B4C4F600B4C3F600F8FAFE00A0B6
      F5002758E900194DE7001848E0001239C300E1D2D300C3A9A900E0E0E000E4E4
      E400E5E5E500E5E5E500E2E2E200DEDDDD00DCD8D800DAD3D300CEB8B800CBB1
      B100C4C1C1009E9292009E7F7F00A87C7C00CDA5A500CFA3A300369A36004CA5
      4C0053A8530054A954004FA84F004AA74A0042A8420039AA3900000000000000
      0000000000001AAC1A0019A2190013821300E1D2D300C3A9A900E0E0E000E4E4
      E400E5E5E500E5E5E500E2E2E200DEDDDD00DCD8D800DAD3D300CEB8B800CBB1
      B100C4C1C1009E9292009E7F7F00A87C7C00CDA5A500CFA3A300E1CEA200FFFF
      CB00FFFDC500FFFBC700FFFAC600FFFEC800FFFEC500FFF1BC00FFEEB900FFDF
      A300FFEAC80000000000E3DDAB00CCADAD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F9F2EE00E6C9B100EDD6B800F8DD
      B800FBDBB400FDDBB300FEDCB200FFDCB200FFDEB300FAD2A500CAA07F008787
      8700E1E1E100000000000000000000000000C4A0A000DDDADA00E6E6E600EBEB
      EB00EEEEEE00EDEDED00E9E9E900E3E3E300DDDCDC00DBD6D600C5A7A700DAC6
      C600C1B1B100A58E8E00A68C8C00A7888800C59D9D00CFA4A4004060E400536F
      E7005771E7005470E7004F6CE600B9C5F5000000000000000000ADBEF5002453
      E6001F4FE6001D4DE5001E4BDF00183DC200C4A0A000DDDADA00E6E6E600EBEB
      EB00EEEEEE00EDEDED00E9E9E900E3E3E300DDDCDC00DBD6D600C5A7A700DAC6
      C600C1B1B100A58E8E00A68C8C00A7888800C59D9D00CFA4A400409F400054A9
      5400000000000000000000000000000000000000000000000000000000000000
      00000000000000000000209E200019811900C4A0A000DDDADA00E6E6E600EBEB
      EB00EEEEEE00EDEDED00E9E9E900E3E3E300DDDCDC00DBD6D600C5A7A700DAC6
      C600C1B1B100A58E8E00A68C8C00A7888800C59D9D00CFA4A400F9E1AF00FEFF
      D800FFFFD800FFFFD000FFFFD500E6E3B5009B826900F2C49400FFE3AF00FBD6
      A100FFDAA400FFFFF800EFEAC400C5ABA7000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FCFC
      FC00F3F3F300EBEBEB00E8E8E800E8E8E800F4F4F400FCFCFC00FDFAF800F2E7
      DF00E7D4C800E1CCBE00DCC2B100DEC3AD00E5C5AA00EFD4B400FFE2B8007272
      7200D8D8D800000000000000000000000000CCB0B000E4E4E400EBEBEB00F2F2
      F200F5F5F500F4F4F400EFEFEF00E7E7E700E0E0E000DCD8D800BD969600E3D2
      D200B8999900AB878700AD858500AE848400C8A0A000CFA5A5004766E5005974
      E8005B74E8005670E7004F6CE600B9C5F5000000000000000000ADBEF5002551
      E400214EE400214DE400234DDE001D3FC100CCB0B000E4E4E400EBEBEB00F2F2
      F200F5F5F500F4F4F400EFEFEF00E7E7E700E0E0E000DCD8D800BD969600E3D2
      D200B8999900AB878700AD858500AE848400C8A0A000CFA5A50046A246005BAC
      5B00000000000000000000000000000000000000000000000000000000000000
      00000000000000000000269A26001E801E00CCB0B000E4E4E400EBEBEB00F2F2
      F200F5F5F500F4F4F400EFEFEF00E7E7E700E0E0E000DCD8D800BD969600E3D2
      D200B8999900AB878700AD858500AE848400C8A0A000CFA5A5009FB3C100A3D5
      FF0000000000FFFFD900FFFFE2008181730044495A002E2B2D0047423C003C39
      3700E3BE8800E2E2F2001649FC00AB9CA8000000000000000000000000000000
      000000000000000000000000000000000000FCFCFC00F2F2F200E4E4E400D2D2
      D200B7B7B700A2A2A200999999009A9A9A00BABABA00D4D4D400E7E7E700F0F0
      F000EAEAEA00D4D4D400CCCCCC00DEDEDE00EBEBEB00DDD5D000F2D9BA007777
      7700DBDBDB00000000000000000000000000D8BBBB00E3DFDF00EEEEEE00F6F6
      F600FCFCFC00F9F9F900F1F1F100EAEAEA00E1E1E100DAD4D400C1959500DDC3
      C300B1828200B2818100B3808000B57E7E00CDA6A600CFA6A600526EE600617B
      E8005F79E8005F77E800BBC5F500FAFBFE00B4C0F400B3C0F400F9FAFE00A8B9
      F4002C53E300254DE200294FDD002142C000D8BBBB00E3DFDF00EEEEEE00F6F6
      F600FCFCFC00F9F9F900F1F1F100EAEAEA00E1E1E100DAD4D400C1959500DDC3
      C300B1828200B2818100B3808000B57E7E00CDA6A600CFA6A60050A7500064B1
      640062AF62005AAB5A0052A6520049A24900409F4000379C3700000000000000
      000000000000279927002B972B00227F2200D8BBBB00E3DFDF00EEEEEE00F6F6
      F600FCFCFC00F9F9F900F1F1F100EAEAEA00E1E1E100DAD4D400C1959500DDC3
      C300B1828200B2818100B3808000B57E7E00CDA6A600CFA6A600E9D4BB00FBFF
      FF0000000000FFFFE700FFFFE600D1C8B0007A7C6F001E202500997F6600FFEF
      B700FFECB400FFFCE000DBD5C000B0A2A0000000000000000000000000000000
      000000000000FDFDFD00EDEDED00C6C5C400AB8C6400B26F2C00C3692800CE68
      3200C9694200CD684200CD684500CB664300AD542D0081432300684E3F008471
      6400D1AC8900E0AF8500B38A6D00836C5E00957E6E00E5D0B300FEEECD00D3D3
      D300F9F9F900000000000000000000000000FCF8F800D0B4B400EDEDED00F4F4
      F400EBD8D800F4EFEF00F0F0F000E9E9E900E1E1E100D1BDBD00CEA6A600D1AA
      AA00B87C7C00B97A7A00BB787800BC777700D1ABAB00CEA4A4005874E7006B85
      EA006F87EB00C2CBF60000000000B7C2F5004260E4003A5BE300AFBCF4000000
      0000ADBCF400385BE4002C50DC002343BF00FCF8F800D0B4B400EDEDED00F4F4
      F400EBD8D800F4EFEF00F0F0F000E9E9E900E1E1E100D1BDBD00CEA6A600D1AA
      AA00B87C7C00B97A7A00BB787800BC777700D1ABAB00CEA4A40054A954006DB6
      6D0069B469005FAD5F0055A855004DA34D00439F430000000000000000000000
      00002A972A002C982C002E952E00247F2400FCF8F800D0B4B400EDEDED00F4F4
      F400EBD8D800F4EFEF00F0F0F000E9E9E900E1E1E100D1BDBD00CEA6A600D1AA
      AA00B87C7C00B97A7A00BB787800BC777700D1ABAB00CEA4A400D3BEA9000000
      000000000000FFFFF900F5ECD800F4EAD900FFFFEB00C8CAA80020222500B38E
      6D00FFFAC800FFFFE400D6C99D009F9599000000000000000000000000000000
      000000000000EAEAEA00C2B29C00C9832C00D5702300C55F3F00C25B4000AF61
      4800A9614900C0593C00C25C3E00C5604400CE675400CF694F00C77D5500E7BE
      9400F8D7AB00E9BA8F00E6AF8200EBCCAB00FFFDE400FDF3D600BE9F8700F7F7
      F7000000000000000000000000000000000000000000F4EAEA00DAC0C000E2D2
      D200CA929200BF747400D1A0A000DCC8C800DFDEDE00CAA4A400D1A7A700C991
      9100BE757500C0737300C2717100C4707000CEA6A600C3949400617CE900768E
      EC008399EE00EBEEFC00C0C9F6005771E7004865E400405FE4004160E400B3C0
      F400E4E9FB004E6DE6002E51DC002443BF0000000000F4EAEA00DAC0C000E2D2
      D200CA929200BF747400D1A0A000DCC8C800DFDEDE00CAA4A400D1A7A700C991
      9100BE757500C0737300C2717100C4707000CEA6A600C39494005FAF5F007BBD
      7B0071B8710064B064005BAB5B0053A653000000000000000000000000003499
      3400319931003198310030943000247E240000000000F4EAEA00DAC0C000E2D2
      D200CA929200BF747400D1A0A000DCC8C800DFDEDE00CAA4A400D1A7A700C991
      9100BE757500C0737300C2717100C4707000CEA6A600C3949400C7B9AB00FFF5
      E5000000000000000000FCFAF600FFFEF200FFFFE200FFFFE100D1D2AA001516
      1D00A88C7200FFF6C000919089008F8E91000000000000000000000000000000
      000000000000CFB38600DB811C00BB562B00B04B2B00AC461F00AC4117008656
      28007F5B2C00A83E1300AA451700D8730F00CB6B2D00D1927200E5BA9300EEC7
      9D00F8D6AA00E5B68D00D79D7500ECD1B300F4E2C500BB95790076767500FCFC
      FC0000000000000000000000000000000000000000000000000000000000D5B0
      B100CB969600F2C69700E5C6C600D2999900C57F7F00C88E8E00CB8F8F00C677
      7700C66D6D00C76C6C00C96A6A00CA696900D6B6B600DFC9C9006E86EB00899E
      EE007E95ED008399EE006E86EA005C76E8005570E700506CE6004967E500526F
      E6005D78E8003E5FE3003153DC002141BE00000000000000000000000000D5B0
      B100CB969600F2C69700E5C6C600D2999900C57F7F00C88E8E00CB8F8F00C677
      7700C66D6D00C76C6C00C96A6A00CA696900D6B6B600DFC9C9006CB56C008DC6
      8D0081C0810070B7700068B2680061AE6100B4D9B400000000004DA54D004AA4
      4A0042A142003B9D3B00319531001F7B1F00000000000000000000000000D5B0
      B100CB969600F2C69700E5C6C600D2999900C57F7F00C88E8E00CB8F8F00C677
      7700C66D6D00C76C6C00C96A6A00CA696900D6B6B600DFC9C900E1D7D700D1B6
      9A00FFFAF20000000000000000000000000000000000FFFFEA00FFFFDC00C5C1
      9900BCA68100CCBD9F0093979C00909091000000000000000000000000000000
      0000F9F9F900E2881D00AF4A1D00A03B12009E3907009D380300A2360100794D
      0F004D632100963D0400A0340100C25C0100D6986200DBAB8600E4B89000ECC4
      9A00F8D5A700F1CFA700D9A78200DAA27C00E3AB8100CC9C77006C6B6900F8F8
      F80000000000000000000000000000000000000000000000000000000000D5B1
      B200C78F8F00FFA11000FFA82200FBC57700EFCDB300D9A8A800C97D7D00C66D
      6D00C9676700C8646400C5606000C56A6A00E1CCCC00DFC9C9007E94ED0097A9
      F000869AEE00758DEB006D86EA006780E900637DE800617BE9005C77E8005672
      E7004E6CE5004363E4003154DC002141BF00000000000000000000000000D5B1
      B200C78F8F00FFA11000FFA82200FBC57700EFCDB300D9A8A800C97D7D00C66D
      6D00C9676700C8646400C5606000C56A6A00E1CCCC00DFC9C90078BB78009DCF
      9D008CC68C007ABC7A0071B871006BB46B0066B2660063B063005EAE5E0057AB
      57004FA74F0042A14200309430001A781A00000000000000000000000000D5B1
      B200C78F8F00FFA11000FFA82200FBC57700EFCDB300D9A8A800C97D7D00C66D
      6D00C9676700C8646400C5606000C56A6A00E1CCCC00DFC9C900DCC6C700DCCC
      CD00D0B29E00FCEAD40000000000000000006EB7FF0000000000FFFFD600FFF8
      BA00BFB29B009A9DA300A9909000775361000000000000000000000000000000
      0000E9E3D900A7420F009B3605009F3A0100A33E0100A7420100B04301008150
      0500176910003D5F0C009F460200B0440100D19A7800DBAA8400E2B58C00EDC6
      9D00FCE5BE00FFF4D000FCEAC600F4D5AD00EFC69B00EABB8F0091847C00F9F9
      F90000000000000000000000000000000000000000000000000000000000D1A9
      A900D3947200FFA61C00FFA82000FFAA2300FFAB2500FCB54900F3C89600DEAF
      A700CF8A8A00C4686800BC5B5B00BB6B6B00E1CCCC00DBC0C00097A9F0007B91
      EC006A83EA005D79E8005672E7005370E6004F6CE6004C6AE6004968E5004363
      E4003E5FE4003457E200294DDA005A73D200000000000000000000000000D1A9
      A900D3947200FFA61C00FFA82000FFAA2300FFAB2500FCB54900F3C89600DEAF
      A700CF8A8A00C4686800BC5B5B00BB6B6B00E1CCCC00DBC0C000B2D8B20077BB
      770068B368005CAD5C0055A9550050A750004BA44B004CA54C0047A3470040A0
      40003C9E3C0032983200248C24008ABB8A00000000000000000000000000D1A9
      A900D3947200FFA61C00FFA82000FFAA2300FFAB2500FCB54900F3C89600DEAF
      A700CF8A8A00C4686800BC5B5B00BB6B6B00E1CCCC00DBC0C000D4ACAC00CDA1
      A200D9C0C100D2C6BA00C2B2A100D3C1AD00A1ABB100CDBEA700BEB39B00BAB1
      AA00B7B8BC00AC999900AF8E8E00734E5D00000000000000000000000000F9F9
      F900E3C084009A340100A7420100AC470100B04B0100B44F0100BA5001009F55
      0100066B0100016D0200545F0100AE490100C68E6C00DBA78100E8C29B00F6E3
      C300F4E0C000FCECC900FFF2CD00FFF3CB00FFEEC300E2BE9900C4B8B000FEFE
      FE00000000000000000000000000000000000000000000000000FCFAFB00CEA2
      A200D6946300FFAC2700FFAE2B00FFB02E00FFB13100FFB23300FFB23300FDB3
      3C00F4BA6C00E4B29200D2979700C9787800CE8B8B00CC939300D1A6A600D6B2
      B200DBBDBD00D9B9B900D8B6B600CEABAB00B08C8C00A3797900B18F8F00AB83
      83009E6F6F009B6A6A00A2767600734E5D000000000000000000FCFAFB00CEA2
      A200D6946300FFAC2700FFAE2B00FFB02E00FFB13100FFB23300FFB23300FDB3
      3C00F4BA6C00E4B29200D2979700C9787800CE8B8B00CC939300D1A6A600D6B2
      B200DBBDBD00D9B9B900D8B6B600CEABAB00B08C8C00A3797900B18F8F00AB83
      83009E6F6F009B6A6A00A2767600734E5D000000000000000000FCFAFB00CEA2
      A200D6946300FFAC2700FFAE2B00FFB02E00FFB13100FFB23300FFB23300FDB3
      3C00F4BA6C00E4B29200D2979700C9787800CE8B8B00CC939300D1A6A600D6B2
      B200DBBDBD00D9B9B900D8B6B600CEABAB00B08C8C00A3797900B18F8F00AB83
      83009E6F6F009B6A6A00A2767600734E5D00000000000000000000000000F0E8
      D900E0983A00AA450100B14C0100B6510100BA550100BF5A0100C85B01009663
      010006750100017401000173010069630100A3705200F0CCA800F7E5C700EAC8
      A500E7BC9200E8C19900F4D6B000F6DCB500B9997D00A9A09A00E7E7E7000000
      0000000000000000000000000000000000000000000000000000E6D8D900D6B1
      B100DA975700FFB23300FFB43700FFB63A00FFB73C00FFB83F00FFB83F00FFB8
      3F00FFB83F00FFB73C00FAB64A00E9B27C00D69A8A00CC7E7E00D28A8A00D8AA
      AA00DBBDBD00D9B9B900D8B6B600CFAAAA00B0868600BF8C8C00B9868600A97B
      7B00AF868600B0868600A1717100734E5D000000000000000000E6D8D900D6B1
      B100DA975700FFB23300FFB43700FFB63A00FFB73C00FFB83F00FFB83F00FFB8
      3F00FFB83F00FFB73C00FAB64A00E9B27C00D69A8A00CC7E7E00D28A8A00D8AA
      AA00DBBDBD00D9B9B900D8B6B600CFAAAA00B0868600BF8C8C00B9868600A97B
      7B00AF868600B0868600A1717100734E5D000000000000000000E6D8D900D6B1
      B100DA975700FFB23300FFB43700FFB63A00FFB73C00FFB83F00FFB83F00FFB8
      3F00FFB83F00FFB73C00FAB64A00E9B27C00D69A8A00CC7E7E00D28A8A00D8AA
      AA00DBBDBD00D9B9B900D8B6B600CFAAAA00B0868600BF8C8C00B9868600A97B
      7B00AF868600B0868600A1717100734E5D00000000000000000000000000F1DA
      AB00BC611700B44F0100BB560100C25D0100C7620100CF670100CB6A01002D7B
      010001800100017E0100017D01002F7A0100623B2800D1B09400E6BE9800F1C5
      9900F8D0A400F0C69F00DEB89500B27349006F503E0097979700E7E7E7000000
      0000000000000000000000000000000000000000000000000000D5BDBE00D3AF
      AF00ECA84C00FFB73E00FFBA4300FFBC4600FFBD4900FFBE4B00FFBF4C00FFBF
      4C00FFBE4B00FFBD4900FFBB4600FFB94200FFB73E00F0AE5A00DC9A7400CB69
      6900DBBDBD00D9B9B900D8B6B600CFA9A900AD808000BF8C8C00CC999900CC99
      9900BF8C8C00A8787800B1848400734E5D000000000000000000D5BDBE00D3AF
      AF00ECA84C00FFB73E00FFBA4300FFBC4600FFBD4900FFBE4B00FFBF4C00FFBF
      4C00FFBE4B00FFBD4900FFBB4600FFB94200FFB73E00F0AE5A00DC9A7400CB69
      6900DBBDBD00D9B9B900D8B6B600CFA9A900AD808000BF8C8C00CC999900CC99
      9900BF8C8C00A8787800B1848400734E5D000000000000000000D5BDBE00D3AF
      AF00ECA84C00FFB73E00FFBA4300FFBC4600FFBD4900FFBE4B00FFBF4C00FFBF
      4C00FFBE4B00FFBD4900FFBB4600FFB94200FFB73E00F0AE5A00DC9A7400CB69
      6900DBBDBD00D9B9B900D8B6B600CFA9A900AD808000BF8C8C00CC999900CC99
      9900BF8C8C00A8787800B1848400734E5D00000000000000000000000000EBC7
      8A00AE4A0200BD580100C5600100CD680100D26D0100DB710100D77401001F85
      010001880100018601002A810100937B0100190501002B0701004D281B006D47
      3600A37B5F00B39B710075744200815D310085471E0085858500DFDFDF000000
      0000000000000000000000000000000000000000000000000000CFB4B400CBA6
      A600F5B34C00FFBD4900FFBF4E00FFC15200FFC35500FFC45700FFC55900FFC5
      5900FFC45600FFC35500FFC15200FFBF4E00FFBD4900FFBA4300FFB73D00CA69
      6900DBBDBD00D9B9B900D8B6B600CFA8A800AA797900BF8C8C00CC999900CC99
      9900CC999900B3818100B2818100734E5D000000000000000000CFB4B400CBA6
      A600F5B34C00FFBD4900FFBF4E00FFC15200FFC35500FFC45700FFC55900FFC5
      5900FFC45600FFC35500FFC15200FFBF4E00FFBD4900FFBA4300FFB73D00CA69
      6900DBBDBD00D9B9B900D8B6B600CFA8A800AA797900BF8C8C00CC999900CC99
      9900CC999900B3818100B2818100734E5D000000000000000000CFB4B400CBA6
      A600F5B34C00FFBD4900FFBF4E00FFC15200FFC35500FFC45700FFC55900FFC5
      5900FFC45600FFC35500FFC15200FFBF4E00FFBD4900FFBA4300FFB73D00CA69
      6900DBBDBD00D9B9B900D8B6B600CFA8A800AA797900BF8C8C00CC999900CC99
      9900CC999900B3818100B2818100734E5D00000000000000000000000000E3B3
      6F00B34D0100C8630100D16C0100DA720100EA760100E87B0100A4830100528B
      01001F8F010064890100D1800100F07D0100884801001B3D010008290100080F
      01000F01010025410F00436A23006C663400924E1A007C7B7A00DADADA000000
      00000000000000000000000000000000000000000000FEFDFD00CBAEAE00C7A1
      9A00FFC04E00FFC35400FFC55A00FFC75E00FFC96100FFCA6200FFCB6500FFCB
      6500FFCA6200FFC96100FFC75D00FFC55900FFC25400FFBF4E00F8B24C00CC7B
      7B00DBBDBD00D9B9B900D8B6B600D0A7A700AB777700A6747400A6747400B986
      8600CC999900B3818100B37E7E00734E5D0000000000FEFDFD00CBAEAE00C7A1
      9A00FFC04E00FFC35400FFC55A00FFC75E00FFC96100FFCA6200FFCB6500FFCB
      6500FFCA6200FFC96100FFC75D00FFC55900FFC25400FFBF4E00F8B24C00CC7B
      7B00DBBDBD00D9B9B900D8B6B600D0A7A700AB777700A6747400A6747400B986
      8600CC999900B3818100B37E7E00734E5D0000000000FEFDFD00CBAEAE00C7A1
      9A00FFC04E00FFC35400FFC55A00FFC75E00FFC96100FFCA6200FFCB6500FFCB
      6500FFCA6200FFC96100FFC75D00FFC55900FFC25400FFBF4E00F8B24C00CC7B
      7B00DBBDBD00D9B9B900D8B6B600D0A7A700AB777700A6747400A6747400B986
      8600CC999900B3818100B37E7E00734E5D00000000000000000000000000E1A9
      6100BA510100D16D0100DF740100DB7C0100988903006F92050058960400A291
      05009D910300D98D0100F9880100EB850100C982010014860100017E01000172
      010001510100074D05002B6B1900586326009552170079757300D8D8D8000000
      00000000000000000000000000000000000000000000EFE9EA00D4B9B900CBA2
      8700FFC55800FFC85F00FFCB6500FFCD6A00FFCF6D00FFD06F00FFD06F00FFD0
      6F00FFD06F00FFCF6C00FFCD6900FFCB6400FFC85E00FFC45800F1AC5900CB81
      8100DBBDBD00D9B9B900D8B6B600D0A6A600AC757500BC898900B9868600AC7A
      7A009C6A6A00A9777700B57C7C00734E5D0000000000EFE9EA00D4B9B900CBA2
      8700FFC55800FFC85F00FFCB6500FFCD6A00FFCF6D00FFD06F00FFD06F00FFD0
      6F00FFD06F00FFCF6C00FFCD6900FFCB6400FFC85E00FFC45800F1AC5900CB81
      8100DBBDBD00D9B9B900D8B6B600D0A6A600AC757500BC898900B9868600AC7A
      7A009C6A6A00A9777700B57C7C00734E5D0000000000EFE9EA00D4B9B900CBA2
      8700FFC55800FFC85F00FFCB6500FFCD6A00FFCF6D00FFD06F00FFD06F00FFD0
      6F00FFD06F00FFCF6C00FFCD6900FFCB6400FFC85E00FFC45800F1AC5900CB81
      8100DBBDBD00D9B9B900D8B6B600D0A6A600AC757500BC898900B9868600AC7A
      7A009C6A6A00A9777700B57C7C00734E5D00000000000000000000000000E1AA
      6200C1580100E1740100C5810200379B0D000CA41600B4970700999D0E007AA3
      1400EC9C0800FE980300FB950100F68F0100E78401007B82010005830100017D
      010003770100146B010025640A0041651F00935515007E7A7600DADADA000000
      00000000000000000000000000000000000000000000D9CCCD00E2CBCB00CFA4
      7600FFCA6300FFCD6900FFD07000FFD37500FFD57900FFD67C00FFD77C00FFD7
      7C00FFD67B00FFD57800FFD37400FFD06F00FFCD6900FFC96200E5A06400CD8C
      8C00DBBDBD00D9B9B900D8B6B600D1A5A500AC737300B9868600A3717100A674
      7400BC898900AF7D7D00B6797900734E5D0000000000D9CCCD00E2CBCB00CFA4
      7600FFCA6300FFCD6900FFD07000FFD37500FFD57900FFD67C00FFD77C00FFD7
      7C00FFD67B00FFD57800FFD37400FFD06F00FFCD6900FFC96200E5A06400CD8C
      8C00DBBDBD00D9B9B900D8B6B600D1A5A500AC737300B9868600A3717100A674
      7400BC898900AF7D7D00B6797900734E5D0000000000D9CCCD00E2CBCB00CFA4
      7600FFCA6300FFCD6900FFD07000FFD37500FFD57900FFD67C00FFD77C00FFD7
      7C00FFD67B00FFD57800FFD37400FFD06F00FFCD6900FFC96200E5A06400CD8C
      8C00DBBDBD00D9B9B900D8B6B600D1A5A500AC737300B9868600A3717100A674
      7400BC898900AF7D7D00B6797900734E5D00000000000000000000000000E5B5
      6E00C9600100E27B01005A98100001AB210015AE2B002BB02F0023B23300B0B0
      2C00FFAE2A00FFAC2400FFA61700FE9B0700F58A0100E882010033840100287E
      01003E74010060650100465F010032641400905D160088858200DFDFDF000000
      00000000000000000000000000000000000000000000D0C0C100DFCBCB00D9AF
      7600FFCF6C00FFD27400FFD67A00FFD98000FFDB8400FFDC8700FFDD8800FFDD
      8800FFDC8600FFDB8300FFD87F00FFD57A00FFD27300FFCE6B00E19D6B00CF97
      9700DBBDBD00D9B9B900D8B6B600D0A1A100AD717100BF8C8C00CC999900C28F
      8F00B9868600B3818100B7767600734E5D0000000000D0C0C100DFCBCB00D9AF
      7600FFCF6C00FFD27400FFD67A00FFD98000FFDB8400FFDC8700FFDD8800FFDD
      8800FFDC8600FFDB8300FFD87F00FFD57A00FFD27300FFCE6B00E19D6B00CF97
      9700DBBDBD00D9B9B900D8B6B600D0A1A100AD717100BF8C8C00CC999900C28F
      8F00B9868600B3818100B7767600734E5D0000000000D0C0C100DFCBCB00D9AF
      7600FFCF6C00FFD27400FFD67A00FFD98000FFDB8400FFDC8700FFDD8800FFDD
      8800FFDC8600FFDB8300FFD87F00FFD57A00FFD27300FFCE6B00E19D6B00CF97
      9700DBBDBD00D9B9B900D8B6B600D0A1A100AD717100BF8C8C00CC999900C28F
      8F00B9868600B3818100B7767600734E5D00000000000000000000000000ECCA
      8B00D0690100A68B09000FAD270019B3350020B83F0020BD48001BBF4D004EC0
      4E00C6C35400FFC45600FFBC4500FFAE2900FA920100F0880100668701002483
      01001B7C010004750100016D01001A680B009D5F19009A999800E8E8E8000000
      00000000000000000000000000000000000000000000C8B8B800D4C0C000E9BE
      7500FFD37500FFD77D00FFDB8400FFDE8A00FFE18F00FFE29200FFE39400FFE3
      9400FFE29200FFE08F00FFDE8900FFDA8300FFD77C00FFD27400D48F7100D2A2
      A200DBBDBD00D9B9B900D8B6B600CD959500B4717100A8757500B9868600C996
      9600CC999900B3818100B9747400734E5D0000000000C8B8B800D4C0C000E9BE
      7500FFD37500FFD77D00FFDB8400FFDE8A00FFE18F00FFE29200FFE39400FFE3
      9400FFE29200FFE08F00FFDE8900FFDA8300FFD77C00FFD27400D48F7100D2A2
      A200DBBDBD00D9B9B900D8B6B600CD959500B4717100A8757500B9868600C996
      9600CC999900B3818100B9747400734E5D0000000000C8B8B800D4C0C000E9BE
      7500FFD37500FFD77D00FFDB8400FFDE8A00FFE18F00FFE29200FFE39400FFE3
      9400FFE29200FFE08F00FFDE8900FFDA8300FFD77C00FFD27400D48F7100D2A2
      A200DBBDBD00D9B9B900D8B6B600CD959500B4717100A8757500B9868600C996
      9600CC999900B3818100B9747400734E5D00000000000000000000000000F4E4
      B800D6720300AA900D0019B5380022BC47002AC3530031C85F0034CB65002ACB
      650051CE6A00F0D98000FFD17000FFC04E00FE9B0600FB8D0100758C0100018B
      010001820100017A010001700100266A0300A3682900B8B8B800F3F3F3000000
      000000000000000000000000000000000000F6F3F400CABBBB00C6B4B400FFD2
      7400FFD77D00FFDC8500FFE08D00FFE39500FFE69A00FFE89E00FFEAA100FFEA
      A100FFE89E00FFE69A00FFE39400FFDF8D00FFDB8400FFD77C00CF8B7500D5AD
      AD00DBBDBD00D9B9B900D8B6B600CE939300C5757500C5757500B56F6F00AA6E
      6E00AC7A7A00A9777700BA717100734E5D00F6F3F400CABBBB00C6B4B400FFD2
      7400FFD77D00FFDC8500FFE08D00FFE39500FFE69A00FFE89E00FFEAA100FFEA
      A100FFE89E00FFE69A00FFE39400FFDF8D00FFDB8400FFD77C00CF8B7500D5AD
      AD00DBBDBD00D9B9B900D8B6B600CE939300C5757500C5757500B56F6F00AA6E
      6E00AC7A7A00A9777700BA717100734E5D00F6F3F400CABBBB00C6B4B400FFD2
      7400FFD77D00FFDC8500FFE08D00FFE39500FFE69A00FFE89E00FFEAA100FFEA
      A100FFE89E00FFE69A00FFE39400FFDF8D00FFDB8400FFD77C00CF8B7500D5AD
      AD00DBBDBD00D9B9B900D8B6B600CE939300C5757500C5757500B56F6F00AA6E
      6E00AC7A7A00A9777700BA717100734E5D00000000000000000000000000FBF8
      DE00E895320047A92A001DBC47002CC5570036CD680046D3750071D981005CD8
      7E0042D474009DDF8A00FFE39200FFCE6A00FFA31400F49201003D9301006385
      010023820100167A010001720100556F0200A0805F00DBDBDB00FDFDFD000000
      000000000000000000000000000000000000E2DDDD00E0D5D500C3AEA300FFD6
      7A00FFDB8400FFE08D00FFE49700FFE89F00FFECA600FFEEAA00FFEFAD00FFEF
      AD00FFEEAA00FFEBA500FFE89E00FFE49600FFDF8C00FFDA8300BD767600D6B2
      B200DBBDBD00D9B9B900D8B6B600CF919100C7717100C7717100C7717100C771
      7100C4707000B66D6D00BC6E6E00734E5D00E2DDDD00E0D5D500C3AEA300FFD6
      7A00FFDB8400FFE08D00FFE49700FFE89F00FFECA600FFEEAA00FFEFAD00FFEF
      AD00FFEEAA00FFEBA500FFE89E00FFE49600FFDF8C00FFDA8300BD767600D6B2
      B200DBBDBD00D9B9B900D8B6B600CF919100C7717100C7717100C7717100C771
      7100C4707000B66D6D00BC6E6E00734E5D00E2DDDD00E0D5D500C3AEA300FFD6
      7A00FFDB8400FFE08D00FFE49700FFE89F00FFECA600FFEEAA00FFEFAD00FFEF
      AD00FFEEAA00FFEBA500FFE89E00FFE49600FFDF8C00FFDA8300BD767600D6B2
      B200DBBDBD00D9B9B900D8B6B600CF919100C7717100C7717100C7717100C771
      7100C4707000B66D6D00BC6E6E00734E5D000000000000000000000000000000
      0000FAFBE50015B63C002EC85E0044D5770061DE8900ADE59800DCF0AD00C2F5
      BF00CBF6D000FCFFDA00C3ECA5006ECF6B00C0AF2C0072A11400DF8B0300DF7F
      010054810100017E01005F7F0100B38D5E00DEDEDE00FCFCFC00000000000000
      000000000000000000000000000000000000C9C2C300F2ECEC00B8A28B00FFD9
      8000FFDE8A00FFE39500FFE89E00FFEDA800FFF1B000FFF4B600FFF5B900FFF5
      B800FFF4B500FFF0AF00FFECA700FFE89D00FFE39300FFDD8900BB787800E0C7
      C700E5CECE00ECDCDC00F3E9E900FDFBFB00F3E0E000DEA9A900D2868600C96E
      6E00C96E6E00C96E6E00BD6C6C0078546200C9C2C300F2ECEC00B8A28B00FFD9
      8000FFDE8A00FFE39500FFE89E00FFEDA800FFF1B000FFF4B600FFF5B900FFF5
      B800FFF4B500FFF0AF00FFECA700FFE89D00FFE39300FFDD8900BB787800E0C7
      C700E5CECE00ECDCDC00F3E9E900FDFBFB00F3E0E000DEA9A900D2868600C96E
      6E00C96E6E00C96E6E00BD6C6C0078546200C9C2C300F2ECEC00B8A28B00FFD9
      8000FFDE8A00FFE39500FFE89E00FFEDA800FFF1B000FFF4B600FFF5B900FFF5
      B800FFF4B500FFF0AF00FFECA700FFE89D00FFE39300FFDD8900BB787800E0C7
      C700E5CECE00ECDCDC00F3E9E900FDFBFB00F3E0E000DEA9A900D2868600C96E
      6E00C96E6E00C96E6E00BD6C6C00785462000000000000000000000000000000
      0000FFFFFE0043C2540030C5580069D06D0081DC850093ECA600B7F5B900EBFB
      C600A5F2B200F3F7BB009EE2910029CD68007AB02E00CC980700E5880200EB7D
      0100C57401004A820100C58E2F00CFCECD00F8F8F80000000000000000000000
      000000000000000000000000000000000000BCB8B800EFEAEA00BDA88B00E7C8
      8700FFE08F00FFE69A00FFEBA500FFF1AF00FFF5B900FFF9C000FFFBC400FFFB
      C400FFF9C000FFF5B800FFF0AE00FFEBA400FFE59900EDC78900BD808000F3E7
      E700F3E7E700F3E7E700F3E7E700F3E7E700F3E7E700F3E7E700F3E7E700EDD6
      D600E0AEAE00D4878700BE6969009B808B00BCB8B800EFEAEA00BDA88B00E7C8
      8700FFE08F00FFE69A00FFEBA500FFF1AF00FFF5B900FFF9C000FFFBC400FFFB
      C400FFF9C000FFF5B800FFF0AE00FFEBA400FFE59900EDC78900BD808000F3E7
      E700F3E7E700F3E7E700F3E7E700F3E7E700F3E7E700F3E7E700F3E7E700EDD6
      D600E0AEAE00D4878700BE6969009B808B00BCB8B800EFEAEA00BDA88B00E7C8
      8700FFE08F00FFE69A00FFEBA500FFF1AF00FFF5B900FFF9C000FFFBC400FFFB
      C400FFF9C000FFF5B800FFF0AE00FFEBA400FFE59900EDC78900BD808000F3E7
      E700F3E7E700F3E7E700F3E7E700F3E7E700F3E7E700F3E7E700F3E7E700EDD6
      D600E0AEAE00D4878700BE6969009B808B000000000000000000000000000000
      000000000000D9EDB30094B7430078C558009AD47600B1E39500E3E59700CBF3
      B400CFEEA900EDE89C0084DB830036CE6B0042B33400EF920300F1850100DE79
      0100DD790300E2942500D3CABE00F5F5F5000000000000000000000000000000
      000000000000000000000000000000000000B3B1B100EBE9E9009E9494009F93
      9300A1919100B4A09300C6B29800D8C6A300E9DDB200FFFDC900FFFFCC00FFFF
      CC00FFFDC900FFF8BF00FFF3B300FFEDA800FFE79D00E8C28B00C4909000E8D1
      D100E8D1D100E8D1D100E8D1D100E8D1D100E8D1D100E8D1D100E8D1D100E4CB
      CB00D7BABA00C8A6A600C8AAAB00F3EFF000B3B1B100EBE9E9009E9494009F93
      9300A1919100B4A09300C6B29800D8C6A300E9DDB200FFFDC900FFFFCC00FFFF
      CC00FFFDC900FFF8BF00FFF3B300FFEDA800FFE79D00E8C28B00C4909000E8D1
      D100E8D1D100E8D1D100E8D1D100E8D1D100E8D1D100E8D1D100E8D1D100E4CB
      CB00D7BABA00C8A6A600C8AAAB00F3EFF000B3B1B100EBE9E9009E9494009F93
      9300A1919100B4A09300C6B29800D8C6A300E9DDB200FFFDC900FFFFCC00FFFF
      CC00FFFDC900FFF8BF00FFF3B300FFEDA800FFE79D00E8C28B00C4909000E8D1
      D100E8D1D100E8D1D100E8D1D100E8D1D100E8D1D100E8D1D100E8D1D100E4CB
      CB00D7BABA00C8A6A600C8AAAB00F3EFF0000000000000000000000000000000
      000000000000FFFFF800EDF2C30086D57A008AC96000B5D27300B7E08E00B6E5
      9A00BEE08E007ADF8A004FD87D0035CC66002DB33500D78D0300EB7F0100E98B
      1000E3A44100D9D3CB00F6F6F600000000000000000000000000000000000000
      000000000000000000000000000000000000ADADAD00DFDEDE00F1EFEF00E4DE
      DE00D2C8C800C7BABA00B7A6A600A48E8E00A68D8D00A78B8B00B9A09600CAB5
      A200DACAAD00EADDB300FFF4B700FFEEAB00FFE89E00DAB08900C08C8C00DDBC
      BC00DDBCBC00DDBCBC00D2ADAD00CBA4A400D1B1B100CCADAE00CFB5B600E2D3
      D400F0E9E900FEFDFD000000000000000000ADADAD00DFDEDE00F1EFEF00E4DE
      DE00D2C8C800C7BABA00B7A6A600A48E8E00A68D8D00A78B8B00B9A09600CAB5
      A200DACAAD00EADDB300FFF4B700FFEEAB00FFE89E00DAB08900C08C8C00DDBC
      BC00DDBCBC00DDBCBC00D2ADAD00CBA4A400D1B1B100CCADAE00CFB5B600E2D3
      D400F0E9E900FEFDFD000000000000000000ADADAD00DFDEDE00F1EFEF00E4DE
      DE00D2C8C800C7BABA00B7A6A600A48E8E00A68D8D00A78B8B00B9A09600CAB5
      A200DACAAD00EADDB300FFF4B700FFEEAB00FFE89E00DAB08900C08C8C00DDBC
      BC00DDBCBC00DDBCBC00D2ADAD00CBA4A400D1B1B100CCADAE00CFB5B600E2D3
      D400F0E9E900FEFDFD0000000000000000000000000000000000000000000000
      00000000000000000000FFFFFA00FAF9D600D2E19100A4CE6B00BAC75D008FD7
      7E0073DD870059D77D0040CF6D0024C458001FAE2C00C8931100F4A12B00E0BB
      7D00E7E4DE00FAFAFA0000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FAFAFA00E0DEDE00CBC8C900BFBB
      BB00C5BEBE00C5BCBC00D6CACA00DFD2D200E8D9D900DDCACA00CAB3B300BEA1
      A100B6969600AC868600AD858500BE978A00CEA88C00C6988500B7858700C098
      9900D4BABB00DCC7C800EBE0E000FDFCFD000000000000000000000000000000
      000000000000000000000000000000000000FAFAFA00E0DEDE00CBC8C900BFBB
      BB00C5BEBE00C5BCBC00D6CACA00DFD2D200E8D9D900DDCACA00CAB3B300BEA1
      A100B6969600AC868600AD858500BE978A00CEA88C00C6988500B7858700C098
      9900D4BABB00DCC7C800EBE0E000FDFCFD000000000000000000000000000000
      000000000000000000000000000000000000FAFAFA00E0DEDE00CBC8C900BFBB
      BB00C5BEBE00C5BCBC00D6CACA00DFD2D200E8D9D900DDCACA00CAB3B300BEA1
      A100B6969600AC868600AD858500BE978A00CEA88C00C6988500B7858700C098
      9900D4BABB00DCC7C800EBE0E000FDFCFD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FEFEF000F7F1C800E8E19B00D2D6
      7D00A2D77B008FD27200CBBB46009DBF4F00BBBF6300E7CB8D00EDDEC400F6F6
      F600FEFEFE000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EEEBEB00E0DADA00CFC5C500CDBFBF00CBB9B900C9B2
      B200D5BDBD00E0C7C700DBBFBF00D0AFAF00C8A3A300B4858500A47D8200D8CE
      D200FDFCFD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EEEBEB00E0DADA00CFC5C500CDBFBF00CBB9B900C9B2
      B200D5BDBD00E0C7C700DBBFBF00D0AFAF00C8A3A300B4858500A47D8200D8CE
      D200FDFCFD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000EEEBEB00E0DADA00CFC5C500CDBFBF00CBB9B900C9B2
      B200D5BDBD00E0C7C700DBBFBF00D0AFAF00C8A3A300B4858500A47D8200D8CE
      D200FDFCFD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFD00FEFB
      EE00F9F0CF00F7E8BD00F6E3B700F3E2BE00F7F6F300FDFDFD00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F0EAEA00E2D8D800D3C1C100CDB3B300CEAFAF00B88F8F00E2D6D700FDFC
      FD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F0EAEA00E2D8D800D3C1C100CDB3B300CEAFAF00B88F8F00E2D6D700FDFC
      FD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F0EAEA00E2D8D800D3C1C100CDB3B300CEAFAF00B88F8F00E2D6D700FDFC
      FD00000000000000000000000000000000000000000000000000000000000000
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
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FFFFC000FFFFC000FFFFC001FFFFFFFF
      E0000000E0000000E0000000FFFF07FFC0000000C0000040C0000020FFFF001F
      80000000800000E080000008FFFF0007000002100000007000000000FFFF0007
      000000000000003800000004FFFF0007000000C000000FFC00000000FFE00007
      000000C000000FFC00000800FF000007000000000000003800000800F8000007
      000002100000007000001800F800000F80000000800000E080000C00F800000F
      E0000000E0000040E0000780F000000FE0000000E0000000E0000340F000000F
      E0000000E0000000E0000000E000000FC0000000C0000000C0000000E000001F
      C0000000C0000000C0000000E000001FC0000000C0000000C0000000E000001F
      C0000000C0000000C0000000E000001F800000008000000080000000E000001F
      800000008000000080000000E000001F800000008000000080000000E000001F
      800000008000000080000000E000001F800000008000000080000000E000001F
      000000000000000000000000E000001F000000000000000000000000F000003F
      000000000000000000000000F000007F000000000000000000000000F80000FF
      000000000000000000000000F80001FF000000030000000300000003FC0003FF
      000000FF000000FF000000FFFF0007FFFC0007FFFC0007FFFC0007FFFFC03FFF
      FFF00FFFFFF00FFFFFF00FFFFFFFFFFF}
  end
  object PopupMenu1: TPopupMenu
    Left = 380
    Top = 120
    object Detenerycobrar1: TMenuItem
      Action = StopLockCmd
    end
    object Anulartiempo1: TMenuItem
      Action = AnularClientCmd
    end
  end
end
