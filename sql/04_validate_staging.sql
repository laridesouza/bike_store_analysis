
USE BikeStore;
GO

-- 1. Conferir a quantidade de registros em cada tabela staging

SELECT 'brands' AS tabela, COUNT(*) AS registros FROM staging.brands
UNION ALL
SELECT 'categories', COUNT(*) FROM staging.categories
UNION ALL
SELECT 'customers', COUNT(*) FROM staging.customers
UNION ALL
SELECT 'order_items', COUNT(*) FROM staging.order_items
UNION ALL
SELECT 'orders', COUNT(*) FROM staging.orders
UNION ALL
SELECT 'products', COUNT(*) FROM staging.products
UNION ALL
SELECT 'staffs', COUNT(*) FROM staging.staffs
UNION ALL
SELECT 'stocks', COUNT(*) FROM staging.stocks
UNION ALL
SELECT 'stores', COUNT(*) FROM staging.stores;
GO


-- 2. Verificar valores que não podem ser convertidos

SELECT 'brands.brand_id -> INT' AS verificacao, COUNT(*) AS erros
FROM staging.brands
WHERE NULLIF(LTRIM(RTRIM(brand_id)), '') IS NOT NULL
  AND TRY_CONVERT(INT, brand_id) IS NULL

UNION ALL
SELECT 'categories.category_id -> INT', COUNT(*)
FROM staging.categories
WHERE NULLIF(LTRIM(RTRIM(category_id)), '') IS NOT NULL
  AND TRY_CONVERT(INT, category_id) IS NULL

UNION ALL
SELECT 'customers.customer_id -> INT', COUNT(*)
FROM staging.customers
WHERE NULLIF(LTRIM(RTRIM(customer_id)), '') IS NOT NULL
  AND TRY_CONVERT(INT, customer_id) IS NULL

UNION ALL
SELECT 'order_items.order_id -> INT', COUNT(*)
FROM staging.order_items
WHERE NULLIF(LTRIM(RTRIM(order_id)), '') IS NOT NULL
  AND TRY_CONVERT(INT, order_id) IS NULL

UNION ALL
SELECT 'order_items.item_id -> INT', COUNT(*)
FROM staging.order_items
WHERE NULLIF(LTRIM(RTRIM(item_id)), '') IS NOT NULL
  AND TRY_CONVERT(INT, item_id) IS NULL

UNION ALL
SELECT 'order_items.product_id -> INT', COUNT(*)
FROM staging.order_items
WHERE NULLIF(LTRIM(RTRIM(product_id)), '') IS NOT NULL
  AND TRY_CONVERT(INT, product_id) IS NULL

UNION ALL
SELECT 'order_items.quantity -> INT', COUNT(*)
FROM staging.order_items
WHERE NULLIF(LTRIM(RTRIM(quantity)), '') IS NOT NULL
  AND TRY_CONVERT(INT, quantity) IS NULL

UNION ALL
SELECT 'order_items.list_price -> DECIMAL(10,2)', COUNT(*)
FROM staging.order_items
WHERE NULLIF(LTRIM(RTRIM(list_price)), '') IS NOT NULL
  AND TRY_CONVERT(DECIMAL(10,2), list_price) IS NULL

UNION ALL
SELECT 'order_items.discount -> DECIMAL(4,2)', COUNT(*)
FROM staging.order_items
WHERE NULLIF(LTRIM(RTRIM(discount)), '') IS NOT NULL
  AND TRY_CONVERT(DECIMAL(4,2), discount) IS NULL

UNION ALL
SELECT 'orders.order_id -> INT', COUNT(*)
FROM staging.orders
WHERE NULLIF(LTRIM(RTRIM(order_id)), '') IS NOT NULL
  AND TRY_CONVERT(INT, order_id) IS NULL

UNION ALL
SELECT 'orders.customer_id -> INT', COUNT(*)
FROM staging.orders
WHERE NULLIF(LTRIM(RTRIM(customer_id)), '') IS NOT NULL
  AND TRY_CONVERT(INT, customer_id) IS NULL

