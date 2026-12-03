WITH order_totals AS (
    SELECT order_id,
           SUM(quantity)              AS items,
           SUM(quantity * unit_price) AS order_revenue
    FROM order_items
    GROUP BY order_id
)
SELECT strftime('%Y-%m', o.order_ts)                      AS month,
       COUNT(o.order_id)                                   AS orders,
       ROUND(SUM(t.order_revenue), 2)                      AS revenue,
       ROUND(SUM(t.order_revenue) / COUNT(o.order_id), 2)  AS average_order_value
FROM orders o
JOIN order_totals t ON t.order_id = o.order_id
WHERE o.status = 'completed'
GROUP BY month
ORDER BY month;
