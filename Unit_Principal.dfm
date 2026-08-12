object FormPrincipal: TFormPrincipal
  Left = 0
  Top = 0
  Caption = 'Sem Limites Intranet'
  ClientHeight = 520
  ClientWidth = 900
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  OldCreateOrder = False
  OnCreate = FormCreate
  object pnlHeader: TPanel
    Left = 0
    Top = 0
    Width = 900
    Height = 60
    Align = alTop
    BevelOuter = bvNone
    Caption = ''
    object lblTitulo: TLabel
      Left = 16
      Top = 18
      Width = 300
      Height = 24
      Caption = 'Sem Limites - Intranet'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
  object pnlMenu: TPanel
    Left = 0
    Top = 60
    Width = 180
    Height = 460
    Align = alLeft
    BevelOuter = bvNone
    Caption = ''
    object btnDashboard: TButton
      Left = 8
      Top = 8
      Width = 164
      Height = 30
      Caption = 'Dashboard'
      TabOrder = 0
      OnClick = btnDashboardClick
    end
    object btnAvisos: TButton
      Left = 8
      Top = 48
      Width = 164
      Height = 30
      Caption = 'Avisos'
      TabOrder = 1
      OnClick = btnAvisosClick
    end
    object btnClientes: TButton
      Left = 8
      Top = 88
      Width = 164
      Height = 30
      Caption = 'Clientes'
      TabOrder = 2
      OnClick = btnClientesClick
    end
    object btnFuncionarios: TButton
      Left = 8
      Top = 128
      Width = 164
      Height = 30
      Caption = 'Funcionários'
      TabOrder = 3
      OnClick = btnFuncionariosClick
    end
    object btnUsuarios: TButton
      Left = 8
      Top = 168
      Width = 164
      Height = 30
      Caption = 'Usuários'
      TabOrder = 4
      OnClick = btnUsuariosClick
    end
    object btnPedidos: TButton
      Left = 8
      Top = 208
      Width = 164
      Height = 30
      Caption = 'Pedidos'
      TabOrder = 5
      OnClick = btnPedidosClick
    end
    object btnEstoque: TButton
      Left = 8
      Top = 248
      Width = 164
      Height = 30
      Caption = 'Estoque'
      TabOrder = 6
      OnClick = btnEstoqueClick
    end
    object btnDocumentos: TButton
      Left = 8
      Top = 288
      Width = 164
      Height = 30
      Caption = 'Documentos'
      TabOrder = 7
      OnClick = btnDocumentosClick
    end
    object btnAgenda: TButton
      Left = 8
      Top = 328
      Width = 164
      Height = 30
      Caption = 'Agenda'
      TabOrder = 8
      OnClick = btnAgendaClick
    end
    object btnChamados: TButton
      Left = 8
      Top = 368
      Width = 164
      Height = 30
      Caption = 'Chamados'
      TabOrder = 9
      OnClick = btnChamadosClick
    end
    object btnRelatorios: TButton
      Left = 8
      Top = 408
      Width = 164
      Height = 30
      Caption = 'Relatórios'
      TabOrder = 10
      OnClick = btnRelatoriosClick
    end
    object btnConfiguracoes: TButton
      Left = 8
      Top = 448
      Width = 164
      Height = 30
      Caption = 'Configurações'
      TabOrder = 11
      OnClick = btnConfiguracoesClick
    end
    object btnSair: TButton
      Left = 8
      Top = 488
      Width = 164
      Height = 28
      Caption = 'Sair'
      TabOrder = 12
      OnClick = btnSairClick
    end
  end
  object pnlContent: TPanel
    Left = 180
    Top = 60
    Width = 720
    Height = 460
    Align = alClient
    BevelOuter = bvNone
    Caption = ''
  end
end