UNION ALL
SELECT 'orders.order_status -> TINYINT', COUNT(*)
FROM staging.orders
WHERE NULLIF(LTRIM(RTRIM(order_status)), '') IS NOT NULL
  AND TRY_CONVERT(TINYINT, order_status) IS NULL

UNION ALL
SELECT 'orders.order_date -> DATE', COUNT(*)
FROM staging.orders
WHERE NULLIF(LTRIM(RTRIM(order_date)), '') IS NOT NULL
  AND TRY_CONVERT(DATE, order_date, 23) IS NULL

UNION ALL
SELECT 'orders.required_date -> DATE', COUNT(*)
FROM staging.orders
WHERE NULLIF(LTRIM(RTRIM(required_date)), '') IS NOT NULL
  AND TRY_CONVERT(DATE, required_date, 23) IS NULL

UNION ALL
SELECT 'orders.shipped_date -> DATE', COUNT(*)
FROM staging.orders
WHERE NULLIF(LTRIM(RTRIM(shipped_date)), '') IS NOT NULL
  AND TRY_CONVERT(DATE, shipped_date, 23) IS NULL

UNION ALL
SELECT 'orders.store_id -> INT', COUNT(*)
FROM staging.orders
WHERE NULLIF(LTRIM(RTRIM(store_id)), '') IS NOT NULL
  AND TRY_CONVERT(INT, store_id) IS NULL

UNION ALL
SELECT 'orders.staff_id -> INT', COUNT(*)
FROM staging.orders
WHERE NULLIF(LTRIM(RTRIM(staff_id)), '') IS NOT NULL
  AND TRY_CONVERT(INT, staff_id) IS NULL

UNION ALL
SELECT 'products.product_id -> INT', COUNT(*)
FROM staging.products
WHERE NULLIF(LTRIM(RTRIM(product_id)), '') IS NOT NULL
  AND TRY_CONVERT(INT, product_id) IS NULL

UNION ALL
SELECT 'products.brand_id -> INT', COUNT(*)
FROM staging.products
WHERE NULLIF(LTRIM(RTRIM(brand_id)), '') IS NOT NULL
  AND TRY_CONVERT(INT, brand_id) IS NULL

UNION ALL
SELECT 'products.category_id -> INT', COUNT(*)
FROM staging.products
WHERE NULLIF(LTRIM(RTRIM(category_id)), '') IS NOT NULL
  AND TRY_CONVERT(INT, category_id) IS NULL

UNION ALL
SELECT 'products.model_year -> SMALLINT', COUNT(*)
FROM staging.products
WHERE NULLIF(LTRIM(RTRIM(model_year)), '') IS NOT NULL
  AND TRY_CONVERT(SMALLINT, model_year) IS NULL

UNION ALL
SELECT 'products.list_price -> DECIMAL(10,2)', COUNT(*)
FROM staging.products
WHERE NULLIF(LTRIM(RTRIM(list_price)), '') IS NOT NULL
  AND TRY_CONVERT(DECIMAL(10,2), list_price) IS NULL

UNION ALL
SELECT 'staffs.staff_id -> INT', COUNT(*)
FROM staging.staffs
WHERE NULLIF(LTRIM(RTRIM(staff_id)), '') IS NOT NULL
  AND TRY_CONVERT(INT, staff_id) IS NULL

UNION ALL
SELECT 'staffs.active -> BIT', COUNT(*)
FROM staging.staffs
WHERE NULLIF(LTRIM(RTRIM(active)), '') IS NOT NULL
  AND TRY_CONVERT(BIT, active) IS NULL

UNION ALL
SELECT 'staffs.store_id -> INT', COUNT(*)
FROM staging.staffs
WHERE NULLIF(LTRIM(RTRIM(store_id)), '') IS NOT NULL
  AND TRY_CONVERT(INT, store_id) IS NULL

