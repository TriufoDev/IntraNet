object FormDashboard: TFormDashboard
  Left = 0
  Top = 0
  Caption = 'Dashboard'
  ClientHeight = 460
  ClientWidth = 720
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  OldCreateOrder = False
  OnCreate = FormCreate
  object pnlDashboard: TPanel
    Left = 8
    Top = 8
    Width = 704
    Height = 444
    Align = alClient
    BevelOuter = bvNone
    Caption = ''
    Color = clWhite
    object lblResumo: TLabel
      Left = 16
      Top = 16
      Width = 220
      Height = 24
      Caption = 'Visão Geral'
      Font.Charset = DEFAULT_CHARSET
      Font.Name = 'Segoe UI'
      Font.Size = 14
      Font.Style = [fsBold]
    end
    object pnlCards: TPanel
      Left = 16
      Top = 56
      Width = 672
      Height = 120
      BevelOuter = bvNone
      Caption = ''
      Color = $00F8F9FB
      object pnlPedidosDia: TPanel
        Left = 0
        Top = 0
        Width = 164
        Height = 120
        Caption = ''
        Color = clWhite
        object lblPedidosDia: TLabel
          Left = 12
          Top = 12
          Width = 140
          Height = 18
          Caption = 'Pedidos do dia'
          Font.Charset = DEFAULT_CHARSET
          Font.Name = 'Tahoma'
        end
        object lblPedidosValor: TLabel
          Left = 12
          Top = 40
          Width = 140
          Height = 28
          Caption = '24'
          Font.Charset = DEFAULT_CHARSET
          Font.Size = 16
          Font.Style = [fsBold]
        end
      end
      object pnlClientes: TPanel
        Left = 172
        Top = 0
        Width = 164
        Height = 120
        Caption = ''
        Color = clWhite
        object lblClientes: TLabel
          Left = 12
          Top = 12
          Width = 140
          Height = 18
          Caption = 'Clientes'
        end
        object lblClientesValor: TLabel
          Left = 12
          Top = 40
          Width = 140
          Height = 28
          Caption = '128'
          Font.Size = 16
          Font.Style = [fsBold]
        end
      end
      object pnlFuncionarios: TPanel
        Left = 344
        Top = 0
        Width = 164
        Height = 120
        Caption = ''
        Color = clWhite
        object lblFuncionarios: TLabel
          Left = 12
          Top = 12
          Width = 140
          Height = 18
          Caption = 'Funcionários'
        end
        object lblFuncionariosValor: TLabel
          Left = 12
          Top = 40
          Width = 140
          Height = 28
          Caption = '23'
          Font.Size = 16
          Font.Style = [fsBold]
        end
      end
      object pnlEstoqueBaixo: TPanel
        Left = 516
        Top = 0
        Width = 164
        Height = 120
        Caption = ''
        Color = clWhite
        object lblEstoqueBaixo: TLabel
          Left = 12
          Top = 12
          Width = 140
          Height = 18
          Caption = 'Estoque baixo'
        end
        object lblEstoqueBaixoValor: TLabel
          Left = 12
          Top = 40
          Width = 140
          Height = 28
          Caption = '5'
          Font.Size = 16
          Font.Style = [fsBold]
        end
      end
    end
  end
end
