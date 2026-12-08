-- Review unique currency codes in both tables
SELECT DISTINCT currency_code
FROM sales
ORDER BY currency_code;

SELECT DISTINCT currency
FROM exchange_rates
ORDER BY currency;
-- Result: Currency codes are consistent across both tables

-- Review unique country names in the customers and stores tables
SELECT DISTINCT country
FROM customers
ORDER BY country;

SELECT DISTINCT country
FROM stores
ORDER BY country;
-- Result: Country names are the same across both tables
-- The Online "country" in the stores table makes sense

-- Check product categories and subcategories
SELECT DISTINCT category, subcategory
FROM products
ORDER BY category, subcategory;
-- Result: No inconsistent categories or subcategories found

-- Check for extra spaces in product names, brands and categories
SELECT *
FROM products
WHERE product_name <> TRIM(product_name)
    OR brand <> TRIM(brand)
    OR category <> TRIM(category)
    OR subcategory <> TRIM(subcategory);
-- Result: No extra spaces found

-- Check for blank values in product details
SELECT *
FROM products
WHERE TRIM(product_name) = ''
    OR TRIM(brand) = ''
    OR TRIM(color) = ''
    OR TRIM(category) = ''
    OR TRIM(subcategory) = '';
-- Result: No blank values found in product details

-- Check for blank values in customer details
SELECT *
FROM customers
WHERE TRIM(name) = ''
    OR TRIM(gender) = ''
    OR TRIM(city) = ''
    OR TRIM(state_code) = ''
    OR TRIM(state) = ''
    OR TRIM(zip_code) = ''
    OR TRIM(country) = ''
    OR TRIM(continent) = '';
-- Result: No blank values found in customer details

-- Check for blank values in store details
SELECT *
FROM stores
WHERE TRIM(country) = ''
    OR TRIM(state) = '';
-- Result: No blank values found in store details