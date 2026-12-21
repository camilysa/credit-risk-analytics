```sql
-- Pergunta 1: Qual é a taxa geral de inadimplência?
SELECT COUNT(*) AS clientes,
       ROUND(AVG(inadimplente) * 100, 2) AS taxa_pct
FROM analytics.clientes;

-- Pergunta 2: Atraso recente está ligado à inadimplência?
SELECT CASE WHEN status_pagamento_recente <= 0 THEN '1. Sem atraso registrado'
            WHEN status_pagamento_recente = 1 THEN '2. 1 mês'
            ELSE '3. 2 meses ou mais' END AS atraso,
       COUNT(*) AS clientes,
       ROUND(AVG(inadimplente) * 100, 2) AS taxa_pct
FROM analytics.clientes
GROUP BY 1
ORDER BY 1;

-- Pergunta 3: A taxa muda conforme o limite de crédito?
SELECT CASE WHEN limite <= 50000 THEN '1. até 50 mil'
            WHEN limite <= 140000 THEN '2. 50 a 140 mil'
            WHEN limite <= 240000 THEN '3. 140 a 240 mil'
            ELSE '4. acima de 240 mil' END AS faixa_limite,
       COUNT(*) AS clientes,
       ROUND(AVG(inadimplente) * 100, 2) AS taxa_pct
FROM analytics.clientes
GROUP BY 1
ORDER BY 1;

-- Pergunta 4: A taxa muda conforme a idade?
SELECT CASE WHEN idade <= 30 THEN '1. até 30 anos'
            WHEN idade <= 40 THEN '2. 31 a 40 anos'
            WHEN idade <= 50 THEN '3. 41 a 50 anos'
            ELSE '4. acima de 50 anos' END AS faixa_idade,
       COUNT(*) AS clientes,
       ROUND(AVG(inadimplente) * 100, 2) AS taxa_pct
FROM analytics.clientes
GROUP BY 1
ORDER BY 1;

-- Pergunta 5: A taxa muda conforme a escolaridade?
SELECT escolaridade,
          COUNT(*) AS clientes,
          ROUND(AVG(inadimplente) * 100, 2) AS taxa_pct         
FROM analytics.clientes
GROUP BY 1
ORDER BY 1;
