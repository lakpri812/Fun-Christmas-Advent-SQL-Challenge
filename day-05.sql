-- SQL Advent Calendar - Day 5
-- Title: Elf Vacation Status
-- Difficulty: medium
--
-- Question:
-- Some elves took time off after the holiday rush, but not everyone has returned to work. List all elves by name, showing their return date. If they have not returned from vacation, list their return date as "Still resting".
--
-- Some elves took time off after the holiday rush, but not everyone has returned to work. List all elves by name, showing their return date. If they have not returned from vacation, list their return date as "Still resting".
--

-- Table Schema:
-- Table: elves
--   elf_id: INT
--   elf_name: VARCHAR
--
-- Table: vacations
--   elf_id: INT
--   start_date: DATE
--   return_date: DATE
--

-- My Solution:

SELECT E.elf_name,
  CASE WHEN V.return_date IS NULL THEN 'Still Resting'
  ELSE CAST(V.return_date AS TEXT)   -- Return date when elves are back from vacation
  END AS return_status
FROM elves E
LEFT JOIN vacations V       -- Left join b/c even if there is no vactaion record, all elves are listed
    ON V.elf_id = E.elf_id;
