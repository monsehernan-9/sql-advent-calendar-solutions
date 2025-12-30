-- SQL Advent Calendar - Day 24
-- Title: New Year Goals - User Type Analysis
-- Difficulty: hard
--
-- Question:
-- As the New Year begins, the goals tracker team wants to understand how user types differ. How many completed goals does the average user have in each user_type?
--
-- As the New Year begins, the goals tracker team wants to understand how user types differ. How many completed goals does the average user have in each user_type?
--

-- Table Schema:
-- Table: user_goals
--   user_id: INT
--   user_type: VARCHAR
--   goal_id: INT
--   goal_status: VARCHAR
--

-- My Solution:

WITH total_comp_goals AS (
  SELECT *,
  COUNT(CASE WHEN goal_status ='Completed' then 1 END) AS
  num_completed
  FROM user_goals
  GROUP BY user_id, user_type)
SELECT 
  user_type, 
  ROUND(AVG(num_completed),1) as avg_completed_goals
FROM total_comp_goals
GROUP BY user_type;
