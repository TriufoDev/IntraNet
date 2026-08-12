object FormDocumentos: TFormDocumentos
  Left = 0
  Top = 0
  Caption = 'Documentos'
  ClientHeight = 460
  ClientWidth = 720
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  OldCreateOrder = False
  OnCreate = FormCreate
  object pnlDocumentos: TPanel
    Left = 8
    Top = 8
    Width = 704
    Height = 444
    Align = alClient
    Caption = ''
    Color = $00F4F6F8
    object lblTituloDocumentos: TLabel
      Left = 16
      Top = 16
      Width = 220
      Height = 24
      Caption = 'Documentos'
      Font.Charset = DEFAULT_CHARSET
      Font.Name = 'Tahoma'
      Font.Size = 14
      Font.Style = [fsBold]
    end
    object cbCategoria: TComboBox
      Left = 16
      Top = 56
      Width = 220
      Height = 21
      TabOrder = 0
    end
    object btnAbrirDocumento: TButton
      Left = 248
      Top = 54
      Width = 112
      Height = 24
      Caption = 'Abrir'
      TabOrder = 1
    end
    object btnNovoDocumento: TButton
      Left = 368
      Top = 54
      Width = 112
      Height = 24
      Caption = 'Novo'
      TabOrder = 2
    end
    object lstDocumentos: TListBox
      Left = 16
      Top = 90
      Width = 692
      Height = 334
      TabOrder = 3
    end
  end
end
