object FormFuncionarios: TFormFuncionarios
  Left = 0
  Top = 0
  Caption = 'Funcionários'
  ClientHeight = 460
  ClientWidth = 720
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  OldCreateOrder = False
  OnCreate = FormCreate
  object pnlFuncionarios: TPanel
    Left = 8
    Top = 8
    Width = 704
    Height = 444
    Align = alClient
    Caption = ''
    Color = $00F4F6F8
    object lblTituloFuncionarios: TLabel
      Left = 16
      Top = 16
      Width = 220
      Height = 24
      Caption = 'Cadastro de Funcionários'
      Font.Charset = DEFAULT_CHARSET
      Font.Name = 'Tahoma'
      Font.Size = 14
      Font.Style = [fsBold]
    end
    object edtPesquisarFuncionario: TEdit
      Left = 16
      Top = 56
      Width = 360
      Height = 21
      TabOrder = 0
    end
    object btnPesquisarFuncionario: TButton
      Left = 388
      Top = 54
      Width = 112
      Height = 24
      Caption = 'Pesquisar'
      TabOrder = 1
    end
    object btnNovoFuncionario: TButton
      Left = 508
      Top = 54
      Width = 96
      Height = 24
      Caption = 'Novo'
      TabOrder = 2
    end
    object btnEditarFuncionario: TButton
      Left = 612
      Top = 54
      Width = 96
      Height = 24
      Caption = 'Editar'
      TabOrder = 3
    end
    object dbgFuncionarios: TDBGrid
      Left = 16
      Top = 90
      Width = 692
      Height = 334
      TabOrder = 4
    end
  end
end
