-- Base de Dados: Agência de Viagens
CREATE DATABASE IF NOT EXISTS agencia_viagens;
USE agencia_viagens;

-- Tabela Cliente
CREATE TABLE Cliente (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefone VARCHAR(20),
    data_registro DATE
);

-- Tabela Destino
CREATE TABLE Destino (
    id_destino INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    pais VARCHAR(50) NOT NULL,
    cidade VARCHAR(50) NOT NULL
);

-- Tabela Hotel
CREATE TABLE Hotel (
    id_hotel INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    endereco VARCHAR(200),
    telefone VARCHAR(20),
    estrelas INT,
    id_destino INT NOT NULL,
    FOREIGN KEY (id_destino) REFERENCES Destino(id_destino)
);

-- Tabela Voo
CREATE TABLE Voo (
    id_voo INT PRIMARY KEY AUTO_INCREMENT,
    numero_voo VARCHAR(10) UNIQUE NOT NULL,
    companhia VARCHAR(50) NOT NULL,
    data_partida DATE NOT NULL,
    hora_partida TIME NOT NULL,
    data_chegada DATE NOT NULL,
    hora_chegada TIME NOT NULL,
    id_origem INT NOT NULL,
    id_destino INT NOT NULL,
    preco_base DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_origem) REFERENCES Destino(id_destino),
    FOREIGN KEY (id_destino) REFERENCES Destino(id_destino)
);

-- Tabela Reserva
CREATE TABLE Reserva (
    id_reserva INT PRIMARY KEY AUTO_INCREMENT,
    data_reserva DATE,
    estado VARCHAR(20),
    id_cliente INT NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
);

-- Tabela Pagamento
CREATE TABLE Pagamento (
    id_pagamento INT PRIMARY KEY AUTO_INCREMENT,
    data_pagamento DATE NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    metodo VARCHAR(20),
    id_reserva INT NOT NULL,
    FOREIGN KEY (id_reserva) REFERENCES Reserva(id_reserva)
);

-- Tabela Reserva_Voo
CREATE TABLE Reserva_Voo (
    id_reserva_voo INT PRIMARY KEY AUTO_INCREMENT,
    id_reserva INT NOT NULL,
    id_voo INT NOT NULL,
    num_passageiros INT DEFAULT 1,
    FOREIGN KEY (id_reserva) REFERENCES Reserva(id_reserva),
    FOREIGN KEY (id_voo) REFERENCES Voo(id_voo)
);

-- Tabela Reserva_Hotel
CREATE TABLE Reserva_Hotel (
    id_reserva_hotel INT PRIMARY KEY AUTO_INCREMENT,
    id_reserva INT NOT NULL,
    id_hotel INT NOT NULL,
    data_entrada DATE NOT NULL,
    data_saida DATE NOT NULL,
    num_quartos INT DEFAULT 1,
    num_hospedes INT DEFAULT 1,
    FOREIGN KEY (id_reserva) REFERENCES Reserva(id_reserva),
    FOREIGN KEY (id_hotel) REFERENCES Hotel(id_hotel)
);

-- Tabela Pacote
CREATE TABLE Pacote (
    id_pacote INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    preco_base DECIMAL(10,2) NOT NULL,
    id_destino INT NOT NULL,
    FOREIGN KEY (id_destino) REFERENCES Destino(id_destino)
);

