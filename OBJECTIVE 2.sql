-- How many encounters had zero payer coverage, and what percentage of total encounters does this represent?

SELECT 
	SUM(CASE WHEN PAYER_COVERAGE = 0 THEN 1 ELSE 0 END) AS total_zero_payer_coverage,
	ROUND(SUM(CASE WHEN PAYER_COVERAGE = 0 THEN 1 ELSE 0 END) / COUNT(*) *100.0 ,1) AS payer_percentage_coverage
FROM encounters;

-- What are the top 10 most frequent procedures performed and the average base cost for each?
SELECT 
	CODE,
	DESCRIPTION,
    COUNT(*) AS frequency,
    ROUND(AVG(BASE_COST),1) AS average_base_cost
FROM procedures
GROUP BY CODE,DESCRIPTION
ORDER BY frequency DESC
LIMIT 10;

-- What are the top 10 procedures with the highest average base cost and the number of times they were performed?
SELECT
	CODE,
	DESCRIPTION,
    ROUND(AVG(BASE_COST),1) AS average_base_cost,
    COUNT(*) AS no_of_times
FROM procedures
GROUP BY CODE, DESCRIPTION
ORDER BY average_base_cost DESC
LIMIT 10;

-- What is the average total claim cost for encounters, broken down by payer?
SELECT 
	p.NAME,
    ROUND(AVG(e.TOTAL_CLAIM_COST),1) AS avg_total_claim
FROM encounters e
JOIN payers p
	ON p.Id = e.PAYER
GROUP BY p.NAME
ORDER BY avg_total_claim DESC;
	