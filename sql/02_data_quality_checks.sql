SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT start_datetime) AS unique_intervals,
    COUNT(DISTINCT delivery_date) AS total_days,
    COUNTIF(price_pln_mwh IS NULL) AS missing_prices,
    COUNTIF(
        DATETIME_DIFF(end_datetime, start_datetime, SECOND)
        IS DISTINCT FROM 900
    ) AS invalid_intervals
FROM `your-project-id.staging.sdac_prices`