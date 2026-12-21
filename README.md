
# Energy Market Analytics & Portfolio Risk Management

## Project Overview

An independent energy market analytics project focused on electricity price analysis, energy procurement costs, hedging strategies, and portfolio risk management in the Polish electricity market.

The project combines SQL-based data processing, data quality validation, Tableau visualisation, and an interactive Excel portfolio model to support data-driven energy procurement decisions.

## Business Objectives

- Analyse electricity prices and market volatility.
- Identify daily and hourly price patterns.
- Estimate monthly electricity procurement costs.
- Compare spot market exposure with fixed-price hedging strategies.
- Evaluate portfolio cost sensitivity under different market price scenarios.

## Tools & Technologies

| Technology | Application |
|---|---|
| Google BigQuery | Data processing and SQL analytics |
| SQL | Data transformation, aggregation and validation |
| Tableau | Market analysis and data visualisation |
| Microsoft Excel | Portfolio modelling and scenario analysis |
| Power Query | Data import and transformation |
| GitHub | Project documentation and version control |

## Data Source

- Provider: Polskie Sieci Elektroenergetyczne (PSE)
- Source: https://raporty.pse.pl/
- Dataset: SDAC electricity prices
- Market: Polish electricity market
- Period: 1–30 November 2026
- Granularity: 15-minute intervals
- Records: 2,880
- Price unit: PLN/MWh
- Data extraction date: 15 December 2026

The source data was transformed and aggregated for analytical purposes. Redistribution of source datasets is subject to the applicable data usage terms.

## Data Processing Architecture

Raw Data → BigQuery SQL → Processed Data → Tableau / Power Query → Excel Portfolio Model

The workflow includes:

1. Source data extraction.
2. Staging and data transformation.
3. Data quality validation.
4. Daily, hourly and monthly price aggregation.
5. Market analysis and visualisation.
6. Energy portfolio modelling.
7. Hedging and scenario analysis.

## Data Quality

The following data quality checks were implemented:

- Record count validation
- Missing price detection
- Duplicate interval detection
- Interval duration validation
- Time continuity validation
- Aggregation consistency checks

All five Excel data quality checks passed for the analysed November dataset.

## Energy Market Dashboard

![Energy Market Analytics](images/energy_market_analytics.png)

The Tableau dashboard presents electricity market price patterns and aggregated price metrics, supporting the identification of market trends and price variability.

## Energy Portfolio Model

The Excel model simulates monthly electricity procurement costs for a consumer with constant power demand.

### Model Assumptions

| Parameter | Value |
|---|---:|
| Power demand | 10 MW |
| Interval duration | 15 minutes |
| Energy per interval | 2.5 MWh |
| Monthly energy consumption | 7,200 MWh |
| Hypothetical fixed hedge price | 800 PLN/MWh |

### Portfolio Summary

![Portfolio Summary](images/portfolio_summary.png)

| Metric | Result |
|---|---:|
| Total spot market cost | PLN 7,532,409.93 |
| Total energy consumption | 7,200 MWh |
| Average energy cost | 1,046.17 PLN/MWh |

## Hedging Strategy Analysis

The model compares electricity procurement costs under different proportions of fixed-price hedging and spot market exposure.

![Portfolio Hedging](images/portfolio_hedging.png)

### Results at 50% Hedging

| Metric | Result |
|---|---:|
| Cost without hedging | PLN 7,532,409.93 |
| Cost with hedging | PLN 6,646,204.96 |
| Simulated savings | PLN 886,204.96 |
| Cost reduction | 11.77% |
| Average portfolio price | 923.08 PLN/MWh |

These results represent a historical simulation based on a hypothetical fixed hedge price, rather than realised trading profits.

## Scenario Analysis

The model evaluates five hedging ratios under three electricity price scenarios.

![Scenario Analysis](images/scenario_analysis.png)

| Hedge Ratio | Simulated Cost Range | Range Reduction |
|---|---:|---:|
| 0% | PLN 7,200,000 | 0% |
| 25% | PLN 5,400,000 | 25% |
| 50% | PLN 3,600,000 | 50% |
| 75% | PLN 1,800,000 | 75% |
| 100% | PLN 0 | 100% |

## Key Business Insights

- A 50% hedge reduces the simulated cost range from PLN 7.2 million to PLN 3.6 million.
- Full hedging stabilises simulated monthly electricity procurement costs at PLN 5.76 million across all three price scenarios.
- Hedging reduces exposure to rising market prices but limits potential savings when spot prices fall below the fixed hedge price.
- Energy procurement strategies should balance cost predictability and exposure to market opportunities.

## Project Structure

```text
energy-market-analytics/
|-- images/
|   |-- energy_market_analytics.png
|   |-- portfolio_summary.png
|   |-- portfolio_hedging.png
|   `-- scenario_analysis.png
|-- sql/
|   |-- 01_create_staging.sql
|   |-- 02_data_quality_checks.sql
|   |-- 03_create_daily_price_metrics.sql
|   |-- 04_create_monthly_price_metrics.sql
|   |-- 05_create_hourly_price_metrics.sql
|   `-- 06_analytics_quality_checks.sql
|-- .gitignore
`-- README.md
```

The repository contains SQL scripts, project documentation and dashboard screenshots. Source datasets and original Excel and Tableau workbooks are not included. Full reproduction requires access to the original models and source data.


## Reproducing the Analysis

1. Obtain the relevant SDAC price data from the PSE reporting portal.
2. Import the source CSV files into Google BigQuery.
3. Adjust the project, dataset and table references in the SQL scripts.
4. Execute the SQL scripts in numerical order.
5. Export the processed datasets as CSV files.
6. Update the Power Query FilePath parameter to the local location of sdac_prices_15min.csv.
7. Refresh the Excel model.
8. Adjust the Tableau data source connections if necessary.

Existing destination tables may need to be removed before rerunning the CREATE TABLE scripts.

## Model Limitations

- Constant electricity consumption is assumed.
- The analysis covers one month of historical market data.
- The fixed hedge price is hypothetical.
- Additional fees, transaction costs and balancing costs are excluded.
- Scenario analysis is deterministic and does not estimate scenario probabilities.
- Cost range reduction measures sensitivity across the selected scenarios, not total financial risk.
- Hourly metrics aggregate observations by hour of day across the analysed period.
- The model is intended for educational and analytical purposes, not live trading or price forecasting.

## Author

Daniel Opiela

Computer Science student specialising in Database Administration, with professional experience in the energy industry and industrial diagnostics.

Focused on Data Analytics, Data Engineering and energy market applications.

GitHub: https://github.com/daniel-opiela

## Disclaimer

This is an independent portfolio project. It is not affiliated with or commissioned by any energy company. The results are illustrative and do not constitute investment or energy trading advice.

## Data Source and Reuse

Source: Polskie Sieci Elektroenergetyczne S.A. (PSE), https://raporty.pse.pl/

Dataset: SDAC electricity prices, November 2026.

Data retrieved on 15 December 2026.

The original data have been processed, validated, aggregated and visualised for analytical and educational purposes.

This is an independent portfolio project. It is not affiliated with, endorsed by or commissioned by PSE.

The original source dataset is not redistributed in this repository.

Informacja pozyskana ze strony PSE (raporty.pse.pl), wg stanu strony na dzień 15.12.2026, przetworzona w części.
