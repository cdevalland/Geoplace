object FenEditCom: TFenEditCom
  Left = 227
  Top = 155
  Width = 500
  Height = 400
  Anchors = [akLeft]
  BorderIcons = [biSystemMenu, biMaximize]
  Caption = 'Editeur de commentaires'
  Color = 11070717
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clNavy
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  OnCanResize = FormCanResize
  OnCloseQuery = FormCloseQuery
  OnKeyDown = EditKeyDown
  OnMouseDown = FormMouseDown
  OnPaint = PeintBoiteDeDialogue
  OnResize = FormResize
  PixelsPerInch = 96
  TextHeight = 16
  object ExpressionEnLigne: TLabel
    Left = 72
    Top = 8
    Width = 119
    Height = 16
    Caption = 'Texte en ligne:    '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object ExpressionDessinee: TLabel
    Left = 72
    Top = 128
    Width = 119
    Height = 16
    Caption = 'Texte dessin'#233':    '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Memo2: TMemo
    Left = 288
    Top = 8
    Width = 25
    Height = 25
    Lines.Strings = (
      'Me'
      'mo'
      '2'
    )
    MaxLength = 4900
    TabOrder = 0
    Visible = False
  end
  object ScrollBox1: TScrollBox
    Left = 64
    Top = 168
    Width = 400
    Height = 65
    Color = clWhite
    ParentColor = False
    TabOrder = 1
    object PaintBox1: TPaintBox
      Left = 104
      Top = 16
      Width = 153
      Height = 33
      OnPaint = PaintBox1Paint
    end
  end
  object Memo1: TMemo
    Left = 24
    Top = 72
    Width = 97
    Height = 89
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Lines.Strings = (
      'Memo1'
    )
    ParentFont = False
    ScrollBars = ssVertical
    TabOrder = 2
    WordWrap = False
    OnChange = Memo1Change
    OnKeyPress = Memo1KeyPress
    OnSelectionChange = Memo1SelectionChange
  end
  object MainMenu1: TMainMenu
    Left = 440
    Top = 104
    object Editer: TMenuItem
      Caption = '&Editer'
      object Copier: TMenuItem
        Caption = 'Copier'
        ShortCut = 16451
        OnClick = CopierClick
      end
      object Coller: TMenuItem
        Caption = 'Coller'
        ShortCut = 16470
        OnClick = CollerClick
      end
      object CopierDessin: TMenuItem
        Caption = 'Copier le &Dessin'
        OnClick = CopierDessinClick
      end
      object Dfaire1: TMenuItem
        Caption = 'D'#233'faire'
        ShortCut = 16474
        OnClick = Dfaire1Click
      end
      object Slectionnertout1: TMenuItem
        Caption = '&S'#233'lectionner tout'
        OnClick = Slectionnertout1Click
      end
    end
    object Appliquer: TMenuItem
      Caption = 'A&ppliquer'
      OnClick = AppliquerClick
    end
    object Aide: TMenuItem
      Caption = '&Aide'
      OnClick = AideClick
    end
  end
end
