-- Monthly sales KPIs
SELECT DATE_TRUNC('month',o.order_datetime)::date month,SUM(d.net_line_revenue_eur) revenue,
COUNT(DISTINCT o.order_id) orders,SUM(d.net_line_revenue_eur)/COUNT(DISTINCT o.order_id) aov
FROM orders o JOIN order_details d USING(order_id) GROUP BY 1 ORDER BY 1;
-- Channel performance
SELECT o.sales_channel,SUM(d.net_line_revenue_eur) revenue,COUNT(DISTINCT o.order_id) orders
FROM orders o JOIN order_details d USING(order_id) GROUP BY 1 ORDER BY revenue DESC;
-- Menu category performance
SELECT m.category,SUM(d.quantity) units,SUM(d.net_line_revenue_eur) revenue,
SUM(d.net_line_revenue_eur-d.estimated_food_cost_eur) estimated_gross_profit
FROM order_details d JOIN menu m USING(item_id) GROUP BY 1 ORDER BY revenue DESC;
-- Top 10 menu items
SELECT m.item_name,SUM(d.quantity) units,SUM(d.net_line_revenue_eur) revenue
FROM order_details d JOIN menu m USING(item_id) GROUP BY 1 ORDER BY revenue DESC LIMIT 10;
-- Repeat customer rate
WITH x AS (SELECT customer_id,COUNT(*) n FROM orders GROUP BY 1)
SELECT COUNT(*) customers,COUNT(*) FILTER(WHERE n>1) repeat_customers,
COUNT(*) FILTER(WHERE n>1)::numeric/COUNT(*) repeat_rate FROM x;
-- Reservation outcomes
SELECT reservation_status,COUNT(*) FROM reservations GROUP BY 1;
-- Feedback
SELECT feedback_topic,COUNT(*) responses,AVG(rating) avg_rating FROM feedback GROUP BY 1;
-- Seasonality comparison
SELECT seasonality_period,SUM(d.net_line_revenue_eur) revenue,COUNT(DISTINCT o.order_id) orders
FROM orders o JOIN order_details d USING(order_id) GROUP BY 1 ORDER BY revenue DESC;
