CREATE DATABASE sistema_vendas;
USE sistema_vendas;

CREATE TABLE clientes (
	id_cliente INT PRIMARY KEY AUTO_INCREMENT, 
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(50),
    data_cadastro DATE
);

DESCRIBE clientes;

CREATE TABLE produtos (
	id_produto INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
	preco DECIMAL(10,2) NOT NULL
);

DESCRIBE produtos;

CREATE TABLE vendas (
	id_venda INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT, 
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    data_venda DATE
);

DESCRIBE vendas;

CREATE TABLE itens_venda (
	id_item INT PRIMARY KEY AUTO_INCREMENT,
    id_venda INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    
FOREIGN KEY (id_venda) REFERENCES vendas(id_venda),
FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);

DESCRIBE itens_venda;
