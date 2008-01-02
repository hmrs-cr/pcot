object ConfigForm: TConfigForm
  Left = 258
  Top = 200
  BorderStyle = bsDialog
  Caption = 'Configurac'#237'on'
  ClientHeight = 361
  ClientWidth = 479
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object PaintBox: TPaintBox
    Left = 160
    Top = 8
    Width = 313
    Height = 23
    OnPaint = PaintBoxPaint
  end
  object Label9: TLabel
    Left = 168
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
    Width = 145
    Height = 310
    HotTrack = True
    Indent = 19
    ReadOnly = True
    TabOrder = 0
    OnChange = TreeViewChange
  end
  object AceptarBtn: TButton
    Left = 312
    Top = 329
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    TabOrder = 1
    OnClick = AceptarBtnClick
  end
  object CancelarBtn: TButton
    Left = 398
    Top = 329
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 2
  end
  object Panel2: TPanel
    Left = 160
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
      ActivePage = TabSheet1
      Align = alClient
      MultiLine = True
      Style = tsButtons
      TabOrder = 0
      object TabSheet2: TTabSheet
        Caption = 'Cambiar clave'
        ImageIndex = 1
        TabVisible = False
        object GroupBox1: TGroupBox
          Left = 8
          Top = 8
          Width = 289
          Height = 121
          Caption = ' Clave administrador '
          TabOrder = 0
          object Label3: TLabel
            Left = 8
            Top = 24
            Width = 62
            Height = 13
            Caption = '&Clave actual:'
            FocusControl = ClaveActualEdit
          end
          object Label4: TLabel
            Left = 8
            Top = 56
            Width = 64
            Height = 13
            Caption = '&Nueva clave:'
            FocusControl = NuevaClaveEdit
          end
          object Label5: TLabel
            Left = 8
            Top = 88
            Width = 109
            Height = 13
            Caption = 'C&onfirmar nueva clave:'
            FocusControl = ConfirNuevaClaveEdit
          end
          object ClaveActualEdit: TEdit
            Left = 120
            Top = 24
            Width = 161
            Height = 21
            PasswordChar = '*'
            TabOrder = 0
          end
          object NuevaClaveEdit: TEdit
            Left = 120
            Top = 56
            Width = 161
            Height = 21
            PasswordChar = '*'
            TabOrder = 1
          end
          object ConfirNuevaClaveEdit: TEdit
            Left = 120
            Top = 84
            Width = 161
            Height = 21
            PasswordChar = '*'
            TabOrder = 2
          end
        end
        object GroupBox2: TGroupBox
          Left = 8
          Top = 144
          Width = 289
          Height = 121
          Caption = ' Clave desbloqueo '
          TabOrder = 1
          object Label6: TLabel
            Left = 8
            Top = 24
            Width = 62
            Height = 13
            Caption = '&Clave actual:'
            FocusControl = ClaveActualBlqEdit
          end
          object Label7: TLabel
            Left = 8
            Top = 56
            Width = 64
            Height = 13
            Caption = '&Nueva clave:'
            FocusControl = NuevaClaveBlqEdit
          end
          object Label8: TLabel
            Left = 8
            Top = 88
            Width = 109
            Height = 13
            Caption = 'C&onfirmar nueva clave:'
            FocusControl = ConfirNuevaClaveBlqEdit
          end
          object ClaveActualBlqEdit: TEdit
            Left = 120
            Top = 24
            Width = 161
            Height = 21
            PasswordChar = '*'
            TabOrder = 0
          end
          object NuevaClaveBlqEdit: TEdit
            Left = 120
            Top = 56
            Width = 161
            Height = 21
            PasswordChar = '*'
            TabOrder = 1
          end
          object ConfirNuevaClaveBlqEdit: TEdit
            Left = 120
            Top = 84
            Width = 161
            Height = 21
            PasswordChar = '*'
            TabOrder = 2
          end
        end
      end
      object TabSheet1: TTabSheet
        Caption = 'Servidor'
        TabVisible = False
        object Label1: TLabel
          Left = 8
          Top = 16
          Width = 105
          Height = 13
          Caption = '&Direcci'#243'n del servidor:'
          FocusControl = ServerHostEdit
        end
        object Label2: TLabel
          Left = 8
          Top = 48
          Width = 34
          Height = 13
          Caption = '&Puerto:'
          FocusControl = ServerPortEdit
        end
        object ServerHostEdit: TEdit
          Left = 128
          Top = 16
          Width = 145
          Height = 21
          TabOrder = 0
        end
        object ServerPortEdit: TEdit
          Left = 128
          Top = 48
          Width = 49
          Height = 21
          TabOrder = 1
          Text = '0'
        end
        object Button1: TButton
          Left = 128
          Top = 88
          Width = 75
          Height = 25
          Caption = 'Probar'
          TabOrder = 2
          OnClick = Button1Click
        end
      end
      object PrintMonitorTabSheet: TTabSheet
        Caption = 'Monitor de impresora'
        ImageIndex = 2
        TabVisible = False
        object Label10: TLabel
          Left = 8
          Top = 8
          Width = 289
          Height = 25
          AutoSize = False
          Caption = 'Seleccione las impresoras que desea sean monitoreadas:'
          WordWrap = True
        end
        object PrintersChkListBox: TCheckListBox
          Left = 8
          Top = 40
          Width = 289
          Height = 193
          ItemHeight = 13
          TabOrder = 0
        end
        object MAllPrnBtn: TButton
          Left = 8
          Top = 240
          Width = 75
          Height = 25
          Caption = 'Marcar todas'
          TabOrder = 1
          OnClick = MAllPrnBtnClick
        end
        object MNotPrnBtn: TButton
          Left = 88
          Top = 240
          Width = 89
          Height = 25
          Caption = 'Marcar ning'#250'na'
          TabOrder = 2
          OnClick = MAllPrnBtnClick
        end
      end
      object TabSheet3: TTabSheet
        Caption = 'Otros'
        ImageIndex = 3
        TabVisible = False
        object Label11: TLabel
          Left = 8
          Top = 96
          Width = 289
          Height = 73
          AutoSize = False
          Caption = 
            'En algunas ocasiones el cliente no se puede comunicar con el ser' +
            'vidor la primara vez que el cliente es iniciado. Para solucionar' +
            ' este problema el cliente intenta varias veces estables la comun' +
            'icaci'#243'n con el servidor. '#191'Cu'#225'ntas veces debe el cliente reintent' +
            'ar comunicarse con el servidor?'
          WordWrap = True
        end
        object StartChatChk: TCheckBox
          Left = 6
          Top = 48
          Width = 297
          Height = 41
          Caption = 
            'Permitir a los usuarios iniciar sesi'#243'n de chat con el administra' +
            'dor'
          TabOrder = 0
          WordWrap = True
        end
        object NoHaltChk: TCheckBox
          Left = 6
          Top = 8
          Width = 297
          Height = 41
          Caption = 
            'Impedir que los usuarios apaguen la estaci'#243'n. De esta manera la ' +
            'estaci'#243'n solo podr'#225' ser apagada desde el servidor'
          TabOrder = 1
          WordWrap = True
        end
        object Edit1: TEdit
          Left = 8
          Top = 168
          Width = 49
          Height = 21
          ReadOnly = True
          TabOrder = 2
          Text = '0'
        end
        object RetryTimeOutUpDown: TUpDown
          Left = 57
          Top = 168
          Width = 15
          Height = 21
          Associate = Edit1
          TabOrder = 3
        end
      end
    end
  end
end
