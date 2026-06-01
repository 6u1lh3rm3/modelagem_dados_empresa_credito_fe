CREATE DATABASE FlexEmpresta
CHARACTER SET utf8mb4
COLLATE utf8mb4_general_ci;

USE flexempresta;

create table if not exists tabeladepartamentos(
	id_departamento varchar(20) primary key,
    nomedepartamento varchar(50) not null,
    numerodepartamento int not null,
    id_colaborador varchar(20)
);

create table if not exists tabelacolaboradores (
	id_colaborador varchar(20) primary key,
    nomecolaborador varchar(50) not null,
    cpfcolaborador char(11) not null,
    telefonecolaborador varchar(11) not null,
    salario decimal(10,2) not null,
    emailcolaborador varchar(50) not null,
    cargo varchar(50) not null,
    id_departamento varchar(20),
    
    foreign key(id_departamento) references tabeladepartamentos(id_departamento)
);

alter table tabeladepartamentos add foreign key(id_colaborador) references tabelacolaboradores(id_colaborador);

CREATE TABLE IF NOT EXISTS tabelaclientes (
	id_cliente int primary key auto_increment,
    nome varchar(50) not null,
    cpf varchar(11) not null,
    email varchar(50) not null,
    datanascimento date not null,
    rua varchar(50) not null,
    bairro varchar(50) not null,
    cidade varchar(50) not null,
    estado char(2) not null,
    cep char(8) not null,
    id_colaborador varchar(20)
);

alter table tabelaclientes add foreign key(id_colaborador) references tabelacolaboradores(id_colaborador);

create table if not exists tabelatelefones (
	id_telefone int primary key auto_increment,
    telefone varchar(11) not null check(telefone >= 2),
    id_cliente int,
    
    foreign key(id_cliente) references tabelaclientes(id_cliente)
);

create table if not exists tabelascorecredito (
	id_score int primary key auto_increment,
    dataconsulta date not null,
    fonte varchar(20) not null,
    pontuacao int not null,
    justificativa text(250),
    id_cliente int,
    
    foreign key(id_cliente) references tabelaclientes(id_cliente)
);

create table if not exists tabelaconta (
	id_conta int primary key auto_increment,
    numeroconta int not null,
    tipoconta varchar(20) not null,
    saldo decimal(10,2) not null,
    dataabertura date not null
);

create table if not exists tabelaclienteconta (
	id_cliente int,
	id_conta int,
    
    primary key(id_cliente, id_conta),
    
    foreign key(id_cliente) references tabelaclientes(id_cliente),
    foreign key(id_conta) references tabelaconta(id_conta)
);

create table if not exists tabelaemprestimo (
	id_emprestimo int primary key auto_increment,
    prazo int not null,
    datainicio date not null,
    tipo varchar(20) not null,
    valor decimal(10,2) not null,
    statusemprestimo boolean not null,
    id_cliente int,
    
    foreign key(id_cliente) references tabelaclientes(id_cliente)
);

create table if not exists tabelapagamentos (
	id_pagamento int primary key auto_increment,
    datapagamento date not null,
    statuspagamento boolean not null,
    valor decimal(10,2) not null,
    id_emprestimo int,
    
    foreign key(id_emprestimo) references tabelaemprestimo(id_emprestimo)
);