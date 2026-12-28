# Power BI — Modelo de Dados

## 1. Objetivo

Esta etapa teve como objetivo conectar o Power BI ao banco de dados BikeStore, preparar as tabelas para análise e construir o modelo de dados que será utilizado no desenvolvimento do dashboard.

## 2. Conexão com o SQL Server

O Power BI Desktop foi conectado ao banco de dados `BikeStore`, hospedado no SQL Server.

A conexão foi configurada no modo **Importar**, trazendo para o Power BI os dados disponibilizados pelas views do schema `analytics`.

Foram importadas seis views:

- `analytics.vw_fact_sales`
- `analytics.vw_fact_inventory`
- `analytics.vw_dim_product`
- `analytics.vw_dim_store`
- `analytics.vw_dim_customer`
- `analytics.vw_dim_staff`

## 3. Preparação das tabelas

No Power Query, as tabelas e colunas foram renomeadas para facilitar a compreensão e manter a nomenclatura em português.

As tabelas foram organizadas da seguinte forma:

| Nome no Power BI | Origem |
|---|---|
| Fato Vendas | `vw_fact_sales` |
| Fato Estoque | `vw_fact_inventory` |
| Dim Produtos | `vw_dim_product` |
| Dim Lojas | `vw_dim_store` |
| Dim Clientes | `vw_dim_customer` |
| Dim Funcionários | `vw_dim_staff` |

Também foram revisados os tipos de dados, incluindo:

- Identificadores como números inteiros;
- Datas como tipo data;
- Quantidades como números inteiros;
- Preços e valores financeiros como números decimais;
- Descontos como números decimais;
- Nomes, endereços, telefones e CEPs como texto;
- Indicador de funcionário ativo como verdadeiro/falso.

Os valores nulos considerados válidos na etapa de qualidade dos dados foram preservados, sem preenchimento artificial:

- Data de envio de pedidos ainda não enviados;
- Telefones ausentes de clientes;
- Identificador e nome do gerente para o funcionário que ocupa o topo da hierarquia.

## 4. Modelo de dados

Foi construída uma estrutura próxima ao modelo estrela (*Star Schema*), com duas tabelas fato e quatro tabelas dimensão.

**Tabelas fato:**

- **Fato Vendas:** contém os itens dos pedidos, quantidades, preços, descontos e valores de vendas.
- **Fato Estoque:** contém as quantidades disponíveis de cada produto por loja e o valor estimado do estoque.

**Tabelas dimensão:**

- **Dim Produtos:** informações dos produtos, marcas e categorias.
- **Dim Lojas:** informações das lojas.
- **Dim Clientes:** informações dos clientes.
- **Dim Funcionários:** informações dos funcionários, lojas e hierarquia de gerência.

## 5. Relacionamentos

Foram criados seis relacionamentos entre as tabelas, todos ativos, com cardinalidade um para muitos (1:*) e direção de filtro cruzado única.

| Tabela dimensão | Tabela fato | Cardinalidade |
|---|---|---|
| Dim Produtos | Fato Vendas | 1:* |
| Dim Produtos | Fato Estoque | 1:* |
| Dim Lojas | Fato Vendas | 1:* |
| Dim Lojas | Fato Estoque | 1:* |
| Dim Clientes | Fato Vendas | 1:* |
| Dim Funcionários | Fato Vendas | 1:* |

As dimensões filtram as respectivas tabelas fato, permitindo analisar vendas e estoque por diferentes perspectivas.

## 6. Resultado da etapa

Ao final desta etapa, o Power BI estava conectado ao banco de dados, com as seis tabelas importadas, nomes e tipos de dados organizados e os relacionamentos configurados.

O modelo está preparado para a criação de medidas DAX e, posteriormente, para o desenvolvimento do dashboard de análise comercial.

## 7. Estrutura do modelo de dados

A imagem abaixo apresenta a estrutura do modelo de dados no Power BI, incluindo as tabelas e seus relacionamentos.

<p align="center">
  <img src="images/power_bi_model.png" alt="power bi model" width="1000">
</p>
