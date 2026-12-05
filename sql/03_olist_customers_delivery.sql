-- Bài 9: Tính % khách quay lại, tức là khách có từ 2 đơn delivered trở lên, trên tổng số khách.
WITH CTE AS(
SELECT c.customer_unique_id, COUNT(DISTINCT o.order_id) as so_don
FROM orders o 
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_unique_id
)
SELECT COUNT(*) as tong_so_khach, SUM(CASE WHEN so_don >= 2 THEN 1 ELSE 0 END) as so_khach_quay_lai,
CAST(ROUND((100.0* SUM(CASE WHEN so_don >= 2 THEN 1 ELSE 0 END) / COUNT(*)),2) AS DECIMAL(5,2)) as phan_tram_khach_ql
FROM CTE
-- Nhận xét: Chỉ ~3% khách (2.801/93.358) quay lại mua từ 2 đơn trở lên; đa số khách chỉ mua 1 lần → Olist nên đẩy mạnh giữ chân khách (ưu đãi lần mua sau, chăm sóc sau bán).

-- Bài 10: So sánh AOV (giá trị trung bình mỗi đơn) giữa 2 nhóm khách là "Mua 1 lần" và "Quay lại" (từ 2 đơn trở lên). 
-- Chỉ tính đơn delivered, GMV = price + freight_value.
WITH CTE AS(
SELECT c.customer_unique_id, COUNT(DISTINCT o.order_id) as so_don, SUM(ot.price + ot.freight_value) as GMV
FROM orders o 
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items ot ON o.order_id = ot.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_unique_id
)
SELECT (CASE WHEN so_don >= 2 THEN N'Quay lại' ELSE N'Mua 1 lần' END) as nhom_khach, COUNT(*) as so_khach, SUM(so_don) as tong_don,
ROUND(SUM(GMV),2) as tong_gmv, ROUND((SUM(GMV)/SUM(so_don)),2) as AOV
FROM CTE 
GROUP BY CASE WHEN so_don >= 2 THEN N'Quay lại' ELSE N'Mua 1 lần' END
-- Nhận xét: Khách quay lại (2.801 khách) có AOV ~146 BRL, thấp hơn khách mua 1 lần (~161 BRL), nhưng tổng chi tiêu mỗi khách ~309 BRL, gần gấp đôi → giữ chân khách giúp tăng doanh thu.

-- Bài 11: Số ngày giao trung bình và % đơn giao trễ (dùng DATEDIFF).
WITH CTE AS(
SELECT order_purchase_timestamp, order_delivered_customer_date, order_id, 
DATEDIFF(day, order_purchase_timestamp, order_delivered_customer_date) as so_ngay_giao,
CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 1 ELSE 0 END as don_giao_tre
FROM orders
WHERE order_status = 'delivered' AND order_delivered_customer_date IS NOT NULL
)
SELECT COUNT(*) as tong_so_don, CAST(ROUND(AVG(so_ngay_giao*1.0),2) AS DECIMAL(5,1)) as ngay_giao_tb, 
CAST(ROUND(100.0* SUM(don_giao_tre)/COUNT(*),2) AS DECIMAL(5,2)) as phan_tram_don_giao_tre
FROM CTE
-- Nhận xét: Trong 96.470 đơn delivered, thời gian giao trung bình ~12,5 ngày (khá lâu); tỷ lệ giao trễ so với ngày dự kiến ~8,11%, chiếm phần nhỏ nhưng vẫn nên cải thiện để giữ chân khách.