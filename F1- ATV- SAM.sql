create database Formula1;

use Formula1;

create table EQUIPES(
id_equipe int primary key auto_increment not null,
nome_equipe varchar(100) not null unique,
FK_PAISES_GPs_id_pais int not null
);

create table PAISES_GPs(
id_pais int primary key auto_increment not null,
nome_pais varchar(100),
id_gp int unique not null,
nome_gp varchar(100),
data_realizacao date unique,
FK_CAMPEONATOS_id_campeonato int not null
);

create table PILOTOS(
id_piloto int primary key auto_increment not null,
nome_piloto varchar(100) not null,
data_nascimento date,
FK_EQUIPES_id_equipe int not null,
FK_PAISES_GPs_id_pais int not null,
FK_PAISES_GPs_id_gp int not null
);

create table PONTUACAO_GP(
pontuacao int not null default 0,
posicao_final int not null default 0,
FK_PAISES_GPs_id_pais int not null,
FK_PAISES_GPs_id_gp int not null,
FK_PILOTOS_id_piloto int not null
);

create table CAMPEONATOS(
id_campeonato int primary key auto_increment not null,
nome_oficial varchar(100) not null,
ano year not null check(ano >= 1950)
);

alter table EQUIPES
add foreign key (FK_PAISES_GPs_id_pais)
references PAISES_GPs (id_pais);

alter table PAISES_GPs
add foreign key (FK_CAMPEONATOS_id_campeonato)
references CAMPEONATOS (id_campeonato);

alter table PILOTOS
add foreign key (FK_EQUIPES_id_equipe)
references EQUIPES (id_equipe);

alter table PILOTOS
add foreign key (FK_PAISES_GPs_id_pais)
references PAISES_GPs (id_pais);

alter table PILOTOS
add foreign key (FK_PAISES_GPs_id_gp)
references PAISES_GPs (id_gp);

alter table PONTUACAO_GP
add foreign key (FK_PAISES_GPs_id_pais)
references PAISES_GPs (id_pais);

alter table PONTUACAO_GP
add foreign key (FK_PAISES_GPs_id_gp)
references PAISES_GPs (id_gp);

alter table PONTUACAO_GP
add foreign key (FK_PILOTOS_id_piloto)
references PILOTOS (id_piloto);

insert into CAMPEONATOS(nome_oficial, ano)
values
('Campeonato Mundial de Fórmula 1', '2025'),
('Campeonato Mundial de Fórmula 1', '2024'),
('Campeonato Mundial de Fórmula 1', '2023'),
('Campeonato Mundial de Fórmula 1', '2022'),
('Campeonato Mundial de Fórmula 1', '2021'),
('Campeonato Mundial de Fórmula 1', '2020'),
('Campeonato Mundial de Fórmula 1', '2019'),
('Campeonato Mundial de Fórmula 1', '2018'),
('Campeonato Mundial de Fórmula 1', '2017'),
('Campeonato Mundial de Fórmula 1', '2016');

insert into PAISES_GPs (nome_pais, id_gp, nome_gp, data_realizacao, FK_CAMPEONATOS_id_campeonato)
values
('Brasil', 1, 'Grande Prêmio do Brasil', '2025-01-15', 1),
('Itália', 2, 'Grande Prêmio da Itália', '2025-02-15', 1),
('Alemanha', 3, 'Grande Prêmio da Alemanha', '2025-03-15', 1),
('EUA', 4, 'Grande Prêmio dos EUA', '2025-04-15', 1),
('Austrália', 5, 'Grande Prêmio da Austrália', '2025-05-15', 1),
('Inglaterra', 6, 'Grande Prêmio da Inglaterra', '2025-06-15', 1),
('Japão', 7, 'Grande Prêmio do Japão', '2025-07-15', 1),
('França', 8, 'Grande Prêmio da França', '2025-08-15', 1),
('Malásia', 9, 'Grande Prêmio da Malásia', '2025-09-15', 1),
('Hungria', 10, 'Grande Prêmio da Hungria','2025-10-15', 1);

insert into EQUIPES (nome_equipe, FK_PAISES_GPs_id_pais)
values
('Ferrari', 2),
('Mercedes', 3),
('Alpine', 8),
('Sauber', 1),
('Williams', 6),
('Racing Bulls', 2),
('Red Bull', 5),
('Mclaren', 6),
('Haas', 4),
('Aston Martin', 6);

insert into PILOTOS (nome_piloto, data_nascimento, FK_EQUIPES_id_equipe, FK_PAISES_GPs_id_pais, FK_PAISES_GPs_id_gp)
values
('Samantha Cavalcanti', '2007-05-22', 1, 10, 1),
('Tiago Silva', '2002-11-13', 2, 9, 1),
('Pávila Lemos', '2007-02-08', 3, 8, 1),
('Antônio Falcão', '1986-09-16', 4, 7, 1),
('David Silva', '1996-04-25', 5, 6, 1),
('Julya Barbosa', '2007-08-05', 6, 5, 1),
('Carla Priscila', '2007-10-23', 7, 4, 1),
('Renan Beserra', '1992-01-07', 8, 3, 1),
('Thiago Santana', '1982-06-09', 9, 2, 1),
('Estevão Bahé', '1984-12-15', 10, 1, 1);

insert into PONTUACAO_GP (pontuacao, posicao_final, FK_PAISES_GPs_id_pais, FK_PAISES_GPs_id_gp, FK_PILOTOS_id_piloto)
values
(25, 1, 1, 1, 1),
(18, 2, 1, 1, 8),
(15, 3, 1, 1, 2),
(12, 4, 1, 1, 6),
(10, 5, 1, 1, 3),
(8, 6, 1, 1, 7),
(6, 7, 1, 1, 5),
(4, 8, 1, 1, 10),
(2, 9, 1, 1, 4),
(1, 10, 1, 1,9);

/*
DELETE FROM PONTUACAO_GP
WHERE FK_PILOTOS_id_piloto = 8;
DELETE FROM PILOTOS
WHERE id_piloto = 8;

UPDATE PILOTOS
SET data_nascimento = '2005-05-22' 
WHERE id_piloto = 1;

SELECT * FROM PILOTOS
ORDER BY data_nascimento ASC;

SELECT nome_piloto, data_nascimento, FK_EQUIPES_id_equipe
FROM PILOTOS
WHERE data_nascimento > '2000-01-01' AND FK_EQUIPES_id_equipe = 6;

SELECT
    P.nome_piloto AS 'Piloto',
    E.nome_equipe AS 'Equipe'
FROM
    PILOTOS P
INNER JOIN
    EQUIPES E ON P.FK_EQUIPES_id_equipe = E.id_equipe
WHERE
    P.nome_piloto LIKE '%Silva%';

SELECT
    P.nome_piloto AS 'Piloto',
    E.nome_equipe AS 'Equipe'
FROM
    PILOTOS P
INNER JOIN
    EQUIPES E ON P.FK_EQUIPES_id_equipe = E.id_equipe
WHERE
    P.nome_piloto NOT LIKE '%Silva%';
*/