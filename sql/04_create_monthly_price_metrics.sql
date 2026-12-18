CREATE TABLE `your-project-id.analytics.monthly_price_metrics` AS
SELECT
DATE_TRUNC(delivery_date, MONTH) AS delivery_month,
COUNT(*) AS total_intervals,
AVG(price_pln_mwh) AS monthly_avg_price,
MIN(price_pln_mwh) AS monthly_min_price,
MAX(price_pln_mwh) AS monthly_max_price,
COUNTIF(price_pln_mwh<0)AS negative_price_intervals,
ROUND((COUNTIF(price_pln_mwh<0) / COUNT(*) * 100),2) AS negative_price_pct,
ROUND(STDDEV_POP(price_pln_mwh),2) AS monthly_price_volatility
FROM `your-project-id.staging.sdac_prices`
GROUP BY 1