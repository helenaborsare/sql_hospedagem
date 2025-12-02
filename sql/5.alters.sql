-- Script de alteração de dados (UPDATEs e DELETEs) com condições de segurança

-- ========================================
-- UPDATES
-- ========================================

-- 1. Atualizar status de quartos de 'Ocupado' para 'Disponível' após check-out
-- Condição: Apenas quartos que têm reservas com check-out realizado e todas as camas desocupadas
UPDATE bedroom br
SET br.status = 'Disponível'
WHERE br.status = 'Ocupado'
AND br.id_bedroom IN (
    SELECT DISTINCT b.id_bedroom
    FROM bed b
    WHERE b.id_bedroom = br.id_bedroom
    AND NOT EXISTS (
        SELECT 1
        FROM bed_booking bb
        INNER JOIN booking bk ON bb.id_booking = bk.id_booking
        WHERE bb.id_bed = b.id_bed
        AND bk.status IN ('Check-in realizado', 'Confirmada')
    )
)
AND EXISTS (
    SELECT 1
    FROM bed b2
    WHERE b2.id_bedroom = br.id_bedroom
);


-- 2. Atualizar status de reservas para 'Cancelada' quando não há pagamento após 48 horas
-- Condição: Reservas confirmadas sem pagamento e com mais de 48 horas desde a data de reserva
UPDATE booking b
SET b.status = 'Cancelada'
WHERE b.status = 'Confirmada'
AND b.id_booking NOT IN (
    SELECT p.id_booking
    FROM payment p
    WHERE p.id_booking = b.id_booking
)
AND TIMESTAMPDIFF(HOUR, b.data_reserva, NOW()) > 48
AND NOT EXISTS (
    SELECT 1
    FROM checkin ci
    WHERE ci.id_booking = b.id_booking
);


-- 3. Atualizar telefone e email de hóspedes com dados incompletos
-- Condição: Apenas hóspedes sem reservas ativas e com dados faltantes
UPDATE guest g
SET 
    g.telephone = CASE 
        WHEN g.telephone IS NULL OR g.telephone = '' THEN '(00) 00000-0000'
        ELSE g.telephone
    END,
    g.email = CASE 
        WHEN g.email IS NULL OR g.email = '' THEN CONCAT(LOWER(REPLACE(g.name, ' ', '.')), '@atualizar.com.br')
        ELSE g.email
    END
WHERE (g.telephone IS NULL OR g.telephone = '' OR g.email IS NULL OR g.email = '')
AND g.id_guest NOT IN (
    SELECT b.id_guest
    FROM booking b
    WHERE b.status IN ('Check-in realizado', 'Confirmada')
);


-- ========================================
-- DELETES
-- ========================================

-- 1. Deletar consumos de serviços de reservas canceladas
-- Condição: Apenas consumos vinculados a reservas com status 'Cancelada' e sem pagamento
DELETE FROM consume_service
WHERE id_booking IN (
    SELECT b.id_booking
    FROM booking b
    WHERE b.status = 'Cancelada'
    AND b.id_booking NOT IN (
        SELECT p.id_booking
        FROM payment p
        WHERE p.id_booking = b.id_booking
    )
)
AND id_consume_service IN (
    SELECT cs.id_consume_service
    FROM (SELECT id_consume_service FROM consume_service) cs
);


-- 2. Deletar reservas antigas canceladas sem dependências
-- Condição: Reservas canceladas há mais de 6 meses sem check-in, pagamento ou consumo de serviços
DELETE FROM bed_booking
WHERE id_booking IN (
    SELECT b.id_booking
    FROM booking b
    WHERE b.status = 'Cancelada'
    AND TIMESTAMPDIFF(MONTH, b.data_reserva, NOW()) > 6
    AND b.id_booking NOT IN (
        SELECT ci.id_booking FROM checkin ci WHERE ci.id_booking = b.id_booking
    )
    AND b.id_booking NOT IN (
        SELECT p.id_booking FROM payment p WHERE p.id_booking = b.id_booking
    )
    AND b.id_booking NOT IN (
        SELECT cs.id_booking FROM consume_service cs WHERE cs.id_booking = b.id_booking
    )
);

DELETE FROM booking
WHERE status = 'Cancelada'
AND TIMESTAMPDIFF(MONTH, data_reserva, NOW()) > 6
AND id_booking NOT IN (
    SELECT ci.id_booking FROM checkin ci WHERE ci.id_booking = id_booking
)
AND id_booking NOT IN (
    SELECT p.id_booking FROM payment p WHERE p.id_booking = id_booking
)
AND id_booking NOT IN (
    SELECT cs.id_booking FROM consume_service cs WHERE cs.id_booking = id_booking
)
AND id_booking NOT IN (
    SELECT bb.id_booking FROM bed_booking bb WHERE bb.id_booking = id_booking
);


-- 3. Deletar hóspedes duplicados (mesmo CPF) mantendo o registro mais recente
-- Condição: Apenas hóspedes sem reservas ativas e com CPF duplicado
DELETE FROM guest
WHERE id_guest IN (
    SELECT id_guest
    FROM (
        SELECT g1.id_guest
        FROM guest g1
        INNER JOIN guest g2 ON g1.cpf = g2.cpf AND g1.id_guest < g2.id_guest
        WHERE g1.cpf IS NOT NULL 
        AND g1.cpf != ''
        AND g1.id_guest NOT IN (
            SELECT b.id_guest
            FROM booking b
            WHERE b.status IN ('Check-in realizado', 'Confirmada')
        )
    ) AS duplicados
);
