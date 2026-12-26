
USE BikeStore;
GO

SET NOCOUNT ON;
SET XACT_ABORT ON;

BEGIN TRY

    BEGIN TRANSACTION;

    PRINT 'INICIANDO CARGA DO STAGING PARA DBO...';

    -- 1. BRANDS
    INSERT INTO dbo.brands (
        brand_id,
        brand_name
    )
    SELECT
        CONVERT(INT, brand_id),
        brand_name
    FROM staging.brands;

    PRINT 'Tabela brands carregada.';


    -- 2. CATEGORIES
    INSERT INTO dbo.categories (
        category_id,
        category_name
    )
    SELECT
        CONVERT(INT, category_id),
        category_name
    FROM staging.categories;

    PRINT 'Tabela categories carregada.';


    -- 3. CUSTOMERS
    INSERT INTO dbo.customers (
        customer_id,
        first_name,
        last_name,
        phone,
        email,
        street,
        city,
        state,
        zip_code
    )
    SELECT
        CONVERT(INT, customer_id),
        first_name,
        last_name,
        NULLIF(LTRIM(RTRIM(phone)), ''),
        email,
        street,
        city,
        state,
        zip_code
    FROM staging.customers;

    PRINT 'Tabela customers carregada.';


    -- 4. STORES
    INSERT INTO dbo.stores (
        store_id,
        store_name,
        phone,
        email,
        street,
        city,
        state,
        zip_code
    )
    SELECT
        CONVERT(INT, store_id),
        store_name,
        NULLIF(LTRIM(RTRIM(phone)), ''),
        email,
        street,
        city,
        state,
        zip_code
    FROM staging.stores;

    PRINT 'Tabela stores carregada.';


    -- 5. STAFFS
    INSERT INTO dbo.staffs (
        staff_id,
        first_name,
        last_name,
        email,
        phone,
        active,
        store_id,
        manager_id
    )
    SELECT
        CONVERT(INT, staff_id),
        first_name,
        last_name,
        email,
        NULLIF(LTRIM(RTRIM(phone)), ''),
        CONVERT(BIT, active),
        CONVERT(INT, store_id),
        TRY_CONVERT(
            INT,
            NULLIF(LTRIM(RTRIM(manager_id)), '')
        )
    FROM staging.staffs;

    PRINT 'Tabela staffs carregada.';


    -- 6. PRODUCTS
    INSERT INTO dbo.products (
        product_id,
        product_name,
        brand_id,
        category_id,
        model_year,
        list_price
    )
    SELECT
        CONVERT(INT, product_id),
        product_name,
        CONVERT(INT, brand_id),
        CONVERT(INT, category_id),
        CONVERT(SMALLINT, model_year),
        CONVERT(DECIMAL(10,2), list_price)
    FROM staging.products;

    PRINT 'Tabela products carregada.';


    -- 7. ORDERS
    INSERT INTO dbo.orders (
        order_id,
        customer_id,
        order_status,
        order_date,
        required_date,
        shipped_date,
        store_id,
        staff_id
    )
    SELECT
        CONVERT(INT, order_id),
        CONVERT(INT, customer_id),
        CONVERT(TINYINT, order_status),
        CONVERT(DATE, order_date, 23),
        CONVERT(DATE, required_date, 23),
        TRY_CONVERT(
            DATE,
            NULLIF(LTRIM(RTRIM(shipped_date)), ''),
            23
        ),
        CONVERT(INT, store_id),
        CONVERT(INT, staff_id)
    FROM staging.orders;

    PRINT 'Tabela orders carregada.';


    -- 8. ORDER_ITEMS
    INSERT INTO dbo.order_items (
        order_id,
        item_id,
        product_id,
        quantity,
        list_price,
        discount
    )
    SELECT
        CONVERT(INT, order_id),
        CONVERT(INT, item_id),
        CONVERT(INT, product_id),
        CONVERT(INT, quantity),
        CONVERT(DECIMAL(10,2), list_price),
        CONVERT(DECIMAL(4,2), discount)
    FROM staging.order_items;

    PRINT 'Tabela order_items carregada.';


    -- 9. STOCKS
    INSERT INTO dbo.stocks (
        store_id,
        product_id,
        quantity
    )
    SELECT
        CONVERT(INT, store_id),
        CONVERT(INT, product_id),
        CONVERT(INT, quantity)
    FROM staging.stocks;

    PRINT 'Tabela stocks carregada.';


    -- 10. CONFERIR QUANTIDADE DE REGISTROS

    IF (SELECT COUNT_BIG(*) FROM dbo.brands)
       <> (SELECT COUNT_BIG(*) FROM staging.brands)
        THROW 51001, 'Divergencia na tabela brands.', 1;

    IF (SELECT COUNT_BIG(*) FROM dbo.categories)
       <> (SELECT COUNT_BIG(*) FROM staging.categories)
        THROW 51002, 'Divergencia na tabela categories.', 1;

    IF (SELECT COUNT_BIG(*) FROM dbo.customers)
       <> (SELECT COUNT_BIG(*) FROM staging.customers)
        THROW 51003, 'Divergencia na tabela customers.', 1;

    IF (SELECT COUNT_BIG(*) FROM dbo.stores)
       <> (SELECT COUNT_BIG(*) FROM staging.stores)
        THROW 51004, 'Divergencia na tabela stores.', 1;

    IF (SELECT COUNT_BIG(*) FROM dbo.staffs)
       <> (SELECT COUNT_BIG(*) FROM staging.staffs)
        THROW 51005, 'Divergencia na tabela staffs.', 1;

    IF (SELECT COUNT_BIG(*) FROM dbo.products)
       <> (SELECT COUNT_BIG(*) FROM staging.products)
        THROW 51006, 'Divergencia na tabela products.', 1;

    IF (SELECT COUNT_BIG(*) FROM dbo.orders)
       <> (SELECT COUNT_BIG(*) FROM staging.orders)
        THROW 51007, 'Divergencia na tabela orders.', 1;

    IF (SELECT COUNT_BIG(*) FROM dbo.order_items)
       <> (SELECT COUNT_BIG(*) FROM staging.order_items)
        THROW 51008, 'Divergencia na tabela order_items.', 1;

    IF (SELECT COUNT_BIG(*) FROM dbo.stocks)
       <> (SELECT COUNT_BIG(*) FROM staging.stocks)
        THROW 51009, 'Divergencia na tabela stocks.', 1;


    -- 11. CONFIRMAR A TRANSACAO

    COMMIT TRANSACTION;

    PRINT ' ';
    PRINT 'CARGA FINALIZADA COM SUCESSO!';
    PRINT 'Todos os registros foram inseridos e conferidos.';

END TRY

BEGIN CATCH

    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;

    PRINT 'ERRO DURANTE A CARGA.';
    PRINT 'A transacao foi desfeita.';

    THROW;

END CATCH;
GO


-- 12. RELATORIO FINAL DA CARGA

SELECT 'brands' AS tabela, COUNT(*) AS registros FROM dbo.brands
UNION ALL
SELECT 'categories', COUNT(*) FROM dbo.categories
UNION ALL
SELECT 'customers', COUNT(*) FROM dbo.customers
UNION ALL
SELECT 'order_items', COUNT(*) FROM dbo.order_items
UNION ALL
SELECT 'orders', COUNT(*) FROM dbo.orders
UNION ALL
SELECT 'products', COUNT(*) FROM dbo.products
UNION ALL
SELECT 'staffs', COUNT(*) FROM dbo.staffs
UNION ALL
SELECT 'stocks', COUNT(*) FROM dbo.stocks
UNION ALL
SELECT 'stores', COUNT(*) FROM dbo.stores
ORDER BY tabela;
GO
