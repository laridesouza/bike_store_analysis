# Bike Store — Análise de Dados

## Auditoria e qualidade dos dados

Foi realizada uma análise exploratória inicial utilizando Python e Pandas, com o objetivo de avaliar a estrutura e a integridade dos arquivos CSV antes da importação para o banco de dados.

As verificações realizadas incluíram:

- Quantidade de registros e colunas por tabela.
- Identificação dos tipos de dados.
- Verificação de valores ausentes.
- Identificação de linhas duplicadas.
- Validação das chaves primárias.
- Validação das chaves estrangeiras.
- Verificação de regras de negócio.
- Análise de consistência das datas.

#### Resultados da auditoria

**Estrutura da base:**

- 9 tabelas analisadas.
- 9.111 registros no total.
- Nenhuma linha integralmente duplicada.

**Integridade dos dados:**

- 9 de 9 tabelas aprovadas na validação das chaves primárias.
- 11 de 11 relacionamentos aprovados na validação das chaves estrangeiras.
- Nenhuma referência inválida identificada.

**Regras de negócio:**

- Nenhuma quantidade de venda menor ou igual a zero.
- Nenhum preço negativo ou igual a zero.
- Nenhum desconto fora do intervalo de 0 a 1.
- Nenhuma quantidade negativa no estoque.
- Nenhuma inconsistência identificada nas verificações de datas realizadas.

#### Análise de valores ausentes

Foram identificados valores ausentes em algumas colunas:

- `customers.phone`: 1.267 registros sem telefone.
- `orders.shipped_date`: 170 registros sem data de envio.
- `staffs.manager_id`: 1 registro sem gerente.

A investigação de `shipped_date` demonstrou que os 170 registros sem data de envio correspondem a pedidos pendentes, em processamento ou rejeitados.

Portanto, esses valores foram considerados coerentes com a situação dos pedidos, não sendo tratados como erros.

#### Observações identificadas

- A coluna `zip_code` será avaliada para conversão ao tipo texto.
- A coluna `manager_id` possui um valor ausente, que será preservado até a avaliação de sua regra de negócio.
- Todos os funcionários estão marcados como ativos na base.
- Os descontos estão armazenados em formato decimal, variando entre 0.05 e 0.20.

**Conclusão da etapa:** a auditoria inicial não identificou problemas de integridade referencial, unicidade das chaves ou inconsistências nas regras de negócio verificadas. Os dados estão aptos a avançar para a etapa de preparação, mantendo os pontos de atenção documentados.
