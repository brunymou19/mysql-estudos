SELECT * FROM tb_categoria;
SELECT * FROM tb_cliente;
SELECT * FROM tb_detalhe_pedido;
SELECT * FROM tb_endereco;
SELECT * FROM tb_fornecedor;
SELECT * FROM tb_funcionario;
SELECT * FROM tb_pedido;
SELECT * FROM tb_produto;

SELECT 'Mysql';

SELECT current_date();

SELECT 'tb_cliente', clienteid, nomecompleto, contato, cargo from tb_cliente;

SELECT * FROM tb_pedido where frete > 50;
SELECT * FROM tb_pedido where frete < 50;
SELECT * FROM tb_pedido where frete = 50;
SELECT * FROM tb_pedido where frete >= 50;
SELECT * FROM tb_pedido where frete <> 0;

SELECT numeroPedido AS 'Numero do Pedido', clienteId AS 'Id do Cliente', current_date() 'Data da Extração' FROM tb_pedido;

select * from tb_pedido limit 5;
select * from tb_pedido order by NumeroPedido;
select * from tb_pedido order by NumeroPedido desc;
select distinct frete from tb_pedido order by frete;

select * from tb_pedido where frete >= 30 and frete <= 50;
select * from tb_pedido where frete = 0 or frete >= 50;
select * from tb_pedido where frete = 0 or frete >= 50 order by frete;
select * from tb_pedido where not frete = 0 order by frete;
select * from tb_pedido where not frete <> 0 order by frete;

select * from tb_fornecedor where cargo like 'gerente%';
select * from tb_fornecedor where cargo like '%vendas';
select * from tb_fornecedor where cargo like '%de%';

select * from tb_fornecedor where cargo = 'Gerente de Encomendas';
select * from tb_fornecedor where cargo = 'Gerente de Encomendas' or cargo = 'Gerente de Encomendas';
select * from tb_fornecedor where cargo in( 'Gerente de Encomendas', 'Gerente de Encomendas') ;
select * from tb_fornecedor where cargo not in( 'Gerente de Encomendas', 'Gerente de Encomendas') ;
select * from tb_endereco where ClienteId is null and FornecedorId is null;
select * from tb_endereco where funcionarioId is not null;

select upper('frase minuscula') 'upper';
select lower('FRASE MAIUSCULA') 'lower';
select concat('pin', 'da', 'mo', 'nha' ) 'concat';
select concat_ws('-','2024','05','05');
select locate('nova', 'cada dia e uma nova opor ...') 'locate';
select length('cada dia e uma') 'length';
select reverse ('onurb') 'reverse';
select insert('TEXTO RETORNO', 5, 5, '-MEIO-') 'insert';
select trim(BOTH ' ' FROM '  THE CLUB   ') 'trim';
select left('PALMAS-TO', 6) 'left';
select right('PALMAS-TO', 2) 'left';
select substr('ATE ONDE EU_POSSO IR?', 5, 8) 'substr';


select numeroPedido, timestampdiff(day, dataPedido, dataEntrega) 'Diferença em dias' from tb_pedido;
select timestampdiff (year, '1986-05-12', curdate());

select curdate();
select current_date();
select current_time();

select date_format(curdate(), '%d/%m/%Y');

select extract(day from curdate());
select date_add(curdate(), interval 30 day);
select datediff(curdate(), date_add(curdate(), interval -60 day));
select period_diff('201212', '201208');
select dayofyear('2015-01-31');

select cast('2021-01-01' as date);
select cast(12 as char);
select cast(12 as decimal(1,2));

select 3 + 4;
select pi();
select ceiling(12.34);
select floor(12.34);
select pow(4,2);
select sqrt(16);
select sin(pi());
select hex(1200);

select cast(123.333333 as decimal(8,2));
select round(123.333333, 2);

select max(frete) from tb_pedido;
select min(frete) from tb_pedido;
select avg(frete) from tb_pedido;
select sum(frete) from tb_pedido;

select * from tb_pedido;
select count(*) from tb_pedido;

select 'CLIENTE' clienteId from tb_endereco
union
select 'FUNCIONARIO' funcionarioId from tb_endereco
union
select 'FORNECEDOR' fornecedorId from tb_endereco;

select 'CLIENTE' clienteId from tb_endereco
union ALL
select 'FUNCIONARIO' funcionarioId from tb_endereco
union ALL
select 'FORNECEDOR' fornecedorId from tb_endereco;

select c.descricao Categoria, p.descricao Produto, round(p.preco - (p.preco * 0.02)) 'c/ desconto' from tb_produto p
join tb_categoria c on p.categoriaId = c.categoriaId
where c.descricao = 'Bebidas';

select c.descricao Categoria, p.descricao Produto, round(p.preco - (p.preco * 0.03)) 'c/ desconto' from tb_produto p
join tb_categoria c on p.categoriaId = c.categoriaId
where c.descricao = 'Laticinios';

select C.nomeCompleto 'Cliente', P.numeroPedido 'Numero pedido', F.nomeCompleto 'Funcionario' from tb_pedido P
join tb_cliente C on P.ClienteId = C.ClienteId
join tb_funcionario F on P.FuncionarioId = F.FuncionarioId;
select * from tb_cliente;


