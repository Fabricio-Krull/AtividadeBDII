CREATE DATABASE "fabriciobd";

USE "fabriciobd";

CREATE TABLE clientes(
    cliente_id INT PRIMARY KEY,
    nome VARCHAR(100),
    fone VARCHAR(15),
    data_criacao DATETIME,
    data_atualizacao DATETIME
);

CREATE TABLE vendas(
    venda_id INT PRIMARY KEY,
    data_venda DATETIME,
    valor_total DECIMAL(10,2),
    status_venda CHAR(1),
    cliente_id INT FOREIGN KEY (cliente_id) REFERENCES clientes(cliente_id),
    data_criacao DATETIME,
    data_atualizacao DATETIME
);

CREATE TABLE categorias(
    categoria_id INT PRIMARY KEY,
    nome VARCHAR(100),
    data_criacao DATETIME,
    data_atualizacao DATETIME
);

CREATE TABLE produtos(
    produto_id INT PRIMARY KEY,
    codigo_barra VARCHAR(13),
    descricao VARCHAR(100),
    estoque DECIMAL(10,3),
    estoque_min DECIMAL(10,3),
    preco_unitario DECIMAL(10,2),
    categoria_id INT FOREIGN KEY (categoria_id) REFERENCES categorias(categoria_id),
    data_criacao DATETIME,
    data_atualizacao DATETIME
);

CREATE TABLE itens_vendas(
    itens_id INT PRIMARY KEY,
    qtde_venda DECIMAL(10, 3),
    valor_venda DECIMAL(10, 2),
    venda_id INT FOREIGN KEY (venda_id) REFERENCES vendas(venda_id),
    produto_id INT FOREIGN KEY (produto_id) REFERENCES produtos(produto_id),
    data_criacao DATETIME,
    data_atualizacao DATETIME
);