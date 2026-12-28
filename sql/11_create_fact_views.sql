
USE BikeStore;
GO

/* =========================================================
   VIEW 1: FATO VENDAS
   Grão: uma linha por item de pedido
   ========================================================= */

CREATE OR ALTER VIEW analytics.vw_fact_sales
AS
SELECT
    oi.order_id,
    oi.item_id,

    -- Datas e status do pedido
    o.order_date,
    o.required_date,
    o.shipped_date,
    o.order_status,

    -- Chaves das dimensões
    o.customer_id,
    o.store_id,
    o.staff_id,
    oi.product_id,

    -- Métricas
    oi.quantity,
    oi.list_price,
    oi.discount,

    CAST(
        oi.quantity * oi.list_price
        AS DECIMAL(12,2)
    ) AS gross_sales,

    CAST(
        oi.quantity * oi.list_price * (1 - oi.discount)
        AS DECIMAL(12,2)
    ) AS net_sales,

    CAST(
        oi.quantity * oi.list_price * oi.discount
        AS DECIMAL(12,2)
    ) AS discount_amount,

    CAST(
        CASE
            WHEN o.order_status = 4
                THEN oi.quantity * oi.list_price * (1 - oi.discount)
            ELSE 0
        END
        AS DECIMAL(12,2)
    ) AS completed_net_sales

FROM dbo.order_items AS oi
INNER JOIN dbo.orders AS o
    ON oi.order_id = o.order_id;
GO


/* =========================================================
   VIEW 2: FATO ESTOQUE
   Grão: uma linha por produto por loja
   ========================================================= */

CREATE OR ALTER VIEW analytics.vw_fact_inventory
AS
SELECT
    s.store_id,
    s.product_id,

    s.quantity AS stock_quantity,

    CAST(
        s.quantity * p.list_price
        AS DECIMAL(12,2)
    ) AS estimated_retail_stock_value

FROM dbo.stocks AS s
INNER JOIN dbo.products AS p
    ON s.product_id = p.product_id;
GO
