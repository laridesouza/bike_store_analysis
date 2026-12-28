# Views de Fatos — Camada Analítica

## 1. Objetivo

Nesta etapa, foram desenvolvidas duas views de fatos no schema `analytics`, com o objetivo de organizar os dados de vendas e estoque em estruturas adequadas para análises e integração com o Power BI.

## 2. Views desenvolvidas

### analytics.vw_fact_sales

Apresenta os dados de vendas no nível de item do pedido, com uma linha para cada item.

Principais informações:
- Identificação do pedido e do item.
- Datas do pedido, prazo de entrega e envio.
- Status do pedido.
- Identificação do cliente, loja, funcionário e produto.
- Quantidade, preço unitário e desconto.
- Receita bruta, receita líquida e valor dos descontos.
- Receita líquida considerando apenas pedidos concluídos.

### analytics.vw_fact_inventory

Apresenta a posição do estoque por produto e loja, com uma linha para cada combinação.

Principais informações:
- Identificação da loja e do produto.
- Quantidade disponível em estoque.
- Valor estimado do estoque a preço de lista.

## 3. Validações realizadas

Foram realizadas as seguintes verificações:

- Existência das duas views.
- Quantidade de registros.
- Ausência de duplicidades nas chaves.
- Ausência de valores nulos nas chaves obrigatórias.
- Consistência das regras de negócio.
- Comparação dos totais com as views analíticas gerais.
- Conferência dos pedidos por status.

Todas as validações apresentaram resultados esperados.

## 4. Resultados

| Indicador | Resultado |
|---|---:|
| Registros em vw_fact_sales | 4.722 |
| Registros em vw_fact_inventory | 939 |
| Receita bruta | 8.578.988,88 |
| Receita líquida | 7.689.109,71 |
| Descontos | 889.879,17 |
| Receita líquida de pedidos concluídos | 6.662.609,14 |
| Unidades em estoque | 13.511 |
| Valor estimado do estoque | 19.819.582,65 |

## 5. Conclusão

Com a criação e validação das views de fatos, a camada analítica do banco de dados está estruturada para apoiar análises de vendas e estoque.

As views foram comparadas com as estruturas analíticas desenvolvidas anteriormente, apresentando totais consistentes e sem divergências.

A próxima etapa será integrar o SQL Server ao Power BI para desenvolver indicadores e um dashboard interativo.
