# 08 — Criação e validação das views dimensionais

## 1. Objetivo

Esta etapa teve como objetivo criar views dimensionais no schema `analytics` do banco de dados `BikeStore`, disponibilizando informações descritivas organizadas para utilização nas análises e na futura modelagem dimensional do Power BI.

As views foram construídas a partir das tabelas relacionais do schema `dbo`, respeitando a arquitetura definida para o projeto:

**CSV → staging → dbo → analytics → Power BI**

## 2. Views criadas

Foram criadas quatro views dimensionais:

| View | Grão | Registros |
|---|---|---:|
| `analytics.vw_dim_product` | Uma linha por produto | 321 |
| `analytics.vw_dim_store` | Uma linha por loja | 3 |
| `analytics.vw_dim_customer` | Uma linha por cliente | 1.445 |
| `analytics.vw_dim_staff` | Uma linha por funcionário | 10 |

### 2.1. vw_dim_product

Disponibiliza informações dos produtos, incluindo:

- Identificador e nome do produto;
- Ano do modelo;
- Preço de tabela;
- Marca;
- Categoria.

A view utiliza relacionamentos com as tabelas `dbo.products`, `dbo.brands` e `dbo.categories`.

### 2.2. vw_dim_store

Disponibiliza informações cadastrais das lojas:

- Identificador e nome;
- Telefone e e-mail;
- Endereço;
- Cidade e estado;
- CEP.

A origem é a tabela `dbo.stores`.

### 2.3. vw_dim_customer

Disponibiliza informações cadastrais dos clientes:

- Identificador;
- Nome e sobrenome;
- Nome completo;
- Telefone e e-mail;
- Endereço;
- Cidade e estado;
- CEP.

A origem é a tabela `dbo.customers`.

### 2.4. vw_dim_staff

Disponibiliza informações dos funcionários:

- Identificador;
- Nome e sobrenome;
- Nome completo;
- E-mail e telefone;
- Situação de atividade;
- Loja vinculada;
- Identificador e nome do gerente.

A view utiliza as tabelas `dbo.staffs` e `dbo.stores`, além de um relacionamento autorreferenciado com `dbo.staffs` para recuperar o nome do gerente.

O relacionamento com o gerente utiliza `LEFT JOIN`, permitindo manter funcionários que não possuem gerente.

Foi utilizada uma condição `CASE` para que `manager_name` também permaneça `NULL` quando `manager_id` não estiver preenchido.

## 3. Validação

A validação foi realizada por meio do script `sql/11_validate_dimension_views.sql`.

Foram verificadas:

- Existência das quatro views;
- Quantidade de registros;
- Duplicidade das chaves dimensionais;
- Valores nulos em campos obrigatórios;
- Relacionamento entre funcionários e gerentes.

### 3.1. Resultado das contagens

| View | Registros encontrados | Resultado |
|---|---:|---|
| vw_dim_product | 321 | Aprovado |
| vw_dim_store | 3 | Aprovado |
| vw_dim_customer | 1.445 | Aprovado |
| vw_dim_staff | 10 | Aprovado |

### 3.2. Integridade

As consultas de validação de duplicidades e campos obrigatórios não retornaram registros, indicando ausência de inconsistências nesses critérios.

Na dimensão de funcionários, foi identificado um funcionário sem gerente, situação válida e coerente com a hierarquia organizacional.

A validação individual da `vw_dim_staff` confirmou que tanto `manager_id` quanto `manager_name` permanecem `NULL` para esse funcionário.

## 4. Conclusão

As quatro views dimensionais foram criadas e validadas com sucesso.

A camada analítica passa a disponibilizar informações descritivas de produtos, lojas, clientes e funcionários, complementando as views analíticas de vendas, pedidos e estoque criadas anteriormente.

Essa estrutura prepara o banco de dados para a próxima etapa: conexão com o Power BI e construção de um modelo dimensional, com tabelas de fatos e dimensões relacionadas por suas respectivas chaves.
