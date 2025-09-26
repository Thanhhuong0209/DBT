@echo off
echo ========================================
echo    DBT Project Auto Setup
echo ========================================
echo.

echo [1/4] Installing DBT dependencies...
pip install dbt-core dbt-bigquery
if %errorlevel% neq 0 (
    echo ERROR: Failed to install DBT dependencies
    pause
    exit /b 1
)

echo.
echo [2/4] Checking for service account key...
if not exist "dbtquanlydulieu-5aed11e3b51c.json" (
    echo ERROR: Service account key file not found!
    echo Please make sure dbtquanlydulieu-5aed11e3b51c.json is in the project folder
    pause
    exit /b 1
)

echo.
echo [3/4] Testing DBT connection...
dbt debug
if %errorlevel% neq 0 (
    echo ERROR: DBT connection failed
    pause
    exit /b 1
)

echo.
echo [4/4] Running DBT project...
dbt run
if %errorlevel% neq 0 (
    echo ERROR: DBT run failed
    pause
    exit /b 1
)

echo.
echo ========================================
echo    Setup completed successfully!
echo ========================================
echo.
echo You can now run:
echo   dbt run     - Run all models
echo   dbt test    - Run tests
echo   dbt docs generate - Generate documentation
echo.
pause
