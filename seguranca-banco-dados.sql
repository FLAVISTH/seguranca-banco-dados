-- =========================
-- BANCO SEGURANCA_BD
-- =========================

CREATE DATABASE seguranca_bd;
USE seguranca_bd;

CREATE TABLE usuarios (
    id INT PRIMARY KEY,
    nome VARCHAR(100),
    cargo VARCHAR(50),
    salario DECIMAL(10,2)
);

INSERT INTO usuarios VALUES
(1, 'Joao', 'Gerente', 8000),
(2, 'Maria', 'RH', 6000),
(3, 'Carlos', 'Estagiario', 1500);

SELECT * FROM usuarios;

CREATE TABLE clientes (
    id INT PRIMARY KEY,
    nome VARCHAR(100),
    cpf VARCHAR(14),
    telefone VARCHAR(20)
);

-- =========================
-- USUARIO ALUNO
-- =========================

CREATE USER 'aluno'@'localhost'
IDENTIFIED BY '123456';

GRANT SELECT, INSERT
ON seguranca_bd.*
TO 'aluno'@'localhost';

-- =========================
-- BANCO ESCOLA
-- =========================

CREATE DATABASE escola;
USE escola;

CREATE TABLE alunos (
    id INT PRIMARY KEY,
    nome VARCHAR(100),
    nota DECIMAL(5,2)
);

-- =========================
-- USUARIO PROFESSOR
-- =========================

CREATE USER 'professor'@'localhost'
IDENTIFIED BY '123456';

GRANT SELECT, UPDATE
ON escola.alunos
TO 'professor'@'localhost';

-- =========================
-- USUARIO VISITANTE
-- =========================

CREATE USER 'visitante'@'localhost'
IDENTIFIED BY '123456';

GRANT SELECT
ON escola.alunos
TO 'visitante'@'localhost';

-- =========================
-- TESTES DE PERMISSAO
-- =========================

DELETE FROM alunos WHERE id = 1;
DROP TABLE alunos;
UPDATE alunos SET nota = 10 WHERE id = 1;

-- =========================
-- ADMINISTRADOR
-- =========================

CREATE USER 'admin'@'localhost'
IDENTIFIED BY 'admin123';

GRANT ALL PRIVILEGES
ON escola.*
TO 'admin'@'localhost';

-- =========================
-- OUTROS USUARIOS
-- =========================

CREATE USER 'prof'@'localhost'
IDENTIFIED BY '123456';

GRANT SELECT, UPDATE
ON escola.alunos
TO 'prof'@'localhost';

CREATE USER 'aluno2'@'localhost'
IDENTIFIED BY '123456';

GRANT SELECT
ON escola.alunos
TO 'aluno2'@'localhost';

CREATE USER 'visitante2'@'localhost'
IDENTIFIED BY '123456';

GRANT SELECT
ON escola.alunos
TO 'visitante2'@'localhost';

-- =========================
-- ATUALIZAR PERMISSOES
-- =========================

FLUSH PRIVILEGES;