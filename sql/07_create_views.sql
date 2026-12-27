
USE BikeStore;
GO

/* =========================================================
   VIEW 1: VENDAS
   Grão: uma linha por item de pedido
   ========================================================= */

CREATE OR ALTER VIEW analytics.vw_sales
AS
SELECT
    -- Pedido
    o.order_id,
    oi.item_id,
    o.order_date,
    o.required_date,
    o.shipped_date,
    o.order_status,

    CASE o.order_status
        WHEN 1 THEN 'Pending'
        WHEN 2 THEN 'Processing'
        WHEN 3 THEN 'Rejected'
        WHEN 4 THEN 'Completed'
        ELSE 'Unknown'
    END AS order_status_description,

    -- Cliente
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.city AS customer_city,
    c.state AS customer_state,

    -- Loja
    s.store_id,
    s.store_name,

    -- Funcionário
    st.staff_id,
    CONCAT(st.first_name, ' ', st.last_name) AS staff_name,

    -- Produto
    p.product_id,
    p.product_name,
    p.model_year,
    p.list_price,

    -- Marca e categoria
    b.brand_id,
    b.brand_name,
    cat.category_id,
    cat.category_name,

    -- Valores do item
    oi.quantity,
    oi.discount,

    CAST(
        oi.quantity * oi.list_price
        AS DECIMAL(18,2)
    ) AS gross_sales,

    CAST(
        oi.quantity * oi.list_price * (1 - oi.discount)
        AS DECIMAL(18,2)
    ) AS net_sales,

    CAST(
        oi.quantity * oi.list_price * oi.discount
        AS DECIMAL(18,2)
    ) AS discount_amount,

    -- Receita considerando somente pedidos concluídos
    CAST(
        CASE
            WHEN o.order_status = 4
            THEN oi.quantity * oi.list_price * (1 - oi.discount)
            ELSE 0
        END
        AS DECIMAL(18,2)
    ) AS completed_net_sales

FROM dbo.order_items AS oi

INNER JOIN dbo.orders AS o
    ON oi.order_id = o.order_id

INNER JOIN dbo.products AS p
    ON oi.product_id = p.product_id

INNER JOIN dbo.brands AS b
    ON p.brand_id = b.brand_id

INNER JOIN dbo.categories AS cat
    ON p.category_id = cat.category_id

INNER JOIN dbo.customers AS c
    ON o.customer_id = c.customer_id

INNER JOIN dbo.stores AS s
    ON o.store_id = s.store_id

INNER JOIN dbo.staffs AS st
    ON o.staff_id = st.staff_id;
GO


/* =========================================================
   VIEW 2: PEDIDOS
   Grão: uma linha por pedido
   ========================================================= */

CREATE OR ALTER VIEW analytics.vw_orders
AS

WITH order_summary AS (
    SELECT
        order_id,

        COUNT_BIG(*) AS total_items,

        SUM(CAST(quantity AS BIGINT)) AS total_units,

        CAST(
            SUM(quantity * list_price)
            AS DECIMAL(18,2)
        ) AS gross_sales,

        CAST(
            SUM(quantity * list_price * (1 - discount))
            AS DECIMAL(18,2)
        ) AS net_sales

    FROM dbo.order_items
    GROUP BY order_id
)

SELECT
    -- Pedido
    o.order_id,
    o.order_date,
    o.required_date,
    o.shipped_date,
    o.order_status,

    CASE o.order_status
        WHEN 1 THEN 'Pending'
        WHEN 2 THEN 'Processing'
        WHEN 3 THEN 'Rejected'
        WHEN 4 THEN 'Completed'
        ELSE 'Unknown'
    END AS order_status_description,

    -- Cliente
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.city AS customer_city,
    c.state AS customer_state,

    -- Loja
    s.store_id,
    s.store_name,

    -- Funcionário
    st.staff_id,
    CONCAT(st.first_name, ' ', st.last_name) AS staff_name,

    -- Resumo financeiro e quantitativo
    os.total_items,
    os.total_units,
    os.gross_sales,
    os.net_sales,

    CAST(
        CASE
            WHEN o.order_status = 4
            THEN os.net_sales
            ELSE 0
        END
        AS DECIMAL(18,2)
    ) AS completed_net_sales

FROM dbo.orders AS o

INNER JOIN dbo.customers AS c
    ON o.customer_id = c.customer_id

INNER JOIN dbo.stores AS s
    ON o.store_id = s.store_id

INNER JOIN dbo.staffs AS st
    ON o.staff_id = st.staff_id

LEFT JOIN order_summary AS os
    ON o.order_id = os.order_id;
GO


/* =========================================================
   VIEW 3: ESTOQUE
   Grão: uma linha por produto por loja
   ========================================================= */

CREATE OR ALTER VIEW analytics.vw_inventory
AS
SELECT
    -- Loja
    s.store_id,
    s.store_name,
    s.city AS store_city,
    s.state AS store_state,

    -- Produto
    p.product_id,
    p.product_name,
    p.model_year,
    p.list_price,

    -- Marca e categoria
    b.brand_id,
    b.brand_name,
    cat.category_id,
    cat.category_name,

    -- Estoque
    st.quantity AS stock_quantity,

    -- Valor estimado do estoque pelo preço de lista
    CAST(
        st.quantity * p.list_price
        AS DECIMAL(18,2)
    ) AS estimated_retail_stock_value

FROM dbo.stocks AS st

INNER JOIN dbo.stores AS s
    ON st.store_id = s.store_id

INNER JOIN dbo.products AS p
    ON st.product_id = p.product_id

INNER JOIN dbo.brands AS b
    ON p.brand_id = b.brand_id

INNER JOIN dbo.categories AS cat
    ON p.category_id = cat.category_id;
GO
