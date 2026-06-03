create table Arena (
	Id int primary key not null,
	Nome varchar(30) not null,
	capacidade int not null,
	modalidade varchar(20) not null
	);
	
	
create table Equipe (
	Id serial primary key,
	Nome varchar(30) not null,
	Tamanho int not null
	);
		
	
create table Jogador (
	Id serial primary key,
	Nome varchar (30) not null,
	Nacionalidade varchar(30) not null,
	Estado varchar(45) not null,
	Email varchar(50) not null 
	);
	
select *
from jogador
	
create table Participante (
	Id serial primary key,
	JogadorId int not null,
	Nickname varchar(30) not null,
	DataNascimento date not null,
	Telefone varchar(20) not null,
	EquipeId int not null,
	Salario decimal(10, 2) not null,
	foreign key (JogadorId) references Jogador(Id),
	foreign key (EquipeId) references Equipe(Id)
	);
	
select *
from participante
	
create table Patrocinador (
	Id int primary key,
	Nome varchar(40) not null,
	Investimento decimal(10, 2) not null
	);
	
	
create table Partida (
	Id serial primary key,
	Dia date not null,
	Horario time not null
	);
	
	
create table Ingressos (
	Id int primary key,
	Tipo varchar(10) not null,
	Preco decimal(10, 2) not null
	);


create table Espectador (
	Id serial primary key,
	IngressosId int not null,
	Nome varchar(30) not null,
	Telefone varchar(20) not null,
	Email varchar(100) not null,
	DataCadastro timestamp not null default current_timestamp,
	foreign key (IngressosId) references Ingressos(Id)
	);
	
	
create table Campeonato (
	Id serial primary key,
	PartidaId int not null,
	ArenaId int not null,
	EquipeId int not null,
	EspectadorId int not null,
	foreign key (PartidaId) references Partida(Id),
	foreign key (ArenaId) references Arena(Id),
	foreign key (EquipeId) references Equipe(Id),
	foreign key (EspectadorId) references Espectador(Id)
	);

select *
from campeonato c 
	
	
	
INSERT INTO Arena (Id, Nome, Capacidade, Modalidade) VALUES
(1, 'Arena Gamer Sul', 5000, 'CS2'),
(2, 'Arena Nexus', 4000, 'Valorant'),
(3, 'Arena Titans', 6000, 'LoL'),
(4, 'Arena Phoenix', 3500, 'Dota 2'),
(5, 'Arena Storm', 4500, 'Fortnite'),
(6, 'Arena Victory', 3000, 'CS2'),
(7, 'Arena Legends', 5500, 'LoL'),
(8, 'Arena Master', 2800, 'Valorant'),
(9, 'Arena Elite', 7000, 'Dota 2'),
(10, 'Arena Infinity', 8000, 'LoL');

-- =====================================
-- EQUIPE
-- =====================================

INSERT INTO Equipe (Nome, Tamanho) VALUES
('Dragons', 5),
('Titans', 5),
('Phoenix', 5),
('Warriors', 5),
('Sharks', 5),
('Legends', 5),
('Vikings', 5),
('Storm', 5),
('Hunters', 5),
('Falcons', 5);

-- =====================================
-- JOGADOR
-- =====================================

INSERT INTO Jogador (Nome, Nacionalidade, Estado, Email) VALUES
('Lucas Silva', 'Brasileira', 'RS', 'lucas@email.com'),
('Pedro Santos', 'Brasileira', 'SP', 'pedro@email.com'),
('Joao Oliveira', 'Brasileira', 'MG', 'joao@email.com'),
('Carlos Souza', 'Brasileira', 'PR', 'carlos@email.com'),
('Rafael Lima', 'Brasileira', 'SC', 'rafael@email.com'),
('Mateus Rocha', 'Brasileira', 'BA', 'mateus@email.com'),
('Gabriel Costa', 'Brasileira', 'GO', 'gabriel@email.com'),
('Bruno Alves', 'Brasileira', 'RJ', 'bruno@email.com'),
('Felipe Martins', 'Brasileira', 'PE', 'felipe@email.com'),
('Thiago Mendes', 'Brasileira', 'CE', 'thiago@email.com');

-- =====================================
-- PARTICIPANTE
-- =====================================

