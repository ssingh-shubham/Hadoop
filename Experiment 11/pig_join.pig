-- Slip 11 - Pig Join Operation
-- Load datasets
employees = LOAD 'employee_details.txt' USING PigStorage(',')
           AS (emp_id:int, name:chararray, dept_id:int);

departments = LOAD 'department.txt' USING PigStorage(',')
             AS (dept_id:int, dept_name:chararray);

-- Perform join
joined_data = JOIN employees BY dept_id, departments BY dept_id;

-- Generate result with employee names and department names
result = FOREACH joined_data GENERATE employees::name, departments::dept_name;

-- Display results
DUMP result;

