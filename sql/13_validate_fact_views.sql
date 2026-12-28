
USE BikeStore;
GO

/* =====================================================
   5. VALIDACAO DAS REGRAS DE NEGOCIO
   ===================================================== */

-- 5.1. Validacao dos dados de vendas
SELECT
    'Vendas' AS validation,
    order_id,
    item_id,
    quantity,
    list_price,
    discount,
    gross_sales,
    net_sales,
    discount_amount
FROM analytics.vw_fact_sales
WHERE
    quantity <= 0
    OR list_price <= 0
    OR discount < 0
    OR discount > 1
    OR gross_sales < 0
    OR net_sales < 0
    OR discount_amount < 0
    OR completed_net_sales < 0;

-- 5.2. Validacao dos dados de estoque
SELECT
    'Estoque' AS validation,
    store_id,
    product_id,
    stock_quantity,
    estimated_retail_stock_value
FROM analytics.vw_fact_inventory
WHERE
    stock_quantity < 0
    OR estimated_retail_stock_value < 0;


/* =====================================================
   6. COMPARACAO DOS TOTAIS DE VENDAS
   ===================================================== */

SELECT
    'vw_fact_sales' AS source_view,
    SUM(gross_sales) AS gross_sales,
    SUM(net_sales) AS net_sales,
    SUM(discount_amount) AS discount_amount,
    SUM(completed_net_sales) AS completed_net_sales
FROM analytics.vw_fact_sales

UNION ALL

SELECT
    'vw_sales' AS source_view,
    SUM(gross_sales),
    SUM(net_sales),
    SUM(discount_amount),
    SUM(completed_net_sales)
FROM analytics.vw_sales;


/* =====================================================
   7. COMPARACAO DOS TOTAIS DE ESTOQUE
   ===================================================== */

SELECT
    'vw_fact_inventory' AS source_view,
    SUM(stock_quantity) AS total_stock_quantity,
    SUM(estimated_retail_stock_value) AS estimated_stock_value
FROM analytics.vw_fact_inventory

UNION ALL

SELECT
    'vw_inventory' AS source_view,
    SUM(stock_quantity),
    SUM(estimated_retail_stock_value)
FROM analytics.vw_inventory;


/* =====================================================
   8. RESUMO DE VENDAS POR STATUS DO PEDIDO
   ===================================================== */

SELECT
    order_status,
    CASE order_status
        WHEN 1 THEN 'Pending'
        WHEN 2 THEN 'Processing'
        WHEN 3 THEN 'Rejected'
        WHEN 4 THEN 'Completed'
        ELSE 'Unknown'
    END AS order_status_description,
    COUNT(DISTINCT order_id) AS total_orders,
    CAST(SUM(net_sales) AS DECIMAL(12,2)) AS net_sales,
    CAST(SUM(completed_net_sales) AS DECIMAL(12,2))
        AS completed_net_sales
FROM analytics.vw_fact_sales
GROUP BY order_status
ORDER BY order_status;
GO
