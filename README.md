### Giải thích cách Index hỗ trợ tối ưu (Yêu cầu 3)

Khi chạy câu lệnh: `SELECT * FROM Products WHERE category_id = X ORDER BY price;`

1. **Clustered Index (`category_id`) giúp lọc nhanh:** Do dữ liệu đã được sắp xếp vật lý gom cụm theo `category_id` trên ổ đĩa, hệ thống sẽ nhảy thẳng đến phân vùng của danh mục `X` và đọc một mạch các dòng liên tiếp nhau. Loại bỏ hoàn toàn việc phải quét toàn bộ bảng (`Seq Scan`), giảm tối đa thời gian đọc đĩa.

2. **Non-clustered Index (`price`) giúp bỏ qua bước sắp xếp:** Mệnh đề `ORDER BY price` yêu cầu dữ liệu phải xuất ra theo thứ tự giá. Vì chỉ mục trên cột `price` đã lưu sẵn cấu trúc cây sắp xếp từ thấp đến cao, hệ thống chỉ việc trích xuất ra kết quả mà không cần tốn tài nguyên CPU/RAM để chạy thuật toán sắp xếp (`Sort`) thủ công.

=> **Kết quả:** Câu lệnh được tối ưu từ hai phía (vừa lọc nhanh, vừa không mất công sắp xếp), giúp tốc độ phản hồi đạt mức tối đa (dưới 1ms).