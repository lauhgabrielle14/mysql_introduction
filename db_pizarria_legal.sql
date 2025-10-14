CREATE DATABASE db_pizzaria_legal;
USE db_pizzaria_legal;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT,
    nome_categoria VARCHAR(255) NOT NULL, 
    tamanho VARCHAR(255) NOT NULL,
    descricao_categoria VARCHAR(255),
    PRIMARY KEY (id)
);

CREATE TABLE tb_pizzas (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    ingredientes VARCHAR (500) NOT NULL,
    valor DECIMAL(6, 2) NOT NULL,
    borda_recheada BOOLEAN NOT NULL,
    categoria_id BIGINT,
    PRIMARY KEY (id),
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome_categoria, tamanho, descricao_categoria) VALUES 
("Salgada Clássica", "Grande", "Pizzas tradicionais de sabores salgados"),
("Especial de Carne", "Grande", "Pizzas com carnes nobres e combinações diferenciadas"),
("Vegetariana", "Média", "Opções sem carne, focadas em legumes e vegetais"),
("Doce", "Broto", "Pizzas com coberturas doces"),
("Promoção", "Grande", "Sabores selecionados para promoções semanais");

INSERT INTO tb_pizzas (nome, ingredientes, valor, borda_recheada, categoria_id) VALUES 
-- Salgada Clássica (id = 1)
("Calabresa", "Molho, mussarela, calabresa e cebola.", 40.00, FALSE, 1),
("Mussarela", "Molho e mussarela.", 35.00, FALSE, 1),
-- Especial de Carne (id = 2)
("Picanha Premium", "Molho, mussarela, picanha fatiada e cream cheese.", 95.00, TRUE, 2), 
("Filé Mignon", "Molho, mussarela, filé mignon e alho-poró.", 110.00, TRUE, 2),
-- Vegetariana (id = 3)
("Marguerita", "Molho, mussarela, manjericão e tomate.", 55.00, FALSE, 3), 
-- Doce (id = 4)
("Chocolate ao Leite", "Chocolate ao leite, morangos e granulado.", 65.00, TRUE, 4), 
("Banana com Canela", "Mussarela, banana, açúcar e canela.", 48.00, FALSE, 4), 
-- Promoção (id = 5)
("Frango com Catupiry", "Molho, mussarela, frango desfiado e catupiry.", 52.00, TRUE, 5); 

SELECT * FROM tb_pizzas WHERE valor > 45.00;

SELECT * FROM tb_pizzas WHERE valor BETWEEN 50.00 AND 100.00;

SELECT * FROM tb_pizzas WHERE nome LIKE '%M%';

SELECT tb_pizzas.id, tb_pizzas.nome, tb_pizzas.valor, tb_pizzas.borda_recheada, tb_categorias.nome_categoria, tb_categorias.tamanho FROM tb_pizzas INNER JOIN tb_categorias ON tb_pizzas.categoria_id = tb_categorias.id;

SELECT tb_pizzas.nome, tb_pizzas.valor, tb_pizzas.borda_recheada, tb_categorias.nome_categoria FROM tb_pizzas INNER JOIN tb_categorias ON tb_pizzas.categoria_id = tb_categorias.id WHERE tb_categorias.nome_categoria = 'Doce';