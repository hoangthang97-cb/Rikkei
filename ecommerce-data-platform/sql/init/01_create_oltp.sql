BEGIN;

DROP TABLE IF EXISTS payments, order_items, orders, products, customers, categories,
                     staffs, stores, brands CASCADE;

-- 1. CATEGORIES
CREATE TABLE categories (
    category_id   INT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description   TEXT,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- 2. PRODUCTS (1:N với categories qua category_id)
CREATE TABLE products (
    product_id   INT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku          VARCHAR(50) UNIQUE,
    description  TEXT,
    category_id  INT NOT NULL REFERENCES categories(category_id),
    model_year   SMALLINT,
    list_price   NUMERIC(10,2) NOT NULL CHECK (list_price >= 0),
    is_active    BOOLEAN NOT NULL DEFAULT TRUE,
    created_at   TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- 3. CUSTOMERS
CREATE TABLE customers (
    customer_id VARCHAR(12) PRIMARY KEY,
    full_name   VARCHAR(150) NOT NULL,
    phone       VARCHAR(20),
    email       VARCHAR(255) NOT NULL UNIQUE,
    street      VARCHAR(255) NOT NULL,
    city        VARCHAR(100) NOT NULL,
    state       VARCHAR(50),
    zip_code    VARCHAR(20),
    date_of_birth DATE,
    status      VARCHAR(20) NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'inactive')),
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- 4. ORDERS (1:N với customers qua customer_id)
CREATE TABLE orders (
    order_id      INT PRIMARY KEY,
    customer_id   VARCHAR(12) NOT NULL REFERENCES customers(customer_id),
    order_status  SMALLINT NOT NULL,
    total_amount  NUMERIC(10,2) NOT NULL CHECK (total_amount >= 0),
    order_date    DATE NOT NULL,
    required_date DATE NOT NULL,
    shipped_date  DATE,
    notes         TEXT,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT check_order_date_not_future CHECK (order_date <= CURRENT_DATE),
    CONSTRAINT check_shipped_after_order  CHECK (shipped_date IS NULL OR shipped_date >= order_date)
);

-- 5. ORDER_ITEMS (bảng trung gian N:N giữa orders và products)
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id      INT NOT NULL REFERENCES orders(order_id),
    product_id    INT NOT NULL REFERENCES products(product_id),
    quantity      INT NOT NULL CHECK (quantity > 0),
    list_price    NUMERIC(10,2) NOT NULL CHECK (list_price >= 0),
    discount      NUMERIC(4,2) NOT NULL DEFAULT 0 CHECK (discount BETWEEN 0 AND 1),
    line_total    NUMERIC(12,2) GENERATED ALWAYS AS (quantity * list_price * (1 - discount)) STORED,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- 6. PAYMENTS (1:N với orders qua order_id: một đơn có thể thanh toán nhiều lần)
CREATE TABLE payments (
    payment_id  INT PRIMARY KEY,
    order_id    INT NOT NULL REFERENCES orders(order_id),
    total_price NUMERIC(12,2) NOT NULL CHECK (total_price >= 0),
    payment_method VARCHAR(20) CHECK (payment_method IN ('cash', 'credit_card', 'bank_transfer', 'e_wallet')),
    payment_status VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK (payment_status IN ('pending', 'success', 'failed')),
    paid_at     TIMESTAMPTZ,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

COMMIT;
