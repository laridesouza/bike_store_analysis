# Carga dos Dados nas Tabelas Definitivas (dbo)

## 1. Objetivo

Após a conclusão das validações na camada `staging`, foi realizada a carga dos dados nas tabelas definitivas do banco de dados `BikeStore`.

O objetivo desta etapa foi transferir os dados validados para o schema `dbo`, respeitando a estrutura relacional, os tipos de dados, as chaves primárias e as restrições de integridade referencial definidas durante a modelagem do banco.

## 2. Preparação para a carga

Antes da execução da carga, foi verificado que as nove tabelas do schema `dbo` estavam vazias.

Essa verificação foi importante para garantir que os dados fossem inseridos sem conflitos com registros anteriores.

Também foi considerada a dependência entre as tabelas, determinada pelos relacionamentos de chave estrangeira.

## 3. Ordem de carregamento

A inserção foi realizada respeitando a dependência entre as tabelas, começando pelas tabelas de referência e seguindo para as tabelas dependentes.

A ordem utilizada foi:

1. `brands`
2. `categories`
3. `customers`
4. `stores`
5. `staffs`
6. `products`
7. `orders`
8. `order_items`
9. `stocks`

Essa sequência permitiu inserir os registros sem violar as restrições de chave estrangeira.

## 4. Conversão e tratamento dos dados

Durante a carga, os dados armazenados na camada `staging`, originalmente importados como texto, foram convertidos explicitamente para os tipos definidos nas tabelas definitivas.

Entre as conversões realizadas estão:

- Identificadores convertidos para `INT`.
- Datas convertidas para `DATE`.
- Preços convertidos para `DECIMAL(10,2)`.
- Descontos convertidos para `DECIMAL(4,2)`.
- Quantidades convertidas para tipos numéricos inteiros.
- Indicadores de atividade convertidos para `BIT`.

Também foram tratados os valores opcionais, preservando os valores nulos quando não havia informação disponível.

Foram utilizados recursos como `TRY_CONVERT` e `NULLIF` para realizar conversões e tratar valores vazios de acordo com as características de cada coluna.

Os dados não foram alterados arbitrariamente: as conversões respeitaram os tipos e as regras estabelecidos no dicionário de dados.

## 5. Controle transacional

A carga foi executada por meio de uma transação SQL, utilizando:

- `BEGIN TRANSACTION`: início da transação.
- `COMMIT`: confirmação das inserções quando todas as verificações foram aprovadas.
- `ROLLBACK`: reversão das alterações em caso de erro.
- `TRY...CATCH`: tratamento de exceções durante a execução.

Ao final, foi realizada uma comparação entre a quantidade de registros de cada tabela do schema `staging` e sua correspondente no schema `dbo`.

Caso houvesse divergência, o processo seria interrompido e a transação revertida.

Esse procedimento ajudou a garantir que a carga fosse concluída integralmente, sem deixar uma transferência parcial dos dados.

## 6. Resultado da carga

Após a execução do script, as nove tabelas definitivas apresentaram as seguintes quantidades de registros:

| Tabela | Registros |
|---|---:|
| brands | 9 |
| categories | 7 |
| customers | 1.445 |
| order_items | 4.722 |
| orders | 1.615 |
| products | 321 |
| staffs | 10 |
| stocks | 939 |
| stores | 3 |
| **Total** | **9.071** |

As quantidades foram conferidas com os registros correspondentes da camada `staging`, sem divergências.

## 7. Validação das chaves estrangeiras

Após a carga, foi realizada uma verificação das chaves estrangeiras existentes no schema `dbo`.

Foram identificadas 11 chaves estrangeiras, todas habilitadas e confiáveis.

Na verificação realizada:

- `is_disabled = 0`: indica que a restrição está habilitada.
- `is_not_trusted = 0`: indica que o SQL Server reconhece a restrição como validada.

**Resultado:** as 11 chaves estrangeiras estavam habilitadas e confiáveis.

## 8. Resultado da validação final

A validação final confirmou:

| Verificação | Resultado |
|---|---|
| Total de registros | 9.071 |
| Tabelas carregadas | 9 de 9 |
| Chaves estrangeiras | 11 |
| FKs desabilitadas | 0 |
| FKs não confiáveis | 0 |
| Divergências entre staging e dbo | 0 |

## 9. Conclusão

A carga dos dados nas tabelas definitivas do schema `dbo` foi concluída com sucesso.

As nove tabelas receberam os registros esperados, totalizando 9.071 registros. As verificações finais também confirmaram que as restrições de integridade referencial estavam habilitadas e confiáveis.

Com isso, o banco de dados `BikeStore` passou a contar com uma estrutura relacional populada e validada, pronta para servir de base às próximas etapas do projeto.
