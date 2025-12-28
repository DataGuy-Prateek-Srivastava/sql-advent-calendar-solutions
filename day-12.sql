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

WITH BASE AS
(SELECT SENDER_ID,DATE(sent_at) AS sent_at,COUNT(message_id) AS CNT 
FROM npn_messages M
GROUP BY SENDER_ID,DATE(sent_at))
  
,BASE2 AS 
(SELECT BS.*, DENSE_RANK() OVER(PARTITION BY sent_at ORDER BY CNT DESC) AS RNK FROM BASE BS)
  
SELECT sender_id, sent_at, CNT FROM BASE2 WHERE RNK=1;
