-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH msg_cnt AS (
  SELECT 
  sender_id,
  DATE(sent_at) as msg_date,
  COUNT(*) AS num_msgs,
  RANK()OVER(PARTITION BY DATE(sent_at) ORDER BY COUNT(*) DESC) AS rank
  FROM npn_messages
  GROUP BY sender_id, DATE(sent_at)
) 

SELECT N.user_name, M.msg_date, M.num_msgs
FROM msg_cnt M 
JOIN npn_users N ON M.sender_id = N.user_id
WHERE M.rank =1;
