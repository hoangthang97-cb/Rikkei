BEGIN;

DROP TABLE IF EXISTS payments, order_items, orders, products, staffs, customers, stores, brands, categories CASCADE;

CREATE TABLE categories (
    category_id   INT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE brands (
    brand_id   INT PRIMARY KEY,
    brand_name VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE stores (
    store_id   INT PRIMARY KEY,
    store_name VARCHAR(100) NOT NULL,
    phone      VARCHAR(20),
    email      VARCHAR(255),
    street     VARCHAR(255),
    city       VARCHAR(100),
    state      VARCHAR(50),
    zip_code   VARCHAR(20),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE customers (
    customer_id VARCHAR(12) PRIMARY KEY,
    full_name   VARCHAR(150) NOT NULL,
    phone       VARCHAR(20),
    email       VARCHAR(255) NOT NULL UNIQUE,
    street      VARCHAR(255) NOT NULL,
    city        VARCHAR(100) NOT NULL,
    state       VARCHAR(50),
    status      VARCHAR(20) NOT NULL CHECK (status IN ('active','inactive')),
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE staffs (
    staff_id   INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name  VARCHAR(100) NOT NULL,
    email      VARCHAR(255) NOT NULL UNIQUE,
    phone      VARCHAR(20),
    active     BOOLEAN NOT NULL DEFAULT TRUE,
    store_id   INT NOT NULL REFERENCES stores(store_id),
    manager_id INT REFERENCES staffs(staff_id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE products (
    product_id   INT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    brand_id     INT NOT NULL REFERENCES brands(brand_id),
    category_id  INT NOT NULL REFERENCES categories(category_id),
    model_year   SMALLINT,
    list_price   NUMERIC(10,2) NOT NULL CHECK (list_price >= 0),
    created_at   TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE orders (
    order_id      INT PRIMARY KEY,
    customer_id   VARCHAR(12) NOT NULL REFERENCES customers(customer_id),
    order_status  SMALLINT NOT NULL,
    total_amount  numeric(10,2) not null ,
    order_date    DATE NOT NULL,
    required_date DATE NOT NULL,
    shipped_date  DATE,
    store_id      INT NOT NULL REFERENCES stores(store_id),
    staff_id      INT NOT NULL REFERENCES staffs(staff_id),
    created_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
    CHECK (shipped_date IS NULL OR shipped_date >= order_date),
    CONSTRAINT check_order_date_not_future CHECK (order_date <= CURRENT_DATE),
    check (total_amount>=0  )
);

CREATE TABLE order_items (
    order_id   INT NOT NULL REFERENCES orders(order_id),
    item_id    INT NOT NULL,
    product_id INT NOT NULL REFERENCES products(product_id),
    quantity   INT NOT NULL CHECK (quantity > 0),
    list_price NUMERIC(10,2) NOT NULL CHECK (list_price >= 0),
    discount   NUMERIC(4,2) NOT NULL DEFAULT 0 CHECK (discount BETWEEN 0 AND 1),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (order_id, item_id)
);

CREATE TABLE payments (
    payment_id  INT PRIMARY KEY,
    order_id    INT NOT NULL UNIQUE REFERENCES orders(order_id),
    total_price NUMERIC(12,2) NOT NULL CHECK (total_price >= 0),
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

COMMIT;
