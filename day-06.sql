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

WITH annual_resort_sf AS (
SELECT resort_id,  SUM(snowfall_inches) AS annual_snowfall
--DENSE_RANK() OVER (PARTITION BY resort_id ORDER BY snowfall_inches) AS snowfall_rank
FROM resort_monthly_snowfall
GROUP BY  resort_id
  )

SELECT resort_id, annual_snowfall,
NTILE(4) OVER (ORDER BY annual_snowfall DESC) AS sf_quartile
FROM annual_resort_sf
ORDER BY annual_snowfall DESC
