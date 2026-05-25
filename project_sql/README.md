# Introduction
📊 Dive into the data job market! Focusing on data analyst roles, this project explores 💰 top-paying jobs, 🔥 in-demand skills, and 📈 where high demand meets high salary in data analytics.

🔍 SQL queries? Check them out here:[project_sql folder](/project_sql/)
# Background
This project was created to better understand the data analyst job market by identifying the most in-demand and highest-paying skills, helping job seekers find better career opportunities more easily

Data hails from my [sql course](/csv_files/) It's packed with insights on job titles, salaries, locations, and essential skills.
### The questions I wanted to answer through my SQL queries were:
1) What are the top-paying data analyst jobs?
2) What skills are required for these top-paying jobs?
3) What skills are most in demand for data analysts?
4) Which skills are associated with higher salaries?
5) What are the most optimal skills to learn?
# Tools I Used
For my analysis of the data analyst job market, I used a few main tools

- SQL: To query the data and find useful insights
- PostgreSQL: To store and manage the job posting database
- Visual Studio Code: To write and run my SQL queries
- Git and GitHub: To track my work and share my project
# The Analysis
Each query for this project aimed at investigating specific aspects of the data analyst job market. Here’s how I approached each question:

**1.Top Paying Data Analyst Jobs**

To identify the highest-paying roles, I filtered data analyst positions by average yearly salary and location, focusing on remote jobs. This query highlights the high paying opportunities in the field.

```sql
SELECT	
	job_id,
	job_title,
	job_location,
	job_schedule_type,
	salary_year_avg,
	job_posted_date,
    name AS company_name
FROM
    job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
    job_title_short = 'Data Analyst' AND 
    job_location = 'Anywhere' AND 
    salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 10;
```
Here's the breakdown of the top data analyst jobs in 2023:
* **Wide Salary Range:** Top 10 paying data analyst roles span from $184,000 to $650,000, indicating significant salary potential in the field.
* **Diverse Employers:** Companies like SmartAsset, Meta, and AT&T are among those offering high salaries, showing a broad interest across different industries.
* **Job Title Variety:** There's a high diversity in job titles, from Data Analyst to Director of Analytics, reflecting varied roles and specializations within data analytics.

![top paying roles](../assets/1_top_paying_roles.png)
Bar graph visualizing the salary for the top 10 salaries for data analysts; ChatGPT generated this graph from my SQL query results.

**2. Skills for Top Paying Job**

To understand what skills are required for the top-paying jobs, I joined the job postings with the skills data, providing insights into what employers value for high-compensation roles.

```sql
with top_paying_jobs AS (
    SELECT
    job_id,
    job_title,
    name AS company_name,
    salary_year_avg

    
FROM
    job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
    job_title_short = 'Data Analyst' AND
    job_location = 'Anywhere' AND
    salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 10
)
SELECT 
top_paying_jobs.*,
skills
from top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
    salary_year_avg DESC;
```
Here's the breakdown of the most demanded skills for the top 10 highest paying data analyst jobs in 2023:
1. Most Requested Skill:
   - sql appeared 8 times, making it the most demanded skill.

2. Highest Paying Skill:
   - jupyter had the highest average salary at approximately $255830.

3. Core Technical Skills:
   - SQL, Python, Tableau, and Excel appeared frequently across postings.
   - Cloud and big data tools such as Azure and Databricks were linked with higher salaries.

4. Market Trend:
   - Employers increasingly value analysts who combine data analysis with cloud/data engineering skills.

5. Career Recommendation:
   - Focus on SQL + Python + BI tools (Power BI/Tableau).
   - Learning cloud platforms can significantly improve salary potential.

![top skills chart](../assets/top_skills_chart.png)
Bar graph visualizing the count of skills for the top 10 paying jobs for data analysts; ChatGPT generated this graph from my SQL query results.

**3. In-Demand Skills for Data Analysts**

This query helped identify the skills most frequently requested in job postings, directing focus to areas with high demand.
```sql
SELECT 
    skills,
    count(skills_job_dim.job_id) AS demand_count
from job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst'
GROUP BY
    skills
ORDER BY
    demand_count DESC
limit 5;
```
Here's the breakdown of the most demanded skills for data analysts in 2023

- **SQL** and **Excel** remain fundamental, emphasizing the need for strong foundational skills in data processing and spreadsheet manipulation.
- **Programming** and **Visualization** Tools like **Python**, **Tableau**, and **Power BI** are essential, pointing towards the increasing importance of technical skills in data storytelling and decision support.

| **Skills** | **Demand Count** | 
|----------|----------|
| SQL     | 729  |
| Excel   | 4611  | 
|Python   | 4330 |
|Tableau  | 3745|
| Power BI| 2609

Table of the demand for the top 5 skills in data analyst job postings.

**4. Skills Based on Salary**

