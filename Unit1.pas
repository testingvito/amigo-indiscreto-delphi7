          unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, ComCtrls, ComObj, ShellAPI, uFMOD;

const
  URL_PAYPAL = 'https://www.paypal.com/paypalme/vcarreno1983';

type
  TForm1 = class(TForm)
    lblTitulo: TLabel;
    lblContador: TLabel;
    lblFecha: TLabel;
    lblNombre: TLabel;
    lblCafe: TLabel;
    dtpFechaEntrega: TDateTimePicker;
    btnMute: TButton;
    edtNombre: TEdit;
    btnAgregar: TButton;
    lstParticipantes: TListBox;
    btnQuitar: TButton;
    btnLimpiar: TButton;
    btnImportarCSV: TButton;
    btnSortear: TButton;
    gridResultados: TStringGrid;
    btnGuardarExcel: TButton;
    SaveDialog1: TSaveDialog;
    OpenDialog1: TOpenDialog;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnAgregarClick(Sender: TObject);
    procedure edtNombreKeyPress(Sender: TObject; var Key: Char);
    procedure btnQuitarClick(Sender: TObject);
    procedure btnLimpiarClick(Sender: TObject);
    procedure btnImportarCSVClick(Sender: TObject);
    procedure btnSortearClick(Sender: TObject);
    procedure btnGuardarExcelClick(Sender: TObject);
    procedure btnMuteClick(Sender: TObject);
    procedure lblCafeClick(Sender: TObject);
  private
    MusicaSilenciada: Boolean;
    procedure ActualizarContador;
    procedure IniciarMusicaChiptune;
    procedure DetenerMusicaChiptune;
    procedure GenerarArchivosIndividualesTXT(const CarpetaBase, FechaEventoStr: string);
  public
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}
{$R musica.res}

procedure TForm1.FormCreate(Sender: TObject);
begin
  Randomize;
  dtpFechaEntrega.Date := Date;
  gridResultados.Cells[0, 0] := 'Participante (Quien regala)';
  gridResultados.Cells[1, 0] := 'Amigo Indiscreto (Recibe)';
  ActualizarContador;

  MusicaSilenciada := False;
  IniciarMusicaChiptune;
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  DetenerMusicaChiptune;
end;

procedure TForm1.IniciarMusicaChiptune;
begin
  uFMOD_PlaySong(PChar('MUSICA_XM'), 0, XM_RESOURCE);
  btnMute.Caption := 'Silenciar Música';
end;

procedure TForm1.DetenerMusicaChiptune;
begin
  uFMOD_StopSong;
end;

procedure TForm1.btnMuteClick(Sender: TObject);
begin
  MusicaSilenciada := not MusicaSilenciada;
  if MusicaSilenciada then
  begin
    DetenerMusicaChiptune;
    btnMute.Caption := 'Activar Música';
  end
  else
  begin
    IniciarMusicaChiptune;
    btnMute.Caption := 'Silenciar Música';
  end;
end;

procedure TForm1.lblCafeClick(Sender: TObject);
begin
  ShellExecute(Handle, 'open', PChar(URL_PAYPAL), nil, nil, SW_SHOWNORMAL);
end;

procedure TForm1.ActualizarContador;
begin
  lblContador.Caption := Format('Participantes: %d / 20', [lstParticipantes.Items.Count]);
  btnAgregar.Enabled := lstParticipantes.Items.Count < 20;
  btnImportarCSV.Enabled := lstParticipantes.Items.Count < 20;
end;

procedure TForm1.btnAgregarClick(Sender: TObject);
var
  Nombre: string;
begin
  Nombre := Trim(edtNombre.Text);
  if Nombre = '' then
  begin
    ShowMessage('Ingresa un nombre válido.');
    edtNombre.SetFocus;
    Exit;
  end;

  if lstParticipantes.Items.Count >= 20 then
  begin
    ShowMessage('Ya alcanzaste el límite máximo de 20 participantes.');
    Exit;
  end;

  if lstParticipantes.Items.IndexOf(Nombre) <> -1 then
  begin
    ShowMessage('Ese participante ya está en la lista.');
    edtNombre.SelectAll;
    edtNombre.SetFocus;
    Exit;
  end;

  lstParticipantes.Items.Add(Nombre);
  edtNombre.Clear;
  edtNombre.SetFocus;
  ActualizarContador;
end;

procedure TForm1.edtNombreKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    btnAgregarClick(Sender);
  end;
end;

