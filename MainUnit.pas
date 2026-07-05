unit MainUnit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, System.Net.HttpClient,
  JvExStdCtrls, JvMemo;

type
  TForm1 = class(TForm)
    BitBtn1: TBitBtn;
    Edit1: TEdit;
    JvMemo1: TJvMemo;
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation
{$R *.dfm}

procedure TForm1.BitBtn1Click(Sender: TObject);
var
  Client: THTTPClient;
  Response: IHTTPResponse;
begin
  Client := THTTPClient.Create;
  try
    // Выполняем GET запрос
    Response := Client.Get('https://jsonplaceholder.typicode.com/posts/1');

    if Response.StatusCode = 200 then
    begin
      // Выводим тело ответа (обычно это JSON)
//      Writeln(Response.ContentAsString(TEncoding.UTF8));
      JvMemo1.Clear;
      Jvmemo1.Lines.Add(Response.ContentAsString(TEncoding.UTF8));


    end
    else
    begin
      JvMemo1.Clear;
      Jvmemo1.Lines.Add('Ошибка: ' + Response.StatusText);
    end;
  finally
    Client.Free;
  end;
end;

end.
