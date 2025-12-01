SELECT 
    m.markets_name, 
    SUM(t.sales_amount) as total_revenue
FROM transactions t
JOIN markets m ON t.market_code = m.markets_code 
GROUP BY m.markets_name
ORDER BY total_revenue ASC;