CREATE DATABASE db_farmacia_bem_estar;
USE db_farmacia_bem_estar;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT,
    nome_categoria VARCHAR(255) NOT NULL,
    setor VARCHAR(255) NOT NULL,
    possui_receita BOOLEAN NOT NULL,
    
    PRIMARY KEY (id)
);

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    valor DECIMAL(6, 2) NOT NULL,
    laboratorio VARCHAR(255) NOT NULL,
    estoque INT,
    lote VARCHAR(255),
    categoria_id BIGINT,
    
    PRIMARY KEY (id),
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome_categoria, setor, possui_receita) VALUES 
("Medicamentos Tarja Vermelha", "Medicamentos Controlados", TRUE),
("Medicamentos Isentos", "Medicamentos Livre", FALSE),
("Cosméticos", "HPC", FALSE),
("Higiene Pessoal", "HPC", FALSE),
("Suplementos Alimentares", "Nutrição", FALSE);

INSERT INTO tb_produtos (nome, valor, laboratorio, estoque, lote, categoria_id) VALUES 
-- Medicamentos Tarja Vermelha (id = 1)
("Amoxicilina 500mg", 65.50, "Bayer", 150, "LT202401", 1),
("Captopril 25mg", 15.00, "Medley", 300, "LT202402", 1), 
-- Medicamentos Isentos (id = 2)
("Doril em Comprimidos", 28.99, "EMS", 500, "LT202403", 2), 
("Aspirina C", 5.90, "Roche", 400, "LT202404", 2), 
-- Cosméticos (id = 3)
("Creme Hidratante Facial", 89.90, "Nivea", 250, "LT202405", 3), 
("Shampoo Anticaspa", 45.00, "Clear", 350, "LT202406", 3), 
-- Higiene Pessoal (id = 4)
("Escova Dental Macia", 10.50, "Colgate", 800, "LT202407", 4), 
-- Suplementos Alimentares (id = 5)
("Whey Protein Concentrado", 120.00, "Max Titanium", 90, "LT202408", 5);

SELECT * FROM tb_produtos WHERE valor > 50.00;

SELECT * FROM tb_produtos WHERE valor BETWEEN 5.00 AND 60.00;

SELECT * FROM tb_produtos WHERE nome LIKE '%C%';

SELECT tb_produtos.id, tb_produtos.nome, tb_produtos.valor, tb_produtos.laboratorio, tb_categorias.nome_categoria, tb_categorias.setor FROM tb_produtos INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id;

SELECT tb_produtos.nome, tb_produtos.valor, tb_produtos.laboratorio, tb_categorias.nome_categoria, tb_categorias.setor FROM tb_produtos INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_produtos.id WHERE tb_categorias.nome_categoria = 'Cosméticos';