# Data Contract – E-commerce

Quy ước này được giữ cố định trong suốt khóa học. Chỉ thay đổi khi có thông báo cập nhật.

## Quy ước chung
- Mọi bảng có `created_at` và `updated_at` (TIMESTAMPTZ, mặc định `now()`).
- Tiền tệ: `NUMERIC(10,2)`, đơn vị VND.
- Ngày đặt hàng không được ở tương lai.
- Trạng thái dùng giá trị viết thường, cố định (xem bảng dưới).

## Khóa
| Bảng | Khóa chính | Khóa ngoại |
|---|---|---|
| categories | category_id | – |
| products | product_id | category_id → categories |
| customers | customer_id | – |
| orders | order_id | customer_id → customers |
| order_items | order_item_id | order_id → orders, product_id → products |
| payments | payment_id | order_id → orders |

## Giá trị hợp lệ
- `customers.status`: `active`, `inactive`
- `payments.payment_method`: `cash`, `credit_card`, `bank_transfer`, `e_wallet`
- `payments.payment_status`: `pending`, `success`, `failed`

## Ràng buộc nghiệp vụ
- `orders.order_date <= CURRENT_DATE`
- `orders.shipped_date` (nếu có) `>= order_date`
- `orders.total_amount >= 0`
- `order_items.quantity > 0`, `list_price >= 0`, `discount` trong khoảng 0–1
- `order_items.line_total = quantity × list_price × (1 − discount)` (cột sinh tự động)
- `products.sku` là duy nhất
