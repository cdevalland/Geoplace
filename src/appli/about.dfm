object AboutBox: TAboutBox
  Left = 243
  Top = 108
  ActiveControl = OKButton
  BorderStyle = bsDialog
  Caption = 'A propos'
  ClientHeight = 218
  ClientWidth = 298
  Font.Color = clBlack
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  PixelsPerInch = 96
  Position = poScreenCenter
  TextHeight = 13
  object Panel1: TPanel
    Left = 8
    Top = 8
    Width = 281
    Height = 161
    BevelOuter = bvLowered
    TabOrder = 0
    object ProgramIcon: TImage
      Left = 8
      Top = 8
      Width = 65
      Height = 57
    end
    object ProductName: TLabel
      Left = 88
      Top = 16
      Width = 165
      Height = 13
      Caption = 'Nom du produit'
    end
    object Version: TLabel
      Left = 88
      Top = 40
      Width = 119
      Height = 13
      Caption = 'Version'
    end
    object Copyright: TLabel
      Left = 8
      Top = 80
      Width = 46
      Height = 13
      Caption = 'Copyright'
    end
    object Comments: TLabel
      Left = 8
      Top = 104
      Width = 70
      Height = 13
      Caption = 'Commentaires'
      WordWrap = True
    end
  end
  object OKButton: TButton
    Left = 120
    Top = 178
    Width = 65
    Height = 33
    Caption = 'OK'
    Default = True
    ModalResult = 1
    TabOrder = 1
  end
end
