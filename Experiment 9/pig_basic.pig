-- Slip 9 - Pig Basic Operations
-- Load student data
students = LOAD 'students.txt' USING PigStorage(',')
          AS (name:chararray, marks:int);

-- Filter students with marks > 70
good_students = FILTER students BY marks > 70;

-- Display names and marks
result = FOREACH good_students GENERATE name, marks;

-- Store or display results
STORE result INTO 'output';
DUMP result;

