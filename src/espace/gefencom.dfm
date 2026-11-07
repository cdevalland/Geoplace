object GEFenCommentaire: TGEFenCommentaire
  Left = 207
  Top = 232
  HorzScrollBar.Increment = 40
  HorzScrollBar.Tracking = True
  VertScrollBar.Increment = 30
  VertScrollBar.Tracking = True
  AutoScroll = False
  BorderIcons = [biSystemMenu, biMaximize]
  Caption = ' Commentaire d''une figure G'#233'ospace'
  ClientHeight = 223
  ClientWidth = 462
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCloseQuery = FormCloseQuery
  PixelsPerInch = 96
  TextHeight = 13
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 0
    Width = 462
    Height = 223
    Align = alClient
    TabOrder = 0
    object PaintBox1: TPaintBox
      Left = 136
      Top = 96
      Width = 105
      Height = 105
      Color = clWhite
      ParentColor = False
      OnPaint = PaintBox1Paint
    end
  end
end
