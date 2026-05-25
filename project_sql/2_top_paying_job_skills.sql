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


/*
 Key Insights from the 2023 Data Analyst Job Postings Dataset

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
*/
Here's the breakdown of the most demanded skills for the top 10 highest paying data analyst jobs in 2023: