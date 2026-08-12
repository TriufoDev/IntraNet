object FormRelatorios: TFormRelatorios
  Left = 0
  Top = 0
  Caption = 'Relatórios'
  ClientHeight = 460
  ClientWidth = 720
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  OldCreateOrder = False
  OnCreate = FormCreate
  object pnlRelatorios: TPanel
    Left = 8
    Top = 8
    Width = 704
    Height = 444
    Align = alClient
    Caption = ''
    Color = $00F4F6F8
    object lblTituloRelatorios: TLabel
      Left = 16
      Top = 16
      Width = 220
      Height = 24
      Caption = 'Relatórios'
      Font.Charset = DEFAULT_CHARSET
      Font.Name = 'Tahoma'
      Font.Size = 14
      Font.Style = [fsBold]
    end
    object btnRelatorioClientes: TButton
      Left = 16
      Top = 56
      Width = 164
      Height = 28
      Caption = 'Clientes'
      TabOrder = 0
    end
    object btnRelatorioPedidos: TButton
      Left = 188
      Top = 56
      Width = 164
      Height = 28
      Caption = 'Pedidos'
      TabOrder = 1
    end
    object btnRelatorioEstoque: TButton
      Left = 360
      Top = 56
      Width = 164
      Height = 28
      Caption = 'Estoque'
      TabOrder = 2
    end
    object btnExportarPDF: TButton
      Left = 16
      Top = 100
      Width = 120
      Height = 28
      Caption = 'Exportar PDF'
      TabOrder = 3
    end
    object btnExportarExcel: TButton
      Left = 144
      Top = 100
      Width = 120
      Height = 28
      Caption = 'Exportar Excel'
      TabOrder = 4
    end
    object btnImprimir: TButton
      Left = 272
      Top = 100
      Width = 120
      Height = 28
      Caption = 'Imprimir'
      TabOrder = 5
    end
  end
end
