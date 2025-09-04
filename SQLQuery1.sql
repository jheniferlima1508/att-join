CREATE DATABASE produtos;
USE produtos;

CREATE TABLE Usuarios (
id INT PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL
);

CREATE TABLE Produtos (
id INT PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
preco DECIMAL(10,2) NOT NULL
);

SELECT * FROM Produtos
alter table Produtos drop column Tamanho
DROP TABLE Produtos

CREATE TABLE AvaliacoesProdutos (
id INT PRIMARY KEY,
id_usuario INT NOT NULL,
id_produto INT NOT NULL,
nota INT NOT NULL CHECK (nota BETWEEN 1 AND 5),
comentario VARCHAR(255),
data_avaliacao DATE NOT NULL,
FOREIGN KEY (id_usuario) REFERENCES Usuarios(id),
FOREIGN KEY (id_produto) REFERENCES Produtos(id)
);

DROP TABLE AvaliacoesProdutos

CREATE TABLE VariacoesProduto (
id INT PRIMARY KEY,
id_produto INT NOT NULL,
tamanho VARCHAR(100),
cor VARCHAR(200) NOT NULL,
estoque INT NOT NULL,
FOREIGN KEY (id_produto) REFERENCES Produtos(id)
);

DROP TABLE VariacoesProduto;

INSERT INTO Usuarios (id, nome, email) 
VALUES ('1', 'Jhenifer lima', 'jhenifer@email.com')

SELECT * FROM VariacoesProduto
DROP TABLE Usuarios


INSERT INTO Produtos (id, nome,Preco)
VALUES ('1', 'Vestido Midi Floral','190')


INSERT INTO VariacoesProduto (id ,id_produto,tamanho, cor,estoque)
VALUES(1, 1, 'P', 'PRETO', 20),
(2, 1, 'M', 'AZUL', 15),
(3, 1, 'G', 'Vermelho', 30)

INSERT INTO AvaliacoesProdutos (id, id_usuario, id_produto, nota, comentario,data_avaliacao)
VALUES ('1', '1', '1', '5', 'Perfeito! Caimento excelente', '13-08-25'),
('2', '1', '1', '4', 'Muito confortável, mas um pouco largo', '14-10-25'),
('3', '1', '1', '3', 'Bonito, porém a cor é um pouco diferente da foto', '28-05-25')


UPDATE VariacoesProduto
SET  estoque = '10'
WHERE id = 2;


DELETE FROM AvaliacoesProdutos WHERE id = 2;


SELECT
    p.nome AS produto,
    v.tamanho,
    v.cor,
    v.estoque

FROM 
VariacoesProduto v
	inner join Produtos p on p.id = v.id_produto


SELECT
    u.nome AS Cliente,
    p.nome AS produto,
    a.nota,
    a.comentario,
    a.data_avaliacao

FROM 
AvaliacoesProdutos a
	inner join Produtos p on p.id = a.id_produto
	inner join usuarios u on u.id = a.id_usuario
WHERE 
     u.id = 1
