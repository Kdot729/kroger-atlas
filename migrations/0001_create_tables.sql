CREATE TABLE IF NOT EXISTS product_watchlist (
    category TEXT NOT NULL,
    target_upc VARCHAR(20) NOT NULL PRIMARY KEY
);

CREATE TABLE products (
    upc VARCHAR(20) PRIMARY KEY,
    brand TEXT NOT NULL,
    description TEXT NOT NULL
);

CREATE TABLE product_prices (
    upc VARCHAR(20) NOT NULL,
    regular_price NUMERIC(10,2),
    promo_price NUMERIC(10,2),
    created_at DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (upc, created_at),
    FOREIGN KEY (upc) REFERENCES products(upc)
);
