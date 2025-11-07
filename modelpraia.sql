USE modelpraias;
SELECT * FROM clientes
 
USE modelpraia;
CREATE TABLE Cliente(
idCliente INT PRIMARY KEY AUTO_INCREMENT,
nomeCliente	VARCHAR(50) NOT NULL,
cpf CHAR(11) NOT NULL UNIQUE)
CREATE TABLE Funcionario(
idFuncionario INT PRIMARY KEY AUTO_INCREMENT,
nomeFuncionario VARCHAR(50) NOT NULL,
cpf CHAR(11) NOT NULL UNIQUE,
celular CHAR(11) NOT NULL)

CREATE TABLE Equipamento(
idEquipamento INT PRIMARY KEY AUTO_INCREMENT,
nomeEquipamento VARCHAR(50) NOT NULL UNIQUE,
qtd INT NOT NULL,
valorHora DECIMAL(5,2) NOT NULL )

CREATE TABLE Aluguel(
idAluguel INT PRIMARY KEY AUTO_INCREMENT,
idCliente INT NOT NULL,
idEquipamento INT NOT NULL,
idFuncionario INT NOT NULL,
dataHoraRetirada DATETIME NOT NULL,
dataHoraDevolucao DATETIME,
valorApagar DECIMAL(10,2),
valorPago DECIMAL(10,2),
pago BIT DEFAULT 0,
formaPagamento VARCHAR(50),
qtVezes INT,
CONSTRAINT fk_Aluguel_clientes
FOREIGN KEY(idCliente) REFERENCES clientes(idCliente),
CONSTRAINT fk_Aluguel_Equipamento
FOREIGN KEY (idEquipamento) REFERENCES equipamento(idEquipamento),
CONSTRAINT fk_Aluguel_Funcionario
FOREIGN KEY (idFuncionario) REFERENCES funcionario (idfuncionario))
 
ALTER TABLE Clientes
ADD( email VARCHAR(50),
cidade VARCHAR(50),
estado CHAR(2),
tipoLogradouro VARCHAR(20),
nomeLogradouro VARCHAR(50),
numero VARCHAR(10),
complemento VARCHAR(50));
 
ALTER TABLE Aluguel
DROP FOREIGN KEY fk_Aluguel_Equipamento;
 
ALTER TABLE Aluguel
DROP COLUMN idEquipamento;
 
ALTER TABLE aluguel 
CHANGE daraHoraDevolucao dataHoraDevolucao DATETIME;
 
ALTER TABLE aluguel
MODIFY pago BIT DEFAULT 0;
 
ALTER TABLE clientes
ADD celular VARCHAR(11);
 