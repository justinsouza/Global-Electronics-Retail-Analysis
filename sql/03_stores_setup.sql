-- Create the stores table to store retail location information
CREATE TABLE stores (
    store_key INTEGER PRIMARY KEY,
    country TEXT,
    state TEXT,
    square_meters INTEGER,
    open_date DATE);

-- Verify the total number of imported store records
SELECT COUNT(*) AS total_stores
FROM stores;

-- Preview store records to verify data was imported correctly
SELECT
    *
FROM
    stores
LIMIT 10;