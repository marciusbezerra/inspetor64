unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, DrivesInScrollBox, StdCtrls, FileCtrl, Compound,
  Drivescan, ComCtrls, GetDirFiles, GradientSripes, ButtonListBox,
  AniShadowButton, Buttons, LabelExtendedInfo, StrUtils, ImgList;

type
  TForm1 = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    DrivesInScrollBox1: TDrivesInScrollBox;
    DirectoryListBox1: TDirectoryListBox;
    FilterComboBox1: TFilterComboBox;
    SearchDirFiles1: TSearchDirFiles;
    GradientSripes1: TGradientSripes;
    ButtonImagesListBox1: TButtonImagesListBox;
    SpeedButtonExtendedInfo1: TSpeedButtonExtendedInfo;
    ImageList1: TImageList;
    procedure DrivesInScrollBox1DriveClicked(Sender: TObject;
      DriveLetter: String);
    procedure d(Sender: TObject);
    procedure DirectoryListBox1Change(Sender: TObject);
    procedure SpeedButtonExtendedInfo1Click(Sender: TObject);
    procedure SearchDirFiles1SearchIn(Sender: TObject; AFilename: String;
      _DateTime, _Size, _Attr: Integer);
    procedure SearchDirFiles1SearchFound(Sender: TObject;
      AFilename: String; _DateTime, _Size, _Attr: Integer);
    procedure SearchDirFiles1Start(Sender: TObject);
    procedure SearchDirFiles1Stop(Sender: TObject; UserAborted: Boolean);
    procedure ButtonImagesListBox1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses Unit2;

{$R *.dfm}

procedure TForm1.DrivesInScrollBox1DriveClicked(Sender: TObject;
  DriveLetter: String);
begin
  DirectoryListBox1.Drive := DriveLetter[1];
end;

procedure TForm1.d(Sender: TObject);
begin
  try
    DrivesInScrollBox1.SetDrive := DirectoryListBox1.Drive;
  finally
  end;
end;

procedure TForm1.DirectoryListBox1Change(Sender: TObject);
begin
  StatusBar1.SimpleText := 'Pasta: ' + DirectoryListBox1.Directory; 
end;

procedure TForm1.SpeedButtonExtendedInfo1Click(Sender: TObject);
begin
  SearchDirFiles1.Directory := DirectoryListBox1.Directory;
  SearchDirFiles1.Execute;
end;

procedure TForm1.SearchDirFiles1SearchIn(Sender: TObject;
  AFilename: String; _DateTime, _Size, _Attr: Integer);
begin
  StatusBar1.SimpleText := 'Investigando... ' + AFilename;
end;

procedure TForm1.SearchDirFiles1SearchFound(Sender: TObject;
  AFilename: String; _DateTime, _Size, _Attr: Integer);
var
  Arq, Ext: String;
begin
  Arq := ExtractFileName(AFilename);
  Arq := AnsiUpperCase(Arq);
  Ext := RightStr(Arq,4);
  if (Arq <> '.') and (Arq <> '..') then begin
    case FilterComboBox1.ItemIndex of
      0: //mp3
      begin
        if ((Ext = '.MP2') or (Ext = '.MP3') or
          (Ext = '.MP4')) and (Length(Arq) > 64) then
          ButtonImagesListBox1.Items.Add(AFilename);
      end;
      1: //wma
      begin
        if (Ext = '.WMA') and (Length(Arq) > 64) then
          ButtonImagesListBox1.Items.Add(AFilename);
      end;
      2: //wav
      begin
        if (Ext = '.WAV') and (Length(Arq) > 64) then
          ButtonImagesListBox1.Items.Add(AFilename);
      end;
      3: //exe
      begin
        if (Ext = '.EXE') and (Length(Arq) > 64) then
          ButtonImagesListBox1.Items.Add(AFilename);
      end;
      4: //todos
      begin
        if (Length(Arq) > 64) then
          ButtonImagesListBox1.Items.Add(AFilename);
      end;
    end;
  end;
end;

procedure TForm1.SearchDirFiles1Start(Sender: TObject);
begin
  StatusBar1.SimpleText := 'Iniciando...';
  ButtonImagesListBox1.Clear;
  Panel1.Enabled := False;
  Screen.Cursor := crHourGlass;
end;

procedure TForm1.SearchDirFiles1Stop(Sender: TObject;
  UserAborted: Boolean);
begin
  StatusBar1.SimpleText := IntToStr(ButtonImagesListBox1.Items.Count) + ' arquivo(s) encontrado(s)';
  Panel1.Enabled := True;
  Screen.Cursor := crDefault;
end;

procedure TForm1.ButtonImagesListBox1DblClick(Sender: TObject);
var
  Arq: String;
  ArqDir: String;
  NaoDeu: Boolean;
begin
  ArqDir := ButtonImagesListBox1.Items[ButtonImagesListBox1.ItemIndex];
  Arq := ExtractFileName(ArqDir);
  NaoDeu := false;
  with TForm2.Create(Application) do begin
    try
      NomeArq.Text := Arq;
      if ShowModal = mrOk then begin
        FileSetAttr(ArqDir, faArchive);
        if RenameFile(ArqDir,ExtractFilePath(ArqDir) + NomeArq.Text) then
            ButtonImagesListBox1.Items[ButtonImagesListBox1.ItemIndex] :=
              ExtractFilePath(ArqDir) + NomeArq.Text
        else
          NaoDeu := true;
      end;
    finally
      Free;
      if NaoDeu then
        ShowMessage('Não foi possível renomear o arquivo. Talvez ele esteja com Somente leitura ou em uso.');
    end;
  end;
end;

end.
