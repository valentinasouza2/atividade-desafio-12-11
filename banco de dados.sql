-- Criação do banco de dados
CREATE DATABASE IF NOT EXISTS saep_db;
USE saep_db;

-- Tabela de usuários
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    username VARCHAR(50) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL,
    ativo BOOLEAN DEFAULT TRUE,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela de produtos
CREATE TABLE produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    composicao_quimica TEXT,
    fragrancia VARCHAR(50),
    volume VARCHAR(20) NOT NULL,
    tipo_embalagem VARCHAR(20) NOT NULL,
    aplicacao VARCHAR(20) NOT NULL,
    estoque_minimo INT NOT NULL,
    estoque_atual INT DEFAULT 0,
    lote VARCHAR(50) NOT NULL,
    data_validade DATE NOT NULL,
    ativo BOOLEAN DEFAULT TRUE,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Tabela de movimentações de estoque
CREATE TABLE movimentacoes_estoque (
    id INT AUTO_INCREMENT PRIMARY KEY,
    produto_id INT NOT NULL,
    tipo ENUM('ENTRADA', 'SAIDA') NOT NULL,
    quantidade INT NOT NULL,
    data_movimentacao DATE NOT NULL,
    responsavel VARCHAR(100) NOT NULL,
    observacoes TEXT,
    data_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (produto_id) REFERENCES produtos(id)
);

-- Inserção de dados de exemplo

-- Usuários
INSERT INTO usuarios (nome, username, senha) VALUES 
('Administrador', 'admin', 'admin123'),
('João Silva', 'joao', 'func123'),
('Maria Santos', 'maria', 'func456');

-- Produtos
INSERT INTO produtos (nome, categoria, composicao_quimica, fragrancia, volume, tipo_embalagem, aplicacao, estoque_minimo, estoque_atual, lote, data_validade) VALUES 
('Detergente Líquido', 'Detergente', 'Tensoativos aniônicos', 'Limão', '500ml', 'Plástica', 'Doméstica', 10, 15, 'LOTE001', '2025-12-31'),
('Desinfetante', 'Desinfetante', 'Cloreto de benzalcônio', 'Pinho', '1L', 'Plástica', 'Hospitalar', 5, 3, 'LOTE002', '2025-10-15'),
('Sabão em Pó', 'Sabão em Pó', 'Surfactantes e enzimas', 'Lavanda', '1kg', 'Sachê', 'Doméstica', 20, 25, 'LOTE003', '2026-05-20'),
('Álcool 70%', 'Álcool', 'Etanol 70%', 'Neutro', '500ml', 'Spray', 'Hospitalar', 15, 8, 'LOTE004', '2025-08-30'),
('Esponja Multiuso', 'Esponja', 'Poliuretano', 'N/A', 'Unidade', 'Plástica', 'Doméstica', 30, 45, 'LOTE005', '2027-01-01'),
('Pano de Limpeza', 'Pano de Limpeza', 'Microfibra', 'N/A', 'Unidade', 'Plástica', 'Industrial', 25, 12, 'LOTE006', '2027-03-15');

-- Movimentações de estoque
INSERT INTO movimentacoes_estoque (produto_id, tipo, quantidade, data_movimentacao, responsavel) VALUES 
(1, 'ENTRADA', 50, '2024-01-15', 'João Silva'),
(1, 'SAIDA', 35, '2024-01-20', 'Maria Santos'),
(2, 'ENTRADA', 30, '2024-01-10', 'João Silva'),
(2, 'SAIDA', 27, '2024-01-25', 'Maria Santos'),
(3, 'ENTRADA', 100, '2024-01-05', 'João Silva'),
(3, 'SAIDA', 75, '2024-01-22', 'Maria Santos');