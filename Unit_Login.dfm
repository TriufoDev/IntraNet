object FormLogin: TFormLogin
  Left = 0
  Top = 0
  Caption = 'Login - Sem Limites Intranet'
  ClientHeight = 320
  ClientWidth = 500
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnShow = FormShow
  object pnlLogin: TPanel
    Left = 40
    Top = 40
    Width = 420
    Height = 240
    Align = alNone
    BevelOuter = bvNone
    Caption = ''
    Color = clWhite
    ParentBackground = False
    object lblTitulo: TLabel
      Left = 16
      Top = 16
      Width = 240
      Height = 24
      Caption = 'Sem Limites - Intranet'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -19
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
    end
    object lblBoasVindas: TLabel
      Left = 16
      Top = 48
      Width = 388
      Height = 20
      Caption = 'Bem-vindo à Intranet Sem Limites'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGray
      Font.Height = -13
      Font.Name = 'Tahoma'
    end
    object lblUsuario: TLabel
      Left = 16
      Top = 88
      Width = 80
      Height = 17
      Caption = 'Usuário:'
      Font.Charset = DEFAULT_CHARSET
      Font.Name = 'Tahoma'
    end
    object edtUsuario: TEdit
      Left = 16
      Top = 106
      Width = 388
      Height = 21
      TabOrder = 0
    end
    object lblSenha: TLabel
      Left = 16
      Top = 136
      Width = 80
      Height = 17
      Caption = 'Senha:'
      Font.Charset = DEFAULT_CHARSET
      Font.Name = 'Tahoma'
    end
    object edtSenha: TEdit
      Left = 16
      Top = 154
      Width = 388
      Height = 21
      PasswordChar = '*'
      TabOrder = 1
    end
    object chkMostrarSenha: TCheckBox
      Left = 16
      Top = 184
      Width = 120
      Height = 17
      Caption = 'Mostrar senha'
      TabOrder = 2
      OnClick = chkMostrarSenhaClick
    end
    object btnEntrar: TButton
      Left = 16
      Top = 212
      Width = 120
      Height = 28
      Caption = 'Entrar'
      TabOrder = 3
      OnClick = btnEntrarClick
    end
    object btnSair: TButton
      Left = 142
      Top = 212
      Width = 120
      Height = 28
      Caption = 'Sair'
      TabOrder = 4
      OnClick = btnSairClick
    end
    object lblVersao: TLabel
      Left = 16
      Top = 250
      Width = 180
      Height = 17
      Caption = 'Versão 1.0.0'
      Font.Charset = DEFAULT_CHARSET
      Font.Name = 'Tahoma'
    end
    object lblDataHora: TLabel
      Left = 240
      Top = 250
      Width = 164
      Height = 17
      Caption = 'Data / Hora'
      Alignment = taRightJustify
      Font.Charset = DEFAULT_CHARSET
      Font.Name = 'Tahoma'
    end
  end
  object tmrDataHora: TTimer
    Enabled = False
    Interval = 1000
    OnTimer = tmrDataHoraTimer
  end
end