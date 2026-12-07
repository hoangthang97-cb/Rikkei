# ERD – E-commerce (6 bảng)

```mermaid
erDiagram
    categories ||--o{ products : "category_id"
    customers  ||--o{ orders : "customer_id"
    orders     ||--o{ order_items : "order_id"
    products   ||--o{ order_items : "product_id"
    orders     ||--o{ payments : "order_id"

    categories {
        int category_id PK
        varchar category_name
    }
    products {
        int product_id PK
        int category_id FK
    }
    customers {
        varchar customer_id PK
        varchar email
    }
    orders {
        int order_id PK
        varchar customer_id FK
    }
    order_items {
        int order_item_id PK
        int order_id FK
        int product_id FK
    }
    payments {
        int payment_id PK
        int order_id FK
    }
```

Quan hệ:
- categories 1:N products
- customers 1:N orders
- orders N:M products, qua bảng trung gian order_items
- orders 1:N payments (một đơn có thể thanh toán nhiều lần)
