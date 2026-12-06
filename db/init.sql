CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price NUMERIC(10, 2) NOT NULL CHECK (price > 0),
    stock INT NOT NULL DEFAULT 0
);

INSERT INTO products (name, price, stock) VALUES
('Mechanical Keyboard', 8500.00, 12),
('USB-C Dock', 4200.00, 25),
('27-inch Monitor', 32000.00, 8);
