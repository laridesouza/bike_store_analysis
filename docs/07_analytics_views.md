# Criação e Validação das Views Analíticas

## 1. Objetivo

Após a conclusão da modelagem relacional, carga e validação dos dados no schema `dbo`, foi iniciada a construção da camada analítica do banco de dados `BikeStore`.

O objetivo desta etapa foi criar views no schema `analytics`, organizando os dados de diferentes tabelas relacionais em estruturas mais simples e adequadas para consultas analíticas e integração com ferramentas de visualização de dados, como o Power BI.

Foram desenvolvidas três views:

- `analytics.vw_sales`
- `analytics.vw_orders`
- `analytics.vw_inventory`

## 2. View de vendas — analytics.vw_sales

A view `vw_sales` foi criada para centralizar informações relacionadas às vendas, integrando dados de pedidos, itens, produtos, marcas, categorias, clientes, lojas e funcionários.

Seu nível de granularidade é de uma linha por item de pedido, identificado pela combinação de `order_id` e `item_id`.

### Principais informações disponibilizadas

- Identificação e datas do pedido.
- Status do pedido e sua descrição.
- Identificação e nome do cliente.
- Loja responsável pela venda.
- Funcionário responsável pelo atendimento.
- Produto, marca e categoria.
- Quantidade vendida.
- Preço unitário e desconto aplicado.
- Receita bruta.
- Receita líquida.
- Valor do desconto.
- Receita líquida considerando somente pedidos concluídos.

### Cálculos financeiros

A receita bruta foi calculada multiplicando a quantidade pelo preço unitário:

`Receita Bruta = Quantidade × Preço Unitário`

A receita líquida considera o desconto aplicado:

`Receita Líquida = Quantidade × Preço Unitário × (1 − Desconto)`

Também foi criada a coluna `completed_net_sales`, que considera apenas pedidos com status 4 (Completed), permitindo separar a receita de pedidos concluídos dos demais status.

A view mantém todos os status de pedidos, sem excluir registros pendentes, em processamento ou rejeitados.

## 3. View de pedidos — analytics.vw_orders

A view `vw_orders` foi criada para disponibilizar informações consolidadas no nível do pedido.

Diferentemente da view de vendas, que apresenta uma linha por item, esta view apresenta uma linha por pedido.

Os itens foram agrupados por `order_id`, permitindo calcular:

- Quantidade de itens no pedido.
- Total de unidades.
- Receita bruta.
- Receita líquida.
- Receita líquida de pedidos concluídos.

Também foram incluídas informações de clientes, lojas, funcionários, datas e status.

Essa estrutura facilita análises de volume de pedidos, ticket médio, comportamento dos clientes e desempenho comercial.

## 4. View de estoque — analytics.vw_inventory

A view `vw_inventory` foi desenvolvida para consolidar informações de estoque por produto e loja.

Seu nível de granularidade é de uma linha por combinação de produto e loja.

Foram disponibilizadas informações como:

- Identificação da loja.
- Nome, cidade e estado da loja.
- Identificação e nome do produto.
- Marca e categoria.
- Ano do modelo.
- Preço de lista.
- Quantidade disponível em estoque.
- Valor estimado do estoque pelo preço de lista.

O valor estimado do estoque foi calculado multiplicando a quantidade disponível pelo preço de lista do produto.

Esse indicador representa uma estimativa do valor de venda potencial do estoque, não o custo de aquisição dos produtos.

## 5. Validação das views

Após a criação, foram executadas consultas SQL para verificar a existência das views, quantidade de registros, valores financeiros, distribuição dos pedidos por status e informações de estoque.

### Quantidade de registros

| View | Registros |
|---|---:|
| vw_sales | 4.722 |
| vw_orders | 1.615 |
| vw_inventory | 939 |

As quantidades foram compatíveis com os dados das tabelas de origem.

### Indicadores financeiros

| Indicador | Resultado |
|---|---:|
| Receita bruta | 8.578.988,88 |
| Receita líquida | 7.689.109,71 |
| Descontos concedidos | 889.879,17 |
| Receita líquida de pedidos concluídos | 6.662.609,14 |

Os valores foram calculados considerando todos os itens de pedidos, com a receita de pedidos concluídos separada por meio do status 4.

### Pedidos por status

| Status | Descrição | Pedidos |
|---|---|---:|
| 1 | Pending | 62 |
| 2 | Processing | 63 |
| 3 | Rejected | 45 |
| 4 | Completed | 1.445 |
| **Total** | | **1.615** |

### Indicadores de estoque

| Indicador | Resultado |
|---|---:|
| Unidades em estoque | 13.511 |
| Valor estimado do estoque | 19.819.582,65 |

### Validação da granularidade

Também foi verificada a quantidade de linhas e pedidos distintos nas views de vendas e pedidos.

| View | Total de linhas | Pedidos distintos |
|---|---:|---:|
| vw_sales | 4.722 | 1.615 |
| vw_orders | 1.615 | 1.615 |

Os resultados confirmaram que `vw_sales` mantém o nível de detalhe por item de pedido e `vw_orders` apresenta uma linha por pedido.

## 6. Conclusão

A criação e validação das três views analíticas foram concluídas com sucesso.

A camada `analytics` agora disponibiliza estruturas organizadas para análise de vendas, pedidos e estoque, reduzindo a necessidade de reconstruir os relacionamentos entre tabelas a cada consulta.

As views foram verificadas diretamente no SQL Server Management Studio e apresentaram os resultados esperados.

Com essa etapa concluída, o banco de dados está preparado para a próxima fase do projeto: integração com o Power BI, desenvolvimento de indicadores e construção de dashboards interativos.