UNION ALL
SELECT 'staffs.manager_id -> INT', COUNT(*)
FROM staging.staffs
WHERE NULLIF(LTRIM(RTRIM(manager_id)), '') IS NOT NULL
  AND TRY_CONVERT(INT, manager_id) IS NULL

UNION ALL
SELECT 'stocks.store_id -> INT', COUNT(*)
FROM staging.stocks
WHERE NULLIF(LTRIM(RTRIM(store_id)), '') IS NOT NULL
  AND TRY_CONVERT(INT, store_id) IS NULL

UNION ALL
SELECT 'stocks.product_id -> INT', COUNT(*)
FROM staging.stocks
WHERE NULLIF(LTRIM(RTRIM(product_id)), '') IS NOT NULL
  AND TRY_CONVERT(INT, product_id) IS NULL

UNION ALL
SELECT 'stocks.quantity -> INT', COUNT(*)
FROM staging.stocks
WHERE NULLIF(LTRIM(RTRIM(quantity)), '') IS NOT NULL
  AND TRY_CONVERT(INT, quantity) IS NULL

UNION ALL
SELECT 'stores.store_id -> INT', COUNT(*)
FROM staging.stores
WHERE NULLIF(LTRIM(RTRIM(store_id)), '') IS NOT NULL
  AND TRY_CONVERT(INT, store_id) IS NULL

ORDER BY verificacao;
GO


-- 3. Consultar tipos, tamanhos e nulabilidade das colunas dbo

SELECT
    t.name AS tabela,
    c.name AS coluna,
    ty.name AS tipo_dado,
    CASE
        WHEN ty.name IN ('varchar', 'char')
            THEN CASE WHEN c.max_length = -1
                      THEN 'MAX'
                      ELSE CAST(c.max_length AS VARCHAR(10))
                 END
        WHEN ty.name IN ('nvarchar', 'nchar')
            THEN CASE WHEN c.max_length = -1
                      THEN 'MAX'
                      ELSE CAST(c.max_length / 2 AS VARCHAR(10))
                 END
        ELSE CAST(c.max_length AS VARCHAR(10))
    END AS tamanho,
    CASE
        WHEN c.is_nullable = 1 THEN 'SIM'
        ELSE 'NAO'
    END AS aceita_null
FROM sys.tables t
INNER JOIN sys.schemas s
    ON t.schema_id = s.schema_id
INNER JOIN sys.columns c
    ON t.object_id = c.object_id
INNER JOIN sys.types ty
    ON c.user_type_id = ty.user_type_id
WHERE s.name = 'dbo'
ORDER BY t.name, c.column_id;
GO


-- 4. Verificar tamanho dos textos e campos obrigatorios

SELECT
    'brands.brand_name' AS coluna,
    SUM(CASE WHEN LEN(brand_name + N'#') - 1 > 100 THEN 1 ELSE 0 END)
        AS textos_acima_limite,
    SUM(CASE WHEN NULLIF(LTRIM(RTRIM(brand_name)), '') IS NULL THEN 1 ELSE 0 END)
        AS campos_obrigatorios_vazios
FROM staging.brands

UNION ALL

SELECT
    'categories.category_name',
    SUM(CASE WHEN LEN(category_name + N'#') - 1 > 100 THEN 1 ELSE 0 END),
    SUM(CASE WHEN NULLIF(LTRIM(RTRIM(category_name)), '') IS NULL THEN 1 ELSE 0 END)
FROM staging.categories

UNION ALL

SELECT
    'customers.first_name',
    SUM(CASE WHEN LEN(first_name + N'#') - 1 > 100 THEN 1 ELSE 0 END),
    SUM(CASE WHEN NULLIF(LTRIM(RTRIM(first_name)), '') IS NULL THEN 1 ELSE 0 END)
FROM staging.customers

UNION ALL

