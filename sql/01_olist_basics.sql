--CHECK 
-- 1. Kiểm tra đủ 9 bảng và số dòng mỗi bảng
SELECT t.name AS ten_bang, SUM(p.rows) AS so_dong
FROM sys.tables t
JOIN sys.partitions p ON t.object_id = p.object_id
WHERE p.index_id IN (0, 1)
GROUP BY t.name

ORDER BY t.name;
--2. Xóa dòng tiêu đề bị nhập dư trong bảng dịch danh mục
DELETE FROM product_category_name_translation
WHERE product_category_name = 'product_category_name';

-- 3. Mỗi đơn hàng của khách ở bang nào (JOIN 2 bảng)
SELECT o.order_id, c.customer_state
FROM orders o 
JOIN customers c ON o.customer_id = c.customer_id

-- 4. Đơn hàng, danh mục sản phẩm và giá (JOIN 3 bảng)
SELECT TOP 10 o.order_id, p.product_category_name, oi.price
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id;


--PRACTICE
--Bài 1: Bảng orders có bao nhiêu đơn ở mỗi trạng thái (order_status)?
--Trạng thái nào nhiều đơn nhất thì nằm trên cùng.
SELECT COUNT(*) AS total_orders , order_status
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC 

-- Bài 2: Trạng thái nào có hơn 1.000 đơn?
SELECT COUNT(*) AS total_orders , order_status
FROM orders
GROUP BY order_status
HAVING  COUNT(*) > 1000
ORDER BY total_orders DESC

--Bài 3: Trong bảng order_payments, hình thức thanh toán nào (payment_type) xuất hiện hơn 1.000 lần?
SELECT COUNT(*) as so_lan_thanh_toan, payment_type
FROM order_payments 
GROUP BY payment_type
HAVING COUNT(*) > 1000
ORDER BY so_lan_thanh_toan DESC

--Bài 4: Có bao nhiêu đơn delivered?
SELECT COUNT(*) as so_don
FROM orders
WHERE order_status = 'delivered'

--Bài 5: Các đơn delivered đó là của bao nhiêu khách thật?
SELECT COUNT(DISTINCT c.customer_unique_id) AS so_khach_that
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
WHERE o.order_status = 'delivered'

--Bài 6: Tính GMV, tức là tổng tiền hàng cộng phí ship của các đơn delivered.
SELECT ROUND(SUM(ot.price + ot. freight_value), 2) as GMV
FROM order_items ot
JOIN orders o ON ot.order_id = o.order_id
WHERE  o.order_status = 'delivered'

--Bài 7: Doanh thu (GMV) của từng tháng là bao nhiêu? Chỉ tính đơn delivered, và chỉ giữ những tháng có từ 1.000 đơn trở lên. 
--Xếp theo tháng từ cũ tới mới.
SELECT ROUND(SUM(ot.price + ot.freight_value), 2) as GMV, COUNT( DISTINCT o.order_id) as so_don, FORMAT(o.order_purchase_timestamp, 'yyyy-MM') as tung_thang
FROM order_items ot
JOIN orders o ON ot.order_id = o.order_id 
WHERE order_status = 'delivered'
GROUP BY FORMAT(o.order_purchase_timestamp, 'yyyy-MM')
HAVING COUNT (DISTINCT o.order_id) >= 1000
ORDER BY tung_thang ASC
-- 1. GMV cao nhất vào tháng 11/2017, khoảng 1,15 triệu BRL, có thể nhờ Black Friday.
-- 2. Hồi đầu năm 2017 Olist mới bắt đầu phát triển, nên lúc đó đơn còn ít./ Tháng 2 ngắn nhất năm, mà ở Brazil còn có Carnival, mọi người đi chơi lễ hội nhiều hơn mua sắm.
-- 3. GMV tăng từ khoảng 271 nghìn BRL (2/2017) lên hơn 1 triệu BRL mỗi tháng năm 2018, chủ yếu nhờ khách mới, vì 96.478 đơn chỉ đến từ 93.358 khách.