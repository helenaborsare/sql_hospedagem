-- Inserção de dados mock em português para o sistema de hospedagem

-- Inserir hóspedes
INSERT INTO guest (name, cpf, telephone, email, birth_date) VALUES
('Ana Silva Santos', '123.456.789-00', '(11) 98765-4321', 'ana.silva@email.com.br', '1990-05-15'),
('Carlos Eduardo Oliveira', '234.567.890-11', '(21) 99876-5432', 'carlos.oliveira@email.com.br', '1985-08-22'),
('Maria Fernanda Costa', '345.678.901-22', '(31) 97654-3210', 'maria.costa@email.com.br', '1992-11-30'),
('João Pedro Almeida', '456.789.012-33', '(41) 96543-2109', 'joao.almeida@email.com.br', '1988-03-10'),
('Juliana Rodrigues Lima', '567.890.123-44', '(51) 95432-1098', 'juliana.lima@email.com.br', '1995-07-18'),
('Ricardo Souza Martins', '678.901.234-55', '(61) 94321-0987', 'ricardo.martins@email.com.br', '1987-12-05'),
('Beatriz Ferreira Dias', '789.012.345-66', '(71) 93210-9876', 'beatriz.dias@email.com.br', '1993-09-25'),
('Lucas Henrique Barbosa', '890.123.456-77', '(81) 92109-8765', 'lucas.barbosa@email.com.br', '1991-04-14'),
('Camila Cristina Rocha', '901.234.567-88', '(85) 91098-7654', 'camila.rocha@email.com.br', '1994-06-08'),
('Fernando José Carvalho', '012.345.678-99', '(48) 90987-6543', 'fernando.carvalho@email.com.br', '1989-01-20');

-- Inserir funcionários
INSERT INTO employee (name, position) VALUES
('Roberto Carlos Silva', 'Recepcionista'),
('Patrícia Mendes Souza', 'Gerente'),
('André Luiz Santos', 'Recepcionista'),
('Mariana Oliveira Costa', 'Camareira'),
('Paulo Henrique Lima', 'Manutenção'),
('Fernanda Alves Pereira', 'Recepcionista'),
('Gustavo Martins Rocha', 'Segurança');

-- Inserir quartos
INSERT INTO bedroom (type, status) VALUES
('Quarto Individual', 'Disponível'),
('Quarto Duplo', 'Disponível'),
('Quarto Triplo', 'Ocupado'),
('Suíte Casal', 'Disponível'),
('Dormitório Compartilhado 6 camas', 'Ocupado'),
('Dormitório Compartilhado 8 camas', 'Disponível'),
('Quarto Duplo', 'Manutenção'),
('Suíte Família', 'Disponível'),
('Quarto Individual', 'Ocupado'),
('Quarto Triplo', 'Disponível');

-- Inserir camas
INSERT INTO bed (id_bedroom, identification, status) VALUES
-- Quarto 1 (Individual)
(1, 'Cama 101-A', 'Disponível'),
-- Quarto 2 (Duplo)
(2, 'Cama 102-A', 'Disponível'),
(2, 'Cama 102-B', 'Disponível'),
-- Quarto 3 (Triplo)
(3, 'Cama 103-A', 'Ocupada'),
(3, 'Cama 103-B', 'Ocupada'),
(3, 'Cama 103-C', 'Disponível'),
-- Quarto 4 (Suíte Casal)
(4, 'Cama 104-A', 'Disponível'),
-- Quarto 5 (Dormitório 6 camas)
(5, 'Cama 105-A', 'Ocupada'),
(5, 'Cama 105-B', 'Ocupada'),
(5, 'Cama 105-C', 'Ocupada'),
(5, 'Cama 105-D', 'Disponível'),
(5, 'Cama 105-E', 'Disponível'),
(5, 'Cama 105-F', 'Disponível'),
-- Quarto 6 (Dormitório 8 camas)
(6, 'Cama 106-A', 'Disponível'),
(6, 'Cama 106-B', 'Disponível'),
(6, 'Cama 106-C', 'Disponível'),
(6, 'Cama 106-D', 'Disponível'),
(6, 'Cama 106-E', 'Disponível'),
(6, 'Cama 106-F', 'Disponível'),
(6, 'Cama 106-G', 'Disponível'),
(6, 'Cama 106-H', 'Disponível'),
-- Quarto 7 (Duplo em manutenção)
(7, 'Cama 107-A', 'Manutenção'),
(7, 'Cama 107-B', 'Manutenção'),
-- Quarto 8 (Suíte Família)
(8, 'Cama 108-A', 'Disponível'),
(8, 'Cama 108-B', 'Disponível'),
-- Quarto 9 (Individual)
(9, 'Cama 109-A', 'Ocupada'),
-- Quarto 10 (Triplo)
(10, 'Cama 110-A', 'Disponível'),
(10, 'Cama 110-B', 'Disponível'),
(10, 'Cama 110-C', 'Disponível');

