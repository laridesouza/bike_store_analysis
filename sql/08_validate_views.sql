
USE BikeStore;
GO

-- 1. Verificar se as três views foram criadas
SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.VIEWS
WHERE TABLE_SCHEMA = 'analytics'
ORDER BY TABLE_NAME;
GO


-- 2. Verificar quantidade de registros por view
SELECT
    'vw_sales' AS view_name,
    COUNT_BIG(*) AS total_registros
FROM analytics.vw_sales

UNION ALL

SELECT
    'vw_orders',
    COUNT_BIG(*)
FROM analytics.vw_orders

UNION ALL

SELECT
    'vw_inventory',
    COUNT_BIG(*)
FROM analytics.vw_inventory;
GO


-- 3. Conferir os valores de vendas
SELECT
    SUM(gross_sales) AS receita_bruta_total,
    SUM(net_sales) AS receita_liquida_total,
    SUM(discount_amount) AS descontos_total,
    SUM(completed_net_sales) AS receita_liquida_concluida
FROM analytics.vw_sales;
GO


-- 4. Conferir os pedidos por status
SELECT
    order_status,
    order_status_description,
    COUNT(*) AS total_pedidos
FROM analytics.vw_orders
GROUP BY
    order_status,
    order_status_description
ORDER BY order_status;
GO


-- 5. Conferir o estoque
SELECT
    SUM(stock_quantity) AS unidades_em_estoque,
    SUM(estimated_retail_stock_value) AS valor_estimado_estoque
FROM analytics.vw_inventory;
GO


-- 6. Verificar se o grão das views está correto
SELECT
    COUNT_BIG(*) AS total_linhas,
    COUNT(DISTINCT order_id) AS pedidos_distintos
FROM analytics.vw_sales;
GO

SELECT
    COUNT_BIG(*) AS total_linhas,
    COUNT(DISTINCT order_id) AS pedidos_distintos
FROM analytics.vw_orders;
GO


