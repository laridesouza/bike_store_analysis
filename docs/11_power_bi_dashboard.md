# 11. Power BI — Construção do Dashboard e Tratamento de Particularidades dos Dados

## 1. Objetivo

Esta etapa teve como objetivo avançar na construção do dashboard do projeto Bike Store, utilizando o modelo dimensional desenvolvido anteriormente e as medidas DAX criadas no Power BI.

O foco foi estruturar os indicadores comerciais, melhorar a apresentação dos gráficos e investigar uma particularidade identificada na distribuição temporal dos pedidos.

## 2. Medidas DAX adicionais

Além das medidas criadas anteriormente, foram desenvolvidas três novas medidas para analisar os resultados considerando exclusivamente os pedidos concluídos.

### Receita Bruta Concluída

```dax
Receita Bruta Concluída =
CALCULATE(
    SUM('fato_vendas'[receita_bruta]),
    'fato_vendas'[status_pedido] = 4
)
```

### Valor de Descontos Concluídos

```dax
Valor de Descontos Concluídos =
CALCULATE(
    SUM('fato_vendas'[valor_desconto]),
    'fato_vendas'[status_pedido] = 4
)
```

### Percentual de Desconto Concluído

```dax
Percentual de Desconto Concluído =
DIVIDE(
    [Valor de Descontos Concluídos],
    [Receita Bruta Concluída],
    0
)
```

Essas medidas permitem analisar os descontos aplicados às vendas efetivamente concluídas, evitando misturar resultados de pedidos pendentes, em processamento ou rejeitados.

## 3. Desafio: distribuição temporal irregular dos pedidos

Durante a construção do gráfico de evolução mensal da receita líquida concluída, foi identificada uma queda para zero a partir de abril de 2018.

Para investigar o comportamento, foram realizadas consultas SQL na view `analytics.vw_fact_sales`, agrupando os pedidos por ano, mês e status.

A análise identificou a seguinte distribuição:

- Os pedidos concluídos possuem registros de janeiro de 2016 até 31 de março de 2018.
- Em abril de 2018, existem 125 pedidos, sendo 62 pendentes e 63 em processamento.
- Maio de 2018 não possui registros de pedidos.
- Entre junho e dezembro de 2018, existem apenas registros esparsos de pedidos rejeitados.
- Não foram identificados pedidos concluídos após março de 2018.

Também foi observado que os 125 pedidos pendentes ou em processamento de abril não possuem data de envio (`shipped_date`). Os 45 pedidos rejeitados da base também apresentam essa data como nula.

### Decisão analítica

Foi decidido limitar o gráfico de evolução mensal da receita líquida concluída ao período de janeiro de 2016 a março de 2018.

O filtro foi aplicado diretamente no visual, utilizando o campo `ano_mes`, sem alterar os dados originais, as medidas DAX ou os demais visuais do relatório.

Essa decisão evita uma sequência prolongada de valores zerados, preservando a interpretação correta da evolução das vendas concluídas.

Os registros posteriores a março de 2018 continuam disponíveis para análises de pedidos por status.

**Observação:** a ausência de pedidos concluídos após março de 2018 representa uma limitação da distribuição temporal disponível na base. Não há evidência suficiente para afirmar a causa dessa característica.

## 4. Formatação e ordenação do eixo temporal

Para melhorar a leitura do gráfico, foi criada uma coluna calculada na tabela `dim_calendario`, apresentando os meses no formato abreviado em português.

```dax
mes_ano =
FORMAT('dim_calendario'[data], "MMM/yyyy", "pt-BR")
```

Inicialmente, o gráfico apresentou os meses em ordem incorreta, pois a coluna criada é textual e o Power BI passou a considerar a ordenação alfabética.

Para corrigir o problema, foi utilizada a coluna numérica `ano_mes_ordem`, criada anteriormente:

```dax
ano_mes_ordem =
YEAR('dim_calendario'[data]) * 100
    + MONTH('dim_calendario'[data])
```

A coluna `mes_ano` foi configurada para utilizar `ano_mes_ordem` em **Classificar por coluna**.

Com isso, a sequência cronológica foi preservada, mantendo uma apresentação mais amigável no eixo X.

## 5. Padronização monetária

Foi definida a utilização do dólar americano (USD) nos indicadores financeiros.

A decisão considera que os valores da base original foram mantidos em sua moeda de origem, sem conversão cambial.

A padronização adotada é:

- Idioma do dashboard: português.
- Moeda: dólar americano (USD).
- Valores monetários: formato de moeda com duas casas decimais.
- Eixo temporal: meses abreviados em português.

Os valores devem ser interpretados como valores originais da base, sem conversão para reais.

## 6. Boas práticas e decisões adotadas

Durante esta etapa, foram adotadas as seguintes práticas:

- Separação entre pedidos registrados e pedidos efetivamente concluídos.
- Utilização de medidas específicas para vendas concluídas.
- Preservação dos registros originais da base.
- Aplicação de filtros diretamente nos visuais quando a restrição é específica de uma análise.
- Investigação de comportamentos inesperados do dashboard por meio de consultas SQL.
- Utilização de uma coluna numérica auxiliar para ordenar corretamente campos temporais textuais.
- Preservação da moeda original dos dados.

## 7. Resultado da etapa

Nesta etapa, foram realizadas as seguintes entregas:

- Criação de três novas medidas DAX para análise de vendas concluídas.
- Investigação da queda da receita concluída após março de 2018.
- Definição do período de análise do gráfico de evolução mensal.
- Criação e formatação do campo `mes_ano`.
- Correção da ordenação cronológica dos meses.
- Padronização da apresentação monetária em USD.
- Registro das decisões analíticas e limitações identificadas.

A etapa contribuiu para tornar o dashboard mais consistente, melhorando a apresentação dos indicadores e a interpretação dos resultados comerciais.
