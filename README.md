# HR Analytics and Employee Attrition Dashboard

An end-to-end HR Analytics project developed using **Python, MySQL, SQL, DAX, and Power BI** to analyse workforce trends, employee attrition patterns, and potential retention-risk indicators.

---
## Project Overview

The objective of this project is to analyse employee data and help HR teams understand:

- Overall employee attrition
- Department-wise and job-role-wise attrition
- The effect of overtime on employee retention
- The relationship between salary and attrition
- The effect of job satisfaction and work-life balance
- The most common reasons employees leave
- Employees showing potential retention-risk indicators

The project covers the complete data analytics workflow:

1. Data inspection and cleaning using Python and Pandas
2. Data transformation and feature creation
3. HR analysis using MySQL
4. KPI development using DAX
5. Interactive dashboard creation using Power BI
6. Business insights and HR recommendations

---
## Business Problem

Employee attrition can increase recruitment costs, reduce productivity, affect team stability, and result in the loss of experienced employees.

The HR team wants answers to the following questions:

- What is the overall employee attrition rate?
- Which departments have the highest attrition?
- Which job roles experience higher employee exits?
- Does overtime increase attrition?
- How do salary, job satisfaction, and work-life balance affect attrition?
- What are the main reasons employees leave?
- Which employees show multiple potential retention-risk indicators?

---

## Tools and Technologies

- Python
- Pandas
- Jupyter Notebook
- MySQL
- SQL
- Power BI
- DAX
- VS Code
- Git and GitHub

---
## Dataset Information

The dataset contains **500 synthetic employee records** and includes information such as:

- Employee ID
- Age
- Gender
- Department
- Job role
- Education field
- Location
- Work mode
- Business travel
- Recruitment source
- Date of joining
- Years at company
- Years in current role
- Years since last promotion
- Monthly income
- Salary band
- Distance from home
- Overtime status
- Job satisfaction
- Environment satisfaction
- Work-life balance
- Training history
- Performance rating
- Absence days
- Promotion history
- Manager rating
- Attrition status
- Attrition reason

Additional analytical columns created during data preparation:

- `AttritionFlag`
- `AgeGroup`
- `TenureGroup`
- `JobSatisfactionLabel`
- `EnvironmentSatisfactionLabel`
- `WorkLifeBalanceLabel`

---

## Project Workflow

### 1. Data Inspection

The dataset was loaded into a Jupyter Notebook using Pandas.

The following checks were performed:

- Dataset shape
- Column names
- Data types
- Missing values
- Duplicate records
- Unique employee IDs
- Numerical summaries
- Categorical value distributions

### 2. Data Cleaning and Transformation

The dataset was prepared for analysis by:

- Verifying employee IDs
- Checking missing values
- Removing duplicate records where necessary
- Creating an attrition flag
- Creating age groups
- Creating tenure groups
- Creating readable satisfaction labels
- Saving a cleaned dataset for MySQL and Power BI

### 3. SQL Analysis

The cleaned dataset was imported into MySQL.

SQL queries were used to analyse:

- Total employees
- Active employees
- Employees who left
- Overall attrition rate
- Average age and monthly income
- Department-wise attrition
- Job-role-wise attrition
- Overtime impact
- Salary-band-wise attrition
- Job satisfaction
- Work-life balance
- Age-group-wise attrition
- Tenure-group-wise attrition
- Attrition reasons
- Potential retention-risk indicators

### 4. Power BI Dashboard

A three-page Power BI dashboard was created to present the results through KPIs, charts, and employee-level retention insights.

---

## Dashboard Pages

### Page 1: HR Executive Overview

This page provides a high-level workforce and attrition summary.

It includes:

- Total Employees
- Active Employees
- Employees Left
- Attrition Rate
- Employees by Department
- Department-wise Attrition Rate


---

### Page 2: Attrition Drivers

This page analyses the main factors associated with employee attrition.

It includes:

- Overtime vs Attrition Rate
- Salary Band vs Attrition Rate
- Job Satisfaction vs Attrition Rate
- Work-Life Balance vs Attrition Rate

---

