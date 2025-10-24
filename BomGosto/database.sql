-- =========================================================
-- BANCO DE DADOS: Cafeteria BomGosto
-- =========================================================

-- Criação das tabelas principais
CREATE TABLE cardapio (
    cod_cardapio SERIAL PRIMARY KEY,
    nome_cafe VARCHAR(100) UNIQUE NOT NULL,
    descricao TEXT,
    preco_unitario NUMERIC(10,2) NOT NULL
);

CREATE TABLE comanda (
    cod_comanda SERIAL PRIMARY KEY,
    data_comanda DATE NOT NULL,
    mesa INT NOT NULL,
    nome_cliente VARCHAR(100) NOT NULL
);

CREATE TABLE item_comanda (
    cod_comanda INT REFERENCES comanda(cod_comanda) ON DELETE CASCADE,
    cod_cardapio INT REFERENCES cardapio(cod_cardapio) ON DELETE CASCADE,
    quantidade INT NOT NULL CHECK (quantidade > 0),
    PRIMARY KEY (cod_comanda, cod_cardapio)
);

-- =========================================================
-- Inserção de dados iniciais
-- =========================================================

INSERT INTO cardapio (nome_cafe, descricao, preco_unitario)
VALUES
('Espresso', 'Café puro e forte', 5.00),
('Cappuccino', 'Café com leite vaporizado e espuma', 7.50),
('Mocha', 'Café com chocolate e chantilly', 8.00),
('Latte', 'Café com leite cremoso', 6.50);

INSERT INTO comanda (data_comanda, mesa, nome_cliente)
VALUES
('2025-10-20', 1, 'Ana Souza'),
('2025-10-20', 2, 'Carlos Lima'),
('2025-10-21', 3, 'João Alves');

INSERT INTO item_comanda (cod_comanda, cod_cardapio, quantidade)
VALUES
(1, 1, 2),
(1, 2, 1),
(2, 3, 3),
(3, 1, 1),
(3, 4, 2);
