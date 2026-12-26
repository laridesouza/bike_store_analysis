-- Criar o banco de dados BikeStore
IF DB_ID('BikeStore') IS NULL
BEGIN
    CREATE DATABASE BikeStore;
END;
GO

-- Selecionar o banco
USE BikeStore;
GO

-- Criar schemas para organizar o projeto
IF NOT EXISTS (
    SELECT 1
    FROM sys.schemas
    WHERE name = 'staging'
)
BEGIN
    EXEC('CREATE SCHEMA staging');
END;
GO

IF NOT EXISTS (
    SELECT 1
    FROM sys.schemas
    WHERE name = 'analytics'
)
BEGIN
    EXEC('CREATE SCHEMA analytics');
END;
GO

-- Verificar banco de dados
SELECT name
FROM sys.databases
WHERE name = 'BikeStore';

-- Verificar schemas
SELECT name
FROM sys.schemas
WHERE name IN ('dbo', 'staging', 'analytics');