SELECT
    'customers.last_name',
    SUM(CASE WHEN LEN(last_name + N'#') - 1 > 100 THEN 1 ELSE 0 END),
    SUM(CASE WHEN NULLIF(LTRIM(RTRIM(last_name)), '') IS NULL THEN 1 ELSE 0 END)
FROM staging.customers

UNION ALL

SELECT
    'customers.phone',
    SUM(CASE WHEN LEN(phone + N'#') - 1 > 25 THEN 1 ELSE 0 END),
    0
FROM staging.customers

UNION ALL

SELECT
    'customers.email',
    SUM(CASE WHEN LEN(email + N'#') - 1 > 255 THEN 1 ELSE 0 END),
    SUM(CASE WHEN NULLIF(LTRIM(RTRIM(email)), '') IS NULL THEN 1 ELSE 0 END)
FROM staging.customers

UNION ALL

SELECT
    'customers.street',
    SUM(CASE WHEN LEN(street + N'#') - 1 > 255 THEN 1 ELSE 0 END),
    SUM(CASE WHEN NULLIF(LTRIM(RTRIM(street)), '') IS NULL THEN 1 ELSE 0 END)
FROM staging.customers

UNION ALL

SELECT
    'customers.city',
    SUM(CASE WHEN LEN(city + N'#') - 1 > 100 THEN 1 ELSE 0 END),
    SUM(CASE WHEN NULLIF(LTRIM(RTRIM(city)), '') IS NULL THEN 1 ELSE 0 END)
FROM staging.customers

UNION ALL

SELECT
    'customers.state',
    SUM(CASE WHEN LEN(state + N'#') - 1 > 50 THEN 1 ELSE 0 END),
    SUM(CASE WHEN NULLIF(LTRIM(RTRIM(state)), '') IS NULL THEN 1 ELSE 0 END)
FROM staging.customers

UNION ALL

SELECT
    'customers.zip_code',
    SUM(CASE WHEN LEN(zip_code + N'#') - 1 > 20 THEN 1 ELSE 0 END),
    SUM(CASE WHEN NULLIF(LTRIM(RTRIM(zip_code)), '') IS NULL THEN 1 ELSE 0 END)
FROM staging.customers

UNION ALL

SELECT
    'products.product_name',
    SUM(CASE WHEN LEN(product_name + N'#') - 1 > 255 THEN 1 ELSE 0 END),
    SUM(CASE WHEN NULLIF(LTRIM(RTRIM(product_name)), '') IS NULL THEN 1 ELSE 0 END)
FROM staging.products

UNION ALL

SELECT
    'staffs.first_name',
    SUM(CASE WHEN LEN(first_name + N'#') - 1 > 100 THEN 1 ELSE 0 END),
    SUM(CASE WHEN NULLIF(LTRIM(RTRIM(first_name)), '') IS NULL THEN 1 ELSE 0 END)
FROM staging.staffs

UNION ALL

SELECT
    'staffs.last_name',
    SUM(CASE WHEN LEN(last_name + N'#') - 1 > 100 THEN 1 ELSE 0 END),
    SUM(CASE WHEN NULLIF(LTRIM(RTRIM(last_name)), '') IS NULL THEN 1 ELSE 0 END)
FROM staging.staffs

UNION ALL

SELECT
    'staffs.email',
    SUM(CASE WHEN LEN(email + N'#') - 1 > 255 THEN 1 ELSE 0 END),
    SUM(CASE WHEN NULLIF(LTRIM(RTRIM(email)), '') IS NULL THEN 1 ELSE 0 END)
FROM staging.staffs

UNION ALL

SELECT
    'staffs.phone',
    SUM(CASE WHEN LEN(phone + N'#') - 1 > 25 THEN 1 ELSE 0 END),
    0
FROM staging.staffs

UNION ALL

SELECT
    'stores.store_name',
    SUM(CASE WHEN LEN(store_name + N'#') - 1 > 255 THEN 1 ELSE 0 END),
    SUM(CASE WHEN NULLIF(LTRIM(RTRIM(store_name)), '') IS NULL THEN 1 ELSE 0 END)