-- Inserir reservas
INSERT INTO booking (id_guest, data_reserva, status) VALUES
(1, '2024-11-15 14:30:00', 'Confirmada'),
(2, '2024-11-18 10:15:00', 'Confirmada'),
(3, '2024-11-20 16:45:00', 'Check-in realizado'),
(4, '2024-11-22 09:20:00', 'Check-in realizado'),
(5, '2024-11-25 11:00:00', 'Confirmada'),
(6, '2024-11-28 15:30:00', 'Check-out realizado'),
(7, '2024-11-30 13:45:00', 'Confirmada'),
(8, '2024-12-01 10:00:00', 'Check-in realizado'),
(9, '2024-12-03 14:20:00', 'Confirmada'),
(10, '2024-12-05 12:30:00', 'Confirmada');

-- Inserir relação cama-reserva
INSERT INTO bed_booking (id_bed, id_booking, diary_value, number_of_nights) VALUES
(1, 1, 120.00, 3),
(2, 2, 90.00, 2),
(3, 2, 90.00, 2),
(4, 3, 85.00, 4),
(5, 3, 85.00, 4),
(8, 4, 75.00, 5),
(9, 4, 75.00, 5),
(10, 4, 75.00, 5),
(7, 5, 150.00, 2),
(14, 6, 70.00, 3),
(27, 7, 95.00, 1),
(28, 7, 95.00, 1),
(29, 8, 110.00, 4),
(1, 9, 120.00, 2),
(30, 10, 80.00, 3),
(31, 10, 80.00, 3),
(32, 10, 80.00, 3);

-- Inserir serviços
INSERT INTO services (description, value) VALUES
('Café da manhã', 25.00),
('Almoço', 35.00),
('Jantar', 40.00),
('Lavanderia - peça', 8.00),
('Transfer aeroporto', 45.00),
('Aluguel de bicicleta - dia', 20.00),
('Passeio turístico', 80.00),
('Frigobar - água', 5.00),
('Frigobar - refrigerante', 7.00),
('Frigobar - cerveja', 10.00),
('Estacionamento - diária', 15.00),
('Internet premium', 12.00);

-- Inserir consumo de serviços
INSERT INTO consume_service (id_booking, id_service, quantity, total_value) VALUES
(1, 1, 3, 75.00),
(1, 8, 2, 10.00),
(2, 1, 2, 50.00),
(2, 5, 1, 45.00),
(3, 1, 4, 100.00),
(3, 2, 2, 70.00),
(3, 9, 4, 28.00),
(4, 1, 5, 125.00),
(4, 6, 3, 60.00),
(4, 10, 6, 60.00),
(5, 1, 2, 50.00),
(6, 1, 3, 75.00),
(6, 7, 1, 80.00),
(6, 11, 3, 45.00),
(8, 1, 4, 100.00),
(8, 3, 2, 80.00);

-- Inserir check-ins
INSERT INTO checkin (id_employee, id_booking, date_time_checkin) VALUES
(1, 3, '2024-11-20 16:50:00'),
(3, 4, '2024-11-22 09:30:00'),
(6, 6, '2024-11-28 15:45:00'),
(1, 8, '2024-12-01 10:15:00');

-- Inserir check-outs
INSERT INTO checkout (id_employee, id_booking, date_time_checkout) VALUES
(3, 6, '2024-11-30 11:00:00');

-- Inserir pagamentos
INSERT INTO payment (id_booking, total_value, method, payment_date) VALUES
(1, 445.00, 'Cartão de crédito', '2024-11-15 14:35:00'),
(2, 275.00, 'PIX', '2024-11-18 10:20:00'),
(3, 538.00, 'Cartão de débito', '2024-11-20 16:55:00'),
(4, 620.00, 'Dinheiro', '2024-11-22 09:35:00'),
(5, 350.00, 'Cartão de crédito', '2024-11-25 11:05:00'),
(6, 410.00, 'PIX', '2024-11-30 11:10:00'),
(7, 190.00, 'Cartão de débito', '2024-11-30 13:50:00'),
(8, 620.00, 'Cartão de crédito', '2024-12-01 10:20:00'),
(9, 250.00, 'PIX', '2024-12-03 14:25:00'),
(10, 240.00, 'Cartão de crédito', '2024-12-05 12:35:00');
