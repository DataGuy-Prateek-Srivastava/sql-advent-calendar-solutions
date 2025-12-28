-- SQL Advent Calendar - Day 18
-- Title: 12 Days of Data - Progress Tracking
-- Difficulty: hard
--
-- Question:
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--

-- Table Schema:
-- Table: daily_quiz_scores
--   subject: VARCHAR
--   quiz_date: DATE
--   score: INTEGER
--

-- My Solution:

with base as 
(select bs.*, rank() over(partition by subject order by date(quiz_date)) rnk1,
rank() over(partition by subject order by date(quiz_date) desc) rnk2
from daily_quiz_scores bs)
  
select bs.subject, bs.score as inital_score, bs2.score as final_score
from base bs
left join base bs2  on bs.subject = bs2.subject where bs.rnk1=1 and bs2.rnk2=1;
