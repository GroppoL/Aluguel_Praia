USE modelpraia;
USE modelpraia;

INSERT INTO Cliente (nomeCliente, email, cidade, estado, tipoLogradouro, nomeLogradouro, numero, complemento, cpf)
VALUES 
('Donald', 'donald@uol.com', 'Santos', 'SP', 'Rua', 'das Flores', '100', 'casa', '11111111111'),
('Margarida', 'margarida@uol.com', 'São Vicente', 'SP', 'Rua', 'das Laranjeiras', '200', NULL, '22222222222'),
('Patinhas', 'patinhas@uol.com', 'Florianópolis', 'SC', 'Rua', 'das Palmeiras', '50', 'casa', '33333333333'),
('Huguinho', 'huguinho@gmail.com', 'Santos', 'SP', 'Rua', 'das Hortências', '120', NULL, '44444444444'),
('Luizinho', 'luizinho@gmail.com', 'Praia Grande', 'SP', 'Avenida', 'Atlântica', '300', NULL, '55555555555'),
('Zezinho', 'zezinho@gmail.com', 'São Vicente', 'SP', 'Rua', 'das Acácias', '75', 'casa', '66666666666'),
('Pardal', 'pardal@uol.com', 'Santos', 'SP', 'Rua', 'das Azaléias', '22', 'casa', '77777777777'),
('Zé Carioca', 'zecarioca@gmail.com', 'Rio de Janeiro', 'RJ', 'Rua', 'das Orquídeas', '10', 'casa', '88888888888'),
('Mickey', 'mickey@hotmail.com', 'Recife', 'PE', 'Rua', 'dos Girassóis', '12', NULL, '99999999999'),
('Minie', 'minie@gmail.com', 'Recife', 'PE', 'Rua', 'das Violetas', '15', NULL, '12312312312'),
('Pateta', 'pateta@gmail.com', 'Fortaleza', 'CE', 'Rua', 'das Margaridas', '101', NULL, '32132132132'),
('Branca de Neve', 'brancadeneve@hotmail.com', 'São Joaquim', 'SC', 'Rua', 'das Rosas', '18', NULL, '45645645645'),
('Aladin', 'aladin@gmail.com', 'Belém', 'PA', 'Rua', 'das Palmeiras', '200', NULL, '65465465465'),
('Cinderela', 'cinderela@hotmail.com', 'Goiania', 'GO', 'Rua', 'das Camélias', '88', 'casa', '78978978978'),
('Mulan', 'mulan@gmail.com', 'Rio das Ostras', 'RJ', 'Rua', 'das Flores', '77', NULL, '98798798798'),
('Moana', 'moana@gmail.com', 'Parati', 'RJ', 'Rua', 'das Dunas', '33', NULL, '14714714714'),
('Asnésio', 'asnesio@uol.com', 'Belo Horizonte', 'MG', 'Rua', 'das Acácias', '5', NULL, '25825825825'),
('Maga Patalógica', 'maga@gmail.com', 'Cubatão', 'SP', 'Rua', 'das Palmeiras', '12', NULL, '36936936936'),
('Capitão Boeing', 'capitao@uol.com', 'Manaus', 'AM', 'Rua', 'dos Pássaros', '1', 'casa', '15915915915'),
('Pão Duro Mac Money', 'paoduro@ig.com', 'Osasco', 'SP', 'Rua', 'dos Pinheiros', '55', NULL, '75375375375');

