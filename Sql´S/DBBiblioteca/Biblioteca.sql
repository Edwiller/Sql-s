create database if not exists DBBiblioteca;

use DBBiblioteca;

create table if not exists livros(
	id int unsigned auto_increment primary key,
	titulo varchar(100)  not null,
	autor  varchar(50) unique not null,
	ano date not null,
    preco decimal(10,2) not null
);

create table if not exists alunos(
	
	id int unsigned auto_increment primary key,
    nome varchar(50) not null,
    curso varchar(50) not null,
    telefone varchar(50) unique not null
);

create table if not exists emprestimo(

	id int unsigned auto_increment primary key,
    id_aluno int unsigned unique not null,
    id_livro int unsigned unique not null,
    foreign key(id_aluno) references alunos(id),
    foreign key(id_livro) references livros(id),
    date_emprestimo datetime not null,
	data_devolucao datetime not null
);

alter table alunos add email varchar(100) not null;

alter table livros modify preco decimal(8,2) not null;

alter table alunos drop telefone;

select * from alunos;
select * from emprestimo;
select * from livros;