CREATE DATABASE db_cidade_das_carnes;
USE db_cidade_das_carnes;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT,
    nome_categoria VARCHAR(255) NOT NULL,
    origem_animal VARCHAR(255) NOT NULL,
    tipo_corte VARCHAR(255) NOT NULL,
    
    PRIMARY KEY (id)
);

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    valor DECIMAL(6, 2) NOT NULL,
    peso_medio_kg DECIMAL(4, 2) NOT NULL, 
    validade_dias INT NOT NULL,
    embalagem VARCHAR(255),
    categoria_id BIGINT,
    
    PRIMARY KEY (id),
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome_categoria, origem_animal, tipo_corte) VALUES 
("Bovinas de Primeira", "Boi", "Corte Nobre"),
("Bovinas de Segunda", "Boi", "Corte Para Cozimento"),
("Suínas", "Porco", "Corte Geral"),
("Aves", "Frango", "Miúdos e Peito"),
("Embutidos e Defumados", "Diversa", "Processado");

INSERT INTO tb_produtos (nome, valor, peso_medio_kg, validade_dias, embalagem, categoria_id) VALUES 
-- Bovinas de Primeira (id = 1)
("Picanha Maturada", 120.00, 1.20, 10, "Vácuo", 1),
("Filé Mignon", 155.00, 0.90, 8, "Vácuo", 1),
-- Bovinas de Segunda (id = 2)
("Patinho", 48.00, 1.50, 7, "Bandeja", 2),
("Costela Ripa", 35.00, 2.00, 6, "Aberto", 2),
-- Suínas (id = 3)
("Lombo Suíno Temperado", 65.90, 1.00, 12, "Vácuo", 3),
("Carré", 52.50, 1.10, 8, "Bandeja", 3),
-- Aves (id = 4)
("Coxa e Sobrecoxa", 22.90, 1.50, 5, "Bandeja", 4),
-- Embutidos e Defumados (id = 5)
("Linguiça Calabresa", 85.00, 0.50, 30, "Vácuo", 5);

SELECT * FROM tb_produtos WHERE valor > 50.00;

SELECT * FROM tb_produtos WHERE valor BETWEEN 50.00 AND 150.00;

SELECT * FROM tb_produtos WHERE nome LIKE '%C%';

SELECT tb_produtos.id, tb_produtos.nome, tb_produtos.valor, tb_produtos.peso_medio_kg, tb_categorias.nome_categoria, tb_categorias.origem_animal, tb_categorias.tipo_corte FROM tb_produtos tb_produtos INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id;

SELECT tb_produtos.nome, tb_produtos.valor, tb_produtos.peso_medio_kg, tb_categorias.nome_categoria, tb_categorias.origem_animal FROM tb_produtos INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id WHERE tb_categorias.nome_categoria = 'Aves';