CREATE DATABASE IF NOT EXISTS oficina
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE oficina;

-- 1 Cliente
create table cliente (
	idCliente int auto_increment primary key,
    nome varchar(100) not null,
    telefone varchar(20) not null,
    email varchar(100),
    tipoCliente Enum("PF","PJ")
);

-- 2 Especializaçao Pessoa Fisica
Create table ClientePf(
	idCliente int primary key,
    cpf char(14) not null unique,
    dataNascimento Date,
    constraint fk_clientepf_cliente
		foreign key (idCliente) references cliente(idCliente)
        on update cascade on delete restrict
);

-- 3 Especializaçao Pessoa Juridica
Create table ClientePj(
	idCliente int primary key,
    cnpj char(14) not null unique,
    razaoSocial varchar(140) not null,
    nomeFantasia varchar(120) not null,
    constraint fk_clientepj_cliente
		foreign key (idCliente) references cliente (idCliente)
		on update cascade on delete restrict
);

-- 4 veiculo
Create table veiculo(
idVeiculo int auto_increment primary key,
idCliente  int  not null,
placa char(7) not null unique,
modelo varchar(60) not null,
ano int not null,
cor varchar(45),
constraint fk_veiculo_cliente
	foreign key (idCliente) references cliente(idCliente)
    on update cascade on delete restrict
);
drop table mecanico;
-- 5 Mecânico
Create table mecanico(
idMecanico int auto_increment primary key,
nome varchar(100) not null,
especialista varchar(80) not null,
valorHora decimal(10,2) not null default 0.00,
ativo tinyint not null default 1
);

create table OrdemServico(
idos int auto_increment primary key,
idVeiculo int not null,
idMecanicoResponsavel  int not null,
dataAbertura datetime not null default current_timestamp,
dataConculsao datetime null,
statuOs ENUM('Aberta', 'Em Execucao', 'Aguardando Peca', 'Concluida', 'Cancelada')
        NOT NULL DEFAULT 'Aberta',
observacoes  varchar(255),
constraint fk_os_veiculo
	foreign key (idVeiculo) references veiculo(idVeiculo)
    on update cascade on delete restrict,
constraint fk_os_mecanico
	foreign key (idMecanicoResponsavel) references mecanico(idMecanico)
    on update cascade on delete restrict
);

-- 7 catalogo de serviços
Create table Servico(
idServico int auto_increment primary key,
descricao varchar(120) not null,
precoBase decimal(10,2) not null default 0.00
);

-- 8 Catalogo Estoque Peças
Create Table Peca(
idPeca int auto_increment primary key,
codigo varchar(30) not null unique,
descricao varchar(120) not null,
precoUnitario decimal(10,2) not null default 0.00,
estoqueAtual int not null default 0
);