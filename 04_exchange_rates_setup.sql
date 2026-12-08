-- Create the exchange rates table to store daily currency conversion rates
CREATE TABLE exchange_rates (
    date DATE,
    currency TEXT,
    exchange NUMERIC,
    PRIMARY KEY (date, currency));
	-- Creating primary key from both date and currency

-- Verify the total number of imported exchange rate records
SELECT COUNT(*) AS total_exchange_rates
FROM exchange_rates;

-- Preview exchange rate records to verify data was imported correctly
SELECT
    *
FROM
    exchange_rates
LIMIT 10;