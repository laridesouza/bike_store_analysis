USE BikeStore;
GO

CREATE OR ALTER VIEW analytics.vw_dim_staff
AS
SELECT
    st.staff_id,
    st.first_name,
    st.last_name,
    CONCAT(st.first_name, ' ', st.last_name) AS staff_name,
    st.email,
    st.phone,
    st.active,
    st.store_id,
    s.store_name,
    st.manager_id,
    CASE
        WHEN st.manager_id IS NULL THEN NULL
        ELSE CONCAT(mgr.first_name, ' ', mgr.last_name)
    END AS manager_name
FROM dbo.staffs AS st
INNER JOIN dbo.stores AS s
    ON st.store_id = s.store_id
LEFT JOIN dbo.staffs AS mgr
    ON st.manager_id = mgr.staff_id;
GO

USE BikeStore;
GO

SELECT
    staff_id,
    staff_name,
    manager_id,
    manager_name
FROM analytics.vw_dim_staff
ORDER BY staff_id;
GO


USE BikeStore;
GO

/* =========================================================
   1. VERIFICAR SE AS QUATRO VIEWS FORAM CRIADAS
   ========================================================= */

SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.VIEWS
WHERE TABLE_SCHEMA = 'analytics'
  AND TABLE_NAME IN (
      'vw_dim_product',
      'vw_dim_store',
      'vw_dim_customer',
      'vw_dim_staff'
  )
ORDER BY TABLE_NAME;
GO


/* =========================================================
   2. VERIFICAR QUANTIDADE DE REGISTROS
   ========================================================= */

SELECT
    'vw_dim_product' AS view_name,
    COUNT_BIG(*) AS total_registros
FROM analytics.vw_dim_product

UNION ALL

SELECT
    'vw_dim_store',
    COUNT_BIG(*)
FROM analytics.vw_dim_store

UNION ALL

SELECT
    'vw_dim_customer',
    COUNT_BIG(*)
FROM analytics.vw_dim_customer

UNION ALL

SELECT
    'vw_dim_staff',
    COUNT_BIG(*)
FROM analytics.vw_dim_staff;
GO


/* =========================================================
   3. VERIFICAR DUPLICIDADES NAS CHAVES
   Resultado esperado: zero registros em todas as consultas
   ========================================================= */

-- Produtos
SELECT
    product_id,
    COUNT(*) AS ocorrencias
FROM analytics.vw_dim_product
GROUP BY product_id
HAVING COUNT(*) > 1;
GO

-- Lojas
SELECT
    store_id,
    COUNT(*) AS ocorrencias
FROM analytics.vw_dim_store
GROUP BY store_id
HAVING COUNT(*) > 1;
GO

-- Clientes
SELECT
    customer_id,
    COUNT(*) AS ocorrencias
FROM analytics.vw_dim_customer
GROUP BY customer_id
HAVING COUNT(*) > 1;
GO

-- Funcionários
SELECT
    staff_id,
    COUNT(*) AS ocorrencias
FROM analytics.vw_dim_staff
GROUP BY staff_id
HAVING COUNT(*) > 1;
GO


/* =========================================================
   4. VERIFICAR VALORES NULOS IMPORTANTES
   ========================================================= */

SELECT
    SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END)
        AS produtos_sem_id,

    SUM(CASE WHEN product_name IS NULL THEN 1 ELSE 0 END)
        AS produtos_sem_nome,

    SUM(CASE WHEN brand_id IS NULL THEN 1 ELSE 0 END)
        AS produtos_sem_marca,

    SUM(CASE WHEN category_id IS NULL THEN 1 ELSE 0 END)
        AS produtos_sem_categoria

FROM analytics.vw_dim_product;
GO


SELECT
    SUM(CASE WHEN store_id IS NULL THEN 1 ELSE 0 END)
        AS lojas_sem_id,

    SUM(CASE WHEN store_name IS NULL THEN 1 ELSE 0 END)
        AS lojas_sem_nome

FROM analytics.vw_dim_store;
GO


SELECT
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END)
        AS clientes_sem_id,

    SUM(CASE WHEN first_name IS NULL THEN 1 ELSE 0 END)
        AS clientes_sem_nome

FROM analytics.vw_dim_customer;
GO


SELECT
    SUM(CASE WHEN staff_id IS NULL THEN 1 ELSE 0 END)
        AS funcionarios_sem_id,

    SUM(CASE WHEN store_id IS NULL THEN 1 ELSE 0 END)
        AS funcionarios_sem_loja,

    SUM(CASE WHEN manager_id IS NULL THEN 1 ELSE 0 END)
        AS funcionarios_sem_gerente

FROM analytics.vw_dim_staff;
GO


/* =========================================================
   5. CONFERIR OS FUNCIONÁRIOS E SEUS GERENTES
   ========================================================= */

SELECT
    staff_id,
    staff_name,
    store_name,
    manager_id,
    manager_name
FROM analytics.vw_dim_staff
ORDER BY staff_id;
GO
