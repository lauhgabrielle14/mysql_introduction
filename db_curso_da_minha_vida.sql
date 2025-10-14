CREATE DATABASE db_curso_da_minha_vida;
USE db_curso_da_minha_vida;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT,
    nome_categoria VARCHAR(255) NOT NULL,
    nivel VARCHAR(255) NOT NULL,
    linguagem_principal VARCHAR(255),
    
    PRIMARY KEY (id)
);

CREATE TABLE tb_cursos (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    valor DECIMAL(8, 2) NOT NULL,
    duracao_horas INT NOT NULL,
    instrutor VARCHAR(255) NOT NULL,
    certificado BOOLEAN NOT NULL,
    categoria_id BIGINT,
    
    PRIMARY KEY (id),
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome_categoria, nivel, linguagem_principal) VALUES 
("Desenvolvimento Backend", "Avançado", "Java"),
("Desenvolvimento Frontend", "Intermediário", "JavaScript"),
("Análise de Dados", "Básico", "Python"),
("Gestão de Projetos", "Intermediário", "Nenhuma"),
("Design Gráfico", "Básico", "Nenhuma");

INSERT INTO tb_cursos (nome, valor, duracao_horas, instrutor, certificado, categoria_id) VALUES 
-- Desenvolvimento Backend (id = 1) - Java
("Java Masterclass", 1200.00, 150, "Prof. João Silva", TRUE, 1),
("Spring Boot Essencial", 850.00, 80, "Prof. Maria Lúcia", TRUE, 1),
-- Desenvolvimento Frontend (id = 2) - JavaScript
("React do Zero ao Pro", 750.00, 100, "Prof. Carlos José", TRUE, 2),
("JavaScript Completo", 490.00, 70, "Prof. Ana Souza", TRUE, 2),
-- Análise de Dados (id = 3) - Python
("Python para Data Science", 620.00, 90, "Prof. Ricardo Almeida", TRUE, 3),
-- Gestão de Projetos (id = 4)
("Gerenciamento Ágil", 550.00, 60, "Prof. Júlia Costa", TRUE, 4),
-- Design Gráfico (id = 5)
("Photoshop e Illustrator", 380.00, 50, "Prof. Pedro Oliveira", FALSE, 5),
("UX/UI Design", 990.00, 120, "Prof. Juliana Santos", TRUE, 5);

SELECT * FROM tb_cursos WHERE valor > 500.00;

SELECT * FROM tb_cursos WHERE valor BETWEEN 600.00 AND 1000.00;

SELECT * FROM tb_cursos WHERE nome LIKE '%J%';

SELECT tb_cursos.id, tb_cursos.nome, tb_cursos.valor, tb_cursos.instrutor, tb_cursos.duracao_horas, tb_categorias.nome_categoria, tb_categorias.linguagem_principal, tb_categorias.nivel FROM tb_cursos INNER JOIN tb_categorias ON tb_cursos.categoria_id = tb_categorias.id;

SELECT tb_cursos.nome, tb_cursos.valor, tb_cursos.instrutor, tb_categorias.nome_categoria, tb_categorias.linguagem_principal FROM tb_cursos INNER JOIN tb_categorias ON tb_cursos.categoria_id = tb_categorias.id WHERE tb_categorias.linguagem_principal = 'Java';