# DBT Pipeline Lineage Graph

## Data Flow Overview

```
Raw Data Sources
├── raw.customers
└── raw.orders
    │
    ▼
Staging Layer (Data Cleaning)
├── stg_customers
└── stg_orders
    │
    ▼
Intermediate Layer (Business Logic)
├── int_orders_enriched
└── int_orders_with_customer
    │
    ▼
Marts Layer (Final Reports)
├── fct_orders_summary
└── mart_orders_summary
```

## Model Dependencies

### Staging Models
- **stg_customers**: `raw.customers` → Clean customer data
- **stg_orders**: `raw.orders` → Clean order data

### Intermediate Models  
- **int_orders_enriched**: `stg_orders` + `stg_customers` → Orders with customer info
- **int_orders_with_customer**: `stg_orders` + `stg_customers` → Alternative join

### Marts Models
- **fct_orders_summary**: `int_orders_enriched` → Customer order totals
- **mart_orders_summary**: `int_orders_with_customer` → Alternative summary

## Data Quality Tests
- **stg_customers**: customer_id (unique, not_null)
- **stg_orders**: order_id (unique, not_null), customer_id (not_null)

## View Results
- **BigQuery**: Check `raw` dataset for generated views
- **CLI**: `dbt show --profiles-dir . --select <model_name>`
- **DBT Docs**: http://localhost:8888 (if working)
