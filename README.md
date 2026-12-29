# Bike Store — Análise de Dados

## Sobre o projeto

Este projeto tem como objetivo desenvolver uma análise de dados comerciais de uma rede fictícia de lojas de bicicletas, utilizando dados de vendas, clientes, produtos, lojas, funcionários e estoque.

A proposta é construir um fluxo completo de análise de dados, desde a exploração e preparação dos arquivos originais até a modelagem de um banco de dados relacional, criação de consultas analíticas e desenvolvimento de dashboards interativos no Power BI.

O projeto busca transformar dados operacionais em informações relevantes para apoiar a análise de desempenho comercial e a tomada de decisões.

## Objetivos

- Avaliar a qualidade e a consistência dos dados.
- Realizar a preparação e o tratamento dos dados com Python.
- Construir um banco de dados relacional no SQL Server.
- Desenvolver views para análises de vendas e estoque.
- Criar um modelo dimensional para utilização no Power BI.
- Desenvolver indicadores e medidas com DAX.
- Construir dashboards para análise do desempenho comercial.

## Ferramentas e tecnologias

| Ferramenta | Aplicação |
|---|---|
| Python | Preparação e validação dos dados |
| Pandas | Manipulação e análise dos arquivos CSV |
| SQL Server | Armazenamento e modelagem relacional |
| SQL | Consultas, validações e views analíticas |
| Power BI | Modelagem, indicadores e visualização de dados |
| DAX | Criação de medidas e cálculos analíticos |
| Git e GitHub | Versionamento e documentação do projeto |

## Fonte dos dados

A base utilizada é a **Bike Store Sample Database**, disponibilizada para estudos e demonstrações de SQL Server.

Os dados estão distribuídos em nove arquivos CSV:

- `brands.csv`
- `categories.csv`
- `customers.csv`
- `order_items.csv`
- `orders.csv`
- `products.csv`
- `staffs.csv`
- `stocks.csv`
- `stores.csv`

A base contém informações sobre produtos, marcas, categorias, clientes, pedidos, itens vendidos, funcionários, lojas e estoque.

## Etapas do projeto

### 1. Análise da qualidade dos dados

Realizada com Python e Pandas, contemplando:

- Verificação de valores ausentes.
- Identificação de registros duplicados.
- Validação de chaves primárias e estrangeiras.
- Verificação de tipos de dados.
- Análise de regras de negócio.
- Identificação de inconsistências.

**Resultado:** 9.071 registros analisados, distribuídos em nove tabelas, sem referências inválidas nas relações verificadas.

### 2. Preparação dos dados

Tratamento dos dados identificados na etapa de auditoria:

- Conversão de campos de data.
- Ajuste dos códigos postais para texto.
- Tratamento de campos inteiros com valores nulos.
- Exportação dos arquivos preparados.

### 3. Modelagem e construção do banco de dados

Criação do banco `BikeStore` no SQL Server, com organização em três schemas:

- `staging`: armazenamento dos dados brutos.
- `dbo`: tabelas relacionais definitivas.
- `analytics`: views destinadas às análises.

Foram criadas nove tabelas relacionais, com definição de chaves primárias, chaves estrangeiras e tipos de dados.

### 4. Carga e validação dos dados

Implementação de um processo de carga dos arquivos CSV para o schema `staging`, seguido da transferência para as tabelas definitivas no schema `dbo`.

Foram realizadas validações de:

- Quantidade de registros.
- Conversão de tipos.
- Campos obrigatórios.
- Duplicidades.
- Integridade referencial.
- Regras de negócio.

**Resultado:** 9.071 registros carregados e validados nas tabelas definitivas.

### 5. Desenvolvimento das views analíticas

Criação de views no schema `analytics` para facilitar a análise dos dados.

**Views de análise:**
- `vw_sales`: informações detalhadas dos itens vendidos.
- `vw_orders`: informações consolidadas por pedido.
- `vw_inventory`: posição de estoque por produto e loja.

**Views dimensionais:**
- `vw_dim_product`
- `vw_dim_store`
- `vw_dim_customer`
- `vw_dim_staff`

**Views fato:**
- `vw_fact_sales`
- `vw_fact_inventory`

As views foram validadas e seus resultados financeiros e de estoque foram comparados para garantir a consistência dos dados.

