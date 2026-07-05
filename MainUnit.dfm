object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 442
  ClientWidth = 628
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 15
  object btnSendRequest: TBitBtn
    Left = 40
    Top = 80
    Width = 75
    Height = 25
    Caption = #1047#1072#1087#1088#1086#1089
    TabOrder = 0
    OnClick = btnSendRequestClick
  end
  object Edit1: TEdit
    Left = 40
    Top = 40
    Width = 561
    Height = 23
    TabOrder = 1
    Text = 'Edit1'
  end
  object JvMemo1: TJvMemo
    Left = 40
    Top = 136
    Width = 561
    Height = 265
    Lines.Strings = (
      'JvMemo1')
    TabOrder = 2
  end
end
