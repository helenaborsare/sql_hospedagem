-- Consultas SELECT para análise de dados do sistema de hospedagem

-- 1. Listar os 5 hóspedes que mais gastaram, incluindo detalhes da reserva e total gasto
SELECT 
    g.name AS nome_hospede,
    g.email,
    g.telephone AS telefone,
    b.id_booking AS numero_reserva,
    b.status AS status_reserva,
    p.total_value AS valor_total,
    p.method AS metodo_pagamento,
    p.payment_date AS data_pagamento
FROM guest g
INNER JOIN booking b ON g.id_guest = b.id_guest
INNER JOIN payment p ON b.id_booking = p.id_booking
WHERE b.status IN ('Check-in realizado', 'Check-out realizado', 'Confirmada')
ORDER BY p.total_value DESC
LIMIT 5;


-- 2. Relatório de ocupação de quartos com informação de camas ocupadas e disponíveis
SELECT 
    br.id_bedroom AS numero_quarto,
    br.type AS tipo_quarto,
    br.status AS status_quarto,
    COUNT(b.id_bed) AS total_camas,
    SUM(CASE WHEN b.status = 'Ocupada' THEN 1 ELSE 0 END) AS camas_ocupadas,
    SUM(CASE WHEN b.status = 'Disponível' THEN 1 ELSE 0 END) AS camas_disponiveis,
    ROUND((SUM(CASE WHEN b.status = 'Ocupada' THEN 1 ELSE 0 END) / COUNT(b.id_bed)) * 100, 2) AS percentual_ocupacao
FROM bedroom br
INNER JOIN bed b ON br.id_bedroom = b.id_bedroom
WHERE br.status != 'Manutenção'
GROUP BY br.id_bedroom, br.type, br.status
ORDER BY percentual_ocupacao DESC;


-- 3. Ranking dos serviços mais consumidos com receita gerada
SELECT 
    s.description AS servico,
    s.value AS valor_unitario,
    COUNT(cs.id_consume_service) AS vezes_consumido,
    SUM(cs.quantity) AS quantidade_total,
    SUM(cs.total_value) AS receita_total
FROM services s
INNER JOIN consume_service cs ON s.id_service = cs.id_service
GROUP BY s.id_service, s.description, s.value
HAVING SUM(cs.total_value) > 50.00
ORDER BY receita_total DESC, vezes_consumido DESC
LIMIT 10;


-- 4. Histórico completo de reservas com check-in e check-out realizados
SELECT 
    g.name AS nome_hospede,
    g.cpf,
    g.telephone AS telefone,
    b.id_booking AS numero_reserva,
    b.data_reserva AS data_reserva,
    ci.date_time_checkin AS data_checkin,
    co.date_time_checkout AS data_checkout,
    e1.name AS funcionario_checkin,
    e2.name AS funcionario_checkout,
    bb.number_of_nights AS noites,
    bb.diary_value AS valor_diaria,
    (bb.number_of_nights * bb.diary_value) AS subtotal_hospedagem,
    p.total_value AS valor_total_pago,
    p.method AS forma_pagamento
FROM guest g
INNER JOIN booking b ON g.id_guest = b.id_guest
INNER JOIN bed_booking bb ON b.id_booking = bb.id_booking
LEFT JOIN checkin ci ON b.id_booking = ci.id_booking
LEFT JOIN checkout co ON b.id_booking = co.id_booking
LEFT JOIN employee e1 ON ci.id_employee = e1.id_employee
LEFT JOIN employee e2 ON co.id_employee = e2.id_employee
LEFT JOIN payment p ON b.id_booking = p.id_booking
WHERE b.status IN ('Check-in realizado', 'Check-out realizado')
ORDER BY b.data_reserva DESC;


-- 5. Análise de desempenho dos funcionários (quantidade de check-ins e check-outs realizados)
SELECT 
    e.name AS nome_funcionario,
    e.position AS cargo,
    COUNT(DISTINCT ci.id_checkin) AS total_checkins,
    COUNT(DISTINCT co.id_checkout) AS total_checkouts,
    (COUNT(DISTINCT ci.id_checkin) + COUNT(DISTINCT co.id_checkout)) AS total_atendimentos,
    MIN(ci.date_time_checkin) AS primeiro_checkin,
    MAX(COALESCE(co.date_time_checkout, ci.date_time_checkin)) AS ultimo_atendimento
FROM employee e
LEFT JOIN checkin ci ON e.id_employee = ci.id_employee
LEFT JOIN checkout co ON e.id_employee = co.id_employee
WHERE e.position IN ('Recepcionista', 'Gerente')
GROUP BY e.id_employee, e.name, e.position
HAVING total_atendimentos > 0
ORDER BY total_atendimentos DESC, e.name ASC;
