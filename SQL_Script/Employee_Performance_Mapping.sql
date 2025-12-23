USE Employee_Performance_Mapping;

# To retrieve the EMP_ID, FIRST_NAME, LAST_NAME, GENDER, and DEPARTMENT for each employee:

SELECT Emp_id, First_name, Last_name, Gender, Dept
FROM Emp_record_table;

# Employee Performance Filtering by Ratings

# 1. For ratings less than two:

SELECT EMP_ID, First_Name, Last_Name, Gender, Dept, Emp_rating
FROM Emp_record_table
HAVING Emp_rating < 2;

# 2. For ratings greater than four:

SELECT EMP_ID, First_Name, Last_Name, Gender, Dept, Emp_rating
FROM Emp_record_table
HAVING Emp_rating > 4;

# 3. For ratings between two and four:

SELECT EMP_ID, First_Name, Last_Name, Gender, Dept, Emp_rating
FROM Emp_record_table
HAVING Emp_rating BETWEEN 2 AND 4;

# Concatenation of Employee Names in Finance Department

SELECT CONCAT(First_Name,' ',Last_Name) Name
FROM emp_record_table
WHERE Dept = 'Finance';

# Identifying Managers and their Reporter Counts

SELECT DISTINCT ERT.Manager_id, CONCAT(ER.First_Name,' ',ER.Last_Name) Manager_Name
FROM Emp_record_table ERT
JOIN Emp_record_table AS ER ON ERT.Manager_ID = ER.Emp_id;
 
SELECT COUNT(DISTINCT ERT.Manager_id) Manager_Counts
FROM Emp_record_table ERT
JOIN Emp_record_table AS ER ON ERT.Manager_ID = ER.Emp_id;
   
# Listing Employees in Healthcare and Finance Departments

SELECT * FROM emp_record_table
WHERE Dept = 'Healthcare'
UNION
SELECT * FROM emp_record_table
WHERE Dept = 'Finance';

# Employee Details Grouped by Department and Ratings

SELECT EMP_ID, First_Name, Last_Name, Role, Dept, EMP_Rating,
MAX(Emp_Rating) OVER (PARTITION BY Dept ORDER BY Emp_Rating DESC) MAX_EMP_Rating
FROM emp_record_table
ORDER BY Dept;
  
# Minimum and Maximum Salary by Role

SELECT Role, MAX(Salary) Max_Salary ,
MIN(Salary) Min_Salary
FROM emp_record_table
GROUP BY Role;
  
# Ranking Employees by Experience

SELECT emp_id,first_name,last_name,exp,
Dense_Rank() OVER(PARTITION BY Ranking ORDER BY EXP desc) RANKING_NEW
FROM(
SELECT Emp_id, First_Name, Last_Name, EXP, Rank() OVER() Ranking
FROM emp_record_table
order by exp desc) T;
  
# View of Employees Earning Above 6,000

CREATE VIEW EMP_SAL_6K AS
SELECT Emp_id, First_name, Last_name, Country, Salary
FROM Emp_record_table
WHERE Salary > 6000;

SELECT * FROM EMP_SAL_6K;
  
# Finding Employees with More Than Ten Years' Experience

SELECT EMP_ID, First_Name, Last_Name, Gender, Role, Dept, Exp
FROM(
SELECT EMP_ID, First_Name, Last_Name, Gender, Role, Dept, Exp
FROM emp_record_table) Nested_Table
WHERE Exp > 10;

# Stored Procedure for Employees with More Than Three Years' Experience

Delimiter &&
CREATE PROCEDURE EMP_Exp_3YRS ()
BEGIN
Select * from emp_record_table
WHERE exp > 3;
END&&

CALL Emp_Exp_3Yrs;

# Stored Function to Validate Data Science Team Job Profiles
# To verify if the job profile assigned to each employee matches the organisational standard, based on years of experience:

Delimiter&&
CREATE PROCEDURE Employee_Standard_check ()
BEGIN
SELECT EMP_ID, First_Name, Last_Name, Role, Exp,
(Case WHEN Exp < 2 AND ROLE = 'JUNIOR DATA SCIENTIST'
      THEN 'Met' ELSE
				CASE WHEN Exp BETWEEN 2 AND 5 AND ROLE = 'ASSOCIATE DATA SCIENTIST'
					 THEN 'Met' ELSE
							CASE WHEN Exp BETWEEN 5 AND 10 AND ROLE = 'SENIOR DATA SCIENTIST'
								 THEN 'Met'	ELSE
										CASE WHEN Exp BETWEEN 10 AND 12 AND ROLE = 'LEAD DATA SCIENTIST'
											 THEN 'Met'	ELSE
													CASE WHEN Exp BETWEEN 12 AND 16 AND ROLE = 'MANAGER'
														 THEN 'Met'	ELSE 'Not Met'
													END
										 END
							 END
				 END
END) Standard_Check
FROM Data_Science_team
ORDER BY EXP DESC;
END&&

CALL Employee_Standard_Check;

# Indexing for Efficient Query Performance

CREATE INDEX I_EMP_FIRSTNAME ON Emp_record_table(FIRST_NAME(100));

SELECT * FROM Emp_record_table
USE INDEX (I_EMP_FIRST_NAME)
WHERE First_Name = 'Eric';

# Bonus Calculation Based on Ratings and Salary

SELECT First_Name, Last_Name, Role, Dept, Exp, Salary, Emp_Rating,
((Salary * 5/100) * Emp_Rating) Bonus
FROM Emp_Record_Table;
  
# Average Salary Distribution by Continent and Country

SELECT Role, Country, Continent, AVG(Salary)
FROM Emp_record_table
GROUP BY Role, Country, Continent
ORDER BY role, AVG(Salary) DESC;