Exploring the average salaries associated with different skills revealed which skills are the highest paying.
```sql
SELECT 
    skills,
    round(avg (salary_year_avg),0)  AS avg_salary
from job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst'
AND
    salary_year_avg IS NOT NULL
    AND job_work_from_home = TRUE
GROUP BY
    skills
ORDER BY
    avg_salary DESC
limit 25;
```

- High Demand for Big Data & ML Skills: Top salaries are commanded by analysts skilled in big data technologies (PySpark, Couchbase), machine learning tools (DataRobot, Jupyter), and Python libraries (Pandas, NumPy), reflecting the industry's high valuation of data processing and predictive modeling capabilities.
- Software Development & Deployment Proficiency: Knowledge in development and deployment tools (GitLab, Kubernetes, Airflow) indicates a lucrative crossover between data analysis and engineering, with a premium on skills that facilitate automation and efficient data pipeline management.
- Cloud Computing Expertise: Familiarity with cloud and data engineering tools (Elasticsearch, Databricks, GCP) underscores the growing importance of cloud-based analytics environments, suggesting that cloud proficiency significantly boosts earning potential in data analytics.

| Skills        | Average Salary ($) |
|----------------|-------------------|
| pyspark        | 208,172           |
| bitbucket      | 189,155           |
| couchbase      | 160,515           |
| watson         | 160,515           |
| datarobot      | 155,486           |
| gitlab         | 154,500           |
| swift          | 153,750           |
| jupyter        | 152,777           |
| pandas         | 151,821           |
| elasticsearch  | 145,000           |

Table of the average salary for the top 10 paying skills for data analysts.

**5. Most Optimal Skills to Learn**

Combining insights from demand and salary data, this query aimed to pinpoint skills that are both in high demand and have high salaries, offering a strategic focus for skill development.

```sql
with skills_demand AS (
    SELECT
    skills_job_dim.skill_id, 
    skills_dim.skills,
    count(skills_job_dim.job_id) AS demand_count
from job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst'
AND salary_year_avg IS NOT NULL
AND job_work_from_home = TRUE
GROUP BY
    skills_job_dim.skill_id,
    skills_dim.skills
), average_salary as (
    SELECT
    skills_job_dim.skill_id,
    round(avg (salary_year_avg),0)  AS avg_salary
from job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst'
AND
    salary_year_avg IS NOT NULL
    AND job_work_from_home = TRUE
GROUP BY
    skills_job_dim.skill_id
)
SELECT
    skills_demand.skill_id,
    skills_demand.skills,
    demand_count,
    avg_salary
from
    skills_demand
INNER join average_salary on skills_demand.skill_id = average_salary.skill_id
where demand_count > 10
ORDER BY
    demand_count DESC,
    avg_salary DESC;
```

Here's a breakdown of the most optimal skills for Data Analysts in 2023:

- **Programming Languages:** Python and R emerged as highly valuable skills for Data Analysts, combining strong market demand with high average salaries. Their popularity highlights the importance of programming and statistical analysis in modern data-driven roles.
- **Cloud and Big Data Technologies:** Skills such as Snowflake, Azure, AWS, and BigQuery showed strong demand and competitive salaries, reflecting the increasing reliance on cloud computing and large-scale data processing in the analytics industry.
- **Business Intelligence & Visualization Tools:** Tableau and Looker demonstrated significant demand and solid salary potential, emphasizing the importance of transforming complex datasets into clear visual insights for business decision-making.
- **Database Technologies:** Traditional and NoSQL database skills, including Oracle, SQL Server, and NoSQL, remained highly relevant due to their essential role in data storage, management, and retrieval across organizations.

# What I Learned

Throughout this project, I improved my SQL skills and built a stronger understanding of working with data:

**🧩 SQL Queries:** Learned how to write more advanced queries and combine data from multiple tables.

**📊 Data Analysis:** Used GROUP BY and functions like COUNT() and AVG() to summarize data.

**💡 Problem Solving:** Practiced turning real questions into SQL queries to get useful insights from data.

# Conclusions

From the analysis, several general insights emerged:

**1) Top-Paying Data Analyst Jobs:** The highest-paying jobs for data analysts that allow remote work offer a wide range of salaries, the highest at $650,000!

**2) Skills for Top-Paying Jobs:** High-paying data analyst jobs require advanced proficiency in SQL, suggesting it’s a critical skill for earning a top salary.

**3) Most In-Demand Skills:** SQL is also the most demanded skill in the data analyst job market, thus making it essential for job seekers.

**4) Skills with Higher Salaries:** Specialized skills, such as SVN and Solidity, are associated with the highest average salaries, indicating a premium on niche expertise.

**5) Optimal Skills for Job Market Value:** SQL leads in demand and offers for a high average salary, positioning it as one of the most optimal skills for data analysts to learn to maximize their market value.

# Final thought

This project helped me improve my SQL skills and understand more about the data analyst job market. It showed which skills are in high demand and which ones are linked to higher salaries.

Overall, it helped me see what areas I should focus on while improving my skills and preparing for data-related roles. It also made it clear that learning and practice are important to stay relevant in this field.