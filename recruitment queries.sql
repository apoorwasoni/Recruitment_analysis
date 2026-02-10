
Select * from recruitment_analysis_dataset_120_rows


--selected, rejected and on hold candidates
SELECT Interview_Status, COUNT(*) AS candidate_count
FROM recruitment_analysis_dataset_120_rows
GROUP BY Interview_Status;

--total applications and total hires
-- Total applications
SELECT COUNT(*) AS total_applications
FROM recruitment_analysis_dataset_120_rows;

-- Total hires
SELECT COUNT(*) AS total_hires
FROM recruitment_analysis_dataset_120_rows
WHERE Interview_Status = 'Selected';

--recruiter's performance
-- Total candidates per recruiter
SELECT Recruiter_Name, COUNT(*) AS total_candidates
FROM recruitment_analysis_dataset_120_rows
GROUP BY Recruiter_Name;

-- Total hires per recruiter
SELECT Recruiter_Name, COUNT(*) AS total_hires
FROM recruitment_analysis_dataset_120_rows
WHERE Interview_Status = 'Selected'
GROUP BY Recruiter_Name;

--Average time to fill
SELECT AVG(Time_to_Fill_Days) AS avg_time_to_fill
FROM recruitment_analysis_dataset_120_rows;

--monthly job applications
SELECT 
  MONTH(Application_Date) AS month,
  COUNT(*) AS applications
FROM recruitment_analysis_dataset_120_rows
GROUP BY MONTH(Application_Date)
ORDER BY month;

--source of hiring
SELECT 
    Source_of_Hire,
    COUNT(*) AS total_candidates,
    SUM(CASE 
        WHEN Interview_Status = 'Selected' THEN 1 
        ELSE 0 
    END) AS total_hires
FROM recruitment_analysis_dataset_120_rows
GROUP BY Source_of_Hire
ORDER BY total_hires DESC;
