create database tech character set utf8mb4 collate utf8mb4_unicode_ci;


use tech;

create table departamento(
	cod_dpto varchar(5) primary key,
    nome varchar(50) not null,
    local varchar(30),
    telefone varchar(15)
);

create table funcionario(
    id int primary key auto_increment,
    nome_func varchar(150) not null,
    cargo varchar(100) not null,
    salario decimal(10,2),
    cod_dpto varchar(5),
    foreign key (cod_dpto) references departamento (cod_dpto)
);

insert into departamento(cod_dpto, nome, local, telefone) values
	('D1', 'TI', 'BLOCO A', '3333-1000'),
    ('D2', 'FINANCEIRO', 'BLOCO B', '3333-2000'),
    ('D3', 'MARKETING', 'BLOCO C', '3333-2000');
    
    
insert into funcionario(nome_func, cargo, salario, cod_dpto) values
	('Ana Souza', 'Analista', 4500.00,'D1'),
    ('Bruno Lima', 'Desenvolvedor', 5200.00,'D1'),
    ('Carla Dias', 'Contadora', 4800.00,'D2'),
    ('Diego Rocha', 'Assistente', 2900.00,'D2'),
    ('Elisa Prado', 'Designer', 4100.00,'D3');
    
    

    
    
    
select * from funcionario where salario > 4000 order by salario desc;

select * from funcionario where salario between 4000 and 4800;


select 
	f.nome_func as funcionario,
    f.cargo,
    
    d.nome as departamento
    from departamento d
    inner join funcionario f 
    on d.cod_dpto = f.cod_dpto;
    
    
select cod_dpto as departamento , count(cod_dpto) as quantidade from funcionario group by cod_dpto;


select 
	d.nome as departamento, 
	round(avg(f.salario),2) as 'média de salarios',
	min(f.salario) as 'Menor Salário', 
    max(f.salario) as 'maior salario',   
    sum(f.salario) as total from funcionario f
    join departamento d on d.cod_dpto = f.cod_dpto
    group by d.nome;
    
    
    select nome_func, salario,
		case
			when salario < 3500 then 'Baixa'
            when salario < 5000 then 'Média'
            else 'Alta'
		end as faixa
        from funcionario;







