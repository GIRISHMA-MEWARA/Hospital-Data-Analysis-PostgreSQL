CREATE TABLE HOSPITAL_DATA(
Hospital_Name VARCHAR(100),
Location VARCHAR(50),
Department VARCHAR(50),
Doctors_Count INT,
Patients_Count INT,
Admission_Date TEXT,
Discharge_Date TEXT,
Medical_Expenses DECIMAL(10,2)
);

SHOW DATESTYLE;

SET DATESTYLE = 'ISO, DMY';

ALTER TABLE HOSPITAL_DATA   --Changing admission and discharge date column from text datatype to date datatype
ALTER COLUMN Admission_Date
TYPE DATE USING TO_DATE(Admission_Date,'DD-MM-YYYY');

ALTER TABLE HOSPITAL_DATA
ALTER COLUMN Discharge_Date 
TYPE DATE USING TO_DATE(Discharge_Date,'DD-MM-YYYY');

SELECT * FROM HOSPITAL_DATA;

-- 1) Find the total number of patients across all hospitals.

SELECT SUM(Patients_Count)
AS Total_Patients
FROM HOSPITAL_DATA;

-- 2) Retrieve the average count of doctors available in each hospital.

SELECT Hospital_Name, AVG(Doctors_Count) 
AS Avg_Doctors_Count
FROM HOSPITAL_DATA
GROUP BY Hospital_Name;

-- 3) Find the top 3 hospital departments that have the highest number of patients.

SELECT Department, SUM(Patients_Count)
AS Total_Patients
FROM HOSPITAL_DATA
GROUP BY Department
ORDER BY Total_Patients DESC LIMIT 3;

-- 4) Identify the hospital that recorded the highest medical expenses.

SELECT Hospital_Name, MAX(Medical_Expenses)
AS Highest_Medical_Expenses
FROM HOSPITAL_DATA
GROUP BY Hospital_Name
ORDER BY Highest_Medical_Expenses DESC LIMIT 1;

-- 5) Calculate the average medical expenses per day for each hospital.

SELECT HOSPITAL_NAME, AVG(Medical_Expenses/NULLIF (Discharge_Date - Admission_Date, 0)) --NULLIF is used here because dis. and adm. date could be same so this prevent division by zero error.
AS Average_Medical_Expenses_Per_Day
FROM HOSPITAL_DATA
GROUP BY Hospital_Name;

-- 6) Find the patient with the longest stay by calculating the difference between Discharge Date and Admission Date.

 SELECT Hospital_Name, Location, Department, Admission_Date, Discharge_Date,
 (Discharge_Date - Admission_Date) AS Longest_Stay
 FROM HOSPITAL_DATA
 ORDER BY Longest_Stay DESC LIMIT 1;

 -- 7) Count the total number of patients treated in each city

 SELECT Location, SUM(Patients_Count) AS Total_Patients
 FROM HOSPITAL_DATA
 GROUP BY Location;

 -- 8) Calculate the average number of days patients spend in each department

 SELECT Department, AVG(Discharge_Date - Admission_Date) AS Avg_Days_Of_Patients
 FROM HOSPITAL_DATA
 GROUP BY Department;

 --9) Find the department with the least number of patients.

 SELECT Department, sum(Patients_Count) -- Department names are repeated so we use sum instead of min function for better results
 AS Least_Patients                      -- If department names appears only 1 time then we can use min function
 FROM HOSPITAL_DATA
 GROUP BY Department
 ORDER BY Least_Patients ASC LIMIT 1;

 --10) Group the data by month and calculate the total medical expenses for each month.

SELECT DATE_TRUNC('month', Admission_Date) AS Month, SUM(Medical_Expenses) AS Total_Expenses
FROM HOSPITAL_DATA
GROUP BY DATE_TRUNC('month', Admission_Date) 
ORDER BY Month;
 

 




