-- How many unique patients were admitted each quarter over time?
SELECT
	YEAR(START) AS years,
    QUARTER(START) AS quater,
    COUNT(DISTINCT(PATIENT))AS patients
FROM encounters e
GROUP BY YEAR(START), QUARTER(START)
ORDER BY years,quater;

-- How many patients were readmitted within 30 days of a previous encounter?
WITH ordered_encounter AS(
SELECT
	PATIENT AS patient_Id,
    START,
    LAG(STOP) OVER(PARTITION BY PATIENT ORDER BY START) AS prev_date
FROM encounters 
),
readmission AS (
	SELECT
		patient_Id,
        TIMESTAMPDIFF(DAY, prev_date, START) AS days_diff
FROM ordered_encounter
)
SELECT
	COUNT(DISTINCT patient_Id) AS patients_readmitted_30_days
FROM readmission
WHERE days_diff BETWEEN 1 AND 30;

-- Which patients had the most readmissions?
WITH pre_date AS(
SELECT
	PATIENT,
    START,
    LAG(STOP) OVER(PARTITION BY PATIENT ORDER BY START) AS prev_date
FROM encounters
),
time_diff AS(
	SELECT
		PATIENT,
        TIMESTAMPDIFF(DAY, prev_date, START) AS days_diff
FROM pre_date
)
SELECT
	PATIENT,
	COUNT(PATIENT) AS patient_readmission
FROM time_diff
WHERE days_diff BETWEEN 1 AND 30
GROUP BY PATIENT
ORDER BY patient_readmission DESC;

	
        


