CREATE DATABASE db_suicidios;
USE db_suicidios;

CREATE TABLE Estados (
    id_estado INT PRIMARY KEY,
    sigla_estado VARCHAR(2) NOT NULL
);

CREATE TABLE Estado_civil (
    id_estado_civil INT PRIMARY KEY,
    estciv VARCHAR(50) NOT NULL
);

CREATE TABLE Escolaridade (
    id_escolaridade INT PRIMARY KEY,
    esc VARCHAR(100) NOT NULL
);

CREATE TABLE Causas (
    id_causa INT PRIMARY KEY,
    causabas VARCHAR(10) NOT NULL,
    causabas_o VARCHAR(100)
);

CREATE TABLE Suicidios (
    id INT PRIMARY KEY,
    ano INT NOT NULL,
    idade INT,
    sexo VARCHAR(1),
    estado_id INT,
    estado_civil_id INT,
    escolaridade_id INT,
    causa_id INT,
    FOREIGN KEY (estado_id) REFERENCES Estados(id_estado),
    FOREIGN KEY (estado_civil_id) REFERENCES Estado_civil(id_estado_civil),
    FOREIGN KEY (escolaridade_id) REFERENCES Escolaridade(id_escolaridade),
    FOREIGN KEY (causa_id) REFERENCES Causas(id_causa)
);


INSERT INTO Estados (id_estado, sigla_estado) VALUES 
(1, 'AC'), (2, 'AL'), (3, 'AM'), (4, 'AP'), (5, 'BA'), 
(6, 'CE'), (7, 'DF'), (8, 'ES'), (9, 'GO'), (10, 'MA'), 
(11, 'MG'), (12, 'MS'), (13, 'MT'), (14, 'PA'), (15, 'PB'), 
(16, 'PE'), (17, 'PI'), (18, 'PR'), (19, 'RJ'), (20, 'RN'), 
(21, 'RO'), (22, 'RR'), (23, 'RS'), (24, 'SC'), (25, 'SE'), 
(26, 'SP'), (27, 'TO');

INSERT INTO Estado_civil (id_estado_civil, estciv) VALUES 
(1, 'Solteiro'), 
(2, 'Casado'), 
(3, 'Separado judicialmente'), 
(4, 'Viúvo(a)'), 
(5, 'União consensual'),
(6, 'NA');

INSERT INTO Escolaridade (id_escolaridade, esc) VALUES 
(1, 'Nenhuma'), 
(2, 'NA'), 
(3, 'de 1 a 3 anos'), 
(4, 'de 4 a 7 anos'), 
(5, 'de 8 a 11 anos'), 
(6, '12 e mais');

INSERT INTO Causas (id_causa, causabas, causabas_o) VALUES 
(1, 'X749', 'Y249'),
(2, 'X704', 'X704'),
(3, 'X700', 'X700'),
(4, 'X709', 'X709'),
(5, 'X803', 'W199'),
(6, 'X740', 'X740'),
(7, 'X840', 'Y340'),
(8, 'X708', 'X708'),
(9, 'X649', 'X649'),
(10, 'X648', 'X648'),
(11, 'X700', 'Y200'),
(12, 'X706', 'X706'),
(13, 'X828', 'X828'),
(14, 'X760', 'X760'),
(15, 'X808', 'X808'),
(16, 'X689', 'X689'),
(17, 'X718', 'X718'),
(18, 'X700', 'R98'),
(19, 'X798', 'X798'),
(20, 'X802', 'X802'),
(21, 'X780', 'X780');

