# DBT Order Management Pipeline

## Overview
A comprehensive DBT pipeline for order management with three-tier architecture: **staging** → **intermediate** → **marts**. Processes order and customer data with automated testing, documentation, and data quality validation.

## Quick Start - Run Immediately!

### Windows:
1. **Double-click `setup.bat`** - Script will automatically install and run the project
2. Or open Command Prompt and run: `setup.bat`

### Linux/Mac:
1. **Run setup script:**
   ```bash
   chmod +x setup.sh
   ./setup.sh
   ```

### Prerequisites:
- Python 3.8+ installed
- Google Cloud Service Account JSON key file

### Setup Instructions:
1. **Get your Service Account Key:**
   - Go to [Google Cloud Console](https://console.cloud.google.com/)
   - Navigate to IAM & Admin > Service Accounts
   - Create or select a service account
   - Generate and download JSON key file

2. **Add your key file:**
   - Rename your downloaded key file to `dbtquanlydulieu-5aed11e3b51c.json`
   - Place it in the project root folder
   - Or update the `keyfile` path in `profiles.yml`

### After setup:
```bash
dbt run     # Run all models
dbt test    # Run tests
dbt docs generate  # Generate documentation
dbt docs serve --port 8888  # View documentation
```

## Project Structure

### Data Sources
- **raw.customers** - Customer master data
- **raw.orders** - Order transaction data

### Staging Layer
- **stg_customers** - Cleaned customer data
- **stg_orders** - Cleaned order data
- **test_model** - Test model for validation

### Intermediate Layer
- **int_orders_enriched** - Enhanced order data
- **int_orders_with_customer** - Orders joined with customer information

### Marts Layer
- **fct_orders_summary** - Fact table for order analytics
- **mart_orders_summary** - Business mart for reporting

## Data Quality Tests

### Staging Tests
- **stg_customers**: `customer_id` is unique and not null
- **stg_orders**: `order_id` is unique and not null, `customer_id` is not null

## Usage Commands

### Basic Operations
```bash
# Run all models
dbt run

# Run specific model
dbt run --select stg_customers

# Run models by layer
dbt run --select staging
dbt run --select intermediate
dbt run --select marts

# Run tests
dbt test

# Run specific test
dbt test --select stg_customers
```

### Documentation
```bash
# Generate documentation
dbt docs generate

# Serve documentation locally
dbt docs serve --port 8888
# Access at: http://localhost:8888
```

### Data Exploration
```bash
# Show data from specific model
dbt show --select stg_customers

# Compile SQL without running
dbt compile --select stg_customers
```

## Configuration

### BigQuery Setup
- **Project**: `dbtquanlydulieu`
- **Dataset**: `raw`
- **Location**: `US`
- **Authentication**: Service Account JSON key

### Environment Variables (Optional)
```bash
# Windows
set DBT_KEYFILE_PATH=C:\path\to\your\keyfile.json

# Linux/Mac
export DBT_KEYFILE_PATH=/path/to/your/keyfile.json
```

## File Structure
```
DBT_quanlydonhang/
├── dbt_project.yml                    # DBT project configuration
├── profiles.yml                       # Database connection settings
├── dbtquanlydulieu-5aed11e3b51c.json # BigQuery service account key
├── setup.bat                          # Windows auto-setup script
├── setup.sh                           # Linux/Mac auto-setup script
├── requirements.txt                   # Python dependencies
├── README.md                          # This file
├── models/
│   ├── staging/                       # Staging layer models
│   │   ├── stg_customers.sql
│   │   ├── stg_orders.sql
│   │   └── test_model.sql
│   ├── intermediate/                  # Intermediate layer models
│   │   ├── int_orders_enriched.sql
│   │   └── int_orders_with_customer.sql
│   ├── marts/                         # Marts layer models
│   │   ├── fct_orders_summary.sql
│   │   └── mart_orders_summary.sql
│   └── schema.yml                     # Model definitions and tests
├── logs/                              # DBT execution logs
└── target/                            # Compiled files (auto-generated)
```

## Troubleshooting

### Common Issues
1. **Connection Error**: Check if `dbtquanlydulieu-5aed11e3b51c.json` exists
2. **Permission Error**: Ensure service account has BigQuery access
3. **Port Conflict**: Use different port for docs: `dbt docs serve --port 3000`

### Getting Help
- Check logs in `logs/dbt.log`
- Run `dbt debug` to verify configuration
- Review BigQuery Console for dataset permissions

## License
This project is for educational and demonstration purposes.

---

**Ready to run on any machine with Python 3.8+!** 