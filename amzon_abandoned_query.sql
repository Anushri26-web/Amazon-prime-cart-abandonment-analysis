SELECT
    COUNT(*) AS total_sessions,
    SUM(CASE WHEN Drop_off_Stage = 'Success' THEN 1 ELSE 0 END) AS purchases,
    ROUND(100.0 * SUM(CASE WHEN Drop_off_Stage = 'Success' THEN 1 ELSE 0 END) / COUNT(*), 1) AS conversion_pct
FROM shopping_data;

SELECT Drop_off_Stage, COUNT(*) AS sessions
FROM shopping_data
GROUP BY Drop_off_Stage
ORDER BY sessions DESC;

SELECT
    Prime_Member_Status,
    COUNT(*) AS shopping_data,
    SUM(CASE WHEN Drop_off_Stage <> 'Success' THEN 1 ELSE 0 END) AS abandoned,
    ROUND(100.0 * SUM(CASE WHEN Drop_off_Stage <> 'Success' THEN 1 ELSE 0 END) / COUNT(*), 1) AS abandonment_pct
FROM shopping_data
WHERE Items_in_Cart > 0
GROUP BY Prime_Member_Status;

SELECT
    Traffic_Source,
    COUNT(*) AS abandoned_carts,
    ROUND(SUM(Total_Cart_Value), 2) AS revenue_at_risk,
    ROUND(AVG(Total_Cart_Value), 2) AS avg_abandoned_cart
FROM shopping_data
WHERE Items_in_Cart > 0
  AND Drop_off_Stage <> 'Success'
  AND Total_Cart_Value BETWEEN 0.01 AND 1000
GROUP BY Traffic_Source
ORDER BY revenue_at_risk DESC;

SELECT
    CASE
        WHEN Items_in_Cart = 0 THEN 'Browsers'
        WHEN Drop_off_Stage = 'Success' THEN 'Purchasers'
        WHEN Total_Cart_Value < 50 THEN 'Low-Value Abandoners'
        WHEN Total_Cart_Value < 150 THEN 'Mid-Value Abandoners'
        ELSE 'High-Value Abandoners'
    END AS segment,
    COUNT(*) AS sessions,
    ROUND(SUM(Total_Cart_Value), 2) AS total_value
FROM shopping_data
GROUP BY segment
ORDER BY sessions DESC;

SELECT
    Traffic_Source,
    segment,
    COUNT(*) AS abandoned_sessions,
    ROUND(SUM(Total_Cart_Value), 2) AS revenue_at_risk
FROM (
    SELECT
        Traffic_Source,
        Total_Cart_Value,
        CASE
            WHEN Total_Cart_Value < 50 THEN 'Low-Value Abandoners'
            WHEN Total_Cart_Value < 150 THEN 'Mid-Value Abandoners'
            ELSE 'High-Value Abandoners'
        END AS segment
    FROM shopping_data
    WHERE Drop_off_Stage <> 'Success'
) AS abandoned
GROUP BY Traffic_Source, segment
ORDER BY Traffic_Source, segment;





