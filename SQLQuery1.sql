CREATE DATABASE caixa;
USE caixa;

CREATE TABLE clientes (
id INT PRIMARY KEY IDENTITY,
nome VARCHAR (255)
);

INSERT INTO Clientes (nome, cpf, data_nascimento)
VALUES ('Ana Silva', '11111111111', '1990-01-15'),
('Bruno Souza', '22222222222', '1988-03-22'),
('Carlos Lima', '33333333333', '1995-07-10'),
('Daniela Rocha', '44444444444', '2000-09-05'),
('Eduardo Santos', '55555555555', '1985-11-30'),
('Fernanda Alves', '66666666666', '1992-12-20'),
('Gabriel Costa', '77777777777', '1998-04-18'),
('Helena Martins', '88888888888', '1993-06-12'),
('Igor Ferreira', '99999999999', '1987-08-25'),
('Juliana Ramos', '10101010101', '1991-02-14')

CREATE TABLE Contas(
numero_conta VARCHAR (255) PRIMARY KEY,
id_cliente INT NOT NULL,
tipo_conta VARCHAR (255),
saldo DECIMAL (20,0) NOT NULL,
FOREIGN KEY (id_cliente) REFERENCES clientes (id)
)

INSERT INTO Contas (numero_conta, id_cliente, tipo_conta, saldo)
VALUES (1001, 1, 'Corrente', 1500.00),
(1002, 2, 'Poupança', 2000.00),
(1003, 3, 'Corrente', 1800.00),
(1004, 4, 'Corrente', 2200.00),
(1005, 5, 'Poupança', 2500.00),
(1006, 6, 'Corrente', 1700.00),
(1007, 7, 'Poupança', 3000.00),
(1008, 8, 'Corrente', 2600.00),
(1009, 9, 'Corrente', 1950.00),
(1010, 10, 'Poupança', 2800.00)


CREATE TABLE Transacoes (
id INT PRIMARY KEY,
conta_origem INT,
conta_destino INT,
valor DECIMAL(10,2),
data_hora DATETIME,
FOREIGN KEY (conta_origem) REFERENCES Contas(numero_conta),
FOREIGN KEY (conta_destino) REFERENCES Contas(numero_conta)
);

SELECT * FROM transacoes;


INSERT INTO transacoes (conta_origem, conta_destino, valor, data_hora)
VALUES('1116', '1110', 500.00, '2025-08-20T10:30:00'),
('1119', '1113', 750.50, '2025-08-21T12:45:00'),
('1115', '1111', 1200.00, '2025-08-21T18:20:00'),
('1114', '1112', 90.75,  '2025-08-22T09:10:00'),
('1117', '1119', 3100.25, '2025-08-22T20:55:00');
