CREATE DATABASE db_agropecuaria;
USE db_agropecuaria;

CREATE TABLE tb_produtosagropecuaria (
    id bigint AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    categoria VARCHAR(255) NOT NULL,
    preco DECIMAL (10,2) NOT NULL,
    estoque INT,
    PRIMARY KEY(id)
);

INSERT INTO tb_produtosagropecuaria(nome, categoria, preco, estoque)
VALUE("Coleira", "Cães e Gatos", 20.90, 30);
INSERT INTO tb_produtosagropecuaria(nome, categoria, preco, estoque)
VALUE("Biscoito Carne Seleto", "Cães", 800.00, 79);
INSERT INTO tb_produtosagropecuaria(nome, categoria, preco, estoque)
VALUE("Osso Grande", "Cães", 700.00, 10);
INSERT INTO tb_produtosagropecuaria(nome, categoria, preco, estoque)
VALUE("Sache Salmão", "Gatos", 150.00, 15);
INSERT INTO tb_produtosagropecuaria(nome, categoria, preco, estoque)
VALUE("Alpiste", "Pássaros", 240.00, 90);
INSERT INTO tb_produtosagropecuaria(nome, categoria, preco, estoque)
VALUE("Gaiola Grande", "Pássaros", 910.00, 23);
INSERT INTO tb_produtosagropecuaria(nome, categoria, preco, estoque)
VALUE("Shampoo Anti-Alérgico", "Cães e Gatos", 350.00, 78);
INSERT INTO tb_produtosagropecuaria(nome, categoria, preco, estoque)
VALUE("Aquário", "Peixes, Anfíbios e Aracnídeos", 840.00, 25);

SELECT * FROM tb_produtosagropecuaria WHERE preco > 500;
SELECT * FROM tb_produtosagropecuaria WHERE preco < 500;

UPDATE tb_produtosagropecuaria
SET preco = 910.00
WHERE id = 6;

SELECT * FROM tb_produtosagropecuaria WHERE id = 6;