### 6. Modelagem e análise no Power BI

As seis views dimensionais e fato foram importadas para o Power BI.

O modelo foi organizado com duas tabelas fato e quatro dimensões:

- Fato de vendas.
- Fato de estoque.
- Dimensão de produtos.
- Dimensão de lojas.
- Dimensão de clientes.
- Dimensão de funcionários.

Também foram criadas medidas DAX para calcular indicadores como receita, descontos, pedidos concluídos, ticket médio, unidades vendidas e posição de estoque.

### 7. Desenvolvimento dos dashboards

**Etapa em desenvolvimento.**

O relatório será organizado em três páginas:

**Visão Executiva**
- Receita líquida concluída.
- Pedidos concluídos.
- Ticket médio.
- Unidades vendidas.
- Evolução mensal das vendas.
- Desempenho por loja e status dos pedidos.

**Desempenho de Vendas**
- Receita bruta e líquida.
- Descontos concedidos.
- Desempenho por categoria e marca.
- Produtos mais vendidos.
- Análise por loja e funcionário.

**Análise de Estoque**
- Quantidade atual em estoque.
- Valor estimado do estoque.
- Estoque por loja e categoria.
- Produtos com maiores quantidades disponíveis.

## Indicadores já validados

Os principais resultados foram conferidos por meio de consultas SQL e medidas DAX no Power BI.

| Indicador | Resultado |
|---|---:|
| Receita bruta | R$ 8.578.988,88 |
| Receita líquida | R$ 7.689.109,71 |
| Receita líquida de pedidos concluídos | R$ 6.662.609,14 |
| Valor de descontos | R$ 889.879,17 |
| Percentual de desconto | 10,37% |
| Total de pedidos | 1.615 |
| Pedidos concluídos | 1.445 |
| Ticket médio concluído | R$ 4.611,49 |
| Unidades vendidas em pedidos concluídos | 6.318 |
| Quantidade atual em estoque | 13.511 |
| Valor estimado do estoque | R$ 19.819.582,65 |
| Produtos em estoque | 313 |

## Estrutura do projeto

```text
bike_store/
│
├── data/
│   ├── arquivos CSV originais
│   └── processed/
│
├── notebooks/
│   ├── 01_data_quality.ipynb
│   └── 02_data_preparation.ipynb
│
├── scripts/
│   └── 01_load_staging.py
│
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 04_data_validation.sql
│   ├── 05_validate_staging.sql
│   ├── 06_load_dbo.sql
│   ├── 07_validate_dbo.sql
│   ├── 08_create_views.sql
│   ├── 09_validate_views.sql
│   ├── 10_create_dimension_views.sql
│   ├── 11_validate_dimension_views.sql
│   ├── 12_update_dim_staff.sql
│   ├── 13_create_fact_views.sql
│   └── 14_validate_fact_views.sql
│
├── docs/
│   ├── 01_data_quality.md
│   ├── 02_data_preparation.md
│   ├── 03_data_dictionary.md
│   ├── 04_database_modeling.md
│   ├── 05_staging_validation.md
│   ├── 06_dbo_load.md
│   ├── 07_analytics_views.md
│   ├── 08_dimension_views.md
│   ├── 09_fact_views.md
│   ├── 10_power_bi_data_model.md
│   └── images/
│       └── power_bi_model.png
│
├── .env.example
├── .gitignore
└── README.md
```

## Observação sobre os dados de estoque

A base disponibiliza informações de estoque por produto e loja, mas não possui histórico de movimentações ou saldos ao longo do tempo.

Por esse motivo, o estoque será analisado como uma fotografia da posição atual, sem apresentar evolução histórica ou somar saldos de diferentes períodos.

Os filtros temporais do relatório serão utilizados nas análises de vendas, respeitando a natureza de cada tabela fato.

## Próximos passos

- Finalizar a construção das três páginas do dashboard.
- Revisar os indicadores e a interação entre os filtros.
- Melhorar a apresentação visual do relatório.
- Registrar imagens dos dashboards na documentação.
- Finalizar a documentação e a apresentação do projeto.

## Status do projeto

**Em desenvolvimento — etapa de construção dos dashboards no Power BI.**

---

Projeto desenvolvido para fins de estudo, prática e portfólio em Análise de Dados.
