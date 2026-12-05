# Olist E-commerce Analysis

Mình phân tích dữ liệu thương mại điện tử của Olist (Brazil) để hiểu doanh thu, hành vi khách hàng và chất lượng giao hàng. Quy trình gồm viết 16 bài SQL trên SQL Server, rút ra nhận xét cho từng bài, rồi dựng dashboard Power BI.

**Công cụ:** SQL Server (CTE, JOIN, CASE WHEN, DATEDIFF), Power BI (DAX: CALCULATE, SUMX, DISTINCTCOUNT, DIVIDE, ALLEXCEPT)

**Dữ liệu:** [Kaggle — Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (khoảng 100.000 đơn hàng, 2016–2018). Các chỉ số chỉ tính đơn có trạng thái `delivered`.

## Câu hỏi nghiệp vụ

Doanh thu của Olist đến từ đâu, khách có quay lại mua không, và giao hàng có đủ nhanh để giữ chân khách?

## Chỉ số chính

| Chỉ số | Giá trị |
|---|---|
| Số đơn delivered | 96.478 |
| GMV (tiền hàng + phí ship) | 15,42 triệu BRL |
| AOV (giá trị trung bình mỗi đơn) | 159,83 BRL |
| Thời gian giao trung bình | ~12,5 ngày |
| Tỷ lệ giao trễ so với ngày dự kiến | 8,1% |

## Insight

- **Khách rất ít quay lại:** chỉ khoảng **3%** khách (2.801 / 93.358) mua từ 2 đơn trở lên, đa số chỉ mua 1 lần.
- **Khách quay lại đáng giá hơn:** AOV của họ thấp hơn (~146 so với ~161 BRL), nhưng tổng chi tiêu mỗi khách khoảng **309 BRL**, gần gấp đôi khách mua 1 lần.
- **Doanh thu tập trung ở SP:** São Paulo dẫn đầu với ~5,77 triệu BRL, gấp khoảng 2,8 lần RJ (~2,06 triệu BRL), nhưng AOV lại thấp nhất trong top 10 (~142 BRL).
- **Danh mục dẫn đầu:** health_beauty có doanh thu cao nhất (~1,41 triệu BRL), tiếp theo là watches_gifts và bed_bath_table.
- **Đơn nhiều món có giá trị cao hơn:** đơn 3+ món có AOV cao nhất (~371 BRL) nhưng chỉ có 2.243 đơn, trong khi phần lớn là đơn 1 món (86.843 đơn, AOV ~150 BRL).
- **Giao hàng còn chậm:** trung bình ~12,5 ngày, 8,1% đơn giao trễ. Các bang vùng đông bắc như AL, MA, PI có tỷ lệ giao trễ cao nhất.
- **Tăng trưởng mạnh:** GMV theo tháng tăng đều trong năm 2017, đạt đỉnh tháng 11/2017 (Black Friday), rồi giữ quanh mức 1 triệu BRL/tháng trong năm 2018.

## Đề xuất

- Có ưu đãi cho lần mua tiếp theo và chăm sóc sau bán để tăng tỷ lệ khách quay lại.
- Khuyến khích mua nhiều món (combo, miễn phí ship khi đủ ngưỡng) để tăng AOV.
- Cải thiện vận chuyển cho các bang đông bắc (AL, MA, PI) để giảm giao trễ.

## Dashboard

![Olist Dashboard](images/dashboard.png)

Dashboard một trang: 4 chỉ số (số đơn, GMV, AOV, tỷ lệ giao trễ), biểu đồ tỷ lệ giao trễ theo bang, GMV theo bang, GMV theo tháng, donut tỷ lệ khách quay lại, cùng bộ lọc theo năm.

## Cấu trúc project

| File | Nội dung |
|---|---|
| `sql/01_olist_basics.sql` | Số đơn theo trạng thái, hình thức thanh toán, số đơn và số khách delivered, tổng GMV, GMV theo tháng |
| `sql/02_olist_revenue.sql` | Top 10 bang theo doanh thu và AOV, tỷ lệ đơn có review, top 10 danh mục, nhóm đơn theo giá trị và theo số món |
| `sql/03_olist_customers_delivery.sql` | Tỷ lệ khách quay lại, so sánh khách quay lại với khách mua 1 lần, thời gian giao và tỷ lệ giao trễ |
| `dashboard/olist_model.pbix` | Dashboard Power BI |
| `images/dashboard.png` | Ảnh dashboard |

## Tác giả

Nguyễn Thị Tường Vi — [GitHub](https://github.com/nguyenthituongvi-1596)
