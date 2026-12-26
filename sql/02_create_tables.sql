
USE BikeStore;
GO

-- ==========================================
-- 1. TABELA: brands
-- ==========================================

CREATE TABLE dbo.brands (
    brand_id INT NOT NULL,
    brand_name VARCHAR(100) NOT NULL,

    CONSTRAINT PK_brands
        PRIMARY KEY (brand_id)
);
GO


-- ==========================================
-- 2. TABELA: categories
-- ==========================================

CREATE TABLE dbo.categories (
    category_id INT NOT NULL,
    category_name VARCHAR(100) NOT NULL,

    CONSTRAINT PK_categories
        PRIMARY KEY (category_id)
);
GO


-- ==========================================
-- 3. TABELA: customers
-- ==========================================

CREATE TABLE dbo.customers (
    customer_id INT NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(25) NULL,
    email VARCHAR(255) NOT NULL,
    street VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(50) NOT NULL,
    zip_code VARCHAR(20) NOT NULL,

    CONSTRAINT PK_customers
        PRIMARY KEY (customer_id)
);
GO


-- ==========================================
-- 4. TABELA: stores
-- ==========================================

CREATE TABLE dbo.stores (
    store_id INT NOT NULL,
    store_name VARCHAR(255) NOT NULL,
    phone VARCHAR(25) NULL,
    email VARCHAR(255) NOT NULL,
    street VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(50) NOT NULL,
    zip_code VARCHAR(20) NOT NULL,

    CONSTRAINT PK_stores
        PRIMARY KEY (store_id)
);
GO


-- ==========================================
-- 5. TABELA: staffs
-- ==========================================

CREATE TABLE dbo.staffs (
    staff_id INT NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(25) NULL,
    active BIT NOT NULL,
    store_id INT NOT NULL,
    manager_id INT NULL,

    CONSTRAINT PK_staffs
        PRIMARY KEY (staff_id),

    CONSTRAINT FK_staffs_stores
        FOREIGN KEY (store_id)
        REFERENCES dbo.stores(store_id),

    CONSTRAINT FK_staffs_manager
        FOREIGN KEY (manager_id)
        REFERENCES dbo.staffs(staff_id)
);
GO


-- ==========================================
-- 6. TABELA: products
-- ==========================================

CREATE TABLE dbo.products (
    product_id INT NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    brand_id INT NOT NULL,
    category_id INT NOT NULL,
    model_year SMALLINT NOT NULL,
    list_price DECIMAL(10,2) NOT NULL,

    CONSTRAINT PK_products
        PRIMARY KEY (product_id),

    CONSTRAINT FK_products_brands
        FOREIGN KEY (brand_id)
        REFERENCES dbo.brands(brand_id),

    CONSTRAINT FK_products_categories
        FOREIGN KEY (category_id)
        REFERENCES dbo.categories(category_id)
);
GO


-- ==========================================
-- 7. TABELA: orders
-- ==========================================

CREATE TABLE dbo.orders (
    order_id INT NOT NULL,
    customer_id INT NOT NULL,
    order_status TINYINT NOT NULL,
    order_date DATE NOT NULL,
    required_date DATE NOT NULL,
    shipped_date DATE NULL,
    store_id INT NOT NULL,
    staff_id INT NOT NULL,

    CONSTRAINT PK_orders
        PRIMARY KEY (order_id),

    CONSTRAINT FK_orders_customers
        FOREIGN KEY (customer_id)
        REFERENCES dbo.customers(customer_id),

    CONSTRAINT FK_orders_stores
        FOREIGN KEY (store_id)
        REFERENCES dbo.stores(store_id),

    CONSTRAINT FK_orders_staffs
        FOREIGN KEY (staff_id)
        REFERENCES dbo.staffs(staff_id)
);
GO


-- ==========================================
-- 8. TABELA: order_items
-- ==========================================

CREATE TABLE dbo.order_items (
    order_id INT NOT NULL,
    item_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    list_price DECIMAL(10,2) NOT NULL,
    discount DECIMAL(4,2) NOT NULL,

    CONSTRAINT PK_order_items
        PRIMARY KEY (order_id, item_id),

    CONSTRAINT FK_order_items_orders
        FOREIGN KEY (order_id)
        REFERENCES dbo.orders(order_id),

    CONSTRAINT FK_order_items_products
        FOREIGN KEY (product_id)
        REFERENCES dbo.products(product_id)
);
GO


-- ==========================================
-- 9. TABELA: stocks
-- ==========================================

CREATE TABLE dbo.stocks (
    store_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,

    CONSTRAINT PK_stocks
        PRIMARY KEY (store_id, product_id),

    CONSTRAINT FK_stocks_stores
        FOREIGN KEY (store_id)
        REFERENCES dbo.stores(store_id),

    CONSTRAINT FK_stocks_products
        FOREIGN KEY (product_id)
        REFERENCES dbo.products(product_id)
);
GO