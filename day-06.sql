-- SQL Advent Calendar - Day 6
-- Title: Ski Resort Snowfall Rankings
-- Difficulty: hard
--
-- Question:
-- Buddy is planning a winter getaway and wants to rank ski resorts by annual snowfall. Can you help him bucket these ski resorts into quartiles?
--
-- Buddy is planning a winter getaway and wants to rank ski resorts by annual snowfall. Can you help him bucket these ski resorts into quartiles?
--

-- Table Schema:
-- Table: resort_monthly_snowfall
--   resort_id: INT
--   resort_name: VARCHAR
--   snow_month: INT
--   snowfall_inches: DECIMAL
--

-- My Solution:

WITH BASE AS
(SELECT resort_id, resort_name, SUM(snowfall_inches) AS ANNUAL_SHOWFALL_INCH
FROM resort_monthly_snowfall --WHERE resort_id = 1
GROUP BY resort_id, resort_name)

SELECT *, NTILE(4) OVER (ORDER BY ANNUAL_SHOWFALL_INCH) AS quartile
FROM BASE ORDER BY ANNUAL_SHOWFALL_INCH;
