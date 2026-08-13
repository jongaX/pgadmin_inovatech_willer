create table solicitacao_servico(
	id_empresa varchar(100) foreign key not null,
	id_solicitacao varchar(100) primary key not null,
	data_servico varchar(10) not null,
	tipo_usuario varchar(100) foreign key not null,
	concluido boolean;
);
insert into solicitacao_servico (id_empresa, id_solicitacao, data_servico, tipo_usuario, concluido) values
	(1, 1, '01/01/2026', 'cliente', true),
	(2, 2, '11/11/2025', 'funcionário', true),
	(3, 3, '13/09/2020', 'teste', true);

create table empresa(
	id_empresa varchar(100) primary key not null,
	nome_empresa varchar(110) not null,
	contatou boolean,
	acesso_app boolean;
);
insert into empresa (id_empresa, nome_empresa, contatou, acesso_app) values
	(1, 'ronaldo inc', '01/01/2026', false, false),
	(2, 'davidspedrinho empresa', '11/11/2025', true, false),
	(3, 'empresa teste', '13/09/2020', true, true);

create table usuario(
	id_empresa varchar(100) foreign key not null,
	id_usuario varchar(100) primary key not null,
	cpf varchar(12) not null,
	nome varchar(50) not null,
	email varchar(100) not null,
	telefone varchar(13) not null,
	tipo_usuario varchar(20) primary key;
	esta_banido boolean;
);
insert into usuario (id_empresa, id_usuario, cpf, nome, email, telefone, tipo_usuario, esta_banido) values
	(1, 1, '123456789-01', 'ronaldo', 'ronaldo@gmail.com', '5512345678901', 'cliente', false),
	(2, 2, '111222333-44', 'davi ds pedrinho', 'davi@gmail.com', '5509876543211', 'funcionário', false),
	(3, 3, '000000000-00', 'teste', 'emailteste@gmail.com', '0000000000000', 'teste', false);

create table fazenda(
	id_empresa varchar(100) foreign key not null,
	id_fazenda varchar(100) primary key not null,
	cep varchar(8) not null,
	cidade varchar(50) not null,
	estado varchar(2) not null,
	numero varchar(10) not null,
	complemento varchar(100);
);
insert into fazenda (id_empresa, id_fazenda, cep, cidade, estado, numero, complemento) values
	(1, 1, '88888-888', 'são paulo', 'SP', '110',),
	(2, 2, '11111-111', 'florianópolis', 'SC', '167', 'empresa'),
	(3, 3, '00000-000', 'teste', 'TT', '0', 'teste');
	
create table relatorio(
	id_fazenda varchar(100) foreign key not null,
	id_relatorio varchar(100) primary key not null,
	entregou boolean,
	qtdPaga int not null,
	despesas int not null,
	agua_economizada varchar(15) not null;
);
insert into relatorio (id_fazenda, id_relatorio, entregou, qtdPaga, despesas, agua_economizada) values
	(1, 1, true, 100, 250, '10L'),
	(2, 2, true, 1000, 1, '10000L'),
	(3, 3, true, 500, 500, 'teste');

create table dispositivo_sensor(
	id_fazenda varchar(100) foreign key not null,
	id_sensor varchar(100) primary key not null,
	tipo_sensor varchar(30),
	status_sensor varchar(10) not null,
	data_instalacao varchar(10);
);
insert into dispositivo_sensor (id_fazenda, id_sensor, tipo_sensor, status_sensor, data_instalacao) values
	(1, 1, 'tipo 1', 'Normal', '00/00/0000'),
	(2, 2, 'tipo 2', 'Erro', '00/00/0000'),
	(3, 3, 'tipo 0', 'teste', '00/00/0000');
