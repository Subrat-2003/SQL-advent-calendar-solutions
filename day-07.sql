-- SQL Advent Calendar - Day 7
-- Title: Snowflake Types Count
-- Difficulty: easy
--
-- Question:
-- Frosty wants to know how many unique snowflake types were recorded on the December 24th, 2025 storm. Can you help him?
--
-- Frosty wants to know how many unique snowflake types were recorded on the December 24th, 2025 storm. Can you help him?
--

-- Table Schema:
-- Table: snowfall_log
--   flake_id: INT
--   flake_type: VARCHAR
--   fall_time: TIMESTAMP
--

-- My Solution:

select count(distinct flake_type) from snowfall_log 
where EXTRACT(YEAR FROM fall_time) = 2025
        and EXTRACT(MONTH FROM fall_time) = 12
        and EXTRACT(DAY FROM fall_time) = 24
