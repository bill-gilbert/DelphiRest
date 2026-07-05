unit MainUnit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons,
  System.Net.HttpClient,
  JvExStdCtrls, JvMemo;

type
  TForm1 = class(TForm)
    btnSendRequest: TBitBtn;
    Edit1: TEdit;
    JvMemo1: TJvMemo;
    procedure btnSendRequestClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
    FClient: THTTPClient;
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.btnSendRequestClick(Sender: TObject);
var
  Client: THTTPClient;
  Response: IHTTPResponse;
begin

  btnSendRequest.Enabled := false;

  try
    // Выполняем GET запрос
    Response := FClient.Get('https://jsonplaceholder.typicode.com/posts/1');
    // Response := FClient.Get('https://google.com');

    if Response.StatusCode = 200 then
    begin
      // Выводим тело ответа (обычно это JSON)
      // Writeln(Response.ContentAsString(TEncoding.UTF8));
      JvMemo1.Clear;
      JvMemo1.Lines.Add(Response.ContentAsString(TEncoding.UTF8));
      Response := nil;

    end
    else
    begin
      JvMemo1.Clear;
      JvMemo1.Lines.Add('Ошибка: ' + Response.StatusText);
      Response := nil;
    end;
  except
    on E: Exception do
    begin
      ShowMessage(E.ClassName + ': ' + E.Message);

    end;
  end;

  btnSendRequest.Enabled := true;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FClient := THTTPClient.Create;
  FClient.CustomHeaders['Connection'] := 'close';
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  FClient.Free;
end;

end.
