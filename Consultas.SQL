USE agencia_viagens;

SELECT * FROM Cliente;

SELECT * FROM Reserva WHERE estado = 'confirmada';

SELECT c.nome AS cliente, r.data_reserva, r.estado
FROM Cliente c
JOIN Reserva r ON c.id_cliente = r.id_cliente;

SELECT COUNT(*) AS total_clientes FROM Cliente;

SELECT AVG(preco_base) AS preco_medio_voos FROM Voo;

SELECT MAX(valor) AS maior_pagamento FROM Pagamento;

UPDATE Reserva SET estado = 'confirmada' WHERE id_reserva = 3;

SELECT * FROM Reserva WHERE id_reserva = 3;

DELETE FROM Pagamento WHERE id_reserva = 5;
DELETE FROM Reserva_Voo WHERE id_reserva = 5;
DELETE FROM Reserva_Hotel WHERE id_reserva = 5;
DELETE FROM Reserva WHERE id_reserva = 5;

SELECT * FROM Reserva;