FROM staging.stores

UNION ALL

SELECT
    'stores.phone',
    SUM(CASE WHEN LEN(phone + N'#') - 1 > 25 THEN 1 ELSE 0 END),
    0
FROM staging.stores

UNION ALL

SELECT
    'stores.email',
    SUM(CASE WHEN LEN(email + N'#') - 1 > 255 THEN 1 ELSE 0 END),
    SUM(CASE WHEN NULLIF(LTRIM(RTRIM(email)), '') IS NULL THEN 1 ELSE 0 END)
FROM staging.stores

UNION ALL

SELECT
    'stores.street',
    SUM(CASE WHEN LEN(street + N'#') - 1 > 255 THEN 1 ELSE 0 END),
    SUM(CASE WHEN NULLIF(LTRIM(RTRIM(street)), '') IS NULL THEN 1 ELSE 0 END)
FROM staging.stores

UNION ALL

SELECT
    'stores.city',
    SUM(CASE WHEN LEN(city + N'#') - 1 > 100 THEN 1 ELSE 0 END),
    SUM(CASE WHEN NULLIF(LTRIM(RTRIM(city)), '') IS NULL THEN 1 ELSE 0 END)
FROM staging.stores

UNION ALL

SELECT
    'stores.state',
    SUM(CASE WHEN LEN(state + N'#') - 1 > 50 THEN 1 ELSE 0 END),
    SUM(CASE WHEN NULLIF(LTRIM(RTRIM(state)), '') IS NULL THEN 1 ELSE 0 END)
FROM staging.stores

UNION ALL

SELECT
    'stores.zip_code',
    SUM(CASE WHEN LEN(zip_code + N'#') - 1 > 20 THEN 1 ELSE 0 END),
    SUM(CASE WHEN NULLIF(LTRIM(RTRIM(zip_code)), '') IS NULL THEN 1 ELSE 0 END)
FROM staging.stores

ORDER BY coluna;
GO


-- 5.1 Verificar duplicidade das chaves primarias

SELECT 'brands' AS tabela, COUNT(*) AS chaves_duplicadas
FROM (
    SELECT brand_id
    FROM staging.brands
    GROUP BY brand_id
    HAVING COUNT(*) > 1
) x

UNION ALL
SELECT 'categories', COUNT(*)
FROM (
    SELECT category_id
    FROM staging.categories
    GROUP BY category_id
    HAVING COUNT(*) > 1
) x

UNION ALL
SELECT 'customers', COUNT(*)
FROM (
    SELECT customer_id
    FROM staging.customers
    GROUP BY customer_id
    HAVING COUNT(*) > 1
) x

UNION ALL
SELECT 'stores', COUNT(*)
FROM (
    SELECT store_id
    FROM staging.stores
    GROUP BY store_id
    HAVING COUNT(*) > 1
) x

UNION ALL
SELECT 'staffs', COUNT(*)
FROM (
    SELECT staff_id
    FROM staging.staffs
    GROUP BY staff_id
    HAVING COUNT(*) > 1
) x

UNION ALL
SELECT 'products', COUNT(*)
FROM (
    SELECT product_id
    FROM staging.products
    GROUP BY product_id
    HAVING COUNT(*) > 1
) x

UNION ALL
SELECT 'orders', COUNT(*)
FROM (
    SELECT order_id
    FROM staging.orders
    GROUP BY order_id
    HAVING COUNT(*) > 1
) x

UNION ALL
SELECT 'order_items', COUNT(*)
FROM (
    SELECT order_id, item_id
    FROM staging.order_items
    GROUP BY order_id, item_id
    HAVING COUNT(*) > 1
) x

UNION ALL
SELECT 'stocks', COUNT(*)
FROM (
    SELECT store_id, product_id
    FROM staging.stocks
    GROUP BY store_id, product_id
    HAVING COUNT(*) > 1
) x

ORDER BY tabela;
GO


-- 5.2 Verificar referencias estrangeiras invalidas

