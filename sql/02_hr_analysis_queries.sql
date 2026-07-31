/* =========================================================
   HR ANALYTICS PROJECT
   DATABASE: hr_analytics
   TABLE: employees
   ========================================================= */

USE hr_analytics;


/* =========================================================
   1. VERIFY IMPORT
   ========================================================= */

SELECT COUNT(*) AS total_rows
FROM employees;


SELECT *
FROM employees
LIMIT 5;


/* =========================================================
   2. CHECK TABLE COLUMNS
   ========================================================= */

DESCRIBE employees;


/* =========================================================
   3. MAIN HR KPI SUMMARY
   ========================================================= */

SELECT
    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    SUM(
        CASE
            WHEN Attrition = 'No' THEN 1
            ELSE 0
        END
    ) AS active_employees,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees;


/* =========================================================
   4. AVERAGE EMPLOYEE METRICS
   ========================================================= */

SELECT
    ROUND(AVG(CAST(Age AS DECIMAL(10,2))), 2) AS average_age,

    ROUND(
        AVG(CAST(MonthlyIncome_USD AS DECIMAL(10,2))),
        2
    ) AS average_monthly_income,

    ROUND(
        AVG(CAST(YearsAtCompany AS DECIMAL(10,2))),
        2
    ) AS average_years_at_company,

    ROUND(
        AVG(CAST(JobSatisfaction AS DECIMAL(10,2))),
        2
    ) AS average_job_satisfaction,

    ROUND(
        AVG(CAST(WorkLifeBalance AS DECIMAL(10,2))),
        2
    ) AS average_work_life_balance

FROM employees;


/* =========================================================
   5. DEPARTMENT-WISE ATTRITION
   ========================================================= */

SELECT
    Department,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY Department

ORDER BY attrition_rate DESC;


/* =========================================================
   6. JOB-ROLE-WISE ATTRITION
   ========================================================= */

SELECT
    JobRole,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY JobRole

ORDER BY attrition_rate DESC;


/* =========================================================
   7. OVERTIME AND ATTRITION
   ========================================================= */

SELECT
    OverTime,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY OverTime

ORDER BY attrition_rate DESC;


/* =========================================================
   8. SALARY-BAND-WISE ATTRITION
   ========================================================= */

SELECT
    SalaryBand,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        AVG(CAST(MonthlyIncome_USD AS DECIMAL(10,2))),
        2
    ) AS average_monthly_income,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY SalaryBand

ORDER BY attrition_rate DESC;


/* =========================================================
   9. JOB-SATISFACTION-WISE ATTRITION
   ========================================================= */

SELECT
    JobSatisfactionLabel,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY JobSatisfactionLabel

ORDER BY attrition_rate DESC;


/* =========================================================
   10. WORK-LIFE-BALANCE-WISE ATTRITION
   ========================================================= */

SELECT
    WorkLifeBalanceLabel,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY WorkLifeBalanceLabel

ORDER BY attrition_rate DESC;


/* =========================================================
   11. ENVIRONMENT-SATISFACTION-WISE ATTRITION
   ========================================================= */

SELECT
    EnvironmentSatisfactionLabel,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY EnvironmentSatisfactionLabel

ORDER BY attrition_rate DESC;


/* =========================================================
   12. AGE-GROUP-WISE ATTRITION
   ========================================================= */

SELECT
    AgeGroup,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY AgeGroup

ORDER BY attrition_rate DESC;


/* =========================================================
   13. TENURE-GROUP-WISE ATTRITION
   ========================================================= */

SELECT
    TenureGroup,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY TenureGroup

ORDER BY attrition_rate DESC;


/* =========================================================
   14. LOCATION-WISE ATTRITION
   ========================================================= */

SELECT
    Location,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY Location

ORDER BY attrition_rate DESC;


/* =========================================================
   15. RECRUITMENT-SOURCE-WISE ATTRITION
   ========================================================= */

SELECT
    RecruitmentSource,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY RecruitmentSource

ORDER BY attrition_rate DESC;


/* =========================================================
   16. PROMOTION AND ATTRITION
   ========================================================= */

SELECT
    PromotionLast3Years,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY PromotionLast3Years

ORDER BY attrition_rate DESC;


/* =========================================================
   17. YEARS-SINCE-LAST-PROMOTION ANALYSIS
   ========================================================= */

SELECT
    YearsSinceLastPromotion,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY YearsSinceLastPromotion

ORDER BY
    CAST(YearsSinceLastPromotion AS UNSIGNED);


/* =========================================================
   18. ATTRITION REASONS
   ========================================================= */

SELECT
    AttritionReason,

    COUNT(DISTINCT EmployeeID) AS employees_left,

    ROUND(
        COUNT(DISTINCT EmployeeID) * 100.0
        /
        NULLIF(
            (
                SELECT COUNT(DISTINCT EmployeeID)
                FROM employees
                WHERE Attrition = 'Yes'
            ),
            0
        ),
        2
    ) AS percentage_of_total_attrition

FROM employees

WHERE Attrition = 'Yes'

GROUP BY AttritionReason

ORDER BY employees_left DESC;


/* =========================================================
   19. GENDER-WISE ATTRITION
   ========================================================= */

SELECT
    Gender,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY Gender

ORDER BY attrition_rate DESC;


