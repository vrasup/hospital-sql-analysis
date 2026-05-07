-- How many total encounters occurred each year?
SELECT 
	YEAR(START) AS each_year,
    COUNT(Id) AS total_encounters
FROM encounters
GROUP BY each_year
ORDER BY each_year;

-- For each year, what percentage of all encounters 
-- belonged to each encounter class (ambulatory, outpatient, wellness, urgent care, emergency, and inpatient)?
SELECT 
	YEAR(START) AS start_year,
    ROUND(AVG(CASE WHEN ENCOUNTERCLASS = 'ambulatory' THEN 1 ELSE 0 END)*100.0,1) AS ambulatory,
    ROUND(AVG(CASE WHEN ENCOUNTERCLASS = 'outpatient' THEN 1 ELSE 0 END)*100.0,1) AS outpatient,
	ROUND(AVG(CASE WHEN ENCOUNTERCLASS = 'wellness' THEN 1 ELSE 0 END)*100.0,1) AS wellness,
	ROUND(AVG(CASE WHEN ENCOUNTERCLASS = 'urgentcare' THEN 1 ELSE 0 END)*100.0,1) AS urgentcare,
	ROUND(AVG(CASE WHEN ENCOUNTERCLASS = 'emergency' THEN 1 ELSE 0 END)*100.0,1) AS emergency,
	ROUND(AVG(CASE WHEN ENCOUNTERCLASS = 'inpatient' THEN 1 ELSE 0 END)*100.0,1) AS inpatient
FROM encounters
GROUP BY YEAR(start)
ORDER BY start_year;

-- What percentage of encounters were over 24 hours versus under 24 hours?

WITH time_diff AS(
	SELECT
		TIMESTAMPDIFF(HOUR, START, STOP) AS hour_diff
	FROM encounters
),
over_below_24 AS(
SELECT
	ROUND(SUM(CASE WHEN hour_diff >= 24 THEN 1 ELSE 0 END) / COUNT(*) *100.0,1) AS percentage_encounter_over_24,
    ROUND(SUM(CASE WHEN hour_diff < 24 THEN 1 ELSE 0 END) /COUNT(*) *100.0,1) AS percentage_encounter_under_24
FROM time_diff
)    
SELECT 
        percentage_encounter_over_24,
        percentage_encounter_under_24        
FROM over_below_24;
