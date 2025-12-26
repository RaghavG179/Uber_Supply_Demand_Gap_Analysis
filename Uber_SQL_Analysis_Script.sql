
-- Create Database and Use It
CREATE DATABASE IF NOT EXISTS uber_data;
USE uber_data;

-- Create Table
CREATE TABLE IF NOT EXISTS UberRequests (
    request_id INT,
    pickup_point VARCHAR(20),
    driver_id INT,
    status VARCHAR(50),
    request_timestamp DATETIME,
    drop_timestamp DATETIME,
    request_hour INT,
    day_of_week VARCHAR(20),
    time_slot VARCHAR(20),
    status_category VARCHAR(20)
);

-- NOTE: To import data use either the MySQL Workbench GUI or this command (update the path):
-- LOAD DATA INFILE '/path/to/Uber_Cleaned_Data.csv'
-- INTO TABLE UberRequests
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;

-- --------------------------------------------
-- SQL Analysis Queries
-- --------------------------------------------

-- 1. Total Requests by Time Slot
SELECT 
    time_slot, 
    COUNT(*) AS Request_Count
FROM UberRequests
GROUP BY time_slot
ORDER BY 
    CASE 
        WHEN time_slot = 'Early Morning' THEN 1
        WHEN time_slot = 'Morning' THEN 2
        WHEN time_slot = 'Afternoon' THEN 3
        WHEN time_slot = 'Evening' THEN 4
        WHEN time_slot = 'Night' THEN 5
    END;

-- 2. Request Status Breakdown by Time Slot
SELECT 
    time_slot, 
    status_category, 
    COUNT(*) AS Count
FROM UberRequests
GROUP BY time_slot, status_category
ORDER BY time_slot, status_category;

-- 3. Request Status by Pickup Point
SELECT 
    pickup_point, 
    status_category, 
    COUNT(*) AS Count
FROM UberRequests
GROUP BY pickup_point, status_category;

-- 4. Most Cancelled Time Slots
SELECT 
    time_slot, 
    COUNT(*) AS Cancelled_Requests
FROM UberRequests
WHERE status_category = 'Cancelled'
GROUP BY time_slot
ORDER BY Cancelled_Requests DESC;

-- 5. Driver Availability (Completed Trips Only) by Hour
SELECT 
    request_hour, 
    COUNT(*) AS Completed_Trips
FROM UberRequests
WHERE status_category = 'Completed'
GROUP BY request_hour
ORDER BY request_hour;

