--DAY 1
SELECT distinct service FROM patients;

-- select * from patients;
 
-- --  SELECT patient_id, age, name, satisfaction
-- -- FROM patients limit 6;

-- select * from services_weekly limit 10;




-- DAY 2

-- Single condition
-- SELECT * FROM patients WHERE age > 60;

-- Multiple conditions
-- SELECT * FROM patients
-- WHERE age > 60 AND service = 'Cardiology';

-- OR condition
-- SELECT * FROM patients
--  WHERE service = 'emergency' OR service = 'Cardiology';

-- IN operator (cleaner than multiple ORs)
-- SELECT * FROM patients
-- WHERE service IN ('emergency', 'ICU', 'neurology');

-- SELECT week, service, COUNT(*) AS total_requests
-- FROM services_weekly
-- GROUP BY week, service
-- HAVING COUNT(*) > 100;

-- select patient_id, name, age ,satisfaction from patients
-- where service='surgery' and satisfaction<70;


--DAY 3
-- -- Single column sort
-- SELECT * FROM patients ORDER BY age DESC;

-- Multiple columns (age DESC, then name ASC within same age)
-- SELECT * FROM patients ORDER BY age DESC, name ASC;

-- Sort by column number (not recommended)
-- SELECT name, age FROM patients ORDER BY 2 DESC;

-- select * from patients
-- ORDER BY service, age ;   
-- First by service, then age within each serviceORDER BY age, service

-- SELECT name, age FROM patients ORDER BY satisfaction DESC;

-- SELECT * FROM patients
-- ORDER BY satisfaction DESC
-- LIMIT 10; 

select * from services_weekly
order by week asc, patients_request desc;

-- Retrieve the top 5 weeks with the highest patient refusals 
-- across all services, showing week, service, patients_refused,
-- and patients_request. Sort by patients_refused in descending order.
select week, service, patients_refused, patients_request
from services_weekly
order by patients_refused desc limit 5;



