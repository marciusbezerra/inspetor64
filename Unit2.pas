unit Unit2;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons;

type
  TForm2 = class(TForm)
    NomeArq: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Label1: TLabel;
    lblTamArq: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure NomeArqChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;

implementation

{$R *.dfm}

procedure TForm2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  Form2 := nil;
end;

procedure TForm2.NomeArqChange(Sender: TObject);
begin
  lblTamArq.Caption := Format('O nome atual contém %d caractere(s)',[length(NomeArq.Text)]);
  BitBtn1.Enabled := ((length(NomeArq.Text) > 0) and (length(NomeArq.Text) <= 64));
end;

end.
