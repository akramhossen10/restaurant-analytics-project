# Tableau Public Dashboard Build Guide
Connect to orders.csv, order_details.csv and menu.csv. Create relationships on order_id and item_id; do not flatten multiple one-to-many tables because this can duplicate revenue.
Calculated fields:
- Net Revenue = SUM([net_line_revenue_eur])
- Orders = COUNTD([order_id])
- AOV = [Net Revenue]/[Orders]
- Estimated Gross Profit = SUM([net_line_revenue_eur])-SUM([estimated_food_cost_eur])
- Estimated Gross Margin = [Estimated Gross Profit]/[Net Revenue]
- Seasonality Period = IF DATEPART('month',[order_datetime])>=4 AND DATEPART('month',[order_datetime])<=7 THEN 'Low Season' ELSEIF DATEPART('month',[order_datetime])=8 THEN 'Recovery' ELSE 'High Season' END
Dashboard 1: Executive Overview — KPI cards, monthly revenue line, monthly order bars, channel mix and category revenue.
Dashboard 2: Menu & Profitability — top 10 dishes, units vs estimated margin scatter, category treemap.
Dashboard 3: Customer & Operations — customer segment revenue, repeat rate, reservation outcomes, feedback rating by topic.
Use 1200×850 canvas; navy #142B3F, teal #20B2AA, amber #F4A261, violet #8E7DBE, coral #E76F51 and pale grey #F4F7FA. Add a visible note that data is synthetic.
