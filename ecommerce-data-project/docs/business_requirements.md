# Business Requirements – E-commerce

## Mục tiêu
Xây dựng nền tảng dữ liệu cho một cửa hàng thương mại điện tử: lưu trữ khách hàng, sản phẩm, đơn hàng và thanh toán trong PostgreSQL, sau đó xử lý và phân tích dữ liệu bằng pipeline ETL/ELT.

## Nghiệp vụ chính
1. **Danh mục và sản phẩm:** mỗi sản phẩm thuộc đúng một danh mục.
2. **Khách hàng:** mỗi khách hàng có thể đặt nhiều đơn.
3. **Đơn hàng:** một đơn gồm nhiều sản phẩm, mỗi dòng ghi số lượng và giá tại thời điểm đặt.
4. **Thanh toán:** một đơn có thể thanh toán nhiều lần, ví dụ khi lần đầu thất bại.

## Phạm vi dữ liệu
- Hệ thống giao dịch (OLTP): PostgreSQL, 6 bảng theo [erd.md](erd.md).
- Quy ước dữ liệu: xem [data_contract.md](data_contract.md).
- Pipeline xử lý theo các tầng: `raw` → `staging` → `load`, dữ liệu lỗi được đưa vào `reject`.
