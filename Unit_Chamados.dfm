object FormChamados: TFormChamados
  Left = 0
  Top = 0
  Caption = 'Chamados'
  ClientHeight = 460
  ClientWidth = 720
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  OldCreateOrder = False
  OnCreate = FormCreate
  object pnlChamados: TPanel
    Left = 8
    Top = 8
    Width = 704
    Height = 444
    Align = alClient
    Caption = ''
    Color = $00F4F6F8
    object lblTituloChamados: TLabel
      Left = 16
      Top = 16
      Width = 220
      Height = 24
      Caption = 'Chamados'
      Font.Charset = DEFAULT_CHARSET
      Font.Name = 'Tahoma'
      Font.Size = 14
      Font.Style = [fsBold]
    end
    object lblStatus: TLabel
      Left = 16
      Top = 56
      Width = 80
      Height = 17
      Caption = 'Status:'
      Font.Charset = DEFAULT_CHARSET
      Font.Name = 'Tahoma'
    end
    object cbStatus: TComboBox
      Left = 104
      Top = 54
      Width = 156
      Height = 21
      TabOrder = 0
    end
    object btnNovoChamado: TButton
      Left = 268
      Top = 52
      Width = 112
      Height = 24
      Caption = 'Novo'
      TabOrder = 1
    end
    object btnVisualizarChamado: TButton
      Left = 388
      Top = 52
      Width = 112
      Height = 24
      Caption = 'Visualizar'
      TabOrder = 2
    end
    object dbgChamados: TDBGrid
      Left = 16
      Top = 90
      Width = 692
      Height = 334
      TabOrder = 3
    end
  end
end
