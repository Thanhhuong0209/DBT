#!/bin/bash

echo "========================================"
echo "    DBT Project Auto Setup"
echo "========================================"
echo

echo "[1/4] Installing DBT dependencies..."
pip install dbt-core dbt-bigquery
if [ $? -ne 0 ]; then
    echo "ERROR: Failed to install DBT dependencies"
    exit 1
fi

echo
echo "[2/4] Checking for service account key..."
if [ ! -f "dbtquanlydulieu-5aed11e3b51c.json" ]; then
    echo "ERROR: Service account key file not found!"
    echo "Please make sure dbtquanlydulieu-5aed11e3b51c.json is in the project folder"
    exit 1
fi

echo
echo "[3/4] Testing DBT connection..."
dbt debug
if [ $? -ne 0 ]; then
    echo "ERROR: DBT connection failed"
    exit 1
fi

echo
echo "[4/4] Running DBT project..."
dbt run
if [ $? -ne 0 ]; then
    echo "ERROR: DBT run failed"
    exit 1
fi

echo
echo "========================================"
echo "    Setup completed successfully!"
echo "========================================"
echo
echo "You can now run:"
echo "  dbt run     - Run all models"
echo "  dbt test    - Run tests"
echo "  dbt docs generate - Generate documentation"
echo
