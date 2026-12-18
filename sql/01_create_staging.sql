CREATE TABLE `your-project-id.staging.sdac_prices` AS
WITH unique_data AS 
(
SELECT * FROM `your-project-id.raw.sdac_part_01`
UNION DISTINCT
SELECT * FROM `your-project-id.raw.sdac_part_02`
UNION DISTINCT
SELECT * FROM `your-project-id.raw.sdac_part_03`
)
SELECT
    CAST(delivery_date AS DATE) AS delivery_date,
    DATETIME(
    CAST(delivery_date AS DATE),
    PARSE_TIME('%H:%M', SPLIT(delivery_interval, ' - ')[OFFSET(0)])
) AS start_datetime,
    CASE
    WHEN SPLIT(delivery_interval, ' - ')[OFFSET(1)] = '24:00'
    THEN DATETIME(
        DATE_ADD(CAST(delivery_date AS DATE), INTERVAL 1 DAY),
        TIME '00:00:00'
    )
    ELSE DATETIME(
        CAST(delivery_date AS DATE),
        PARSE_TIME('%H:%M', SPLIT(delivery_interval, ' - ')[OFFSET(1)])
    )
END AS end_datetime,
    CAST(REPLACE(price_pln_mwh, ',', '.') AS NUMERIC) AS price_pln_mwh
FROM unique_data




