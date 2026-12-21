-- Essa parte é só para padroniza nomes sem alterar os dados brutos, assim facilita a consulta.
DROP VIEW IF EXISTS analytics.clientes;

CREATE VIEW analytics.clientes AS
SELECT
    "ID"        AS id,
    "LIMIT_BAL" AS limite,
    "AGE"       AS idade,
    -- Vou agrupar os que não estão documentados não estão documentados (0, 5 e 6) no dicionário, vão virar: "Outros"
    CASE "EDUCATION"
        WHEN 1 THEN 'Pós-graduação'
        WHEN 2 THEN 'Universidade'
        WHEN 3 THEN 'Ensino médio'
        ELSE 'Outros'
    END AS escolaridade,
    "PAY_0"     AS status_pagamento_recente,
    "PAY_2"     AS atraso_2,
    "PAY_3"     AS atraso_3,
    "BILL_AMT1" AS fatura_recente,
    "PAY_AMT1"  AS pagamento_recente,
    "default.payment.next.month" AS inadimplente
FROM raw.credit_card_clients;