-- Đoạn code gặp lỗi ban đầu
SELECT * FROM restaurants
WHERE district = 'Quận 1'
   OR district = 'Quận 3'
  AND rating > 4.0;

-- Lỗi do thiếu dấu ngoặc, nên sẽ ưu tiên AND hơn OR, dẫn đến kết quả sai

-- Nguyên nhân: Trong SQL, toán tử AND có độ ưu tiên cao hơn OR. Do đó, câu lệnh trên sẽ được hiểu là:
SELECT * FROM restaurants    
WHERE district = 'Quận 1'
   OR (district = 'Quận 3' AND rating > 4.0);

-- Cách sửa: Thêm dấu ngoặc để đảm bảo rằng điều kiện OR được đánh giá trước:
SELECT * FROM restaurants
WHERE (district = 'Quận 1' OR district = 'Quận 3')
  AND rating > 4.0;

-- Hoặc
SELECT * FROM restaurants
WHERE district IN ('Quận 1', 'Quận 3')
  AND rating > 4.0;