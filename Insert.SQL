USE agencia_viagens;

-- Inserir Destinos
INSERT INTO Destino (nome, pais, cidade) VALUES
('Lisboa', 'Portugal', 'Lisboa'),
('Paris', 'França', 'Paris'),
('Roma', 'Itália', 'Roma'),
('Nova Iorque', 'EUA', 'Nova Iorque'),
('Londres', 'Reino Unido', 'Londres');

-- Inserir Clientes
INSERT INTO Cliente (nome, email, telefone, data_registro) VALUES
('João Silva', 'joao.silva@email.com', '+351912345678', '2024-01-10'),
('Maria Santos', 'maria.santos@email.com', '+351923456789', '2024-01-12'),
('Carlos Oliveira', 'carlos.oliveira@email.com', '+351934567890', '2024-01-15'),
('Ana Costa', 'ana.costa@email.com', '+351945678901', '2024-01-18'),
('Pedro Martins', 'pedro.martins@email.com', '+351956789012', '2024-01-20');

-- Inserir Hoteis
INSERT INTO Hotel (nome, endereco, telefone, estrelas, id_destino) VALUES
('Hotel Lisboa Premium', 'Av. Liberdade 100', '+351213456789', 4, 1),
('Paris Luxury Hotel', 'Champs-Élysées 50', '+331456789012', 5, 2),
('Roma Central Hotel', 'Via Veneto 25', '+390612345678', 4, 3),
('NY Skyline Hotel', '5th Avenue 200', '+12125551234', 5, 4),
('London Bridge Hotel', 'Thames Street 15', '+442078965432', 4, 5);

-- Inserir Voos
INSERT INTO Voo (numero_voo, companhia, data_partida, hora_partida, data_chegada, hora_chegada, id_origem, id_destino, preco_base) VALUES
('TP1001', 'TAP Portugal', '2024-03-01', '08:00:00', '2024-03-01', '10:30:00', 1, 2, 250.00),
('AF2001', 'Air France', '2024-03-02', '14:30:00', '2024-03-02', '17:00:00', 2, 3, 180.00),
('AZ3001', 'Alitalia', '2024-03-03', '09:15:00', '2024-03-03', '11:45:00', 3, 4, 450.00),
('UA4001', 'United Airlines', '2024-03-04', '16:00:00', '2024-03-05', '06:30:00', 4, 5, 350.00),
('BA5001', 'British Airways', '2024-03-05', '11:45:00', '2024-03-05', '14:15:00', 5, 1, 200.00);

-- Inserir Reservas
INSERT INTO Reserva (data_reserva, estado, id_cliente) VALUES
('2024-02-15', 'confirmada', 1),
('2024-02-16', 'confirmada', 2),
('2024-02-17', 'pendente', 3),
('2024-02-18', 'confirmada', 4),
('2024-02-19', 'cancelada', 5);

-- Inserir Pagamentos
INSERT INTO Pagamento (data_pagamento, valor, metodo, id_reserva) VALUES
('2024-02-15', 850.00, 'cartao', 1),
('2024-02-16', 620.50, 'transferencia', 2),
('2024-02-17', 430.75, 'cartao', 3),
('2024-02-18', 920.00, 'dinheiro', 4),
('2024-02-19', 310.25, 'cartao', 5);

-- Inserir Reserva_Voo
INSERT INTO Reserva_Voo (id_reserva, id_voo, num_passageiros) VALUES
(1, 1, 234),
(2, 2, 152),
(3, 3, 200),
(4, 4, 187),
(5, 5, 148);

-- Inserir Reserva_Hotel
INSERT INTO Reserva_Hotel (id_reserva, id_hotel, data_entrada, data_saida, num_quartos, num_hospedes) VALUES
(1, 2, '2024-03-01', '2024-03-05', 1, 2),
(2, 3, '2024-03-02', '2024-03-04', 1, 1),
(3, 4, '2024-03-03', '2024-03-07', 2, 4),
(4, 5, '2024-03-04', '2024-03-06', 1, 1),
(5, 1, '2024-03-05', '2024-03-08', 1, 3);

-- Inserir Pacotes
INSERT INTO Pacote (nome, descricao, preco_base, id_destino) VALUES
('Romance em Paris', 'Pacote especial para casais em Paris', 1200.00, 2),
('Aventura em Roma', 'Tour histórico pela cidade eterna', 850.00, 3),
('NYC Experience', '5 dias em Nova Iorque', 1500.00, 4),
('Londres Clássico', 'Conheça os pontos turísticos de Londres', 950.00, 5),
('Lisboa Encantadora', 'Descubra as belezas de Lisboa', 550.00, 1);