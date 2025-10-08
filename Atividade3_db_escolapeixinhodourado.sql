CREATE DATABASE db_escolapeixinhodourado;
USE db_escolapeixinhodourado;

CREATE TABLE tb_estudantes (
    id bigint AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    idade INT NOT NULL,
    serie VARCHAR(255) NOT NULL,
    nota DECIMAL(4,2) NOT NULL,
    PRIMARY KEY(id)
);

INSERT INTO tb_estudantes(nome, idade, serie, nota)
VALUE("Frasncisco Sucupira", 1, "Berçário", 10.0);
INSERT INTO tb_estudantes(nome, idade, serie, nota)
VALUE("Aghata Martins", 4, "Jardim 1", 6.5);
INSERT INTO tb_estudantes(nome, idade, serie, nota)
VALUE("Lorena Silva", 2, "Maternal 1", 8.6);
INSERT INTO tb_estudantes(nome, idade, serie, nota)
VALUE("Raul Moraes", 3, "Maternal 1", 4.3);
INSERT INTO tb_estudantes(nome, idade, serie, nota)
VALUE("José Mattos", 2, "Maternal 1", 7.0);
INSERT INTO tb_estudantes(nome, idade, serie, nota)
VALUE("Heitor Lima", 2, "Maternal 1", 8.8);
INSERT INTO tb_estudantes(nome, idade, serie, nota)
VALUE("Luís Souza", 5, "Jardim 2", 5.4);
INSERT INTO tb_estudantes(nome, idade, serie, nota)
VALUE("Júlia Rodrigues", 5, "Jardim 2", 9.1);

SELECT * FROM tb_estudantes WHERE nota > 7.0;
SELECT * FROM tb_estudantes WHERE nota < 7.0;

UPDATE tb_estudantes
SET nota = 7.3
WHERE id = 5;

SELECT * FROM tb_estudantes WHERE id = 5;