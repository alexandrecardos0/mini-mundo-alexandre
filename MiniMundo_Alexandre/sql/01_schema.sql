-- Criação do banco de dados
CREATE DATABASE IF NOT EXISTS mini_mundo_alexandre;
USE mini_mundo_alexandre;

-- TABELA: produto
CREATE TABLE produto (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    categoria VARCHAR(100),
    descricao TEXT,
    ativo TINYINT(1) NOT NULL DEFAULT 1
);

-- TABELA: Cliente
CREATE TABLE Cliente (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    cpf VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(255),
    telefone VARCHAR(20)
);

-- TABELA: Loja
CREATE TABLE Loja (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    cnpj VARCHAR(20) NOT NULL UNIQUE,
    endereco VARCHAR(255)
);

-- TABELA: SKU
CREATE TABLE SKU (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    id_produto BIGINT NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    cor VARCHAR(50),
    tamanho VARCHAR(50),
    preco DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_sku_produto
        FOREIGN KEY (id_produto) REFERENCES produto(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- TABELA: pedido
CREATE TABLE pedido (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    id_cliente BIGINT NOT NULL,
    id_loja BIGINT NOT NULL,
    data DATETIME NOT NULL,
    canal ENUM('ONLINE','LOJA_FISICA','MARKETPLACE') NOT NULL,
    status ENUM('ABERTO','PAGO','CANCELADO','EM_PROCESSAMENTO') NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    desconto DECIMAL(10,2),
    cupom VARCHAR(50),
    CONSTRAINT fk_pedido_cliente
        FOREIGN KEY (id_cliente) REFERENCES Cliente(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_pedido_loja
        FOREIGN KEY (id_loja) REFERENCES Loja(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- TABELA: estoque (chave primária composta)
CREATE TABLE estoque (
    sku_id BIGINT NOT NULL,
    loja_id BIGINT NOT NULL,
    quantidade INT NOT NULL,
    PRIMARY KEY (sku_id, loja_id),
    CONSTRAINT fk_estoque_sku
        FOREIGN KEY (sku_id) REFERENCES SKU(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_estoque_loja
        FOREIGN KEY (loja_id) REFERENCES Loja(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- TABELA: Item_Pedido
CREATE TABLE Item_Pedido (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    id_pedido BIGINT NOT NULL,
    id_sku BIGINT NOT NULL,
    quantidade INT NOT NULL,
    preco_unidade DECIMAL(10,2) NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_item_pedido_pedido
        FOREIGN KEY (id_pedido) REFERENCES pedido(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_item_pedido_sku
        FOREIGN KEY (id_sku) REFERENCES SKU(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- TABELA: Pagamento
CREATE TABLE Pagamento (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    id_pedido BIGINT NOT NULL,
    forma_pagamento ENUM('CARTAO','PIX','BOLETO','DINHEIRO') NOT NULL,
    gateway VARCHAR(100),
    transaction_id VARCHAR(100),
    autorizado_em DATETIME,
    capturado_em DATETIME,
    valor DECIMAL(10,2) NOT NULL,
    status ENUM('PENDENTE','CONFIRMADO','CANCELADO') NOT NULL,
    payload_json JSON,
    created_at DATETIME,
    updated_at DATETIME,
    CONSTRAINT fk_pagamento_pedido
        FOREIGN KEY (id_pedido) REFERENCES pedido(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- TABELA: troca
CREATE TABLE troca (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    id_Item_pedido BIGINT NOT NULL,
    data DATE NOT NULL,
    motivo VARCHAR(255) NOT NULL,
    itens_json JSON,
    valor_gerado DECIMAL(10,2),
    forma ENUM('VALE_COMPRA','ESTORNO','TROCA_PRODUTO') NOT NULL,
    CONSTRAINT fk_troca_item_pedido
        FOREIGN KEY (id_Item_pedido) REFERENCES Item_Pedido(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);
