SELECT 
'Hourly' AS table_name,
COUNT(*) AS row_count,
SUM(total_intervals) AS total_intervals,
SUM(negative_price_intervals) AS negative_intervals
FROM `your-project-id.analytics.hourly_price_metrics`
UNION ALL
SELECT
'Daily' AS table_name,
COUNT(*) AS row_count,
SUM(total_intervals) AS total_intervals,
SUM(negative_price_intervals) AS negative_intervals
FROM `your-project-id.analytics.daily_price_metrics`
UNION ALL 
SELECT 
'Monthly' AS table_name,
COUNT(*) AS row_count,
SUM(total_intervals) AS total_intervals,
SUM(negative_price_intervals) AS negative_intervals
FROM `your-project-id.analytics.monthly_price_metrics`