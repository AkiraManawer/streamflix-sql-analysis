# StreamFlix SQL Analysis

## Project Overview

This project uses SQL to analyse a streaming platform database called StreamFlix.

The aim of the project was to practise SQL skills and use data to answer business questions about users, subscription plans, shows and viewing activity.

The analysis includes basic queries, grouping and aggregation, and JOINs.

## Project Objectives

The main objectives were to:

- Analyse the number of users on different subscription plans.
- Investigate show ratings and viewing activity.
- Identify the most popular genres.
- Identify users with the highest viewing times.
- Analyse customer churn.

## Tools Used

- SQLite Online
- GitHub


## Key Findings

Some of the main findings from the analysis include:

- Drama was the most-watched genre.
- Premium users recorded the highest number of views.
- The three users with the highest viewing times were Thabo Nkosi (200 minutes), Naledi Khumalo (195 minutes) and Zinhle Ndlovu (190 minutes).
- The Standard subscription plan had the highest churn rate at **75%**.
- Inconsistent country-name formatting was identified and addressed using the `LOWER()` function.


## How to Run the Project

1. Open SQLite Online.
2. Open or paste the contents of `streamflix_setup.sql` into the SQL editor.
3. Run the setup script to create the database and insert the sample data.
4. Open `analysis.sql`.
5. Run the queries to view the results.

## What I Learned

Through this project, I gained practical experience with:

- Retrieving and filtering data using SELECT and WHERE.
- Working with NULL values.
- Grouping data using GROUP BY and filtering grouped results using HAVING.
- Combining tables using JOINs.
- Identifying data quality issues and improving consistency.
- Documenting SQL analysis and presenting findings.
