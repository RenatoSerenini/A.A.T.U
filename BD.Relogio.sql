CREATE DATABASE smart_watch;
USE smart_watch;

CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL
);

CREATE TABLE relogios (
    id_relogio INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    modelo VARCHAR(100) NOT NULL,
    numero_serie VARCHAR(100) UNIQUE NOT NULL,
    cor VARCHAR(50),
    bateria INT DEFAULT 100,
    bluetooth BOOLEAN DEFAULT TRUE,
    status VARCHAR(30) DEFAULT 'Desligado',

    FOREIGN KEY (id_usuario)
    REFERENCES usuarios(id_usuario)
);

CREATE TABLE fones (
    id_fone INT AUTO_INCREMENT PRIMARY KEY,
    id_relogio INT NOT NULL,
    lado ENUM('Esquerdo', 'Direito') NOT NULL,
    bateria INT DEFAULT 100,
    conectado BOOLEAN DEFAULT FALSE,

    FOREIGN KEY (id_relogio)
    REFERENCES relogios(id_relogio)
);

CREATE TABLE monitoramento (
    id_monitoramento INT AUTO_INCREMENT PRIMARY KEY,
    id_relogio INT NOT NULL,
    batimentos INT,
    passos INT,
    calorias DECIMAL(6,2),
    distancia DECIMAL(6,2),
    data_registro DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (id_relogio)
    REFERENCES relogios(id_relogio)
);

CREATE TABLE conexoes (
    id_conexao INT AUTO_INCREMENT PRIMARY KEY,
    id_relogio INT NOT NULL,
    dispositivo VARCHAR(100),
    tipo VARCHAR(50) DEFAULT 'Bluetooth',
    status VARCHAR(30) DEFAULT 'Desconectado',
    data_conexao DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (id_relogio)
    REFERENCES relogios(id_relogio)
);

-- DADOS DE EXEMPLO

INSERT INTO usuarios (nome, email, senha)
VALUES ('Gabriel', 'gabriel@email.com', '123456');

INSERT INTO relogios
(id_usuario, modelo, numero_serie, cor, bateria, bluetooth, status)
VALUES
(1, 'SmartWatch Ear Pro', 'SW001', 'Prata e Preto', 87, TRUE, 'Ligado');

INSERT INTO fones
(id_relogio, lado, bateria, conectado)
VALUES
(1, 'Esquerdo', 92, TRUE),
(1, 'Direito', 89, TRUE);

INSERT INTO monitoramento
(id_relogio, batimentos, passos, calorias, distancia)
VALUES
(1, 78, 7645, 420.50, 5.30);

INSERT INTO conexoes
(id_relogio, dispositivo, tipo, status)
VALUES
(1, 'Celular', 'Bluetooth', 'Conectado');

-- CONSULTAS

SELECT * FROM usuarios;

SELECT * FROM relogios;

SELECT * FROM fones;

SELECT * FROM monitoramento;

SELECT * FROM conexoes;