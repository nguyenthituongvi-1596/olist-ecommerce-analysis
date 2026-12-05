-- Bài 1: Tính doanh thu đơn delivered theo bang của khách (customer_state), lấy top 10 bang doanh thu cao nhất.
SELECT TOP 10 ROUND(SUM(ot.price + ot.freight_value), 2) as GMV, c.customer_state 
FROM orders o
JOIN order_items ot ON o.order_id = ot.order_id
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY GMV DESC
-- Nhận xét: SP dẫn đầu doanh thu (~5,77 triệu BRL), gấp khoảng 2,8 lần bang thứ 2 là RJ (~2,06 triệu BRL).

-- Bài 2: Top 10 bang theo doanh thu đơn delivered, kèm số đơn và AOV (doanh thu / số đơn).
SELECT TOP 10 ROUND(SUM(ot.price + ot.freight_value), 2) as GMV, COUNT(DISTINCT o.order_id) as so_don, ROUND((SUM(ot.price + ot.freight_value)/COUNT(DISTINCT o.order_id)), 2) as AOV
FROM orders o
JOIN order_items ot ON o.order_id = ot.order_id
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY GMV DESC
-- Nhận xét: SP nhiều đơn nhất nhưng AOV lại thấp nhất trong top 10 (~142 BRL).

-- Bài 3: Đếm số đơn không có review, và % đơn có review.
SELECT COUNT(DISTINCT r.order_id) as so_don_co_review, COUNT(DISTINCT o.order_id) as total_so_don,
(COUNT(DISTINCT o.order_id) - COUNT(DISTINCT r.order_id)) as so_don_khong_review, 
CAST(ROUND(100.0 * COUNT(DISTINCT r.order_id) / COUNT(DISTINCT o.order_id), 2) AS DECIMAL(5,2)) AS percent_so_don_co_rv
FROM orders o
LEFT JOIN order_reviews r ON o.order_id = r.order_id
-- Nhận xét: 98.673/99.441 đơn (~99,2%) có review, chỉ 768 đơn không có. Dữ liệu review gần như đầy đủ, nên dùng điểm review để phân tích mức hài lòng của khách được.

-- Bài 4: Top 10 danh mục sản phẩm theo doanh thu đơn delivered (dùng tên tiếng Anh).
SELECT TOP 10 ROUND(SUM(ot.price + ot.freight_value), 2) as GMV, pt.product_category_name_english
FROM orders o
JOIN order_items ot ON o.order_id = ot.order_id
JOIN products p ON ot.product_id = p.product_id
JOIN product_category_name_translation pt ON p.product_category_name = pt.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY pt.product_category_name_english
ORDER BY GMV DESC
-- Nhận xét: health_beauty có doanh thu cao nhất (~1,41 triệu BRL), tiếp theo là watches_gifts và bed_bath_table.

-- Bài 5: Chia các đơn delivered thành 3 nhóm theo giá trị đơn (GMV của mỗi đơn): < 100, 100–300, > 300 BRL. 
--Với mỗi nhóm cho ra: tên nhóm, số đơn, tổng GMV.
WITH don_gmv 
AS(
	SELECT SUM(ot.price + ot.freight_value) AS GMV, o.order_id
	FROM orders o 
	JOIN order_items ot ON o.order_id = ot.order_id
	WHERE o.order_status = 'delivered'
	GROUP BY o.order_id
	)
SELECT CASE WHEN GMV < 100 THEN '<100' WHEN GMV <= 300 THEN '100-300' ELSE '>300' END AS nhom, COUNT(order_id) as so_don, ROUND(SUM(GMV),2) as tong_gmv
FROM  don_gmv
GROUP BY CASE WHEN GMV < 100 THEN '<100' WHEN GMV <= 300 THEN '100-300' ELSE '>300' END
ORDER BY MIN(GMV)

-- Bài 6: Chia các đơn delivered theo số món trong đơn: "1 món", "2 món", "3+ món". 
--Với mỗi nhóm cho ra: số đơn, tổng GMV, và AOV (GMV ÷ số đơn).
WITH don_gmv 
as( 
	SELECT SUM(ot.price + ot.freight_value) as GMV, COUNT(ot.order_id) as so_mon, o.order_id
	FROM orders o
	JOIN order_items ot ON o.order_id = ot.order_id 
	WHERE o.order_status = 'delivered'
	GROUP BY o.order_id
	)

	SELECT CASE WHEN so_mon = 1 THEN '1 món' WHEN so_mon = 2 THEN '2 món' ELSE '3+ món' END as nhom, ROUND(SUM(GMV),2) as tong_gmv, 
	COUNT(order_id) as so_don, (SUM(GMV)/COUNT(order_id)) as AOV
	FROM don_gmv 
	GROUP BY CASE WHEN so_mon = 1 THEN '1 món' WHEN so_mon = 2 THEN '2 món' ELSE '3+ món' END
	ORDER BY nhom
	-- Nhận xét: Nhóm "3+ món" có AOV cao nhất (~371 BRL) nhưng chỉ có 2.243 đơn, trong khi phần lớn đơn là "1 món" (86.843 đơn, AOV ~150 BRL).

 


