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

SELECT t1.chat_date, t1.msgs_sent, nu.user_name
FROM (
  -- First inner query to group msgs by day and sender that counts num of msgs sent by each user. Use the rank() function to ID top senders per day
  SELECT 
  DATE(sent_at) AS chat_date, sender_id,
  COUNT(*) AS msgs_sent,
  RANK() OVER(
    PARTITION BY DATE(sent_at)
    ORDER BY COUNT(*) DESC
  ) AS rnk
  FROM npn_messages
  GROUP BY DATE(sent_at), sender_id
) AS t1
-- Join npn_users to get name of user and return all tied top users by filtering only rows with rank 1
JOIN npn_users nu ON nu.user_id = t1.sender_id
WHERE t1.rnk = 1
ORDER BY t1.chat_date, nu.user_name
