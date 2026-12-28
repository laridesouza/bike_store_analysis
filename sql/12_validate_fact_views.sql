
USE BikeStore;
GO

/* =========================================================
   1. EXISTÊNCIA DAS VIEWS
   ========================================================= */

SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.VIEWS
WHERE TABLE_SCHEMA = 'analytics'
  AND TABLE_NAME IN (
      'vw_fact_sales',
      'vw_fact_inventory'
  )
ORDER BY TABLE_NAME;
GO


/* =========================================================
   2. CONTAGEM DE REGISTROS
   ========================================================= */

SELECT
    'vw_fact_sales' AS view_name,
    COUNT(*) AS total_records
FROM analytics.vw_fact_sales

UNION ALL

SELECT
    'vw_fact_inventory',
    COUNT(*)
FROM analytics.vw_fact_inventory;
GO


/* =========================================================
   3. DUPLICIDADES NAS CHAVES
   Esperado: nenhuma linha
   ========================================================= */

-- Fato vendas: order_id + item_id
SELECT
    order_id,
    item_id,
    COUNT(*) AS occurrences
FROM analytics.vw_fact_sales
GROUP BY
    order_id,
    item_id
HAVING COUNT(*) > 1;
GO

-- Fato estoque: store_id + product_id
SELECT
    store_id,
    product_id,
    COUNT(*) AS occurrences
FROM analytics.vw_fact_inventory
GROUP BY
    store_id,
    product_id
HAVING COUNT(*) > 1;
GO


/* =========================================================
   4. VERIFICAÇÃO DE CHAVES NULAS
   Esperado: todos os resultados iguais a zero
   ========================================================= */

SELECT
    'sales.order_id' AS check_name,
    COUNT(*) AS null_records
FROM analytics.vw_fact_sales
WHERE order_id IS NULL

UNION ALL

SELECT
    'sales.item_id',
    COUNT(*)
FROM analytics.vw_fact_sales
WHERE item_id IS NULL

UNION ALL

SELECT
    'sales.product_id',
    COUNT(*)
FROM analytics.vw_fact_sales
WHERE product_id IS NULL

UNION ALL

SELECT
    'sales.customer_id',
    COUNT(*)
FROM analytics.vw_fact_sales
WHERE customer_id IS NULL

UNION ALL

SELECT
    'sales.store_id',
    COUNT(*)
FROM analytics.vw_fact_sales
WHERE store_id IS NULL

UNION ALL

SELECT
    'sales.staff_id',
    COUNT(*)
FROM analytics.vw_fact_sales
WHERE staff_id IS NULL

UNION ALL

SELECT
    'inventory.store_id',
    COUNT(*)
FROM analytics.vw_fact_inventory
WHERE store_id IS NULL

UNION ALL

SELECT
    'inventory.product_id',
    COUNT(*)
FROM analytics.vw_fact_inventory
WHERE product_id IS NULL;
GO


/* =========================================================
   5. REGRAS DE NEGÓCIO
   Esperado: nenhuma linha
   ========================================================= */

SELECT *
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
GO

SELECT *
FROM analytics.vw_fact_inventory
WHERE
    stock_quantity < 0
    OR estimated_retail_stock_value < 0;
GO


/* =========================================================
   6. CONFERÊNCIA DOS TOTAIS
   Comparação com as views analíticas anteriores
   ========================================================= */

SELECT
    'gross_sales' AS metric,
    (SELECT SUM(gross_sales)
     FROM analytics.vw_fact_sales) AS fact_value,
    (SELECT SUM(gross_sales)
     FROM analytics.vw_sales) AS reference_value

UNION ALL

SELECT
    'net_sales',
    (SELECT SUM(net_sales)
     FROM analytics.vw_fact_sales),
    (SELECT SUM(net_sales)
     FROM analytics.vw_sales)

UNION ALL

SELECT
    'discount_amount',
    (SELECT SUM(discount_amount)
     FROM analytics.vw_fact_sales),
    (SELECT SUM(discount_amount)
     FROM analytics.vw_sales)

UNION ALL

SELECT
    'completed_net_sales',
    (SELECT SUM(completed_net_sales)
     FROM analytics.vw_fact_sales),
    (SELECT SUM(completed_net_sales)
     FROM analytics.vw_sales);
GO


/* =========================================================
   7. CONFERÊNCIA DO ESTOQUE
   ========================================================= */

SELECT
    'stock_quantity' AS metric,
    (SELECT SUM(stock_quantity)
     FROM analytics.vw_fact_inventory) AS fact_value,
    (SELECT SUM(stock_quantity)
     FROM analytics.vw_inventory) AS reference_value

UNION ALL

SELECT
    'estimated_retail_stock_value',
    (SELECT SUM(estimated_retail_stock_value)
     FROM analytics.vw_fact_inventory),
    (SELECT SUM(estimated_retail_stock_value)
     FROM analytics.vw_inventory);
GO


/* =========================================================
   8. RESUMO DAS FATO VENDAS POR STATUS
   ========================================================= */

SELECT
    order_status,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(net_sales) AS net_sales,
    SUM(completed_net_sales) AS completed_net_sales
FROM analytics.vw_fact_sales
GROUP BY order_status
ORDER BY order_status;
GO
