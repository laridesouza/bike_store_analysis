# Validação dos Dados na Camada Staging

## 1. Objetivo

Após a importação dos nove arquivos CSV para o banco de dados `BikeStore`, foi realizada uma etapa de validação da camada `staging`.

O objetivo foi verificar se os dados importados estavam íntegros, completos e compatíveis com a estrutura relacional planejada antes de realizar a carga nas tabelas definitivas do schema `dbo`.

A camada `staging` funciona como uma área intermediária de armazenamento dos dados brutos, permitindo realizar verificações sem comprometer as tabelas definitivas.

## 2. Verificação da quantidade de registros

Inicialmente, foi verificada a quantidade de registros importados em cada uma das nove tabelas.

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

Todas as tabelas apresentaram a mesma quantidade de registros dos arquivos CSV originais, confirmando que a importação foi realizada corretamente.

## 3. Validação dos tipos e conversões de dados

Foram realizadas verificações para identificar valores que não poderiam ser convertidos para os tipos de dados previstos no modelo relacional.

Foram avaliados campos numéricos, identificadores, datas e valores monetários.

**Resultado:** foram executadas 29 verificações, sem erros de conversão.

## 4. Validação dos campos de texto

Foram verificadas as colunas textuais para identificar:

- Valores que ultrapassassem os limites de tamanho definidos no dicionário de dados.
- Campos obrigatórios preenchidos com valores vazios.
- Possíveis inconsistências que poderiam impedir a inserção nas tabelas definitivas.

**Resultado:** foram realizadas 22 verificações, sem textos acima dos limites definidos e sem campos obrigatórios vazios.

Campos opcionais, como telefone, foram tratados respeitando a possibilidade de valores nulos.

## 5. Verificação de chaves primárias

Foram verificadas as chaves primárias das nove tabelas, incluindo as chaves compostas das tabelas `order_items` e `stocks`.

O objetivo foi identificar registros duplicados que pudessem comprometer a unicidade dos dados.

**Resultado:** nenhuma duplicidade foi identificada nas chaves primárias.

## 6. Verificação da integridade referencial

Foram verificadas as 11 relações de chave estrangeira definidas no modelo relacional.

O objetivo foi identificar registros que apresentassem identificadores sem correspondência nas respectivas tabelas de referência.

As verificações contemplaram os relacionamentos entre:

- Produtos, marcas e categorias.
- Pedidos, clientes, lojas e funcionários.
- Itens de pedidos, pedidos e produtos.
- Estoques, lojas e produtos.
- Funcionários, lojas e seus respectivos gerentes.

**Resultado:** as 11 relações foram validadas, sem referências inválidas.

## 7. Validação das regras de negócio

Foram verificadas oito regras de negócio para identificar valores inconsistentes:

1. A quantidade de itens dos pedidos deve ser maior que zero.
2. O preço dos produtos nos itens dos pedidos deve ser maior que zero.
3. O desconto deve estar entre 0 e 1.
4. A quantidade em estoque não pode ser negativa.
5. A data prevista de entrega não pode ser anterior à data do pedido.
6. A data de envio não pode ser anterior à data do pedido.
7. O status do pedido deve estar entre os valores de 1 a 4.
8. Pedidos com status 4 (Completed) devem possuir data de envio.

**Resultado:** nenhuma inconsistência foi identificada nas oito verificações.

## 8. Verificação de campos obrigatórios

Foram realizadas 28 verificações para identificar campos numéricos e de data obrigatórios que apresentassem valores vazios.

Os campos opcionais, como `shipped_date`, `manager_id` e telefones, foram excluídos dessa validação, pois a ausência desses valores é permitida pelo modelo de dados.

**Resultado:** nenhuma ausência indevida foi identificada.

## 9. Tratamento de valores nulos

Durante a auditoria, foram identificados alguns campos com valores nulos que foram mantidos por representarem situações válidas:

- `customers.phone`: 1.267 registros sem telefone.
- `staffs.manager_id`: 1 registro sem gerente associado.
- `orders.shipped_date`: 170 registros sem data de envio.

A ausência de `shipped_date` foi considerada coerente com o processo de vendas, pois pedidos pendentes, em processamento ou rejeitados podem não possuir envio.

Não foram preenchidos artificialmente nem removidos esses valores.

## 10. Resultado da validação

Todas as verificações realizadas na camada `staging` foram aprovadas.

| Verificação | Resultado |
|---|---|
| Quantidade de registros | Aprovada |
| Conversões de dados | Aprovada |
| Campos de texto | Aprovada |
| Chaves primárias | Aprovada |
| Integridade referencial | Aprovada |
| Regras de negócio | Aprovada |
| Campos obrigatórios | Aprovada |

## 11. Conclusão

A etapa de validação confirmou que os dados importados para a camada `staging` estavam consistentes com os requisitos definidos para o banco de dados.

Não foram identificadas duplicidades em chaves primárias, referências inválidas, erros de conversão ou violações das regras de negócio verificadas.

Com isso, os dados foram considerados aptos para a carga nas tabelas definitivas do schema `dbo`.

**Total validado: 9.071 registros distribuídos em nove tabelas.**
