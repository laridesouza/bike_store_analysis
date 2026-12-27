
USE BikeStore;
GO

/* =========================================================
   VIEW 1: DIMENSÃO PRODUTO
   Grão: uma linha por produto
   ========================================================= */

CREATE OR ALTER VIEW analytics.vw_dim_product
AS
SELECT
    -- Identificação do produto
    p.product_id,
    p.product_name,
    p.model_year,
    p.list_price,

    -- Marca
    b.brand_id,
    b.brand_name,

    -- Categoria
    c.category_id,
    c.category_name

FROM dbo.products AS p

INNER JOIN dbo.brands AS b
    ON p.brand_id = b.brand_id

INNER JOIN dbo.categories AS c
    ON p.category_id = c.category_id;
GO


/* =========================================================
   VIEW 2: DIMENSÃO LOJA
   Grão: uma linha por loja
   ========================================================= */

CREATE OR ALTER VIEW analytics.vw_dim_store
AS
SELECT
    store_id,
    store_name,
    phone,
    email,
    street,
    city,
    state,
    zip_code

FROM dbo.stores;
GO


/* =========================================================
   VIEW 3: DIMENSÃO CLIENTE
   Grão: uma linha por cliente
   ========================================================= */

CREATE OR ALTER VIEW analytics.vw_dim_customer
AS
SELECT
    customer_id,

    first_name,
    last_name,

    CONCAT(first_name, ' ', last_name) AS customer_name,

    phone,
    email,

    street,
    city,
    state,
    zip_code

FROM dbo.customers;
GO


/* =========================================================
   VIEW 4: DIMENSÃO FUNCIONÁRIO
   Grão: uma linha por funcionário
   ========================================================= */

CREATE OR ALTER VIEW analytics.vw_dim_staff
AS
SELECT
    -- Identificação do funcionário
    st.staff_id,

    st.first_name,
    st.last_name,

    CONCAT(st.first_name, ' ', st.last_name) AS staff_name,

    st.email,
    st.phone,
    st.active,

    -- Loja associada
    st.store_id,
    s.store_name,

    -- Gerente
    st.manager_id,

    CONCAT(
        mgr.first_name,
        ' ',
        mgr.last_name
    ) AS manager_name

FROM dbo.staffs AS st

INNER JOIN dbo.stores AS s
    ON st.store_id = s.store_id

LEFT JOIN dbo.staffs AS mgr
    ON st.manager_id = mgr.staff_id;
GO
