USE BikeStore;
GO

SELECT
    t.name AS tabela,
    kc.name AS chave_primaria
FROM sys.tables t
LEFT JOIN sys.key_constraints kc
    ON t.object_id = kc.parent_object_id
    AND kc.type = 'PK'
ORDER BY t.name;

USE BikeStore;
GO

SELECT
    fk.name AS foreign_key,
    OBJECT_NAME(fk.parent_object_id) AS tabela_origem,
    COL_NAME(
        fkc.parent_object_id,
        fkc.parent_column_id
    ) AS coluna_origem,
    OBJECT_NAME(fk.referenced_object_id) AS tabela_destino,
    COL_NAME(
        fkc.referenced_object_id,
        fkc.referenced_column_id
    ) AS coluna_destino
FROM sys.foreign_keys fk
INNER JOIN sys.foreign_key_columns fkc
    ON fk.object_id = fkc.constraint_object_id
ORDER BY tabela_origem, foreign_key;