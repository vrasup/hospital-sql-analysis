# 🏥 Hospital SQL Analytics Project

## Overview
This project is a SQL-based analysis of hospital encounter data to uncover insights related to patient visits, procedures, costs, and readmission patterns.

The goal of this analysis is to explore healthcare operations using structured SQL queries and extract meaningful insights from raw clinical data.

---

## Project Objectives

This project is divided into three main objectives:

---

## Objective 1: Encounters Analysis

In this section, I analyzed hospital encounters to understand patient visit trends and encounter distribution.

### Key Questions Answered:
- How many total encounters occurred each year?
- What is the distribution of encounter types (ambulatory, outpatient, emergency, etc.)?
- What percentage of encounters lasted more than 24 hours vs under 24 hours?

---

## Objective 2: Cost & Procedure Analysis

In this section, I explored procedure and financial data to understand cost distribution and payer impact.

### Key Questions Answered:
- How many encounters had zero payer coverage?
- What are the top 10 most frequent procedures and their average cost?
- Which procedures have the highest average cost?
- What is the average claim cost per payer?

---

## Objective 3: Patient Behavior & Readmissions

In this section, I analyzed patient-level behavior and readmission patterns using window functions and time-based analysis.

### Key Questions Answered:
- How many unique patients were admitted each quarter?
- How many patients were readmitted within 30 days?
- Which patients had the highest number of readmissions?

---

## Tools & SQL Concepts Used

- SQL (MySQL / PostgreSQL compatible)
- Aggregations (COUNT, SUM, AVG)
- GROUP BY & HAVING
- CASE WHEN logic
- Window Functions (LAG)
- Common Table Expressions (CTEs)
- Date functions (YEAR, QUARTER, TIMESTAMPDIFF)

---

## Key Insights

- Encounter volume varies significantly across years and encounter types.
- A large proportion of encounters are short-duration visits (under 24 hours).
- Certain procedures dominate in frequency, while others are significantly more expensive.
- Patient readmission patterns highlight opportunities for improving care efficiency.
- Payer coverage varies widely, impacting total claim costs.

---

## Sample Results

### Encounters Over vs Under 24 Hours
![Over & Under 24 Hours](results/percent_encounter_over_under_24.png)

### Unique Patients per Quarter
![Patients per Quarter](results/unique_patients_quarter.png)

---

## What This Project Demonstrates

This project demonstrates how SQL can be used in healthcare analytics to:
- Track patient activity over time
- Analyze cost distribution across medical services
- Identify operational inefficiencies
- Study readmission patterns for better healthcare outcomes

---

## Skills Demonstrated

- Advanced SQL querying
- Data aggregation and segmentation
- Time-based analysis
- Healthcare data interpretation
- Analytical problem solving
- Business insight generation

---

## Status
✔ Completed

---

## Credits
This project was completed as part of the Maven Analytics guided SQL learning track. Special thanks to Maven Analytics for providing a well-structured and practical hands-on project..

---

## Learning Outcome
This project strengthened my ability to work with real-world healthcare data and improved my SQL skills in analytical querying, time-based analysis, and patient behavior modeling.