/* =========================================================
   20. WORK-MODE-WISE ATTRITION
   ========================================================= */

SELECT
    WorkMode,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY WorkMode

ORDER BY attrition_rate DESC;


/* =========================================================
   21. BUSINESS-TRAVEL-WISE ATTRITION
   ========================================================= */

SELECT
    BusinessTravel,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY BusinessTravel

ORDER BY attrition_rate DESC;


/* =========================================================
   22. MANAGER-RATING-WISE ATTRITION
   ========================================================= */

SELECT
    ManagerRating,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY ManagerRating

ORDER BY
    CAST(ManagerRating AS UNSIGNED);


/* =========================================================
   23. PERFORMANCE-RATING-WISE ATTRITION
   ========================================================= */

SELECT
    PerformanceRating,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY PerformanceRating

ORDER BY
    CAST(PerformanceRating AS UNSIGNED);


/* =========================================================
   24. DISTANCE-FROM-HOME GROUPS
   ========================================================= */

SELECT
    CASE
        WHEN CAST(DistanceFromHome_KM AS UNSIGNED) <= 5
            THEN '0-5 KM'

        WHEN CAST(DistanceFromHome_KM AS UNSIGNED) <= 15
            THEN '6-15 KM'

        WHEN CAST(DistanceFromHome_KM AS UNSIGNED) <= 25
            THEN '16-25 KM'

        ELSE 'More than 25 KM'
    END AS distance_group,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY distance_group

ORDER BY attrition_rate DESC;


/* =========================================================
   25. ABSENCE-DAYS AND ATTRITION
   ========================================================= */

SELECT
    CASE
        WHEN CAST(AbsenceDaysLastYear AS UNSIGNED) <= 5
            THEN '0-5 Days'

        WHEN CAST(AbsenceDaysLastYear AS UNSIGNED) <= 10
            THEN '6-10 Days'

        WHEN CAST(AbsenceDaysLastYear AS UNSIGNED) <= 15
            THEN '11-15 Days'

        ELSE 'More than 15 Days'
    END AS absence_group,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY absence_group

ORDER BY attrition_rate DESC;


/* =========================================================
   26. EMPLOYEES WITH POTENTIAL RETENTION-RISK INDICATORS
   ========================================================= */

SELECT
    EmployeeID,
    Department,
    JobRole,
    Location,
    MonthlyIncome_USD,
    OverTime,
    JobSatisfaction,
    WorkLifeBalance,
    EnvironmentSatisfaction,
    ManagerRating,
    YearsAtCompany,
    YearsSinceLastPromotion,
    AbsenceDaysLastYear,
    Attrition

FROM employees

WHERE OverTime = 'Yes'

  AND CAST(JobSatisfaction AS UNSIGNED) <= 2

  AND CAST(WorkLifeBalance AS UNSIGNED) <= 2

ORDER BY
    CAST(JobSatisfaction AS UNSIGNED),
    CAST(WorkLifeBalance AS UNSIGNED),
    CAST(MonthlyIncome_USD AS DECIMAL(10,2));


/* =========================================================
   27. COUNT OF EMPLOYEES WITH RISK INDICATORS
   ========================================================= */

SELECT
    COUNT(DISTINCT EmployeeID) AS employees_with_risk_indicators

FROM employees

WHERE OverTime = 'Yes'

  AND CAST(JobSatisfaction AS UNSIGNED) <= 2

  AND CAST(WorkLifeBalance AS UNSIGNED) <= 2;


/* =========================================================
   28. TOP FIVE JOB ROLES BY ATTRITION RATE
   ========================================================= */

SELECT
    JobRole,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY JobRole

HAVING COUNT(DISTINCT EmployeeID) >= 5

ORDER BY attrition_rate DESC

LIMIT 5;


/* =========================================================
   29. DEPARTMENT SALARY AND ATTRITION COMPARISON
   ========================================================= */

SELECT
    Department,

    COUNT(DISTINCT EmployeeID) AS total_employees,

    ROUND(
        AVG(CAST(MonthlyIncome_USD AS DECIMAL(10,2))),
        2
    ) AS average_monthly_income,

    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,

    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0
        / NULLIF(COUNT(DISTINCT EmployeeID), 0),
        2
    ) AS attrition_rate

FROM employees

GROUP BY Department

ORDER BY attrition_rate DESC;


/* =========================================================
   30. EMPLOYEE COUNT BY DEPARTMENT AND GENDER
   ========================================================= */

SELECT
    Department,
    Gender,
    COUNT(DISTINCT EmployeeID) AS total_employees

FROM employees

GROUP BY
    Department,
    Gender

ORDER BY
    Department,
    Gender;


/* =========================================================
   31. FINAL DATA-QUALITY CHECK
   ========================================================= */

SELECT
    COUNT(*) AS total_rows,

    COUNT(DISTINCT EmployeeID) AS unique_employee_ids,

    SUM(
        CASE
            WHEN EmployeeID IS NULL OR EmployeeID = ''
            THEN 1
            ELSE 0
        END
    ) AS missing_employee_ids,

    SUM(
        CASE
            WHEN Department IS NULL OR Department = ''
            THEN 1
            ELSE 0
        END
    ) AS missing_departments,

    SUM(
        CASE
            WHEN Attrition IS NULL OR Attrition = ''
            THEN 1
            ELSE 0
        END
    ) AS missing_attrition_values

FROM employees;