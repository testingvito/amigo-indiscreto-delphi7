object Form1: TForm1
  Left = 729
  Top = 534
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Amigo Indiscreto - Sorteo v1.0 (TestingVito)'
  ClientHeight = 465
  ClientWidth = 650
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object lblTitulo: TLabel
    Left = 16
    Top = 12
    Width = 298
    Height = 23
    Caption = 'AMIGO INDISCRETO (M'#225'x. 20)'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -19
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblContador: TLabel
    Left = 16
    Top = 44
    Width = 114
    Height = 13
    Caption = 'Participantes: 0 / 20'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblFecha: TLabel
    Left = 290
    Top = 44
    Width = 99
    Height = 13
    Caption = 'Fecha del evento:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblNombre: TLabel
    Left = 16
    Top = 68
    Width = 118
    Height = 13
    Caption = 'Nombre del participante:'
  end
  object lblCafe: TLabel
    Left = 510
    Top = 46
    Width = 124
    Height = 13
    Cursor = crHandPoint
    Alignment = taRightJustify
    Caption = 'Inv'#237'tame un caf'#233' (PayPal)'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlue
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsUnderline]
    ParentFont = False
    OnClick = lblCafeClick
  end
  object dtpFechaEntrega: TDateTimePicker
    Left = 388
    Top = 40
    Width = 96
    Height = 21
    Date = 46369.000000000000000000
    Time = 46369.000000000000000000
    TabOrder = 9
  end
  object btnMute: TButton
    Left = 496
    Top = 12
    Width = 138
    Height = 28
    Caption = 'Silenciar M'#250'sica'
    TabOrder = 6
    OnClick = btnMuteClick
  end
  object edtNombre: TEdit
    Left = 16
    Top = 86
    Width = 175
    Height = 21
    MaxLength = 40
    TabOrder = 0
    OnKeyPress = edtNombreKeyPress
  end
  object btnAgregar: TButton
    Left = 198
    Top = 84
    Width = 75
    Height = 25
    Caption = 'Agregar'
    TabOrder = 1
    OnClick = btnAgregarClick
  end
  object lstParticipantes: TListBox
    Left = 16
    Top = 116
    Width = 257
    Height = 265
    ItemHeight = 13
    TabOrder = 2
  end
  object btnQuitar: TButton
    Left = 16
    Top = 388
    Width = 90
    Height = 26
    Caption = 'Quitar'
    TabOrder = 3
    OnClick = btnQuitarClick
  end
  object btnLimpiar: TButton
    Left = 110
    Top = 388
    Width = 76
    Height = 26
    Caption = 'Limpiar'
    TabOrder = 4
    OnClick = btnLimpiarClick
  end
  object btnImportarCSV: TButton
    Left = 190
    Top = 388
    Width = 83
    Height = 26
    Caption = 'Cargar CSV'
    TabOrder = 10
    OnClick = btnImportarCSVClick
  end
  object btnSortear: TButton
    Left = 16
    Top = 424
    Width = 257
    Height = 30
    Caption = 'REALIZAR SORTEO'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 5
    OnClick = btnSortearClick
  end
  object gridResultados: TStringGrid
    Left = 290
    Top = 86
    Width = 344
    Height = 328
    ColCount = 2
    DefaultColWidth = 168
    DefaultRowHeight = 20
    FixedCols = 0
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
    TabOrder = 7
  end
  object btnGuardarExcel: TButton
    Left = 290
    Top = 424
    Width = 344
    Height = 30
    Caption = 'Guardar Resultados en Excel (.xls)'
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clGreen
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 8
    OnClick = btnGuardarExcelClick
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = 'xls'
    Filter = 'Libro de Excel (*.xls)|*.xls|Archivo CSV (*.csv)|*.csv'
    Title = 'Guardar sorteo de Amigo Indiscreto'
    Left = 448
    Top = 8
  end
  object OpenDialog1: TOpenDialog
    DefaultExt = 'csv'
    Filter = 
      'Archivos CSV (*.csv)|*.csv|Archivos de texto (*.txt)|*.txt|Todos' +
      ' los archivos (*.*)|*.*'
    Title = 'Seleccionar archivo CSV con participantes'
    Left = 416
    Top = 8
  end
end
