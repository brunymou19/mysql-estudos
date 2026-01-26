SELECT
SUM(iv.quantidade * p.preco) AS valor_total_vendido
FROM itens_venda iv
JOIN produtos p ON iv.id_produto = p.id_produto;

SELECT 
c.nome,
SUM(iv.quantidade * p.preco) AS total_gasto
FROM clientes c
JOIN vendas v ON c.id_cliente = v.id_cliente
JOIN itens_venda iv ON v.id_venda = iv.id_venda
JOIN produtos p ON iv.id_produto = p.id_produto
GROUP BY c.nome;

SELECT 
p.nome,
SUM(iv.quantidade) AS total_vendido
FROM itens_venda iv
JOIN produtos p ON iv.id_produto = p.id_produto
GROUP BY p.nome
ORDER BY total_vendido DESC
LIMIT 1;

SELECT 
p.nome,
SUM(iv.quantidade * p.preco) AS faturamento
FROM itens_venda iv
JOIN produtos p ON iv.id_produto = p.id_produto
GROUP BY p.nome
ORDER BY faturamento DESC
LIMIT 1;

SELECT 
YEAR(data_venda) AS ano,
COUNT(*) AS total_vendas
FROM vendas
GROUP BY ano;

SELECT 
c.id_cliente,
c.nome
FROM clientes c
LEFT JOIN vendas v ON c.id_cliente = v.id_cliente
WHERE v.id_venda IS NULL;

SELECT 
SUM(iv.quantidade * p.preco) / COUNT(DISTINCT v.id_venda) AS ticket_medio
FROM vendas v
JOIN itens_venda iv ON v.id_venda = iv.id_venda
JOIN produtos p ON iv.id_produto = p.id_produto;
