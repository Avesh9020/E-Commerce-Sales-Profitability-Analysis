# Power BI dashboard guide
## Data model
Import the five CSV tables. Relationships: Customers[customer_id] 1:* Orders[customer_id]; Regions[region_id] 1:* Orders[region_id]; Orders[order_id] 1:* Order_Items[order_id]; Products[product_id] 1:* Order_Items[product_id]. For reporting, merge Order_Items with Orders and Products in Power Query or build a star schema with dimensions and a fact table. Create a Date table and relate it to Orders[order_date].

## Pages
1. Executive Overview: KPI cards Revenue, Profit, Margin, Orders, AOV; line chart monthly revenue; category profit bar; region map/bar; slicers date, region, category.
2. Product & Discount: product/category sales and profit; discount band comparison; scatter sales vs profit; identify low-margin products.
3. Customer: customer segment performance; top customers; new vs repeat customer KPI; customer purchase-frequency distribution.
4. Regional & Operations: region profitability, order-status breakdown, returned/cancelled order percentage.

## Formatting
Use currency in INR (₹), percentage for margin, consistent labels, accessible contrast, titles with dynamic context where possible. Exclude cancelled and returned orders from sales/profit calculations; separately report status rates.
