-- Atividade 1 : Banco de dados RH
CREATE DATABASE db_rh;
USE db_rh;

CREATE TABLE tb_colaboradores(
	id bigint AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    cargo VARCHAR(255) NOT NULL,
    departamento VARCHAR(255) NOT NULL,
    salario DECIMAL (10,2) NOT NULL,
    PRIMARY KEY(id)
);

INSERT INTO tb_colaboradores(nome, cargo, departamento, salario)
VALUE("Vitor Fogaça", "Gerente de Recrutamento", "Recursos Humanos", 9400.00);
INSERT INTO tb_colaboradores(nome, cargo, departamento, salario)
VALUE("Nívea Fogaça", "Jovem Aprendiz", "Market", 1900.00);
INSERT INTO tb_colaboradores(nome, cargo, departamento, salario)
VALUE("Carmen Campos", "Gerente de Qualidade", "Qualidade", 12000.00);
INSERT INTO tb_colaboradores(nome, cargo, departamento, salario)
VALUE("Régis Fogaça", "Supervisor de Qualidade", "Qualidade", 15000.00);
INSERT INTO tb_colaboradores(nome, cargo, departamento, salario)
VALUE("Lauren Fogaça", "Desenvolvedora", "TI", 9500.00);

SELECT * FROM tb_colaboradores;

SELECT * FROM tb_colaboradores WHERE salario > 2000;
SELECT * FROM tb_colaboradores WHERE salario < 2000;

UPDATE tb_colaboradores
SET salario = 2300.00
WHERE id = 2;

SELECT * FROM tb_colaboradores WHERE id = 2;