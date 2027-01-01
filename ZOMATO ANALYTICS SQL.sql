CREATE DATABASE zomato_analysis;
USE zomato_analysis;

-- zomato table
SHOW TABLES;

SELECT * FROM `zomato.main` LIMIT 10;
RENAME TABLE `zomato.main` TO zomato;
DROP TABLE IF EXISTS country_map;
DESCRIBE `country-code`;
ALTER TABLE `country-code`
CHANGE COLUMN `ï»¿Country Code` CountryCode INT;
DESCRIBE `country-code`;
DROP TABLE IF EXISTS country_map;

-- Country Map Table
CREATE TABLE country_map AS
SELECT
    z.*,
    c.Country AS Country_Name
FROM zomato z
LEFT JOIN `country-code` c
ON z.CountryCode = c.CountryCode;
SELECT * FROM country_map LIMIT 10;


-- Create Calendar Table
DROP TABLE IF EXISTS calendar;


DESCRIBE zomato;
SELECT Datekey_Opening
FROM zomato
LIMIT 10;

CREATE TABLE calendar AS
SELECT DISTINCT
    STR_TO_DATE(Datekey_Opening,'%d-%m-%Y') AS Full_Date,

    YEAR(STR_TO_DATE(Datekey_Opening,'%d-%m-%Y')) AS Year,

    MONTH(STR_TO_DATE(Datekey_Opening,'%d-%m-%Y')) AS MonthNo,

    MONTHNAME(STR_TO_DATE(Datekey_Opening,'%d-%m-%Y')) AS MonthFullName,

    CONCAT('Q',QUARTER(STR_TO_DATE(Datekey_Opening,'%d-%m-%Y'))) AS Quarter,

    DATE_FORMAT(STR_TO_DATE(Datekey_Opening,'%d-%m-%Y'),'%Y-%b') AS YearMonth,

    DAYOFWEEK(STR_TO_DATE(Datekey_Opening,'%d-%m-%Y')) AS WeekdayNo,

    DAYNAME(STR_TO_DATE(Datekey_Opening,'%d-%m-%Y')) AS WeekdayName


-- Number of Restaurants based on City and Country

FROM zomato;
SELECT
    Country_Name,
    City,
    COUNT(*) AS Total_Restaurants
FROM country_map
GROUP BY Country_Name, City
ORDER BY Total_Restaurants DESC;

-- Restaurants Opening based on Year
SELECT
    YEAR(STR_TO_DATE(Datekey_Opening,'%d-%m-%Y')) AS Opening_Year,
    COUNT(*) AS Total_Restaurants
FROM zomato
GROUP BY Opening_Year
ORDER BY Opening_Year;

-- Restaurants Opening based on Quarter

SELECT
    CONCAT('Q',QUARTER(STR_TO_DATE(Datekey_Opening,'%d-%m-%Y'))) AS Quarter,
    COUNT(*) AS Total_Restaurants
FROM zomato
GROUP BY Quarter;
 
-- Restaurants Opening based on Month

SELECT
    MONTHNAME(STR_TO_DATE(Datekey_Opening,'%d-%m-%Y')) AS Month,
    COUNT(*) AS Total_Restaurants
FROM zomato
GROUP BY Month;

-- Count of Restaurants based on Average Ratings
SELECT
    Rating,
    COUNT(*) AS Restaurant_Count
FROM zomato
GROUP BY Rating
ORDER BY Rating DESC;

-- Create Buckets based on Average Price

SELECT
CASE
    WHEN Average_Cost_for_two <= 500 THEN '0-500'
    WHEN Average_Cost_for_two <= 1000 THEN '501-1000'
    WHEN Average_Cost_for_two <= 2000 THEN '1001-2000'
    ELSE '2000+'
END AS Price_Bucket,

COUNT(*) AS Total_Restaurants

FROM zomato

GROUP BY Price_Bucket

ORDER BY Price_Bucket;

-- Percentage of Restaurants having Table Booking
SELECT
    Has_Table_booking,
    COUNT(*) AS Total_Restaurants,
    ROUND(COUNT(*)*100/(SELECT COUNT(*) FROM zomato),2) AS Percentage
FROM zomato
GROUP BY Has_Table_booking;

-- Percentage of Restaurants having Online Delivery

SELECT
    Has_Online_delivery,
    COUNT(*) AS Total_Restaurants,
    ROUND(COUNT(*)*100/(SELECT COUNT(*) FROM zomato),2) AS Percentage
FROM zomato
GROUP BY Has_Online_delivery;

-- Top 10 Cuisines
SELECT
    Cuisines,
    COUNT(*) AS Total_Restaurants
FROM zomato
GROUP BY Cuisines
ORDER BY Total_Restaurants DESC
LIMIT 10;

-- Top Cities
SELECT
    City,
    COUNT(*) AS Total_Restaurants
FROM zomato
GROUP BY City
ORDER BY Total_Restaurants DESC;

-- Average Rating by City
SELECT
    City,
    ROUND(AVG(Rating),2) AS Average_Rating
FROM zomato
GROUP BY City
ORDER BY Average_Rating DESC;

--