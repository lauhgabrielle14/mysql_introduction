CREATE DATABASE db_construindo_vidas;
USE db_construindo_vidas;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT,
    nome_categoria VARCHAR(255) NOT NULL,
    unidade_medida VARCHAR(255) NOT NULL,
    setor_loja VARCHAR(255) NOT NULL,
    
    PRIMARY KEY (id)
);

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    valor DECIMAL(8, 2) NOT NULL,
    marca VARCHAR(255) NOT NULL,
    estoque INT NOT NULL,
    peso_kg DECIMAL(5, 2),
    categoria_id BIGINT,
    
    PRIMARY KEY (id),
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome_categoria, unidade_medida, setor_loja) VALUES 
("Hidráulica", "Peça", "Básico"),
("Elétrica", "Metro", "Básico"),
("Cimento e Argamassa", "Saco", "Básico"),
("Revestimento", "Metro Quadrado", "Acabamento"),
("Ferramentas", "Peça", "Ferramentas");

INSERT INTO tb_produtos (nome, valor, marca, estoque, peso_kg, categoria_id) VALUES 
-- Hidráulica (id = 1)
("Tubo PVC 100mm", 85.50, "Tigre", 250, 4.50, 1),
("Caixa d'Água 500L", 450.00, "Acqualimp", 30, 10.00, 1),
-- Elétrica (id = 2)
("Cabo Elétrico 6mm", 9.50, "Sil", 5000, 0.10, 2),
("Disjuntor Bipolar 40A", 125.90, "Schneider", 180, 0.35, 2),
-- Cimento e Argamassa (id = 3)
("Cimento CP II 50kg", 35.00, "Votoran", 1000, 50.00, 3),
("Argamassa ACIII 20kg", 28.00, "Quartzolit", 800, 20.00, 3),
-- Revestimento (id = 4)
("Porcelanato 60x60 Branco", 115.00, "Delta", 400, 25.00, 4),
-- Ferramentas (id = 5)
("Furadeira de Impacto", 189.90, "Bosch", 90, 2.50, 5);

SELECT * FROM tb_produtos WHERE valor > 100.00;

SELECT * FROM tb_produtos WHERE valor BETWEEN 70.00 AND 150.00;

SELECT * FROM tb_produtos WHERE nome LIKE '%C%';

SELECT tb_produtos.id, tb_produtos.nome, tb_produtos.valor, tb_produtos.marca, tb_produtos.estoque, tb_categorias.nome_categoria, tb_categorias.setor_loja FROM tb_produtos INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id;

SELECT tb_produtos.nome, tb_produtos.valor, tb_produtos.marca, tb_categorias.nome_categoria, tb_categorias.unidade_medida FROM tb_produtos INNER JOIN tb_categorias ON tb_produtos.categoria_id = tb_categorias.id WHERE tb_categorias.nome_categoria = 'Hidráulica';