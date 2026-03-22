create database if not exists dbescola;


use dbescola;

create table if not exists alunos(

	id int unsigned primary key auto_increment,
    nome varchar(100) not null,
    curso varchar(100) not null,
    idade int not null check ( idade >= 16),
    cidade varchar(200) not null
);

create table if not exists cursos(
	
	id int unsigned primary key auto_increment,
    nome varchar(100) not null,
    carga_horaria varchar(50) not null,
	valor decimal(10,2) not null
    
);

create table if not exists matriculas(
		
	id int unsigned primary key auto_increment,
    id_alunos int not null,
    id_cursos int not null,
    data_matricula date
    
);


insert into alunos(nome,curso,idade,cidade) values ('Ana', 'Ciência da computação', 16, 'São Paulo');
insert into alunos(nome,curso,idade,cidade) values ('João', 'Estátistica', 20, 'São Paulo');
insert into alunos(nome,curso,idade,cidade) values ('Pâmela', 'Matemática', 22, 'São Paulo');
insert into alunos(nome,curso,idade,cidade) values ('Edwiller', 'Física', 26, 'São Paulo');
insert into alunos(nome,curso,idade,cidade) values ('Kauê', 'Letras', 30, 'São Paulo');
insert into alunos(nome,curso,idade,cidade) values ('Myrella', 'Direito',32, 'São Paulo');
insert into alunos(nome,curso,idade,cidade) values ('Victor', 'Medicina', 36, 'São Paulo');
insert into alunos(nome,curso,idade,cidade) values ('Marcus', 'Engenharia Civil', 21, 'São Paulo');
insert into alunos(nome,curso,idade,cidade) values ('Álvaro', 'Engenharia Elétrica', 25, 'São Paulo');
insert into alunos(nome,curso,idade,cidade) values ('Elis', 'Engenharia de Software', 20, 'São Paulo');

select * from alunos;

insert into cursos(nome,carga_horaria,valor) values ('Ciência da Computação','4 anos',15000);
insert into cursos(nome,carga_horaria,valor) values ('Medicina','9 anos',100000);
insert into cursos(nome,carga_horaria,valor) values ('Engenharia de Software','7 anos',90000);
insert into cursos(nome,carga_horaria,valor) values ('Direito','7 anos',90000);
insert into cursos(nome,carga_horaria,valor) values ('Letras','4 anos',10000);

select * from cursos;

insert into matriculas(id_alunos, id_cursos, data_matricula) values (1,1,'2026-04-10');
insert into matriculas(id_alunos, id_cursos, data_matricula) values (2,2,'2027-04-10');
insert into matriculas(id_alunos, id_cursos, data_matricula) values (3,3,'2028-04-10');
insert into matriculas(id_alunos, id_cursos, data_matricula) values (4,4,'2029-04-10');
insert into matriculas(id_alunos, id_cursos, data_matricula) values (5,5,'2030-04-10');
insert into matriculas(id_alunos, id_cursos, data_matricula) values (6,1,'2031-04-10');
insert into matriculas(id_alunos, id_cursos, data_matricula) values (7,2,'2032-04-10');
insert into matriculas(id_alunos, id_cursos, data_matricula) values (8,3,'2033-04-10');
insert into matriculas(id_alunos, id_cursos, data_matricula) values (9,4,'2034-04-10');
insert into matriculas(id_alunos, id_cursos, data_matricula) values (10,5,'2035-04-10');

select * from matriculas;

update alunos set cidade = 'Rio Branco' where id = 1;

update cursos set valor = valor * 1.10 where id = 1;

update alunos set idade = 19 where id = 1;

update alunos set idade = 30 where id = 2;

alter table alunos add email varchar(100);

alter table cursos add nivel varchar(50);

alter table alunos modify nome varchar(200);

delete from alunos where id = 1;

SET SQL_SAFE_UPDATES = 0;
DELETE FROM matriculas
WHERE id_cursos = 2;

alter table alunos drop column email;

drop table matriculas;

drop table alunos;

drop table cursos;

drop database dbescola;