SELECT 'products.brand_id -> brands.brand_id' AS relacionamento,
       COUNT(*) AS referencias_invalidas
FROM staging.products p
LEFT JOIN staging.brands b
    ON TRY_CONVERT(INT, p.brand_id) = TRY_CONVERT(INT, b.brand_id)
WHERE NULLIF(LTRIM(RTRIM(p.brand_id)), '') IS NOT NULL
  AND b.brand_id IS NULL

UNION ALL
SELECT 'products.category_id -> categories.category_id', COUNT(*)
FROM staging.products p
LEFT JOIN staging.categories c
    ON TRY_CONVERT(INT, p.category_id) = TRY_CONVERT(INT, c.category_id)
WHERE NULLIF(LTRIM(RTRIM(p.category_id)), '') IS NOT NULL
  AND c.category_id IS NULL

UNION ALL
SELECT 'orders.customer_id -> customers.customer_id', COUNT(*)
FROM staging.orders o
LEFT JOIN staging.customers c
    ON TRY_CONVERT(INT, o.customer_id) = TRY_CONVERT(INT, c.customer_id)
WHERE NULLIF(LTRIM(RTRIM(o.customer_id)), '') IS NOT NULL
  AND c.customer_id IS NULL

UNION ALL
SELECT 'orders.store_id -> stores.store_id', COUNT(*)
FROM staging.orders o
LEFT JOIN staging.stores s
    ON TRY_CONVERT(INT, o.store_id) = TRY_CONVERT(INT, s.store_id)
WHERE NULLIF(LTRIM(RTRIM(o.store_id)), '') IS NOT NULL
  AND s.store_id IS NULL

UNION ALL
SELECT 'orders.staff_id -> staffs.staff_id', COUNT(*)
FROM staging.orders o
LEFT JOIN staging.staffs s
    ON TRY_CONVERT(INT, o.staff_id) = TRY_CONVERT(INT, s.staff_id)
WHERE NULLIF(LTRIM(RTRIM(o.staff_id)), '') IS NOT NULL
  AND s.staff_id IS NULL

UNION ALL
SELECT 'order_items.order_id -> orders.order_id', COUNT(*)
FROM staging.order_items oi
LEFT JOIN staging.orders o
    ON TRY_CONVERT(INT, oi.order_id) = TRY_CONVERT(INT, o.order_id)
WHERE NULLIF(LTRIM(RTRIM(oi.order_id)), '') IS NOT NULL
  AND o.order_id IS NULL

UNION ALL
SELECT 'order_items.product_id -> products.product_id', COUNT(*)
FROM staging.order_items oi
LEFT JOIN staging.products p
    ON TRY_CONVERT(INT, oi.product_id) = TRY_CONVERT(INT, p.product_id)
WHERE NULLIF(LTRIM(RTRIM(oi.product_id)), '') IS NOT NULL
  AND p.product_id IS NULL

UNION ALL
SELECT 'stocks.store_id -> stores.store_id', COUNT(*)
FROM staging.stocks st
LEFT JOIN staging.stores s
    ON TRY_CONVERT(INT, st.store_id) = TRY_CONVERT(INT, s.store_id)
WHERE NULLIF(LTRIM(RTRIM(st.store_id)), '') IS NOT NULL
  AND s.store_id IS NULL

UNION ALL
SELECT 'stocks.product_id -> products.product_id', COUNT(*)
FROM staging.stocks st
LEFT JOIN staging.products p
    ON TRY_CONVERT(INT, st.product_id) = TRY_CONVERT(INT, p.product_id)
WHERE NULLIF(LTRIM(RTRIM(st.product_id)), '') IS NOT NULL
  AND p.product_id IS NULL

UNION ALL
SELECT 'staffs.store_id -> stores.store_id', COUNT(*)
FROM staging.staffs st
LEFT JOIN staging.stores s
    ON TRY_CONVERT(INT, st.store_id) = TRY_CONVERT(INT, s.store_id)
