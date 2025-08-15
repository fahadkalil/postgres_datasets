-- CRIANDO AS TABELAS

-- Tabela MOTORISTA
CREATE TABLE motorista (
cod_motorista SERIAL PRIMARY KEY,
nome_completo VARCHAR(200) NOT NULL,
cpf CHAR(11)
);

-- Tabela Veiculo
CREATE TABLE veiculo (
cod_veiculo SERIAL PRIMARY KEY, -- quando tem apenas 1 chave
placa CHAR(10) NOT NULL,
marca VARCHAR(50),
modelo VARCHAR(50),
cod_motorista INT
);
-- chave estrangeira
ALTER TABLE veiculo
ADD CONSTRAINT veiculo_motorista_fk
FOREIGN KEY (cod_motorista)
REFERENCES motorista (cod_motorista);

CREATE TABLE cliente (
cod_cliente SERIAL PRIMARY KEY,
nome_completo VARCHAR(200) NOT NULL,
cpf CHAR(11)
);

CREATE TABLE cartao_credito (
num_cartao CHAR(16) NOT NULL,
cod_seguranca INT NOT NULL,
cod_cliente INT
);

ALTER TABLE cartao_credito
ADD CONSTRAINT c_credito_pk PRIMARY KEY (cod_cliente, num_cartao);

ALTER TABLE cartao_credito
ADD CONSTRAINT c_credito_cliente_fk
FOREIGN KEY (cod_cliente) REFERENCES cliente (cod_cliente);

CREATE TABLE corrida (
cod_corrida INT,
cod_veiculo INT,
cod_cliente INT,
data_hora TIMESTAMP,
avaliacao INT CHECK (avaliacao >= 1 and avaliacao <= 5),
destino VARCHAR(100),
origem VARCHAR(100),
data_transacao TIMESTAMP,
valor_pago DECIMAL(15,2),
forma_pagamento VARCHAR(10) CHECK (forma_pagamento IN ('DIN', 'CTA', 'PRE'))
);

ALTER TABLE corrida
ADD CONSTRAINT corrida_fk
PRIMARY KEY (cod_corrida, cod_veiculo, cod_cliente);

ALTER TABLE corrida
ADD CONSTRAINT corrida_cliente_fk
FOREIGN KEY (cod_cliente) REFERENCES cliente (cod_cliente);

ALTER TABLE corrida
ADD CONSTRAINT corrida_veiculo_fk
FOREIGN KEY (cod_veiculo) REFERENCES veiculo (cod_veiculo);

-- INSERINDO OS DADOS

-- Inserindo na tabela CLIENTE
INSERT INTO cliente (cpf, nome_completo) VALUES ('1234567899', 'Pedro Sanchez');
INSERT INTO cliente (cpf, nome_completo) VALUES ('1234567877', 'Javier Hernandez');
INSERT INTO cliente (cpf, nome_completo) VALUES ('1234567000', 'Romário de Souza Faria');
INSERT INTO cliente (cpf, nome_completo) VALUES ('8884567888', 'Zinedine Zidane');

-- Inserindo na tabela MOTORISTA
INSERT INTO motorista (cpf, nome_completo) VALUES ('11122233344', 'Pedro Assunção');
INSERT INTO motorista (cpf, nome_completo) VALUES ('22233344455', 'Agostinho Carrara');
INSERT INTO motorista (cpf, nome_completo) VALUES ('33344455566', 'Ronaldinho Gaúcho');
INSERT INTO motorista (cpf, nome_completo) VALUES ('44455566677', 'Diego Maradona');

-- Inserindo na tabela VEICULO
INSERT INTO veiculo (placa, marca, modelo, cod_motorista) VALUES ('LOB8057', 'Fiat', 'Argo', 1);
INSERT INTO veiculo (placa, marca, modelo, cod_motorista) VALUES ('MRC5871', 'VW', 'Jetta', 2);
INSERT INTO veiculo (placa, marca, modelo, cod_motorista) VALUES ('MKS3747', 'Ford', 'Eco Sport', 3);
INSERT INTO veiculo (placa, marca, modelo, cod_motorista) VALUES ('KVL6385', 'Chevrolet', 'Onix', 4);

-- Inserindo na tabela CARTAO_CREDITO
INSERT INTO cartao_credito (num_cartao, cod_seguranca, cod_cliente) VALUES ('5458867749637110', 683, 1);
INSERT INTO cartao_credito (num_cartao, cod_seguranca, cod_cliente) VALUES ('5390996323478608', 226, 1);
INSERT INTO cartao_credito (num_cartao, cod_seguranca, cod_cliente) VALUES ('5316047499527082', 572, 2);
INSERT INTO cartao_credito (num_cartao, cod_seguranca, cod_cliente) VALUES ('379671003405215', 9315, 3);
INSERT INTO cartao_credito (num_cartao, cod_seguranca, cod_cliente) VALUES ('4485599214038355', 297, 4);

-- Inserindo na tabela CORRIDA
INSERT INTO corrida (cod_corrida, cod_veiculo, cod_cliente, data_hora, avaliacao, destino, origem, data_transacao, valor_pago, forma_pagamento) VALUES (1, 4, 3, NOW(), 5, 'Rua Senador Pinheiro, 304, Passo Fundo, RS, Brasil', 'Av. Brasil, 1800, Passo Fundo, RS, Brasil', NOW(), '9.90', 'DIN');

INSERT INTO corrida (cod_corrida, cod_veiculo, cod_cliente, data_hora, avaliacao, destino, origem, data_transacao, valor_pago, forma_pagamento) VALUES (1, 4, 1, NOW(), 3, 'Av. Brasil, 1800, Passo Fundo, RS, Brasil', 'Rua Senador Pinheiro, 304, Passo Fundo, RS, Brasil', NOW(), '11.00', 'CTA');

INSERT INTO corrida (cod_corrida, cod_veiculo, cod_cliente, data_hora, avaliacao, destino, origem, data_transacao, valor_pago, forma_pagamento) VALUES (2, 4, 1, NOW(), 4, 'Rua Morom, 1000, Passo Fundo, RS, Brasil', 'Rua Coronel Miranda, 200, Passo Fundo, RS, Brasil', NOW(), '15.00', 'CTA');

INSERT INTO corrida (cod_corrida, cod_veiculo, cod_cliente, data_hora, avaliacao, destino, origem, data_transacao, valor_pago, forma_pagamento) VALUES (1, 2, 4, NOW(), 2, 'Rua Erechim, 77, Passo Fundo, RS, Brasil', 'Rua do Retiro, 42, Passo Fundo, RS, Brasil', NOW(), '20.50', 'DIN');

