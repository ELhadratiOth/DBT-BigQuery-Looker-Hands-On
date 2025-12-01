# Sales Analytics dbt - Hands-On

## Overview

This is a **hands-on dbt (data build tool) implementation** designed to transform and analyze sales data stored in **Google BigQuery**. This hands-on example builds a modern data stack workflow that processes raw sales data into clean, aggregated analytics tables.

## Project Structure

```txt
sales_analytics/
├── dbt_project.yml              # dbt configuration
├── README.md                    # This file
├── models/
│   ├── staging/
│   │   └── stg_sales.sql       # Staging layer - transforms raw sales data into views
│   └── marts/
│       └── sales_finales.sql   # Mart layer - final aggregated sales analytics
├── macros/
│   ├── .gitkeep
│   └── partitionning_table.sql # Custom macro for dynamic date partitioning
├── tests/
│   └── sales_tests.yaml        # Data quality tests (not_null validations)
├── analyses/                    # Ad-hoc SQL analyses
├── seeds/                       # Static data files
└── snapshots/                   # SCD (Slowly Changing Dimension) tracking
```

## Key Components

### 1. Data Generation (`bigquery_dataset_generator.sql`)

- **Purpose**: Creates sample sales data in BigQuery
- **Output Table**: `project_name.dataset.raw_sales`
- **Features**:
  - Generates 1,000,000 synthetic sales records
  - Includes order_id, product_name, amount, country, order_date, and discount
  - Products: Laptop, Phone, Tablet, Headphones, Monitor
  - Countries: USA, UK, Canada, Germany, France
  - Date range: January 1, 2024 - December 31, 2024
  - Random amounts between $100-$7,100

### 2. Staging Layer (`models/staging/stg_sales.sql`)

- **Materialization**: View
- **Input**: Raw sales table from BigQuery (`abiding-ripple-477117-a9.dataset.raw_sales`)
- **Transformations**:
  - Selects key columns: order_id, product_name, amount, country, order_date
  - Applies dynamic date partitioning (by MONTH)
  - Cleans and standardizes raw data

### 3. Marts Layer (`models/marts/sales_finales.sql`)

- **Purpose**: Business-facing aggregated analytics
- **Transformations**:
  - Groups sales by country and product_name
  - Calculates total_orders (count of orders)
  - Calculates total_revenue (sum of amounts)
  - Applies monthly partitioning
- **Output**: Aggregated sales metrics ready for BI tools

### 4. Custom Macro (`macros/partitionning_table.sql`)

- **Function**: `dynamic_partition(column_name, interval)`
- **Logic**: Classifies dates into two categories:
  - `'recent'`: Last 3 intervals (months/days/years)
  - `'historical'`: Everything else
- **Usage**: Used in both staging and marts models for performance optimization

### 5. Tests (`tests/sales_tests.yaml`)

- **Model Tested**: sales_final
- **Validations**:
  - `country` column cannot be null
  - `total_orders` column cannot be null
- **Framework**: dbt built-in testing with generic tests

### 6. Snapshots (`snapshots/sales_snapshot.sql`)

- **Purpose**: Track Slowly Changing Dimensions (SCD) of sales data over time
- **Strategy**: Timestamp-based tracking
- **Unique Key**: order_id
- **Updated At**: order_date
- **Output**: Historical snapshots showing when data changes occur
- **Use Case**: Audit trail and data lineage for regulatory compliance

## Configuration

### dbt Project Config (`dbt_project.yml`)

- **Name**: sales_analytics
- **Version**: 1.0.0
- **Profile**: sales_analytics
- **Directory Mappings**:
  - Models: `models/`
  - Tests: `tests/`
  - Macros: `macros/`
  - Seeds: `seeds/`
  - Snapshots: `snapshots/`
  - Analyses: `analyses/`

## BigQuery Project Details

- **Project ID**: `abiding-ripple-477117-a9`
- **Dataset**: `dataset`
- **Raw Table**: `raw_sales` (1M records with sales transactions)

## Getting Started

### Prerequisites

- dbt installed (`pip install dbt-bigquery`)
- Google Cloud credentials configured
- BigQuery project and dataset created

### Setup Steps

1. **Initialize dbt profile** (if not exists):

   ```bash
   dbt debug
   ```

2. **Install dependencies**:

   ```bash
   dbt deps
   ```

3. **Generate sample data** (run in BigQuery):

   ```sql
   -- Execute bigquery_dataset_generator.sql in BigQuery console
   ```

4. **Run dbt**:

   ```bash
   dbt run      # Build models
   dbt snapshot # Create snapshots for change tracking
   dbt test     # Run data quality tests
   dbt docs generate  # Create documentation
   ```

## Data Flow

```txt
raw_sales (1M records in BigQuery)
    ↓
stg_sales (Staging View)
    ↓
sales_finales (Mart - Aggregated Analytics)
    ↓
Ready for BI Tools (Looker, Tableau, etc.)
```

## Key Metrics Generated

- **Total Orders**: Count of transactions by country and product
- **Total Revenue**: Sum of order amounts by country and product
- **Partition Group**: Recent vs Historical data classification
- **Time Coverage**: Monthly partitioning for performance

## Testing & Quality Assurance

- Data freshness: Recent data (last 3 months) vs historical
- Null checks: Ensures critical dimensions are populated
- Extensible: Add more tests to `tests/sales_tests.yaml`

## Next Steps

- **Add more tests** for data completeness and accuracy
- **Create additional marts** for different analytical use cases
- **Set up dbt artifacts** (docs, lineage diagrams)
- **Schedule dbt runs** using Cloud Scheduler or similar tools
- **Monitor data quality** with dbt Cloud (optional)

## References

- [dbt Documentation](https://docs.getdbt.com)
- [BigQuery Documentation](https://cloud.google.com/bigquery/docs)
- [dbt BigQuery Adapter](https://docs.getdbt.com/docs/core/connect-data-platform/bigquery-setup)