procedure TForm1.btnQuitarClick(Sender: TObject);
begin
  if lstParticipantes.ItemIndex <> -1 then
  begin
    lstParticipantes.Items.Delete(lstParticipantes.ItemIndex);
    ActualizarContador;
  end;
end;

procedure TForm1.btnLimpiarClick(Sender: TObject);
begin
  lstParticipantes.Clear;
  gridResultados.RowCount := 2;
  gridResultados.Cells[0, 1] := '';
  gridResultados.Cells[1, 1] := '';
  btnGuardarExcel.Enabled := False;
  ActualizarContador;
end;

procedure TForm1.btnImportarCSVClick(Sender: TObject);
var
  Lineas, Tokens: TStringList;
  i, j, Agregados, Omitidos: Integer;
  LineaActual, NombreLimpio: string;
begin
  if lstParticipantes.Items.Count >= 20 then
  begin
    ShowMessage('Ya alcanzaste el límite máximo de 20 participantes.');
    Exit;
  end;

  if not OpenDialog1.Execute then
    Exit;

  Lineas := TStringList.Create;
  Tokens := TStringList.Create;
  Agregados := 0;
  Omitidos := 0;
  try
    Lineas.LoadFromFile(OpenDialog1.FileName);

    for i := 0 to Lineas.Count - 1 do
    begin
      LineaActual := Trim(Lineas[i]);
      if LineaActual = '' then
        Continue;

      // Normaliza el separador de punto y coma a coma para admitir archivos exportados por Excel.
      LineaActual := StringReplace(LineaActual, ';', ',', [rfReplaceAll]);
      Tokens.Clear;
      ExtractStrings([','], [' ', '"', ''''], PChar(LineaActual), Tokens);

      for j := 0 to Tokens.Count - 1 do
      begin
        NombreLimpio := Trim(Tokens[j]);
        if NombreLimpio = '' then
          Continue;

        if lstParticipantes.Items.Count >= 20 then
        begin
          Inc(Omitidos);
          Continue;
        end;

        if lstParticipantes.Items.IndexOf(NombreLimpio) = -1 then
        begin
          lstParticipantes.Items.Add(NombreLimpio);
          Inc(Agregados);
        end
        else
          Inc(Omitidos);
      end;
    end;

    ActualizarContador;

    if Omitidos > 0 then
      ShowMessage(Format('Se importaron %d participante(s).' + sLineBreak +
        'Se omitieron %d (duplicados o por superar el límite de 20).', [Agregados, Omitidos]))
    else
      ShowMessage(Format('Se importaron %d participante(s) correctamente desde el CSV.', [Agregados]));
  finally
    Tokens.Free;
    Lineas.Free;
  end;
end;

procedure TForm1.btnSortearClick(Sender: TObject);
var
  Total, i, j, Temp: Integer;
  Indices: array[0..19] of Integer;
  Valido: Boolean;
begin
  Total := lstParticipantes.Items.Count;
  if Total < 2 then
  begin
    ShowMessage('Necesitas al menos 2 participantes para hacer el sorteo.');
    Exit;
  end;

  for i := 0 to Total - 1 do
    Indices[i] := i;

  repeat
    Valido := True;
    for i := Total - 1 downto 1 do
    begin
      j := Random(i + 1);
      Temp := Indices[i];
      Indices[i] := Indices[j];
      Indices[j] := Temp;
    end;

    for i := 0 to Total - 1 do
    begin
      if Indices[i] = i then
      begin
        Valido := False;
        Break;
      end;
    end;
  until Valido;

  gridResultados.RowCount := Total + 1;
  for i := 0 to Total - 1 do
  begin
    gridResultados.Cells[0, i + 1] := lstParticipantes.Items[i];
    gridResultados.Cells[1, i + 1] := lstParticipantes.Items[Indices[i]];
  end;

  btnGuardarExcel.Enabled := True;
  ShowMessage('¡Sorteo realizado con éxito!');
end;

procedure TForm1.GenerarArchivosIndividualesTXT(const CarpetaBase, FechaEventoStr: string);
var
  CarpetaTXT, QuienRegala, QuienRecibe, NombreArchivo: string;
  i: Integer;
  NotaTXT: TStringList;
begin
  CarpetaTXT := IncludeTrailingPathDelimiter(CarpetaBase) + 'Tarjetas_Participantes';
  ForceDirectories(CarpetaTXT);

  NotaTXT := TStringList.Create;
  try
    for i := 1 to gridResultados.RowCount - 1 do
    begin
      QuienRegala := gridResultados.Cells[0, i];
      QuienRecibe := gridResultados.Cells[1, i];

      NotaTXT.Clear;
      NotaTXT.Add('============================================');
      NotaTXT.Add('        SORTEO: AMIGO INDISCRETO');
      NotaTXT.Add('============================================');
      NotaTXT.Add('');
      NotaTXT.Add('Hola ' + QuienRegala + ',');
      NotaTXT.Add('');
      NotaTXT.Add('Tu Amigo Indiscreto asignado es:');
      NotaTXT.Add('>>>  ' + UpperCase(QuienRecibe) + '  <<<');
      NotaTXT.Add('');
      NotaTXT.Add('Fecha del intercambio / evento: ' + FechaEventoStr);
      NotaTXT.Add('¡Recuerda mantener el secreto hasta la entrega!');

      NombreArchivo := IncludeTrailingPathDelimiter(CarpetaTXT) +
        'Para_' + StringReplace(QuienRegala, ' ', '_', [rfReplaceAll]) + '.txt';
      NotaTXT.SaveToFile(NombreArchivo);
    end;
  finally
    NotaTXT.Free;
  end;
end;

procedure TForm1.btnGuardarExcelClick(Sender: TObject);
var
  ExcelApp, Workbook, Sheet: Variant;
  i: Integer;
  ArchivoCSV, CarpetaDestino, FechaEventoStr: string;
  ListaCSV: TStringList;
begin
  FechaEventoStr := FormatDateTime('dd-mm-yyyy', dtpFechaEntrega.Date);
  SaveDialog1.FileName := 'Maestro_AmigoIndiscreto_' + FormatDateTime('yyyymmdd', dtpFechaEntrega.Date);
  if not SaveDialog1.Execute then
    Exit;

  CarpetaDestino := ExtractFilePath(SaveDialog1.FileName);

  // Genera los archivos TXT individuales con la fecha seleccionada para el evento.
  GenerarArchivosIndividualesTXT(CarpetaDestino, FechaEventoStr);

  // Guarda la planilla maestra en Excel o crea un archivo CSV si Excel no estÃ¡ disponible.
  try
    ExcelApp := CreateOleObject('Excel.Application');
    ExcelApp.Visible := False;
    ExcelApp.DisplayAlerts := False;
    Workbook := ExcelApp.Workbooks.Add;
    Sheet := Workbook.Worksheets[1];

    Sheet.Cells[1, 1] := 'Participante (Quien regala)';
    Sheet.Cells[1, 2] := 'Amigo Indiscreto (Recibe)';
    Sheet.Cells[1, 3] := 'Fecha del Evento';
    Sheet.Range['A1:C1'].Font.Bold := True;

    for i := 1 to gridResultados.RowCount - 1 do
    begin
      Sheet.Cells[i + 1, 1] := gridResultados.Cells[0, i];
      Sheet.Cells[i + 1, 2] := gridResultados.Cells[1, i];
      Sheet.Cells[i + 1, 3] := FechaEventoStr;
    end;

    Sheet.Columns['A:C'].AutoFit;
    Workbook.SaveAs(SaveDialog1.FileName);
    Workbook.Close(False);
    ExcelApp.Quit;

    ShowMessage('¡Todo guardado con éxito!' + sLineBreak + sLineBreak +
      '1. Excel maestro (Organizador): ' + SaveDialog1.FileName + sLineBreak +
      '2. Archivos .txt individuales creados en: ' + CarpetaDestino + 'Tarjetas_Participantes\');
  except
    ArchivoCSV := ChangeFileExt(SaveDialog1.FileName, '.csv');
    ListaCSV := TStringList.Create;
    try
      ListaCSV.Add('Participante (Quien regala);Amigo Indiscreto (Recibe);Fecha del Evento');
      for i := 1 to gridResultados.RowCount - 1 do
        ListaCSV.Add(Format('%s;%s;%s', [
          gridResultados.Cells[0, i],
          gridResultados.Cells[1, i],
          FechaEventoStr
        ]));
      ListaCSV.SaveToFile(ArchivoCSV);

      ShowMessage('¡Archivos generados con éxito!' + sLineBreak + sLineBreak +
        '1. Planilla maestra CSV (Organizador): ' + ArchivoCSV + sLineBreak +
        '2. Archivos .txt individuales creados en: ' + CarpetaDestino + 'Tarjetas_Participantes\');
    finally
      ListaCSV.Free;
    end;
  end;
end;

end.
