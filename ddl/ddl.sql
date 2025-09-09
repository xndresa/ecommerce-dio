-- Criação do esquema
CREATE DATABASE ecommerce;
USE ecommerce;

-- Tabela Cliente
CREATE TABLE Cliente (
    idCliente INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(255),
    Endereço VARCHAR(255)
);

-- Tabela Cliente_PF (Herda de Cliente)
CREATE TABLE Cliente_PF (
    idCliente INT PRIMARY KEY,
    CPF CHAR(11) UNIQUE,
    FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente)
);

-- Tabela Cliente_PJ (Herda de Cliente)
CREATE TABLE Cliente_PJ (
    idCliente INT PRIMARY KEY,
    CNPJ CHAR(14) UNIQUE,
    FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente)
);

-- Tabela Produto
CREATE TABLE Produto (
    idProduto INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(255),
    Descrição TEXT,
    Valor DECIMAL(10, 2)
);

-- Tabela Pedido
CREATE TABLE Pedido (
    idPedido INT PRIMARY KEY AUTO_INCREMENT,
    idPedidoCliente INT,
    Status ENUM('Cancelado', 'Em processamento', 'Confirmado') NOT NULL DEFAULT 'Em processamento',
    Descrição TEXT,
    FOREIGN KEY (idPedidoCliente) REFERENCES Cliente(idCliente)
);

-- Tabela Pagamento
CREATE TABLE Pagamento (
    idPagamento INT PRIMARY KEY AUTO_INCREMENT,
    idCliente INT,
    Tipo_Pagamento ENUM('Cartão de Crédito', 'Boleto', 'Pix'),
    Valor DECIMAL(10, 2),
    FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente)
);

-- Tabela Entrega
CREATE TABLE Entrega (
    idEntrega INT PRIMARY KEY AUTO_INCREMENT,
    idEntregaPedido INT UNIQUE,
    Status ENUM('Em separação', 'Em trânsito', 'Entregue'),
    Código_Rastreio VARCHAR(255),
    FOREIGN KEY (idEntregaPedido) REFERENCES Pedido(idPedido)
);

-- Tabela Estoque
CREATE TABLE Estoque (
    idEstoque INT PRIMARY KEY AUTO_INCREMENT,
    Local VARCHAR(255)
);

-- Tabela Fornecedor
CREATE TABLE Fornecedor (
    idFornecedor INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(255),
    CNPJ CHAR(14) UNIQUE
);

-- Tabela Vendedor
CREATE TABLE Vendedor (
    idVendedor INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(255),
    CNPJ CHAR(14) UNIQUE
);

-- Tabelas de relacionamento N para N
-- Produto_Pedido
CREATE TABLE Produto_Pedido (
    idPPProduto INT,
    idPPPedido INT,
    Quantidade INT DEFAULT 1,
    PRIMARY KEY (idPPProduto, idPPPedido),
    FOREIGN KEY (idPPProduto) REFERENCES Produto(idProduto),
    FOREIGN KEY (idPPPedido) REFERENCES Pedido(idPedido)
);

-- Produto_Estoque
CREATE TABLE Produto_Estoque (
    idPEProduto INT,
    idPEEstoque INT,
    Quantidade INT DEFAULT 0,
    PRIMARY KEY (idPEProduto, idPEEstoque),
    FOREIGN KEY (idPEProduto) REFERENCES Produto(idProduto),
    FOREIGN KEY (idPEEstoque) REFERENCES Estoque(idEstoque)
);

-- Produto_Fornecedor
CREATE TABLE Produto_Fornecedor (
    idPFProduto INT,
    idPFFornecedor INT,
    PRIMARY KEY (idPFProduto, idPFFornecedor),
    FOREIGN KEY (idPFProduto) REFERENCES Produto(idProduto),
    FOREIGN KEY (idPFFornecedor) REFERENCES Fornecedor(idFornecedor)
);

-- Produto_Vendedor
CREATE TABLE Produto_Vendedor (
    idPVProduto INT,
    idPVVendedor INT,
    Quantidade INT DEFAULT 1,
    PRIMARY KEY (idPVProduto, idPVVendedor),
    FOREIGN KEY (idPVProduto) REFERENCES Produto(idProduto),
    FOREIGN KEY (idPVVendedor) REFERENCES Vendedor(idVendedor)
);


-- USE o banco de dados antes de inserir os dados
USE ecommerce;

-- Inserindo dados na tabela Cliente
INSERT INTO Cliente (Nome, Endereço) VALUES
('João da Silva', 'Rua A, 123'),
('Maria Santos', 'Av. B, 456'),
('Empresa X Ltda', 'Rua C, 789'),
('Empresa Y S/A', 'Av. D, 101');

-- Inserindo dados nas tabelas de especialização
INSERT INTO Cliente_PF (idCliente, CPF) VALUES
(1, '11111111111'),
(2, '22222222222');

INSERT INTO Cliente_PJ (idCliente, CNPJ) VALUES
(3, '33333333333333'),
(4, '44444444444444');

-- Inserindo dados na tabela Produto
INSERT INTO Produto (Nome, Descrição, Valor) VALUES
('Notebook Gamer', 'Notebook de alta performance', 7500.00),
('Smartphone X', 'Smartphone com câmera avançada', 2500.00),
('Mouse Sem Fio', 'Mouse ergonômico', 150.00),
('Teclado Mecânico', 'Teclado para jogos', 350.00);

