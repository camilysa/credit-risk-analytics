# Sistema de Análise de Risco de Crédito

Projeto end-to-end: ingestão de dados em PostgreSQL, tratamento em SQL,
modelo de previsão de inadimplência em Python e dashboard no Power BI.

## Dataset
Default of Credit Card Clients (UCI/Kaggle). Baixe o CSV e coloque em `data/`.

# Sistema de Análise de Risco de Crédito

Projeto end-to-end: ingestão de dados em PostgreSQL, tratamento em SQL, modelo de previsão de inadimplência em Python e dashboard no Power BI.

## Dataset
[Default of Credit Card Clients](https://www.kaggle.com/datasets/uciml/default-of-credit-card-clients-dataset) (UCI/Kaggle): 30.000 clientes de cartão de crédito em Taiwan, 2005. Baixe o CSV e coloque em `data/`.

## Principais resultados

Taxa geral de inadimplência: **22,12%**.

| Atraso no mês mais recente | Clientes | Inadimplência |
|---|---:|---:|
| Sem atraso registrado | 23.182 | 13,83% |
| 1 mês | 3.688 | 33,95% |
| 2 meses ou mais | 3.130 | 69,55% |

| Limite de crédito (NT$) | Clientes | Inadimplência |
|---|---:|---:|
| até 50 mil | 7.676 | 31,79% |
| 50 a 140 mil | 7.614 | 24,72% |
| 140 a 240 mil | 7.643 | 17,35% |
| acima de 240 mil | 7.067 | 13,98% |

| Idade | Clientes | Inadimplência |
|---|---:|---:|
| até 30 anos | 11.013 | 22,44% |
| 31 a 40 anos | 10.713 | 20,43% |
| 41 a 50 anos | 6.005 | 23,30% |
| acima de 50 anos | 2.269 | 25,43% |

| Escolaridade | Clientes | Inadimplência |
|---|---:|---:|
| Ensino médio | 4.917 | 25,16% |
| Universidade | 14.030 | 23,73% |
| Pós-graduação | 10.585 | 19,23% |
| Outros | 468 | 7,05% |

O atraso recente está fortemente associado à inadimplência, e limites maiores aparecem com taxas menores. A variação por idade é pequena. Entre os três níveis de escolaridade identificados, a inadimplência diminui conforme a escolaridade aumenta. "Outros" reúne poucos clientes e códigos não documentados. 

## Estrutura
- `sql/00_criar_schemas.sql`: cria os schemas `raw` e `analytics`
- `01_exploracao.ipynb`: carrega o CSV no PostgreSQL
- `sql/01_tratamento.sql`: view com dados padronizados
- `sql/02_analise.sql`: perguntas de negócio

## Como rodar
1. `python -m venv venv` e ativar
2. `pip install -r requirements.txt`
3. Copiar `.env.example` para `.env` e preencher
4. Rodar `sql/00_criar_schemas.sql` no banco
5. Baixar o CSV para `data/` e rodar o notebook `01_exploracao.ipynb`
6. Rodar `sql/01_tratamento.sql` e depois `sql/02_analise.sql`

## Status
Em desenvolvimento.
