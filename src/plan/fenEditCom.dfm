object FenEditTexMath: TFenEditTexMath
  Left = 143
  Top = 73
  Width = 538
  Height = 354
  Anchors = [akLeft]
  BorderIcons = [biSystemMenu, biMaximize]
  Caption = 'Editeur de commentaires'
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clNavy
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  OnCloseQuery = FormCloseQuery
  OnKeyDown = EditKeyDown
  OnMouseDown = FormMouseDown
  OnPaint = PeintBoiteDeDialogue
  PixelsPerInch = 96
  TextHeight = 16
  object ExpressionEnLigne: TLabel
    Left = 72
    Top = 8
    Width = 99
    Height = 16
    Caption = 'Texte en ligne:    '
  end
  object ExpressionDessinee: TLabel
    Left = 72
    Top = 128
    Width = 100
    Height = 16
    Caption = 'Texte dessin'#233':    '
  end
  object Memo1: TMemo
    Left = 80
    Top = 40
    Width = 425
    Height = 73
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -15
    Font.Name = 'Times New Roman'
    Font.Style = []
    Lines.Strings = (
      'Memo1'
    )
    MaxLength = 4900
    ParentFont = False
    TabOrder = 0
    OnChange = Edit1Change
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
    TabOrder = 1
    Visible = False
  end
  object ScrollBox1: TScrollBox
    Left = 64
    Top = 168
    Width = 441
    Height = 65
    TabOrder = 2
    object PaintBox1: TPaintBox
      Left = 104
      Top = 16
      Width = 153
      Height = 33
      OnPaint = PaintBox1Paint
    end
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
