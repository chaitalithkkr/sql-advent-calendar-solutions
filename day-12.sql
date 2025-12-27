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

WITH message_count_per_day AS (
  SELECT 
      DATE(nm.sent_at) AS sent_date, 
      nm.sender_id, 
      COUNT(nm.message_id) AS message_count
  FROM npn_messages nm
  GROUP BY DATE(nm.sent_at), nm.sender_id
),
user_ranking_per_day AS (
  SELECT 
      sent_date, 
      sender_id,
      message_count,
      RANK() OVER (
          PARTITION BY sent_date 
          ORDER BY message_count DESC
      ) AS sender_rank
  FROM message_count_per_day
)
SELECT 
    ur.sent_date,
    ur.sender_id,
    u.user_name,
    ur.message_count
FROM user_ranking_per_day ur
JOIN npn_users u
    ON u.user_id = ur.sender_id
WHERE ur.sender_rank = 1
ORDER BY ur.sent_date, ur.sender_id;
