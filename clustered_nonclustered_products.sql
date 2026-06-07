
-- TẠO BẢNG PRODUCTS

CREATE TABLE products
(
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    price NUMERIC(12,2) NOT NULL,
    stock_quantity INT NOT NULL
);

-- DỮ LIỆU MẪU LỚN

INSERT INTO products(category_id, price, stock_quantity)
SELECT
    (random() * 100)::INT + 1,
    ROUND((random() * 1000000)::NUMERIC, 2),
    (random() * 500)::INT
FROM generate_series(1, 500000);

-- TRUY VẤN TRƯỚC KHI TẠO INDEX


EXPLAIN ANALYZE
SELECT *
FROM products
WHERE category_id = 10
ORDER BY price;

-- TẠO INDEX CHO CATEGORY_ID

CREATE INDEX idx_products_category
    ON products(category_id);

-- Sắp xếp vật lý bảng theo index
CLUSTER products USING idx_products_category;


-- TẠO INDEX CHO PRICE

CREATE INDEX idx_products_price
    ON products(price);


--  TRUY VẤN SAU KHI TẠO INDEX

EXPLAIN ANALYZE
SELECT *
FROM products
WHERE category_id = 10
ORDER BY price;

-- KIỂM TRA INDEX

SELECT
    indexname,
    indexdef
FROM pg_indexes
WHERE tablename = 'products';