WHERE NULLIF(LTRIM(RTRIM(st.store_id)), '') IS NOT NULL
  AND s.store_id IS NULL

UNION ALL
SELECT 'staffs.manager_id -> staffs.staff_id', COUNT(*)
FROM staging.staffs st
LEFT JOIN staging.staffs manager
    ON TRY_CONVERT(INT, st.manager_id) = TRY_CONVERT(INT, manager.staff_id)
WHERE NULLIF(LTRIM(RTRIM(st.manager_id)), '') IS NOT NULL
  AND manager.staff_id IS NULL

ORDER BY relacionamento;
GO


-- 6. Validar regras de negocio

SELECT
    'order_items.quantity <= 0' AS regra,
    COUNT(*) AS registros_invalidos
FROM staging.order_items
WHERE TRY_CONVERT(INT, quantity) <= 0

UNION ALL

SELECT
    'order_items.list_price <= 0',
    COUNT(*)
FROM staging.order_items
WHERE TRY_CONVERT(DECIMAL(10,2), list_price) <= 0

UNION ALL

SELECT
    'order_items.discount fora de 0 a 1',
    COUNT(*)
FROM staging.order_items
WHERE TRY_CONVERT(DECIMAL(4,2), discount) < 0
   OR TRY_CONVERT(DECIMAL(4,2), discount) > 1

UNION ALL

SELECT
    'stocks.quantity < 0',
    COUNT(*)
FROM staging.stocks
WHERE TRY_CONVERT(INT, quantity) < 0

UNION ALL

SELECT
    'orders.required_date anterior a order_date',
    COUNT(*)
FROM staging.orders
WHERE TRY_CONVERT(DATE, required_date, 23)
    < TRY_CONVERT(DATE, order_date, 23)

UNION ALL

SELECT
    'orders.shipped_date anterior a order_date',
    COUNT(*)
FROM staging.orders
WHERE NULLIF(LTRIM(RTRIM(shipped_date)), '') IS NOT NULL
  AND TRY_CONVERT(DATE, shipped_date, 23)
    < TRY_CONVERT(DATE, order_date, 23)

UNION ALL

SELECT
    'orders.order_status fora de 1 a 4',
    COUNT(*)
FROM staging.orders
WHERE TRY_CONVERT(TINYINT, order_status) NOT BETWEEN 1 AND 4

UNION ALL

SELECT
    'orders.status 4 sem shipped_date',
    COUNT(*)
FROM staging.orders
WHERE TRY_CONVERT(TINYINT, order_status) = 4
  AND NULLIF(LTRIM(RTRIM(shipped_date)), '') IS NULL;
GO


-- 7. Verificar campos numericos e datas obrigatorios vazios

SELECT 'brands.brand_id' AS coluna, COUNT(*) AS valores_vazios
FROM staging.brands
WHERE NULLIF(LTRIM(RTRIM(brand_id)), '') IS NULL

UNION ALL
SELECT 'categories.category_id', COUNT(*)
FROM staging.categories
WHERE NULLIF(LTRIM(RTRIM(category_id)), '') IS NULL

UNION ALL
SELECT 'customers.customer_id', COUNT(*)
FROM staging.customers
WHERE NULLIF(LTRIM(RTRIM(customer_id)), '') IS NULL

UNION ALL
SELECT 'order_items.order_id', COUNT(*)
FROM staging.order_items
WHERE NULLIF(LTRIM(RTRIM(order_id)), '') IS NULL

UNION ALL
SELECT 'order_items.item_id', COUNT(*)
FROM staging.order_items
WHERE NULLIF(LTRIM(RTRIM(item_id)), '') IS NULL

UNION ALL
SELECT 'order_items.product_id', COUNT(*)
FROM staging.order_items
WHERE NULLIF(LTRIM(RTRIM(product_id)), '') IS NULL

UNION ALL
SELECT 'order_items.quantity', COUNT(*)
FROM staging.order_items
WHERE NULLIF(LTRIM(RTRIM(quantity)), '') IS NULL