### Page 3: Retention Insights

This page highlights important employee groups and retention-risk indicators.

It includes:

- Main Reasons for Employee Attrition
- Job Role-wise Attrition Rate
- Age Group-wise Attrition Rate
- Employees with Potential Retention Risk Indicators


---

## DAX Measures

### Total Employees

```DAX
M Total Employees =
DISTINCTCOUNT(cleaned_hr_employee_data[EmployeeID])
```

### Active Employees

```DAX
M Active Employees =
CALCULATE(
    DISTINCTCOUNT(cleaned_hr_employee_data[EmployeeID]),
    cleaned_hr_employee_data[Attrition] = "No"
)
```

### Employees Left

```DAX
M Employees Left =
CALCULATE(
    DISTINCTCOUNT(cleaned_hr_employee_data[EmployeeID]),
    cleaned_hr_employee_data[Attrition] = "Yes"
)
```

### Attrition Rate

```DAX
M Attrition Rate =
DIVIDE(
    CALCULATE(
        COUNTROWS(cleaned_hr_employee_data),
        cleaned_hr_employee_data[Attrition] = "Yes"
    ),
    COUNTROWS(cleaned_hr_employee_data),
    0
)
```

---

## Key Results

- **Total Employees:** 500
- **Active Employees:** 327
- **Employees Left:** 173
- **Overall Attrition Rate:** 34.60%
- Human Resources had the highest department attrition rate at approximately **40.28%**.
- Employees working overtime showed a higher attrition rate.
- Employees with lower job satisfaction showed higher attrition.
- Poor work-life balance was associated with higher employee exits.
- Salary band, job role, promotion history, and overtime were important retention factors.

---
## Potential Retention Risk Indicators

Employees were identified as showing potential retention-risk indicators when they met the following conditions:

```text
OverTime = Yes
JobSatisfaction <= 2
WorkLifeBalance <= 2
```

These employees were **not classified as guaranteed leavers**.

The table is intended to help HR identify employees who may require additional support, engagement, workload review, or retention discussions.

---
## HR Recommendations


- Review workloads for employees who regularly work overtime.
- Conduct stay interviews in departments with high attrition.
- Improve work-life balance through flexible working arrangements.
- Review compensation for lower salary bands and critical job roles.
- Provide clearer promotion and career-development opportunities.
- Conduct regular employee satisfaction surveys.
- Improve communication between managers and employees.
- Introduce employee recognition and engagement programmes.
- Track potential retention-risk indicators regularly.
- Use employee-level indicators responsibly and avoid treating them as guaranteed predictions.

---

## Repository Structure

HR-Analytics-Project/
│
├── data/
│   ├── hr_employee_data.csv
│   └── cleaned_hr_employee_data.csv
│
├── python/
│   └── 01_hr_data_inspection.ipynb
│
├── sql/
│   ├── 01_create_database.sql
│   └── 02_hr_analysis_queries.sql
│
├── powerbi/
│   └── HR_Analytics_Dashboard.pbix
│
├── screenshots/
│   ├── 01_executive_overview.png
│   ├── 02_attrition_drivers.png
│   └── 03_retention_insights.png
│
├── .gitignore
└── README.md

 -----

## Skills Demonstrated

- Data inspection
- Data cleaning
- Data transformation
- Exploratory data analysis
- HR analytics
- SQL querying
- Business problem solving
- KPI development
- DAX measures
- Power BI dashboard creation
- Data visualisation
- Data storytelling
- Employee attrition analysis
- Retention-risk analysis
- Business recommendation development

---

## Future Improvements

The project can be extended by adding:

- Employee attrition prediction using machine learning
- Department-specific retention recommendations
- Recruitment funnel analysis
- Time-to-hire analysis
- Cost-per-hire analysis
- Employee performance trends
- Training effectiveness analysis
- Employee engagement survey analysis
- Automated dashboard refresh
- Role-based dashboard access

---
## Author

**Annu Singh**

- GitHub: [annusingh658](https://github.com/annusingh658)
- LinkedIn: [Annu Singh](https://www.linkedin.com/in/annu-singh-936283365/)