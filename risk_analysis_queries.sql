-- Find the total number of cards, total credit limit, and average current balance for each card tier.
SELECT 
	card_tier,
    COUNT(card_id) AS total_cards,
    SUM(credit_limit) AS total_credit_limit,
    ROUND(AVG(current_balance),2) AS avg_balance
FROM cards
GROUP BY card_tier
ORDER BY total_credit_limit DESC;
-- Calculate each customer's utilization percentage and segment them into High, Moderate, or Low Risk.
SELECT 
	c.customer_id,
    c.full_name,
    ca.card_tier,
    ROUND((ca.current_balance/ca.credit_limit)*100,2) AS utilization_pct,
    CASE
		WHEN(ca.current_balance/ca.credit_limit)*100>=80 THEN 'High_Risk'
        WHEN(ca.current_balance/ca.credit_limit)*100>=30 THEN 'Modrate_Risk'
        ELSE 'Low_Risk'
	END AS risk_segment
FROM customers c
INNER JOIN cards ca ON c.customer_id=ca.customer_id
ORDER BY utilization_pct DESC;
-- Calculate the percentage of cards that are delinquent (days_past_due >= 30) across the entire portfolio.
SELECT 
    COUNT(card_id) AS total_cards,
    SUM(CASE WHEN days_past_due >= 30 THEN 1 ELSE 0 END) AS delinquent_cards,
    ROUND(
        (SUM(CASE WHEN days_past_due >= 30 THEN 1 ELSE 0 END) / COUNT(card_id)) * 100, 
        2) AS delinquency_rate_pct
FROM cards;
-- Identify customers who hold an active credit card but have zero transactions recorded.
SELECT
	c.customer_id,
    c.full_name,
    ca.card_id,
    ca.card_tier,
    ca.credit_limit
FROM customers c
INNER JOIN cards ca ON c.customer_id= ca.customer_id
LEFT JOIN transactions t ON ca.card_id =t.card_id
WHERE t.txn_id IS NULL;
-- Find merchant categories where total approved spend exceeds ₹40,000.
SELECT 
    merchant_category,
    COUNT(txn_id) AS approved_txn_count,
    SUM(amount) AS total_approved_spend
FROM transactions
WHERE status = 'Approved'
GROUP BY merchant_category
HAVING SUM(amount) > 40000
ORDER BY total_approved_spend DESC;
-- Compute the transaction approval rate for each card tier.
SELECT 
    ca.card_tier,
    COUNT(t.txn_id) AS total_txns,
    SUM(CASE WHEN t.status = 'Approved' THEN 1 ELSE 0 END) AS approved_txns,
    ROUND(
        (SUM(CASE WHEN t.status = 'Approved' THEN 1 ELSE 0 END) / COUNT(t.txn_id)) * 100, 
        2
    ) AS approval_rate_pct
FROM cards ca
INNER JOIN transactions t ON ca.card_id = t.card_id
GROUP BY ca.card_tier
ORDER BY approval_rate_pct DESC;
-- Calculate each customer's monthly approved spend for October vs. November 2026 and compute the month-over-month difference.
WITH monthly_spend AS (
    SELECT 
        c.customer_id,
        c.full_name,
        DATE_FORMAT(t.txn_date, '%Y-%m') AS txn_month,
        SUM(t.amount) AS total_spend
    FROM customers c
    INNER JOIN cards ca ON c.customer_id = ca.customer_id
    INNER JOIN transactions t ON ca.card_id = t.card_id
    WHERE t.status = 'Approved'
      AND t.txn_date BETWEEN '2026-10-01' AND '2026-11-30'
    GROUP BY c.customer_id, c.full_name, DATE_FORMAT(t.txn_date, '%Y-%m')
)
SELECT 
    customer_id,
    full_name,
    txn_month,
    total_spend,
    LAG(total_spend) OVER (
        PARTITION BY customer_id 
        ORDER BY txn_month
    ) AS prev_month_spend,
    total_spend - LAG(total_spend) OVER (
        PARTITION BY customer_id 
        ORDER BY txn_month
    ) AS mom_change
FROM monthly_spend
ORDER BY customer_id, txn_month;