UNION ALL
SELECT 'order_items.list_price', COUNT(*)
FROM staging.order_items
WHERE NULLIF(LTRIM(RTRIM(list_price)), '') IS NULL

UNION ALL
SELECT 'order_items.discount', COUNT(*)
FROM staging.order_items
WHERE NULLIF(LTRIM(RTRIM(discount)), '') IS NULL

UNION ALL
SELECT 'orders.order_id', COUNT(*)
FROM staging.orders
WHERE NULLIF(LTRIM(RTRIM(order_id)), '') IS NULL

UNION ALL
SELECT 'orders.customer_id', COUNT(*)
FROM staging.orders
WHERE NULLIF(LTRIM(RTRIM(customer_id)), '') IS NULL

UNION ALL
SELECT 'orders.order_status', COUNT(*)
FROM staging.orders
WHERE NULLIF(LTRIM(RTRIM(order_status)), '') IS NULL

UNION ALL
SELECT 'orders.order_date', COUNT(*)
FROM staging.orders
WHERE NULLIF(LTRIM(RTRIM(order_date)), '') IS NULL

UNION ALL
SELECT 'orders.required_date', COUNT(*)
FROM staging.orders
WHERE NULLIF(LTRIM(RTRIM(required_date)), '') IS NULL

UNION ALL
SELECT 'orders.store_id', COUNT(*)
FROM staging.orders
WHERE NULLIF(LTRIM(RTRIM(store_id)), '') IS NULL

UNION ALL
SELECT 'orders.staff_id', COUNT(*)
FROM staging.orders
WHERE NULLIF(LTRIM(RTRIM(staff_id)), '') IS NULL

UNION ALL
SELECT 'products.product_id', COUNT(*)
FROM staging.products
WHERE NULLIF(LTRIM(RTRIM(product_id)), '') IS NULL

UNION ALL
SELECT 'products.brand_id', COUNT(*)
FROM staging.products
WHERE NULLIF(LTRIM(RTRIM(brand_id)), '') IS NULL

UNION ALL
SELECT 'products.category_id', COUNT(*)
FROM staging.products
WHERE NULLIF(LTRIM(RTRIM(category_id)), '') IS NULL

UNION ALL
SELECT 'products.model_year', COUNT(*)
FROM staging.products
WHERE NULLIF(LTRIM(RTRIM(model_year)), '') IS NULL

UNION ALL
SELECT 'products.list_price', COUNT(*)
FROM staging.products
WHERE NULLIF(LTRIM(RTRIM(list_price)), '') IS NULL

UNION ALL
SELECT 'staffs.staff_id', COUNT(*)
FROM staging.staffs
WHERE NULLIF(LTRIM(RTRIM(staff_id)), '') IS NULL

UNION ALL
SELECT 'staffs.active', COUNT(*)
FROM staging.staffs
WHERE NULLIF(LTRIM(RTRIM(active)), '') IS NULL

UNION ALL
SELECT 'staffs.store_id', COUNT(*)
FROM staging.staffs
WHERE NULLIF(LTRIM(RTRIM(store_id)), '') IS NULL

UNION ALL
SELECT 'stocks.store_id', COUNT(*)
FROM staging.stocks
WHERE NULLIF(LTRIM(RTRIM(store_id)), '') IS NULL

UNION ALL
SELECT 'stocks.product_id', COUNT(*)
FROM staging.stocks
WHERE NULLIF(LTRIM(RTRIM(product_id)), '') IS NULL

UNION ALL
SELECT 'stocks.quantity', COUNT(*)
FROM staging.stocks
WHERE NULLIF(LTRIM(RTRIM(quantity)), '') IS NULL

UNION ALL
SELECT 'stores.store_id', COUNT(*)
FROM staging.stores
WHERE NULLIF(LTRIM(RTRIM(store_id)), '') IS NULL

ORDER BY coluna;
GO
