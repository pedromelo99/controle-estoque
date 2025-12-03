-- BANCO DE DADOS SIMPLIFICADO - CONTROLE DE ESTOQUE
-- ===================================================

CREATE DATABASE IF NOT EXISTS estoque_simples;
USE estoque_simples;

-- ===================================================
-- TABELA 1: CATEGORIA
-- ===================================================
CREATE TABLE categoria (
    id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL UNIQUE
);

-- ===================================================
-- TABELA 2: PRODUTO
-- ===================================================
CREATE TABLE produto (
    id_produto INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(150) NOT NULL,
    id_categoria INT NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria)
);

-- ===================================================
-- TABELA 3: ESTOQUE
-- ===================================================
CREATE TABLE estoque (
    id_estoque INT PRIMARY KEY AUTO_INCREMENT,
    id_produto INT NOT NULL UNIQUE,
    quantidade INT NOT NULL DEFAULT 0,
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);

-- ===================================================
-- TABELA 4: FORNECEDOR
-- ===================================================
CREATE TABLE fornecedor (
    id_fornecedor INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(150) NOT NULL,
    telefone VARCHAR(20)
);

-- ===================================================
-- TABELA 5: ENTRADA (Compra)
-- ===================================================
CREATE TABLE entrada (
    id_entrada INT PRIMARY KEY AUTO_INCREMENT,
    id_produto INT NOT NULL,
    id_fornecedor INT NOT NULL,
    quantidade INT NOT NULL,
    data_entrada DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto),
    FOREIGN KEY (id_fornecedor) REFERENCES fornecedor(id_fornecedor)
);

-- ===================================================
-- TABELA 6: SAIDA (Venda)
-- ===================================================
CREATE TABLE saida (
    id_saida INT PRIMARY KEY AUTO_INCREMENT,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    data_saida DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);


-- ===================================================
-- DADOS DE EXEMPLO
-- ===================================================

INSERT INTO categoria (nome) VALUES
('Eletrônicos'),
('Informática'),
('Periféricos');

INSERT INTO produto (nome, id_categoria, preco, sku) VALUES
('Notebook Dell', 2, 2500.00, 'DELL-001'),
('Mouse Logitech', 3, 80.00, 'LOG-001'),
('Teclado', 3, 350.00, 'KEY-001'),
('Monitor LG 24"', 3, 899.00, 'LG-001');

INSERT INTO fornecedor (nome, telefone) VALUES
('Tech Fornecedora', '11-3000-1000'),
('Distribuidor XYZ', '21-2000-2000');

INSERT INTO estoque (id_produto, quantidade) VALUES
(1, 15),
(2, 50),
(3, 30),
(4, 8);

INSERT INTO entrada (id_produto, id_fornecedor, quantidade) VALUES
(1, 1, 10),
(2, 2, 50);

INSERT INTO saida (id_produto, quantidade) VALUES
(1, 2),
(2, 5);
