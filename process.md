# Project Process

## 1. Project Overview

The purpose of this project was to analyse the StreamFlix database using SQL. The analysis looked at the users, subscription plans, shows, vieing activity and customer churn.

I used SQL to get information from the database, identify patterns and answer the 18 questions.

## 2. Tools Used

The following tools were used:

- **SQLite:** Used to query and analyse the database.
- **GitHub:** Used to store the project files and make the project publicly accessible.

## 3. Steps Followed

### Step 1: Setup the Database

I started by opening SQLite Online and running the `streamflix_setup.sql` file that was provided for the project.

This created the database tables and inserted the sample data needed for the analysis. 

### Step 2: Understanding the Database

Before writing the analysis queries, I explored the database to understand its structure and the information stored in each table.

I looked at the available tables, their columns and the relationships between the data. This helped me understand which tables were needed to answer each question.

### Step 3: Writing SQL Queries

I created an `analysis.sql` file to store all the queries used to answer the 18 project questions. I did this in my notepad since my VS Code is not yet setup on the device I am using.

The questions were completed in the order of the project sections:

- **Questions 1–4: SQL Foundations** – Used SELECT statements, filtering, NULL values and calculations.
- **Questions 5–8: Grouping and Aggregation** – Used GROUP BY, aggregate functions and HAVING to summarise data.
- **Questions 9–14: JOINs** – Combined information from different tables to analyse users, subscriptions, shows and viewing activity.
- **Questions 15–18: Deeper Analysis** – Used more advanced queries, including subqueries and data cleaning techniques.

### Step 4: Analysing the Results

After running the queries, I reviewed the output to identify useful patterns and findings.

### Step 5: Identifying Data Quality Issues

During the analysis, I identified inconsistent formatting in the country column (South Africa and south africa)

I used the `LOWER()` function to standardise the country names when grouping the results. This ensured that the same country was not counted separately because of differences in capitalisation.

### Step 6: Documenting the Findings

I used the results from the SQL queries to create `FINDINGS.md`.

This file summarises the main results, data quality issues, recommendations and limitations identified during the analysis.

### Step 7: Preparing the GitHub Repository

Finally, I organised the project files into one repository.

## 4. Challenges and Learning

I struggled to use JOINs to combine information. I also had to learn how to use aggregate functions such as SUM and AVG to summarise information.

Another challenge was dealing with inconsistent data formatting. This helped me understand why data quality is important.
