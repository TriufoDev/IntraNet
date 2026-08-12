-- Banco de dados MySQL para Sem Limites Intranet
CREATE DATABASE IF NOT EXISTS seminlimites DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;
USE seminlimites;

CREATE TABLE IF NOT EXISTS funcionarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(150) NOT NULL,
  telefone VARCHAR(30),
  ramal VARCHAR(20),
  setor VARCHAR(80),
  cargo VARCHAR(80),
  email VARCHAR(120),
  foto VARCHAR(255),
  status ENUM('Ativo','Inativo') DEFAULT 'Ativo'
);

CREATE TABLE IF NOT EXISTS usuarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(150) NOT NULL,
  login VARCHAR(80) NOT NULL UNIQUE,
  senha VARCHAR(255) NOT NULL,
  nivel_acesso ENUM('Administrador','Gerente','Usuario') DEFAULT 'Usuario',
  ultimo_acesso DATETIME,
  status ENUM('Ativo','Bloqueado') DEFAULT 'Ativo'
);

CREATE TABLE IF NOT EXISTS clientes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(150) NOT NULL,
  telefone VARCHAR(30),
  email VARCHAR(120),
  cidade VARCHAR(100),
  estado VARCHAR(50),
  status ENUM('Ativo','Inativo') DEFAULT 'Ativo'
);

CREATE TABLE IF NOT EXISTS avisos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  titulo VARCHAR(150) NOT NULL,
  mensagem TEXT NOT NULL,
  prioridade ENUM('Baixa','Media','Alta') DEFAULT 'Media',
  data_inicio DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  data_fim DATETIME,
  status ENUM('Ativo','Encerrado') DEFAULT 'Ativo'
);

CREATE TABLE IF NOT EXISTS documentos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  titulo VARCHAR(150) NOT NULL,
  categoria ENUM('RH','TI','Financeiro','Comercial','Logistica') NOT NULL,
  caminho VARCHAR(255) NOT NULL,
  tipo_arquivo VARCHAR(20),
  data_cadastro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS agenda (
  id INT AUTO_INCREMENT PRIMARY KEY,
  titulo VARCHAR(150) NOT NULL,
  descricao TEXT,
  data_inicio DATETIME NOT NULL,
  data_fim DATETIME NOT NULL,
  tipo ENUM('Reuniao','Treinamento','Ferias','Evento') NOT NULL,
  localizacao VARCHAR(150),
  responsavel VARCHAR(120)
);

CREATE TABLE IF NOT EXISTS chamados (
  id INT AUTO_INCREMENT PRIMARY KEY,
  titulo VARCHAR(150) NOT NULL,
  descricao TEXT NOT NULL,
  solicitante VARCHAR(150),
  responsavel VARCHAR(150),
  data_abertura DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  data_atualizacao DATETIME,
  status ENUM('Aberto','Em andamento','Concluido','Cancelado') DEFAULT 'Aberto',
  prioridade ENUM('Baixa','Media','Alta') DEFAULT 'Media'
);

CREATE TABLE IF NOT EXISTS pedidos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  cliente_id INT NOT NULL,
  data_pedido DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  valor_total DECIMAL(12,2) NOT NULL DEFAULT 0,
  status ENUM('Aberto','Faturado','Cancelado') DEFAULT 'Aberto',
  FOREIGN KEY (cliente_id) REFERENCES clientes(id)
    ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS estoque (
  id INT AUTO_INCREMENT PRIMARY KEY,
  produto VARCHAR(150) NOT NULL,
  categoria VARCHAR(100),
  quantidade INT NOT NULL DEFAULT 0,
  estoque_minimo INT NOT NULL DEFAULT 0,
  localizacao VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS logs_acesso (
  id INT AUTO_INCREMENT PRIMARY KEY,
  usuario_id INT,
  data_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  acao VARCHAR(150),
  ip_origem VARCHAR(50),
  observacao TEXT,
  FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
    ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE INDEX idx_pedidos_cliente ON pedidos(cliente_id);
CREATE INDEX idx_estoque_produto ON estoque(produto);
CREATE INDEX idx_chamados_status ON chamados(status);
CREATE INDEX idx_usuarios_login ON usuarios(login);
CREATE INDEX idx_avisos_prioridade ON avisos(prioridade);
