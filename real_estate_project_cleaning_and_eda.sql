-- REAL ESTATE ANALYSIS 

CREATE DATABASE real_estate_project;
USE real_estate_project;

-- Clean Data
ALTER TABLE real_estate
MODIFY COLUMN area_sqft DECIMAL(10,2),
MODIFY COLUMN price BIGINT,
MODIFY COLUMN bhk INT,
MODIFY COLUMN bathrooms INT,
MODIFY COLUMN location VARCHAR(255),
MODIFY COLUMN city VARCHAR(100),
MODIFY COLUMN property_type VARCHAR(100);


DELETE FROM real_estate 
WHERE area_sqft < 100 OR area_sqft > 10000;

DELETE FROM real_estate
WHERE price < 200000 OR price > 200000000;

CREATE INDEX idx_city ON real_estate(city);
CREATE INDEX idx_location ON real_estate(location);
CREATE INDEX idx_bhk ON real_estate(bhk);

-- EDA
-- Row Count
SELECT COUNT(*) AS total_records
FROM real_estate;

-- Distinct Cities
SELECT DISTINCT city
FROM real_estate
ORDER BY city;

-- Distinct Property Types
SELECT DISTINCT property_type
FROM real_estate;

-- Missing Value
SELECT
  SUM(area_sqft IS NULL) AS null_area,
  SUM(price IS NULL) AS null_price,
  SUM(bhk IS NULL) AS null_bhk,
  SUM(bathrooms IS NULL) AS null_bathrooms
FROM real_estate;

-- Average Price per City
SELECT 
    city, ROUND(AVG(price), 0) AS avg_price
FROM real_estate
GROUP BY city
ORDER BY avg_price DESC;

-- Average Area per City
SELECT
    city, ROUND(AVG(area_sqft), 0) AS avg_area
FROM real_estate
GROUP BY city
ORDER BY avg_area DESC;

-- Most Common BHK
SELECT bhk, COUNT(*) AS count_bhk
FROM real_estate 
GROUP BY bhk
ORDER BY count_bhk DESC;

-- Avg Price per BHK
SELECT
    bhk,
    ROUND(AVG(price), 0) AS avg_price
FROM real_estate 
GROUP BY bhk 
ORDER BY bhk;

-- Top 10 Most Expensive Areas
SELECT
     city,
     location,
     ROUND(AVG(price), 0) AS avg_price
FROM real_estate 
GROUP BY city, location
ORDER BY avg_price DESC
LIMIT 10;

-- Top 10 Cheapest Areas
SELECT
     city,
     location,
     ROUND(AVG(price), 0) AS avg_price
FROM real_estate 
GROUP BY city, location
ORDER BY avg_price ASC
LIMIT 10;

-- City with Most Luxury Properties (>1 Cr)
SELECT 
    city,
    COUNT(*) AS luxury_count
FROM real_estate 
WHERE price > 10000000
GROUP BY city
ORDER BY luxury_count DESC;

-- Price Distribution Bins
SELECT
    CASE
      WHEN price < 2000000 THEN '0-20 Lakhs'
	  WHEN price < 5000000 THEN '20-50 Lakhs'
	  WHEN price < 10000000 THEN '50 Lakh - 1 Cr'
      ELSE '> 1 Cr'
	END AS price_range,
    COUNT(*) AS total
FROM real_estate 
GROUP BY price_range
ORDER BY total DESC;