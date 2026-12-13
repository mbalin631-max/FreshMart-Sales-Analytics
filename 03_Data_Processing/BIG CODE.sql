-- DATA CLEANING
-- TABLE 1: TRANSACTIONS
-- Creating a separate cleaned transactions table.
-- Preserving all original records and columns.
-- Add calculated date and basket-value columns.
CREATE OR REPLACE TABLE freshmart.retail.transactions_clean AS
SELECT
    transaction_id,
    store_id,
    transaction_date,
    day_of_week,
    customer_id,
    is_loyalty_member,
    num_items,
    basket_value_zar,
    payment_method,
    -- Extract the month name from the transaction date.
    DATE_FORMAT(transaction_date, 'MMMM') AS month_name,
    -- Extract the month number for correct chronological sorting.
    MONTH(transaction_date) AS month_number,
    -- Extract the transaction year.
    YEAR(transaction_date) AS year,
    -- Identify whether the transaction occurred on a weekend.
    CASE
        WHEN DAYOFWEEK(transaction_date) IN (1, 7)
        THEN 'Yes'
        ELSE 'No'
    END AS is_weekend,
    -- Calculate the average value per item in the basket.
    ROUND(basket_value_zar / num_items, 2) AS average_item_value
FROM freshmart.retail.transactions;

-- Confirming that the cleaned table was created and contains the expected number of records.
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT transaction_id) AS unique_transactions,
    COUNT(*) - COUNT(customer_id) AS missing_customer_ids
FROM freshmart.retail.transactions_clean;

-- DATA CLEANING
-- TABLE 2: STORES
-- Creating a separate cleaned stores table.
-- Preserving all original records and columns.
-- Add two calculated columns for store analysis.
CREATE OR REPLACE TABLE freshmart.retail.stores_clean AS
SELECT
    store_id,
    store_name,
    province,
    store_format,
    floor_area_sqm,
    opened_year,
    region_manager,
    has_nearby_competitor,
    competitor_open_date,
    -- Calculate the store's operating age as at 2025.
    2025 - opened_year AS store_age_years,
    -- Create a clear competitor status category.
    CASE
        WHEN has_nearby_competitor = 'Yes'
        THEN 'Nearby Competitor'
        ELSE 'No Nearby Competitor'
    END AS competitor_status
FROM freshmart.retail.stores;

-- Confirming that all 42 stores were preserved and checking the calculated columns.
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT store_id) AS unique_stores,
    MIN(store_age_years) AS youngest_store_age,
    MAX(store_age_years) AS oldest_store_age
FROM freshmart.retail.stores_clean;


-- DATA CLEANING
-- TABLE 3: STOCKOUTS
-- Creating a separate cleaned stockouts table.
-- Preserving all original records and columns.
-- Add calculated date columns for stockout analysis.
CREATE OR REPLACE TABLE freshmart.retail.stockouts_clean AS
SELECT
    stockout_id,
    store_id,
    date,
    category,
    duration_hours,
    note,
    -- Extract the month name from the stockout date.
    DATE_FORMAT(date, 'MMMM') AS month_name,
    -- Extract the weekday name from the stockout date.
    DATE_FORMAT(date, 'EEEE') AS day_of_week
FROM freshmart.retail.stockouts;

-- Confirming that all original stockout records were preserved and the calculated columns contain the expected values.
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT stockout_id) AS unique_stockouts,
    MIN(duration_hours) AS minimum_duration,
    MAX(duration_hours) AS maximum_duration,
    COUNT(month_name) AS records_with_month,
    COUNT(day_of_week) AS records_with_weekday
FROM freshmart.retail.stockouts_clean;

-- FRESHMART: BIG CODE EXPORT
-- TABLE 1: CLEANED TRANSACTIONS
SELECT *
FROM freshmart.retail.transactions_clean;

-- TABLE 2: CLEANED STORES
SELECT *
FROM freshmart.retail.stores_clean;

-- TABLE 3: CLEANED STOCKOUTS
SELECT *
FROM freshmart.retail.stockouts_clean;


-- FRESHMART: BIG CODE
-- STEP 1: CREATE ENRICHED SALES TABLE
-- Combining cleaned transaction data with store information, Join using store_id.
-- Preserve the transaction-level structure, Add useful store attributes for sales analysis.
CREATE OR REPLACE TABLE freshmart.retail.sales_analysis AS
SELECT
    -- Transaction information
    t.transaction_id,
    t.store_id,
    t.transaction_date,
    t.day_of_week,
    t.customer_id,
    t.is_loyalty_member,
    t.num_items,
    t.basket_value_zar,
    t.payment_method,
    t.month_name,
    t.month_number,
    t.year,
    t.is_weekend,
    t.average_item_value,
    -- Store information
    s.store_name,
    s.province,
    s.store_format,
    s.floor_area_sqm,
    s.opened_year,
    s.region_manager,
    s.has_nearby_competitor,
    s.competitor_open_date,
    s.store_age_years,
    s.competitor_status
FROM freshmart.retail.transactions_clean t
LEFT JOIN freshmart.retail.stores_clean s
    ON t.store_id = s.store_id;

SELECT*
FROM freshmart.retail.sales_analysis;


-- STEP 2: CREATE ENRICHED STOCKOUT TABLE
-- Combining stockout events with store information.
-- Preserve the stockout event-level structure.
-- Add store attributes for operational analysis.
CREATE OR REPLACE TABLE freshmart.retail.stockout_analysis AS
SELECT
    -- Stockout information
    so.stockout_id,
    so.store_id,
    so.date,
    so.category,
    so.duration_hours,
    so.note,
    so.month_name,
    so.day_of_week,
    -- Store information
    s.store_name,
    s.province,
    s.store_format,
    s.floor_area_sqm,
    s.opened_year,
    s.region_manager,
    s.has_nearby_competitor,
    s.competitor_open_date,
    s.store_age_years,
    s.competitor_status
FROM freshmart.retail.stockouts_clean so
LEFT JOIN freshmart.retail.stores_clean s
    ON so.store_id = s.store_id;

SELECT*
FROM freshmart.retail.stockout_analysis;
