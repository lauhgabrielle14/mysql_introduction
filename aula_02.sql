CREATE DATABASE db_quitanda;
-- Criando banco de dados ^

USE db_quitanda;
-- Determinando que vou usar o banco ^

-- Aqui estamos criando uma tabela e determinando seus itens
CREATE TABLE tb_produtos(
	id bigint AUTO_INCREMENT,
    nome varchar(255) NOT NULL,
    quantidade int,
    data_validade date,
    preco decimal NOT NULL,
    PRIMARY KEY(id)
-- Aqui defini que o campo ID é minha chave primária
);

-- Agora vamos inserir dados na tabela
-- id é auto incrementado, então não precisamos coloca-lo
INSERT INTO tb_produtos(nome, quantidade, data_validade, preco)
VALUES("Manga", 20, "2025-10-27", 2.50);

INSERT INTO tb_produtos(nome, quantidade, data_validade, preco)
VALUES("Banana", 10, "2025-10-22", 1.50);

INSERT INTO tb_produtos(nome, quantidade, data_validade, preco)
VALUES("Goiaba", 15, "2025-10-30", 3.50);

INSERT INTO tb_produtos(nome, quantidade, data_validade, preco)
VALUES("Laranja", 50, "2025-11-06", 10.50);

INSERT INTO tb_produtos(nome, quantidade, data_validade, preco)
VALUES("Morango", 60, "2025-10-17", 8.50);

INSERT INTO tb_produtos(nome, quantidade, data_validade, preco)
VALUES("Kiwi", 30, "2025-10-19", 10.50);

-- Está sinalizando um aviso de que a coluna preço "Truncou"
-- Vamos visualizar os dados, observando nos vimos que o valor preço está sendo arredondado
-- Porque criamos o decimal sem passar o número de casas decimais
SELECT * FROM tb_produtos;

-- Aqui exibe apenas o produto em que o id é igual a 4
SELECT * FROM tb_produtos WHERE id = 4; 

-- Aqui exibimos apenas os produtos como o preço com o valor maior que 10
SELECT * FROM tb_produtos WHERE preco > 10; 

-- Aqui exibimos todos itens com id diferente de 2
SELECT * FROM tb_produtos WHERE id != 2; 

-- Aqui exibimos apenas os campos nome e preço de todos itens
SELECT nome, preco FROM tb_produtos; 

 -- ALTER TABLE sempre modifica a estrutura da tabela
 -- Modificamos a estrutura do atributo para corrigirmos isso, uma vez que a tabela já foi criada
 ALTER TABLE tb_produtos MODIFY preco decimal(6,2);
 -- Isso é, até 6 digitos e desses 6 digitos os 2 últimos serão as casas decimais
 
 -- Para modificarmos os dados, porque a Manga continua com seu preço arredondado
 -- PAY ATENCION: UPDATE SEM WHERE VAI ALTERAR TUDO!
UPDATE tb_produtos SET preco = 2.50 WHERE id = 1;
-- Isso tira a trava que impede nó executarmos um UPDATE sem WHERE
-- SET SQL_SAFE_UPDATES = 0; e para ativar coloca 1

-- Aqui deletamos a o produto cujo id é 1
-- PONTO IMPORTANTE: Apagou, apagou. Não tem como voltar atrás, assim como o UPDATE, ambos não tem opção de desfazer
-- A única alternativa seria recriar tudo novamente
-- O id é PESSOAL e INTRANSFERÍVEL, então depois de deletado este item, ao criamos um próximo item ele terá um novo id e nunca ira substituir o id que antes era da "Manga"
-- Ou seja, apagando o id 1 morre junto.
DELETE FROM tb_produtos WHERE id = 1;

-- Aqui criamos um atributo na nossa tabela
ALTER TABLE tb_produtos ADD descricao varchar(255);

-- Aqui vamos renomear o atributo que criamos
ALTER TABLE tb_produtos CHANGE descricao description varchar(255);

-- Aqui deletamos o atributo
ALTER TABLE tb_produtos DROP description;