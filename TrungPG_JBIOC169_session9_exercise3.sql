CREATE TABLE Products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    stock_quantity INT NOT NULL
);

INSERT INTO
    Products (category_id, price, stock_quantity)
SELECT
    floor(random() * 50 + 1) :: int,
    (random() * 5000 + 10) :: numeric(10, 2),
    floor(random() * 100) :: int
FROM
    generate_series(1, 500000);

CREATE INDEX idx_products_category_id ON Products (category_id);

CLUSTER Products USING idx_products_category_id;

CREATE INDEX idx_products_price ON Products (price);

EXPLAIN ANALYZE 
SELECT * FROM Products WHERE category_id = 5 ORDER BY price;