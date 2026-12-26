
USE BikeStore;
GO

-- 1. Verificar quantidade total de registros

SELECT
    SUM(registros) AS total_registros
FROM (
    SELECT COUNT_BIG(*) AS registros FROM dbo.brands
    UNION ALL SELECT COUNT_BIG(*) FROM dbo.categories
    UNION ALL SELECT COUNT_BIG(*) FROM dbo.customers
    UNION ALL SELECT COUNT_BIG(*) FROM dbo.order_items
    UNION ALL SELECT COUNT_BIG(*) FROM dbo.orders
    UNION ALL SELECT COUNT_BIG(*) FROM dbo.products
    UNION ALL SELECT COUNT_BIG(*) FROM dbo.staffs
    UNION ALL SELECT COUNT_BIG(*) FROM dbo.stocks
    UNION ALL SELECT COUNT_BIG(*) FROM dbo.stores
) AS total;

-- 2. Verificar se todas as 11 FKs estão habilitadas e confiáveis

SELECT
    name AS chave_estrangeira,
    OBJECT_NAME(parent_object_id) AS tabela,
    is_disabled,
    is_not_trusted
FROM sys.foreign_keys
WHERE schema_id = SCHEMA_ID('dbo')
ORDER BY tabela, name;

GO