INSERT INTO Suicidios (id, ano, idade, sexo, estado_id, estado_civil_id, escolaridade_id, causa_id) VALUES 
(1, 2015, 76, 'M', 26, 2, 4, 1),
(2, 2010, 44, 'M', 6, 1, 3, 2),
(3, 2011, 45, 'F', 23, 1, 2, 18),
(4, 2015, 64, 'M', 20, 2, 2, 18),
(5, 2016, 45, 'M', 26, 6, 2, 4),
(6, 2017, 70, 'M', 23, 2, 4, 4),
(7, 2010, 51, 'M', 6, 2, 3, 4),
(8, 2017, 74, 'M', 10, 2, 1, 4),
(9, 2013, 28, 'M', 5, 1, 5, 5),
(10, 2012, 64, 'M', 26, 6, 2, 6),
(11, 2010, 43, 'F', 23, 2, 2, 18),
(12, 2016, 30, 'M', 19, 1, 2, 7),
(13, 2019, 37, 'M', 6, 6, 2, 8),
(14, 2013, 22, 'M', 6, 1, 2, 9),
(15, 2013, 50, 'F', 23, 6, 2, 10),
(16, 2018, 73, 'M', 13, 6, 4, 18),
(17, 2013, 39, 'M', 6, 1, 2, 4),
(18, 2011, 34, 'M', 23, 1, 2, 18),
(19, 2011, 17, 'F', 4, 1, 2, 4),
(20, 2017, 42, 'M', 19, 1, 4, 18),
(21, 2017, 43, 'M', 15, 2, 1, 6),
(22, 2019, 48, 'M', 15, 1, 2, 18),
(23, 2018, 31, 'M', 24, 1, 5, 18),
(24, 2012, 61, 'M', 23, 2, 2, 12),
(25, 2017, 59, 'F', 18, 2, 5, 13),
(26, 2019, 83, 'M', 17, 2, 1, 18),
(27, 2012, 33, 'M', 23, 2, 1, 18),
(28, 2015, 38, 'M', 18, 1, 4, 18),
(29, 2018, 54, 'F', 23, 2, 4, 18),
(30, 2017, 26, 'M', 16, 1, 4, 18),
(31, 2016, 60, 'M', 15, 6, 2, 18),
(32, 2010, 39, 'F', 26, 6, 2, 14),
(33, 2014, 29, 'M', 23, 1, 2, 15),
(34, 2015, 31, 'F', 26, 1, 2, 6),
(35, 2017, 33, 'M', 26, 5, 4, 2),
(36, 2012, 38, 'M', 26, 2, 4, 16),
(37, 2016, 42, 'M', 8, 2, 4, 18),
(38, 2019, 30, 'F', 16, 6, 5, 18),
(39, 2017, 32, 'M', 23, 6, 4, 18),
(40, 2019, 30, 'M', 22, 1, 2, 17),
(41, 2012, 17, 'M', 18, 1, 5, 18),
(42, 2014, 59, 'M', 26, 2, 2, 4),
(43, 2018, 69, 'M', 26, 2, 2, 18),
(44, 2010, 27, 'F', 26, 6, 5, 18),
(45, 2019, 27, 'F', 27, 1, 4, 8),
(46, 2014, 25, 'M', 6, 1, 5, 18),
(47, 2018, 65, 'M', 18, 6, 4, 18),
(48, 2012, 30, 'M', 14, 1, 4, 16),
(49, 2010, 76, 'M', 6, 2, 2, 18),
(50, 2018, 27, 'M', 12, 1, 2, 8),
(51, 2011, 26, 'M', 11, 1, 2, 4),
(52, 2019, 38, 'M', 6, 6, 4, 18),
(53, 2013, 41, 'M', 23, 1, 2, 18),
(54, 2010, 16, 'F', 16, 6, 2, 18),
(55, 2014, 19, 'M', 26, 1, 5, 19),
(56, 2017, 44, 'M', 26, 2, 2, 18),
(57, 2012, 14, 'M', 18, 1, 4, 20),
(58, 2016, 42, 'M', 23, 2, 5, 18),
(59, 2012, 45, 'F', 26, 1, 2, 17),
(60, 2013, 57, 'F', 24, 2, 4, 21);



CREATE VIEW vw_idade_sexo_estado AS
SELECT 
    s.idade, 
    s.sexo, 
    e.sigla_estado 
FROM Suicidios s
JOIN Estados e ON s.estado_id = e.id_estado;

CREATE VIEW vw_total_por_estado AS
SELECT 
    e.sigla_estado, 
    COUNT(s.id) AS total_registros 
FROM Suicidios s
JOIN Estados e ON s.estado_id = e.id_estado
GROUP BY e.sigla_estado;

CREATE VIEW vw_top10_estados AS
SELECT 
    e.sigla_estado, 
    COUNT(s.id) AS total_casos 
FROM Suicidios s
JOIN Estados e ON s.estado_id = e.id_estado
GROUP BY e.sigla_estado
ORDER BY total_casos DESC
LIMIT 10; 

CREATE VIEW vw_casos_por_escolaridade AS
SELECT 
    esc.esc AS nivel_escolaridade, 
    COUNT(s.id) AS total_casos 
FROM Suicidios s
JOIN Escolaridade esc ON s.escolaridade_id = esc.id_escolaridade
GROUP BY esc.esc;

CREATE VIEW vw_casos_por_estado_civil AS
SELECT 
    ec.estciv AS estado_civil, 
    COUNT(s.id) AS total_registros 
FROM Suicidios s
JOIN Estado_civil ec ON s.estado_civil_id = ec.id_estado_civil
GROUP BY ec.estciv;

CREATE VIEW vw_media_idade_estado AS
SELECT 
    e.sigla_estado, 
    CAST(AVG(s.idade) AS DECIMAL(10,2)) AS media_idade 
FROM Suicidios s
JOIN Estados e ON s.estado_id = e.id_estado
GROUP BY e.sigla_estado;

CREATE VIEW vw_relatorio_casos AS
SELECT 
    e.sigla_estado AS estado, 
    ec.estciv AS estado_civil, 
    esc.esc AS escolaridade, 
    c.causabas_o AS causas, 
    COUNT(s.id) AS quantidade_casos
FROM Suicidios s
JOIN Estados e ON s.estado_id = e.id_estado
JOIN Estado_civil ec ON s.estado_civil_id = ec.id_estado_civil
JOIN Escolaridade esc ON s.escolaridade_id = esc.id_escolaridade
JOIN Causas c ON s.causa_id = c.id_causa
GROUP BY 
    e.sigla_estado, 
    ec.estciv, 
    esc.esc, 
    c.causabas_o;
    
