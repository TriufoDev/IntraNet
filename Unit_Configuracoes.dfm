object FormConfiguracoes: TFormConfiguracoes
  Left = 0
  Top = 0
  Caption = 'Configurações'
  ClientHeight = 460
  ClientWidth = 720
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  OldCreateOrder = False
  OnCreate = FormCreate
  object pnlConfiguracoes: TPanel
    Left = 8
    Top = 8
    Width = 704
    Height = 444
    Align = alClient
    Caption = ''
    Color = $00F4F6F8
    object lblTituloConfiguracoes: TLabel
      Left = 16
      Top = 16
      Width = 220
      Height = 24
      Caption = 'Configurações'
      Font.Charset = DEFAULT_CHARSET
      Font.Name = 'Tahoma'
      Font.Size = 14
      Font.Style = [fsBold]
    end
    object btnBackupBanco: TButton
      Left = 16
      Top = 56
      Width = 164
      Height = 28
      Caption = 'Backup do Banco'
      TabOrder = 0
    end
    object btnTrocarSenha: TButton
      Left = 188
      Top = 56
      Width = 164
      Height = 28
      Caption = 'Trocar Senha'
      TabOrder = 1
    end
    object btnLogsAcesso: TButton
      Left = 360
      Top = 56
      Width = 164
      Height = 28
      Caption = 'Logs de Acesso'
      TabOrder = 2
    end
    object btnLinksUteis: TButton
      Left = 16
      Top = 100
      Width = 164
      Height = 28
      Caption = 'Links Úteis'
      TabOrder = 3
    end
  end
end