INSERT INTO cliente (celular) VALUES
(
 
INSERT INTO Funcionario(nomeFuncionario, cpf, celular) 
VALUES('Cebolinha', '15845235678', '13455257688'),
('Cascão', '25536648752', '11465323022'), 
('Chico Bento', '15569976334', '13588796521');

SELECT * FROM equipamento;

INSERT INTO equipamento(nomeEquipamento, qtd, valorHora) VALUES
('Cadeira 02 posições', '50','2.00'),
('Cadeira 04 posições', '100', '3.50'),
('Guarda Sol P','40', '2.00'),
('Guarda Sol G','60','3.00'),
('Mesinha', '30','1.50');

TRUNCATE TABLE equipamento;

SELECT * FROM cliente;
SELECT * FROM equipamento;
SELECT * FROM funcionario;


/*6)Inserir o aluguel de 1 cadeiras 2 posições para o Pateta feita pelo Cebolinha, em 08/12/24. Fazer o update da quantidade retirando uma do estoque.*/ 
ALTER TABLE aluguel ADD(
idEquipamento INT,
CONSTRAINT fk_Aluguel_Equipamento
FOREIGN KEY (idEquipamento) REFERENCES equipamento(idEquipamento));

INSERT INTO aluguel(idCliente, idEquipamento, idFuncionario, dataHoraRetirada, dataHoraDevolucao, valorApagar, valorPago, pago, formaPagamento,qtVezes) VALUES
('11','1','1', '24-08-14 12:00:03',NULL,2.00,0.00, 0,NULL, NULL );

SELECT * FROM aluguel;


/*7)Inserir o aluguel de 2 cadeiras 4 posições e um guarda sol G para o Mickey feita pelo Chico Bento, em dez 10/12/24. Fazer o update da quantidade retirando do estoque. */
INSERT INTO aluguel(idCliente, idEquipamento, idFuncionario, dataHoraRetirada, dataHoraDevolucao, valorApagar, valorPago, pago, formaPagamento,qtVezes) VALUES
('9','2','3','24-12-10 08:12:13',NULL,7.00,0.00,0,NULL, NULL);

INSERT INTO aluguel(idCliente, idEquipamento, idFuncionario, dataHoraRetirada, dataHoraDevolucao, valorApagar, valorPago, pago, formaPagamento,qtVezes) VALUES
('9','4','3','24-12-10 08:12:13',NULL,3.00,0.00,0,NULL, NULL);

UPDATE equipamento
SET qtd = qtd - 2
WHERE idEquipamento = 2;

UPDATE equipamento
SET qtd = qtd - 1
WHERE idEquipamento = 4;

SELECT * FROM equipamento;


/*8)Inserir o aluguel de 1 guarda sol P para 3 pessoas quaisquer feita pelo Cebolinha, em 27/12/24.
Fazer o update da quantidade retirando do estoque. */
INSERT INTO aluguel(idCliente, idEquipamento, idFuncionario, dataHoraRetirada, dataHoraDevolucao, valorApagar, valorPago, pago, formaPagamento,qtVezes) VALUES
('2','3','1','24-12-24 12:10:15',NULL,2.00,0.00,0,NULL, NULL),
('3','3','1','24-12-24 06:36:27',NULL,2.00,0.00,0,NULL, NULL),
('4','3','1','24-12-24 13:28:35',NULL,2.00,0.00,0,NULL, NULL);

UPDATE equipamento
SET qtd = qtd - 3
WHERE idEquipamento = 3;

/*9)Inserir o aluguel de 2 cadeiras 4 posições e um guarda sol G para 6 pessoas aleatórias feitas pelo Chico Bento, em dez 28/12/24. Fazer o update da quantidade retirando do estoque. */
INSERT INTO aluguel(idCliente, idEquipamento, idFuncionario, dataHoraRetirada, dataHoraDevolucao, valorApagar, valorPago, pago, formaPagamento,qtVezes) VALUES
('5','4','3','24-12-24 13:28:16',NULL,3.00,0.00,0,NULL, NULL),
('6','4','3','24-12-24 14:30:59',NULL,3.00,0.00,0,NULL, NULL),
('7','4','3','24-12-24 15:41:25',NULL,3.00,0.00,0,NULL, NULL),
('8','4','3','24-12-24 11:52:35',NULL,3.00,0.00,0,NULL, NULL),
('10','4','3','24-12-24 11:03:42',NULL,3.00,0.00,0,NULL, NULL),
('12','4','3','24-12-24 10:46:31',NULL,3.00,0.00,0,NULL, NULL);

UPDATE equipamento
SET qtd = qtd - 6
WHERE idEquipamento = 4;

INSERT INTO aluguel(idCliente, idEquipamento, idFuncionario, dataHoraRetirada, dataHoraDevolucao, valorApagar, valorPago, pago, formaPagamento,qtVezes) VALUES
('5','2','3','24-12-24 13:28:16',NULL,3.50,0.00,0,NULL, NULL),
('6','2','3','24-12-24 14:30:59',NULL,3.50,0.00,0,NULL, NULL),
('7','2','3','24-12-24 15:41:25',NULL,3.50,0.00,0,NULL, NULL),
('8','2','3','24-12-24 11:52:35',NULL,3.50,0.00,0,NULL, NULL),
('10','2','3','24-12-24 11:03:42',NULL,3.50,0.00,0,NULL, NULL),
('12','2','3','24-12-24 10:46:31',NULL,3.50,0.00,0,NULL, NULL);

UPDATE equipamento
SET qtd = qtd - 12
WHERE idEquipamento = 2;

/*10)Listar o nome e os contatos de todos os clientes da barraca em ordem alfabética. */
/*SELECT cliente.nomeCliente,cliente.celular, aluguel.idAluguel FROM cliente INNER JOIN aluguel ON cliente.idCliente = aluguel.idCliente ORDER BY nomeCliente;*/
SELECT nomeCliente, celular FROM cliente ORDER BY nomeCliente;

/*11)Listar o nome e o contato telefônico de todos os funcionários da barraca em ordem alfabética. */
SELECT funcionario.nomeFuncionario,funcionario.celular FROM funcionario ORDER BY nomeFuncionario;

/*12)Listar todos os dados dos aluguéis realizados em ordem de data da mais antiga para a mais nova.*/
SELECT * FROM Aluguel WHERE dataHoraRetirada BETWEEN '2024-01-01' AND '2025-01-01' ORDER BY dataHoraRetirada ASC;

/*13)Listar nome, cidade e estado de todos os clientes da baixada santista em ordem alfabética por nome.*/
SELECT nomeCliente, cidade, estado FROM cliente WHERE cidade IN ('Santos','São Vicente', 'Cubatão', 'Praia Grande') ORDER BY nomeCliente;

/*14)Listar todos os produtos e a quantidade de estoque do produto que tem mais itens para o que tem menos.*/
SELECT nomeEquipamento,qtd FROM equipamento ORDER BY qtd DESC;

/*15)Listar o nome, a cidade e o estado de todos os clientes que moram em casa em ordem alfabética.*/
SELECT nomeCliente, cidade, estado FROM cliente WHERE complemento LIKE 'casa' ORDER BY nomeCliente;

/*16)Listar o nome de todos os clientes e o estado daqueles que não vivem no estado de SP.*/
SELECT nomeCliente, estado FROM cliente WHERE ESTADO NOT LIKE 'SP';

/*17)Listar o nome de todos os clientes que começam com a letra A.*/
SELECT nomeCliente FROM cliente WHERE nomeCliente LIKE 'A%';

/*18)Listar todos os dados dos clientes que começam com a letra M e vivam no estado de PE.*/
SELECT * FROM cliente WHERE nomeCliente LIKE 'M%' AND estado LIKE 'PE%';

/* 19)Listar apenas as cadeiras e a quantidade que possui em estoque em ordem de quantidade, da que mais possui itens para a que menos possui. */
SELECT qtd, nomeEquipamento FROM equipamento WHERE nomeEquipamento LIKE '%Ca%' ORDER BY qtd DESC;

/*20)Listar todos os dados dos alugueis que ocorreram entre 25/12 e 31/12 de 2024 em ordem de data da mais antiga para a mais nova. */
SELECT * FROM aluguel WHERE dataHoraRetirada >= '24-12-25' AND  dataHoraRetirada <= '24-12-31' ORDER BY dataHoraRetirada ASC;

SELECT * FROM Aluguel WHERE dataHoraRetirada BETWEEN '2024-01-01' AND '2025-01-01' ORDER BY dataHoraRetirada ASC;

SELECT * FROM aluguel;
SELECT * FROM cliente;
SELECT * FROM equipamento;
SELECT * FROM funcionario;

/*Relatórios*/
/*1. Clientes que não pagaram seus aluguéis*/
SELECT nomeCliente,nomeEquipamento,dataHoraRetirada,dataHoraDevolucao,valorApagar FROM Aluguel JOIN Cliente ON aluguel.idCliente = cliente.idCliente INNER JOIN Equipamento ON aluguel.idEquipamento = equipamento.idEquipamento WHERE pago = 0;

/*2.Equipamentos mais alugados */
SELECT nomeEquipamento,COUNT(idAluguel) AS QtdAlugueis FROM Aluguel INNER JOIN Equipamento ON aluguel.idEquipamento = equipamento.idEquipamento GROUP BY nomeEquipamento ORDER BY qtdAlugueis DESC;

/*3.Funcionários que mais trabalharam em aluguéis*/
SELECT nomeFuncionario,COUNT(idAluguel) AS QtdAtendimentos FROM Aluguel INNER JOIN Funcionario ON aluguel.idFuncionario = funcionario.idFuncionario GROUP BY nomeFuncionario ORDER BY QtdAtendimentos DESC;