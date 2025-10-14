CREATE DATABASE db_generation_game_online;
USE db_generation_game_online;

CREATE TABLE tb_classes (
    id BIGINT AUTO_INCREMENT,
    nome_classe VARCHAR(255) NOT NULL,
    descricao_classe VARCHAR(255),
    tipo_dano VARCHAR(255) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE tb_personagens (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    ataque INT NOT NULL,
    defesa INT NOT NULL,
    vida INT NOT NULL,
    nivel INT NOT NULL,
    classe_id BIGINT,
    PRIMARY KEY (id),
    FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);

INSERT INTO tb_classes (nome_classe, descricao_classe, tipo_dano) VALUES 
("Guerreiro", "Mestre em combate corpo a corpo e alta defesa.", "Físico"),
("Mago", "Utiliza magias arcanas para causar dano à distância.", "Mágico"),
("Arqueiro", "Especialista em ataques de longo alcance com arco e flecha.", "Físico"),
("Curandeiro", "Focado em suporte, cura e buffs de grupo.", "Mágico"),
("Ladino", "Ágil, furtivo e letal em ataques surpresa.", "Físico");

INSERT INTO tb_personagens (nome, ataque, defesa, vida, nivel, classe_id) VALUES 
-- Guerreiros (classe_id = 1)
("Conan, o Bárbaro", 2500, 1800, 5000, 35, 1),
("Sir Lancelot", 2100, 2500, 4800, 40, 1),
-- Magos (classe_id = 2)
("Merlin", 3200, 900, 3000, 45, 2),
("Morgana", 2800, 1100, 3200, 42, 2),
-- Arqueiros (classe_id = 3)
("Robin Hood", 1950, 1200, 3500, 30, 3),
("Legolas", 2050, 1500, 3800, 38, 3),
-- Curandeiros (classe_id = 4)
("Irmã Clara", 800, 1600, 3100, 28, 4),
-- Ladinos (classe_id = 5)
("Corvo Noturno", 2300, 850, 3600, 33, 5);

SELECT * FROM tb_personagens WHERE ataque > 2000;

SELECT * FROM tb_personagens WHERE defesa BETWEEN 1000 AND 2000;

SELECT * FROM tb_personagens WHERE nome LIKE '%C%';

SELECT tb_personagens.id, tb_personagens.nome, tb_personagens.ataque, tb_personagens.defesa, tb_personagens.vida, tb_personagens.nivel, tb_classes.nome_classe, tb_classes.tipo_dano FROM tb_personagens INNER JOIN tb_classes ON tb_personagens.classe_id = tb_classes.id;

SELECT tb_personagens.nome, tb_personagens.ataque, tb_personagens.defesa, tb_classes.nome_classe, tb_classes.tipo_dano FROM tb_personagens INNER JOIN tb_classes ON tb_personagens.classe_id = tb_classes.id WHERE tb_classes.nome_classe = 'Arqueiro';