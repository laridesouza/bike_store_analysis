# 04 — Database Modeling | Bike Store

## 1. Objetivo

Implementar o modelo relacional da base Bike Store no Microsoft SQL Server, utilizando o Data Dictionary como referência para a definição das tabelas, tipos de dados e relacionamentos.

## 2. Ambiente utilizado

- Microsoft SQL Server 2025
- SQL Server Management Studio (SSMS)
- SQL Server Express Edition

## 3. Arquitetura do banco

Banco de dados: `BikeStore`

Schemas criados:

| Schema | Finalidade |
|---|---|
| dbo | Armazenamento das tabelas relacionais definitivas |
| staging | Recebimento inicial dos dados importados |
| analytics | Camada de consultas e views analíticas |

## 4. Tabelas implementadas

Foram criadas nove tabelas no schema `dbo`:

1. brands
2. categories
3. customers
4. stores
5. staffs
6. products
7. orders
8. order_items
9. stocks

## 5. Integridade relacional

Foram implementadas e verificadas:

- 9 chaves primárias.
- 11 chaves estrangeiras.
- 2 chaves primárias compostas.
- 1 relacionamento autorreferenciado na tabela staffs.

Todas as chaves estrangeiras foram identificadas corretamente nas consultas de validação.

## 6. Resultado

A estrutura relacional do banco BikeStore foi criada com sucesso no SQL Server.

As nove tabelas estão no schema dbo e seus relacionamentos foram implementados conforme o modelo definido no Data Dictionary.

## 7. Scripts SQL

- `sql/01_create_database.sql`
- `sql/02_create_tables.sql`
- `sql/03_data_validation.sql`
