USE employees;

SELECT *
FROM employees;

-- 1. Find the current department of each employee  

SELECT
    e.emp_no,
    e.first_name,
    e.last_name,
    d.dept_name
FROM employees e
JOIN dept_emp de 
	ON e.emp_no = de.emp_no
JOIN departments d 
	ON de.dept_no = d.dept_no
WHERE de.to_date = '9999-01-01'
ORDER BY e.emp_no;

-- 2. Top 5 Highest-Paid Employees by Department and Gender 

WITH Total_Salary AS
(
    SELECT
        e.emp_no,
        e.gender,
        d.dept_no,
        d.dept_name,
        SUM(s.salary) AS Total_salary
    FROM employees e
    JOIN dept_emp de
        ON e.emp_no = de.emp_no
    JOIN departments d
        ON de.dept_no = d.dept_no
    JOIN salaries s
        ON e.emp_no = s.emp_no
    GROUP BY
        e.emp_no,
        e.gender,
        d.dept_no,
        d.dept_name
),
Ranked_Employees AS
(
    SELECT
       *,
        AVG(Total_salary) OVER(
            PARTITION BY gender, dept_no
        ) AS Average_Salary,
        RANK() OVER(
            PARTITION BY gender, dept_no
            ORDER BY Total_salary DESC
        ) AS rank_amount
    FROM Total_Salary
)
SELECT *
FROM Ranked_Employees
WHERE rank_amount <= 5
ORDER BY gender, dept_no, rank_amount;

-- 3. Find departments with average salary above 70,000

SELECT
    d.dept_no,
    d.dept_name,
    AVG(s.salary) AS Average_Salary
FROM departments d
JOIN dept_emp de
    ON d.dept_no = de.dept_no
JOIN employees e
    ON e.emp_no = de.emp_no
JOIN salaries s
    ON s.emp_no = e.emp_no
GROUP BY
    d.dept_no,
    d.dept_name
HAVING AVG(s.salary) > 70000
ORDER BY Average_Salary DESC;

-- 4. Find the most common job title for each department

WITH Department_Titles AS
(
    SELECT 
        d.dept_no,
        d.dept_name,
        t.title,
        COUNT(DISTINCT de.emp_no) AS Total_Employees
    FROM departments d
    JOIN dept_emp de
        ON d.dept_no = de.dept_no
    JOIN titles t
        ON de.emp_no = t.emp_no
    GROUP BY
        d.dept_no,
        d.dept_name,
        t.title
),
RANK_Title AS
(
    SELECT
        *,
        RANK() OVER(
            PARTITION BY dept_no
            ORDER BY Total_Employees DESC
        ) AS Rank_Title
    FROM Department_Titles
)
SELECT *
FROM RANK_Title
WHERE Rank_Title = 1;

-- 5. Find employees who have changed departments at least once

SELECT
    e.emp_no,
    e.first_name,
    e.last_name
FROM employees e
WHERE e.emp_no IN
(
    SELECT emp_no
    FROM dept_emp
    GROUP BY emp_no
    HAVING COUNT(*) > 1
);

-- 6. Calculate salary growth percentage for each employee

WITH First_Salary AS
(
    SELECT
        emp_no,
        salary AS First_Salary,
        ROW_NUMBER() OVER(
            PARTITION BY emp_no
            ORDER BY from_date ASC
        ) AS row_num
    FROM salaries
),
Current_Salary AS
(
    SELECT
        emp_no,
        salary AS Current_Salary
    FROM salaries
    WHERE to_date = '9999-01-01'
)
SELECT
    e.emp_no,
    e.first_name,
    e.last_name,
    f.First_Salary,
    c.Current_Salary,
    ROUND(
        ((c.Current_Salary - f.First_Salary)
        / f.First_Salary) * 100,
        2
    ) AS Salary_Growth_Percentage
FROM employees e
JOIN First_Salary f
    ON f.emp_no = e.emp_no
JOIN Current_Salary c
    ON c.emp_no = e.emp_no
WHERE f.row_num= 1
ORDER BY Salary_Growth_Percentage DESC;

-- 7. Find departments with the most gender diversity

SELECT
    d.dept_name,
    COUNT(CASE WHEN e.gender = 'M' THEN 1 END) AS male_count,
    COUNT(CASE WHEN e.gender = 'F' THEN 1 END) AS female_count
FROM departments d
JOIN dept_emp de
    ON d.dept_no = de.dept_no
JOIN employees e
    ON de.emp_no = e.emp_no
WHERE de.to_date = '9999-01-01'
GROUP BY d.dept_no, d.dept_name
ORDER BY d.dept_no;
	
-- 8. Find each department manager’s average managed salary

SELECT
    e.emp_no,
    e.first_name,
    e.last_name,
    dm.dept_no,
    AVG(s.salary) AS average_salary
FROM employees e
JOIN dept_manager dm
    ON e.emp_no = dm.emp_no
JOIN salaries s
    ON e.emp_no = s.emp_no
WHERE dm.to_date = '9999-01-01'
    AND s.to_date = '9999-01-01'
GROUP BY
    e.emp_no,
    e.first_name,
    e.last_name,
    dm.dept_no;

-- 9. Create a view of current employees with salary information, then create a stored procedure to generate department-level summaries.#

DELIMITER $$

CREATE PROCEDURE Department_Level_Summary
(
    IN p_dept_no CHAR(4)
)
BEGIN 
    SELECT
        d.dept_no,
        d.dept_name,
        COUNT(DISTINCT e.emp_no) AS Total_Employees,
        ROUND(AVG(s.salary), 2) AS Average_Salary,
        MAX(s.salary) AS Highest_Salary,
        MIN(s.salary) AS Lowest_Salary
    FROM departments d
    JOIN dept_emp de
        ON d.dept_no = de.dept_no
    JOIN employees e 
        ON de.emp_no = e.emp_no
    JOIN salaries s 
        ON e.emp_no = s.emp_no
    WHERE de.to_date = '9999-01-01'
        AND s.to_date = '9999-01-01'
        AND d.dept_no = p_dept_no
    GROUP BY 
        d.dept_no,
        d.dept_name;
END$$
DELIMITER ;

CALL Department_Level_Summary('d009');





