INSERT INTO clientes (nome, email, data_cadastro )
VALUES 
	("Bruno", "brunin@gmail.com", "2026-01-24"),
	("Pablo", "pablito@gmail.com", "2026-01-25"),
	("Caua", "cauazera@gmail.com", "2026-01-26"),
	("Laura", "laurinha@gmail.com", "2026-01-27"),
	("Diego", "dieguito@gmail.com", "2026-01-28");

SELECT * FROM clientes;

INSERT INTO produtos (nome, preco)
VALUES 
	("Carro", 20.000),
	("Camisa", 350.00),
    ("Esteroide", 150.00),
    ("Curso", 299.00),
    ("Celular", 3.000);
    
SELECT * FROM produtos;

SELECT id_cliente, nome FROM clientes;

INSERT INTO vendas (id_cliente, data_venda)
VALUES 
	(1, "2026-02-01"),
	(2, "2026-01-25"),
    (3, "2026-02-07"),
    (4, "2026-01-27"),
    (5, "2026-03-19");
    
SELECT * FROM vendas;

SELECT id_venda FROM vendas;

SELECT id_produto, nome FROM produtos;

INSERT INTO itens_venda (id_venda, id_produto, quantidade)
VALUES 
	(1, 1, 1),
	(2, 2, 10),
    (3, 3, 50),
    (4, 4, 90),
    (5, 5, 2),
    (1, 5, 0),
    (3, 4, 0),
    (4, 3, 0),
    (2, 2, 0),
    (1, 1, 0);

SELECT * FROM itens_venda;

SELECT * FROM clientes;

SELECT COUNT(*) AS total_clientes
FROM clientes;

SELECT COUNT(*) AS total_vendas
FROM vendas;