INSERT INTO Participante
(jogadorid, Nickname, DataNascimento, Telefone, EquipeId, Salario)
VALUES
(21, 'Lukzera', '2000-05-10', '51999990001', 21, 5000.00),
(22, 'PdrX', '1999-08-22', '11999990002', 22, 6500.00),
(23, 'JotaO', '2001-03-15', '31999990003', 23, 4800.00),
(24, 'KillerC', '1998-11-09', '41999990004', 24, 7000.00),
(25, 'RafaPro', '2002-01-25', '48999990005', 25, 5300.00),
(26, 'MtzGG', '2000-09-18', '71999990006', 26, 6200.00),
(27, 'Gabs', '2001-07-30', '62999990007', 27, 5900.00),
(28, 'Brunex', '1999-06-12', '21999990008', 28, 6700.00),
(29, 'Felps', '2000-12-20', '81999990009', 29, 5500.00),
(30, 'Thigas', '1998-04-03', '85999990010', 30, 7200.00);

-- =====================================
-- PATROCINADOR
-- =====================================

INSERT INTO Patrocinador (Id, Nome, Investimento) VALUES
(1, 'TechGames', 150000.00),
(2, 'MegaHardware', 250000.00),
(3, 'EnergyPro', 100000.00),
(4, 'UltraTech', 180000.00),
(5, 'PowerPlay', 120000.00),
(6, 'GameForce', 300000.00),
(7, 'CyberZone', 210000.00),
(8, 'NextLevel', 90000.00),
(9, 'MaxFPS', 275000.00),
(10, 'EagleTech', 160000.00);

-- =====================================
-- PARTIDA
-- =====================================

INSERT INTO Partida (Dia, Horario) VALUES
('2025-06-10', '14:00:00'),
('2025-06-11', '15:00:00'),
('2025-06-12', '16:00:00'),
('2025-06-13', '17:00:00'),
('2025-06-14', '18:00:00'),
('2025-06-15', '19:00:00'),
('2025-06-16', '20:00:00'),
('2025-06-17', '21:00:00'),
('2025-06-18', '13:30:00'),
('2025-06-19', '15:30:00');

-- =====================================
-- INGRESSOS
-- =====================================

INSERT INTO Ingressos (Id, Tipo, Preco) VALUES
(1, 'VIP', 250.00),
(2, 'Pista', 120.00),
(3, 'Meia', 60.00),
(4, 'VIP', 300.00),
(5, 'Pista', 150.00),
(6, 'Meia', 75.00),
(7, 'VIP', 280.00),
(8, 'Pista', 130.00),
(9, 'Meia', 65.00),
(10, 'VIP', 320.00);

-- =====================================
-- ESPECTADOR
-- =====================================

INSERT INTO Espectador
(IngressosId, Nome, Telefone, Email, DataCadastro)
VALUES
(1, 'Ana Souza', '51988880001', 'ana@email.com', CURRENT_TIMESTAMP),
(2, 'Carlos Lima', '11988880002', 'carlos@email.com', CURRENT_TIMESTAMP),
(3, 'Mariana Costa', '41988880003', 'mariana@email.com', CURRENT_TIMESTAMP),
(4, 'Fernanda Rocha', '31988880004', 'fernanda@email.com', CURRENT_TIMESTAMP),
(5, 'Juliana Alves', '48988880005', 'juliana@email.com', CURRENT_TIMESTAMP),
(6, 'Ricardo Martins', '71988880006', 'ricardo@email.com', CURRENT_TIMESTAMP),
(7, 'Patricia Gomes', '62988880007', 'patricia@email.com', CURRENT_TIMESTAMP),
(8, 'Daniel Ribeiro', '21988880008', 'daniel@email.com', CURRENT_TIMESTAMP),
(9, 'Amanda Lopes', '81988880009', 'amanda@email.com', CURRENT_TIMESTAMP),
(10, 'Bruna Pereira', '85988880010', 'bruna@email.com', CURRENT_TIMESTAMP);

-- =====================================
-- CAMPEONATO
-- =====================================

INSERT INTO Campeonato
(PartidaId, ArenaId, EquipeId, EspectadorId)
VALUES
(11, 1, 21, 1),
(12, 2, 22, 2),
(13, 3, 23, 3),
(14, 4, 24, 4),
(15, 5, 25, 5),
(16, 6, 26, 6),
(17, 7, 27, 7),
(18, 8, 28, 8),
(19, 9, 29, 9),
(20, 10, 30, 10);