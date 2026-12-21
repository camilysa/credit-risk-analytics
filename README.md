# Sistema de Análise de Risco de Crédito

Neste projeto eu quis responder: **dá para prever quem não vai pagar a fatura do cartão no mês seguinte?**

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

De cada 100 clientes, cerca de 22 ficaram inadimplentes e o que mais chamou atenção foi o atraso. Quem tem limite maior também atrasa menos: a taxa vai de 31,79% (até 50 mil) para 13,98% (acima de 240 mil). Por escolaridade, ela cai do ensino médio (25,16%) para a pós-graduação (19,23%). Já a idade faz pouca diferença.

## O modelo

Comecei com uma regressão logística e depois testei uma Random Forest, que se saiu melhor (ROC AUC de 0,776 contra 0,726 na validação cruzada).

Nos 6 mil clientes separados para o teste, ela encontrou **6 em cada 10 inadimplentes**. Em compensação, quando dá um alerta, acerta menos da metade das vezes (46%). O ROC AUC ficou em 0,771.

O que mais pesou para o modelo foi o histórico de atrasos.


- `sql/00_criar_schemas.sql`: cria os schemas `raw` e `analytics`
- `01_exploracao.ipynb`: carrega o CSV no PostgreSQL
- `sql/01_tratamento.sql`: view com dados padronizados
- `sql/02_analise.sql`: perguntas de negócio

## Como rodar

1. Crie e ative o ambiente: `python -m venv venv`
2. Instale as dependências: `pip install -r requirements.txt`
3. Copie `.env.example` para `.env` e preencha com os dados do seu banco
4. Baixe o CSV e coloque em `data/`
5. Rode `sql/00_criar_schemas.sql`
6. Rode o notebook `01_exploracao.ipynb`
7. Rode `sql/01_tratamento.sql` e `sql/02_analise.sql`
8. Rode o notebook `02_modelo.ipynb`

## Status
Em desenvolvimento.



