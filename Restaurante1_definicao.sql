create database restaurante;

use restaurante;
create table funcionarios(
id_funcionario int auto_increment primary key,
nome VARCHAR(255),
cpf VARCHAR(14),
data_nascimento DATE,
endereco VARCHAR(255),
telefone VARCHAR(15),
email VARCHAR(100),
cargo VARCHAR(100),
salario float (10,2),
data_admissao DATE
);

create table clientes(
id_cliente int auto_increment primary key,
nome VARCHAR(255),
cpf VARCHAR(14),
data_nascimento DATE,
endereco VARCHAR(255),
telefone VARCHAR(15),
email VARCHAR(100),
data_cadastro datetime default current_timestamp
);

create table produtos(
id_produto int auto_increment primary key,
nome VARCHAR(255),
descricao TEXT,
preco DECIMAL(10,2),
categoria varchar (100)
);


create table pedidos(
id_pedido int auto_increment primary key,
id_cliente int,
foreign key (id_cliente) references clientes (id_cliente),
id_funcionario int,
foreign key (id_funcionario) references funcionarios (id_funcionario),
id_produto int,
foreign key (id_produto) references produtos (id_produto),
quantidade int,
preco float (10, 2),
data_pedido datetime default current_timestamp,
status varchar (50)
);


create table infoprodutos(
id_info int auto_increment primary key,
id_produto int,
foreign key (id_produto) references produtos (id_produto),
ingredientes text,
fornecedor varchar (255));

