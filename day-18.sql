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

-- Inner query to extract first and last dates using minimum and maximum functions
SELECT c.subject, d1.score AS first_score, d2.score AS last_score
FROM (
  SELECT subject, MIN(quiz_date) AS first_quiz, MAX(quiz_date) AS last_quiz
  FROM daily_quiz_scores
  GROUP BY subject
) AS c
-- Join tables to display corressponding first and last date scores
JOIN daily_quiz_scores d1 ON d1.subject = c.subject AND d1.quiz_date = c.first_quiz
JOIN daily_quiz_scores d2 ON d2.subject = c.subject AND d2.quiz_date = c.last_quiz
