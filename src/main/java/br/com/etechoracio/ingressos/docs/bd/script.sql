
CREATE DATABASE OFICINA_SABATINA;

USE OFICINA_SABATINA;

-- TABELA ALUNO
CREATE TABLE TBL_ALUNA (
                           ID_ALUNO BIGINT PRIMARY KEY IDENTITY,
                           TX_NOME VARCHAR(150),
                           TX_EMAIL VARCHAR(150),
                           TX_TELEFONE VARCHAR(20),
                           DT_NASCIMENTO DATE
);

-- TABELA OFICINA
CREATE TABLE TBL_OFICINA (
                             ID_OFICINA BIGINT PRIMARY KEY IDENTITY,
                             TX_NOME_OFICINA VARCHAR(150),
                             TX_TUTOR VARCHAR(50),
                             HR_HORARIO TIME,
                             TP_SALA VARCHAR(50),
                             NR_QUANTIDADE_VAGAS INT,
                             NR_TOTAL_INSCRITOS INT,
                             TX_STATUS BIT
);

-- TABELA PROFESSOR
CREATE TABLE TBL_TUTOR (
                           ID_PROFESSOR BIGINT PRIMARY KEY IDENTITY,
                           TX_NOME VARCHAR(150),
                           TX_EMAIL VARCHAR(150),
                           TX_ESPECIALIDADE SMALLINT
);

DROP TABLE TBL_TUTORES;
INSERT INTO TBL_ALUNA
(TX_NOME, TX_EMAIL, TX_TELEFONE, DT_NASCIMENTO)
VALUES
    ('João Silva', 'joao@email.com', '11999999999', '2008-05-10'),
    ('Matheus Oliveira', 'matheus@email.com', '1198888888', '2009-10-06'),
    ('Camila Silva', 'camila@email.com', '11999999997', '1999-09-19'),
    ('Charlotte Aitchson', 'charli@email.com', '11999999995', '1988-07-10'),
    ('Sabrina Chaves', 'sabrina@email.com', '11999999994', '2000-03-20'),
    ('Priscila Barbosa', 'priscila@email.com', '11999999993', '2009-08-10'),
    ('Tatiana Martha', 'tatiana@email.com', '11999999992', '2008-04-19'),
    ('Jonatha Pereira', 'jonatha@email.com', '11999999991', '1995-08-30'),
    ('Henrique Stilos', 'henrique@email.com', '11999999987', '2008-06-26'),
    ('Olivia Rogeria', 'olivia@email.com', '11999999967', '1999-02-07'),
    ('Connor Stilos', 'connor@email.com', '11999999956', '2007-04-09'),
    ('Conan Silva', 'conan@email.com', '11999999978', '2005-12-30'),
    ('Gabriel Medina', 'gabriel@email.com', '11999999942', '2000-05-20'),
    ('Juliana Barbosa', 'juliana@email.com', '11999999932', '2000-08-19'),
    ('Renata Cardoso', 'renata@email.com', '11999999980', '2010-05-24'),
    ('Leticia Madeira', 'leticia@email.com', '11999999960', '2008-11-12'),
    ('Amala Maria', 'amala@email.com', '11999999923', '2000-11-11'),
    ('Amanda Costa', 'amanda.costa@email.com', '11987654321', '2007-03-15'),
    ('Lucas Ferreira', 'lucas.ferreira@email.com', '11976543210', '2008-06-22'),
    ('Beatriz Santos', 'beatriz.santos@email.com', '11965432109', '2006-11-08'),
    ('Pedro Henrique', 'pedro.henrique@email.com', '11954321098', '2009-01-19'),
    ('Isabela Martins', 'isabela.martins@email.com', '11943210987', '2005-09-27'),
    ('Rafael Almeida', 'rafael.almeida@email.com', '11932109876', '2007-12-04'),
    ('Eduarda Rodrigues', 'eduarda.rodrigues@email.com', '11921098765', '2008-04-13'),
    ('Felipe Carvalho', 'felipe.carvalho@email.com', '11910987654', '2006-07-30'),
    ('Marion Albuquerque', 'marion@email.com', '11999887769', '2000-02-11');



INSERT INTO TBL_OFICINAS
(TX_NOME_OFICINA, TX_TUTOR, HR_HORARIO, TP_SALA, NR_QUANTIDADE_VAGAS, NR_TOTAL_INSCRITOS, TX_STATUS)
VALUES
    ('Informática', 'Jorge Petrolio', '14:00:00', 'Sala 01', 15, 10, 'DISPONIVEL'),
    ('Matematica', 'Paula Mayumi', '15:00:00', 'Sala 02', 15, 9, 'DISPONIVEL'),
    ('Biologia', 'Pietra Szul', '16:00:00', 'Sala 03', 15, 7, 'DISPONIVEL');


INSERT INTO TBL_TUTORES
(TX_NOME, TX_EMAIL, TX_ESPECIALIDADE)
VALUES
    ('Jorge Petrolio', 'petrolino@email.com', 'Informatica'),
    ('Paula Mayumi', 'mayumi@gmail.com' , 'Matemática'),
    ('Pietra Szul', 'szul@gmail.com' , 'Biologia');



SELECT * FROM TBL_ALUNA;
SELECT * FROM TBL_OFICINA;
SELECT * FROM TBL_TUTOR;
