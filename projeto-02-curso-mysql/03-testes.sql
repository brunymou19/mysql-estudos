
use teste;

create table tb_pessoa
(
	id int serial default value,
    cpf char(11) not null,
    nome_completo varchar(65)
);

create table tb_endereco
(
	id int serial default value,
    rua varchar(100) not null,
    bairro varchar(40) not null,
    numero varchar(15) not null,
    pessoa_id int not null,
    constraint fk_tb_pessoa_tb_endereco_pessoa_id foreign key(pessoa_id)
    references tb_pessoa(id)
);

alter table tb_pessoa
modify column eh_ativo bit not null default 1;

create table tb_teste
(
	id int,
    fk_id int
);

alter table tb_teste
add constraint fk_tb_pessoa foreign key(fk_id) references tb_pessoa(id);

alter table tb_teste 
drop constraint fk_tb_teste_tb_pessoa;


insert into tb_pessoa
values
(4, '55555555555','nome completo', 1);

insert into tb_endereco
(rua, bairro, numero, pessoa_id)
values
('1 de maio', 'liberdade', '321A', 1);

update tb_endereco set numero = '322B', bairro = 'Santana' where id = 1;

delete from tb_pessoa where id = 2;

select *from tb_pessoa;
select *from tb_endereco;

INSERT INTO tb_pessoa (nome_completo, cpf)
VALUES
('marcos','33333333333'),
('marcus','44444444444'),
('markus','55555555555');

SELECT * FROM tb_pessoa
where soundex(nome_completo) = soundex ('marcos');

