# Etapa 2 — Preparação e Padronização dos Dados

## 1. Objetivo

Preparar os dados da base Bike Store para utilização no banco de dados SQL Server e nas futuras análises, realizando ajustes nos tipos de dados e preservando os arquivos originais.

## 2. Ferramentas utilizadas

- Python
- Pandas
- Jupyter Notebook

## 3. Transformações realizadas

| Tabela | Coluna | Transformação |
|---|---|---|
| orders | order_date | Conversão para datetime |
| orders | required_date | Conversão para datetime |
| orders | shipped_date | Conversão para datetime |
| customers | zip_code | Conversão para texto |
| stores | zip_code | Conversão para texto |
| staffs | manager_id | Conversão para inteiro anulável (Int64) |

## 4. Tratamento dos valores ausentes

Os valores ausentes foram preservados, sem preenchimento artificial.

- `orders.shipped_date`: 170 valores ausentes, associados a pedidos sem data de envio.
- `customers.phone`: valores ausentes mantidos.
- `staffs.manager_id`: valor ausente mantido, respeitando a hierarquia de funcionários.

## 5. Armazenamento dos dados

Os arquivos originais foram preservados na pasta `data/`.

As tabelas transformadas foram exportadas para `data/processed/`:

- customers.csv
- orders.csv
- stores.csv
- staffs.csv

As demais tabelas não precisaram de transformações nesta etapa e permaneceram nos arquivos originais.

## 6. Validação dos resultados

Após as transformações, foram realizadas verificações de quantidade de registros e estrutura das colunas.

| Tabela | Registros originais | Registros processados |
|---|---:|---:|
| orders | 1.615 | 1.615 |
| customers | 1.445 | 1.445 |
| stores | 3 | 3 |
| staffs | 10 | 10 |

Todas as tabelas mantiveram a quantidade original de registros e a estrutura das colunas.

## 7. Conclusão

A preparação dos dados foi concluída com sucesso. Os tipos de dados foram ajustados conforme suas características, os valores ausentes foram preservados e os arquivos originais permaneceram intactos.

Os dados estão preparados para a próxima etapa: modelagem e implementação do banco de dados relacional no SQL Server.

## 8. Notebook relacionado

[02_data_preparation.ipynb](../notebooks/02_data_preparation.ipynb)