-- Inserindo dados na tabela Pedido
INSERT INTO Pedido (idPedidoCliente, Status, Descrição) VALUES
(1, 'Confirmado', 'Pedido de notebook e mouse'),
(2, 'Em processamento', 'Pedido de smartphone'),
(3, 'Confirmado', 'Pedido de notebooks para a empresa'),
(4, 'Cancelado', 'Pedido cancelado por falta de estoque');

-- Inserindo dados na tabela Pagamento
INSERT INTO Pagamento (idCliente, Tipo_Pagamento, Valor) VALUES
(1, 'Cartão de Crédito', 7650.00),
(2, 'Pix', 2500.00),
(3, 'Boleto', 15000.00);

-- Inserindo dados na tabela Entrega
INSERT INTO Entrega (idEntregaPedido, Status, Código_Rastreio) VALUES
(1, 'Entregue', 'BR123456789BR'),
(2, 'Em trânsito', 'BR987654321BR'),
(3, 'Em separação', 'BR112233445BR');

-- Inserindo dados na tabela Estoque
INSERT INTO Estoque (Local) VALUES
('São Paulo'),
('Rio de Janeiro');

-- Inserindo dados na tabela Fornecedor
INSERT INTO Fornecedor (Nome, CNPJ) VALUES
('Tech Supp Inc.', '55555555555555'),
('Global Eletro', '66666666666666');

-- Inserindo dados na tabela Vendedor
INSERT INTO Vendedor (Nome, CNPJ) VALUES
('Eletronicos Online', '77777777777777'),
('Mega Vendas', '88888888888888');

-- Inserindo dados nas tabelas de relacionamento
INSERT INTO Produto_Pedido (idPPProduto, idPPPedido, Quantidade) VALUES
(1, 1, 1),
(3, 1, 1),
(2, 2, 1),
(1, 3, 2),
(3, 3, 2),
(4, 4, 1);

INSERT INTO Produto_Estoque (idPEProduto, idPEEstoque, Quantidade) VALUES
(1, 1, 50),
(2, 1, 100),
(3, 2, 200),
(4, 2, 150);

INSERT INTO Produto_Fornecedor (idPFProduto, idPFFornecedor) VALUES
(1, 1),
(2, 2),
(3, 1),
(4, 2);

INSERT INTO Produto_Vendedor (idPVProduto, idPVVendedor, Quantidade) VALUES
(1, 1, 10),
(2, 2, 20),
(3, 1, 30),
(4, 2, 15);



-- USE o banco de dados antes de executar as queries
USE ecommerce;

-- Pergunta 1: Quantos pedidos foram feitos por cada cliente?
SELECT c.Nome, COUNT(p.idPedido) AS TotalPedidos
FROM Cliente c
LEFT JOIN Pedido p ON c.idCliente = p.idPedidoCliente
GROUP BY c.Nome
ORDER BY TotalPedidos DESC;

---

-- Pergunta 2: Algum vendedor também é fornecedor?
SELECT v.Nome AS NomeVendedor, f.Nome AS NomeFornecedor, v.CNPJ
FROM Vendedor v
INNER JOIN Fornecedor f ON v.CNPJ = f.CNPJ;

---

-- Pergunta 3: Qual a relação de produtos, seus fornecedores e a quantidade em estoque?
SELECT p.Nome AS Produto, f.Nome AS Fornecedor, pe.Quantidade AS Estoque_Disponivel, e.Local AS Local_Estoque
FROM Produto p
JOIN Produto_Fornecedor pf ON p.idProduto = pf.idPFProduto
JOIN Fornecedor f ON pf.idPFFornecedor = f.idFornecedor
JOIN Produto_Estoque pe ON p.idProduto = pe.idPEProduto
JOIN Estoque e ON pe.idPEEstoque = e.idEstoque
ORDER BY Produto;

---

-- Pergunta 4: Quais clientes fizeram pedidos com valor total de itens superior a R$ 5000?
SELECT c.Nome, p.idPedido, SUM(pp.Quantidade * prod.Valor) AS ValorTotal
FROM Cliente c
JOIN Pedido p ON c.idCliente = p.idPedidoCliente
JOIN Produto_Pedido pp ON p.idPedido = pp.idPPPedido
JOIN Produto prod ON pp.idPPProduto = prod.idProduto
GROUP BY c.Nome, p.idPedido
HAVING ValorTotal > 5000
ORDER BY ValorTotal DESC;

---

-- Pergunta 5 (extra): Qual o status da entrega para cada pedido?
SELECT p.idPedido, c.Nome AS Cliente, en.Status AS StatusEntrega, en.Código_Rastreio
FROM Pedido p
JOIN Cliente c ON p.idPedidoCliente = c.idCliente
JOIN Entrega en ON p.idPedido = en.idEntregaPedido;

---

-- Pergunta 6 (extra): Relação de nomes dos fornecedores e nomes dos produtos.
SELECT f.Nome AS NomeFornecedor, p.Nome AS NomeProduto
FROM Fornecedor f
JOIN Produto_Fornecedor pf ON f.idFornecedor = pf.idPFFornecedor
JOIN Produto p ON pf.idPFProduto = p.idProduto
ORDER BY NomeFornecedor, NomeProduto;