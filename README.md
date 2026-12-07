# HR Analytics Dashboard Project

**DEPI | Digital Egypt Pioneers Initiative**  
**Track:** Junior Data Analyst  
**Project Type:** HR Data Analysis & Business Intelligence

## Project Overview

This project focuses on analyzing Human Resources (HR) data to uncover meaningful insights about workforce characteristics, employee attrition, satisfaction, performance, compensation, and work-life balance.

The project transforms raw HR data into structured information through data preparation, database development, and interactive Power BI dashboards.

Our goal is to help HR teams and decision-makers explore workforce patterns, understand employee-related indicators, and identify areas that may require further investigation.

## Project Objectives

- Understand and explore the available HR dataset.
- Prepare and transform data using Power Query.
- Design and implement a relational database using Microsoft SQL Server.
- Analyze workforce data and calculate relevant HR KPIs.
- Develop interactive dashboards using Power BI.
- Present data-driven findings and practical recommendations.
- Document the analytical process and project deliverables.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data exploration and reference |
| Power Query | Data cleaning and transformation |
| Microsoft SQL Server | Relational database development |
| Power BI | Data modeling, DAX, and visualization |
| DAX | KPI calculations and analytical measures |

## Dataset Overview

The project uses HR data containing employee information, performance reviews, and lookup tables.

Main source files:

- **Employee.csv:** Employee demographics, departments, job roles, salary-related fields, tenure, and employment attributes.
- **PerformanceRating.csv:** Performance reviews, satisfaction ratings, and related information.
- **EducationLevel.csv:** Education level descriptions.
- **RatingLevel.csv:** Rating scale descriptions.
- **SatisfiedLevel.csv:** Satisfaction scale descriptions.

The dataset contains 1,470 employee records and 6,709 performance review records.

## Data Preparation & Database Development

The data preparation stage included source inspection, data type assignment, date conversion, employee name preparation, lookup interpretation, and age segmentation.

A relational database named **HR_DB** was implemented using Microsoft SQL Server.

It contains five normalized tables:

- Employee
- PerformanceRating
- EducationLevel
- RatingLevel
- SatisfiedLevel

Primary keys and foreign key relationships were used to organize the data and maintain referential integrity.

## Power BI Dashboards

The project includes five analytical dashboard pages:

| Dashboard | Analytical Focus |
|---|---|
| HR Overview | Overall workforce indicators and employee distribution |
| Workforce Insights | Monthly income, tenure, overtime, and promotion history |
| Attrition Analysis | Employee attrition patterns across different segments |
| Satisfaction & Performance | Employee satisfaction and performance indicators |
| Work-Life Balance Analysis | Work-life balance and related workforce indicators |

Each dashboard focuses on a specific analytical area and contributes to the overall understanding of the workforce.

## Project Deliverables

The repository includes the following project materials:

1. **Project Plan:** Project scope, schedule, milestones, responsibilities, and risk management.
2. **Project Documentation:** Data preparation, team contributions, database structure, dashboard specifications, and project methodology.
3. **Database Files:** SQL Server database resources and supporting database documentation.
4. **Power BI Project:** Interactive dashboards and analytical visualizations.
5. **Final Presentation:** Summary of the project methodology, dashboards, and key findings.
6. **Infographic:** Visual summary of the HR Analytics project.

## Team Contributions

The project was developed collaboratively by five team members.

| Team Member | Main Dashboard |
|---|---|
| Hasnaa Sobhy | HR Overview |
| Esraa Mahmoud Rashad | Workforce Insights |
| Nehad Adel Elsaid | Attrition Analysis |
| Hebatallah Ashraf | Satisfaction & Performance |
| Rawan Abdelrahman Mohamed | Work-Life Balance Analysis |

Data cleaning and modeling were initially implemented by Esraa Mahmoud Rashad and Nehad Adel, followed by three independent review rounds.

The presentation and infographic were developed collaboratively, with Rawan Abdelrahman coordinating the final compilation.

## Key Notes & Limitations

- The project focuses primarily on descriptive analysis and data visualization.
- Findings represent patterns and relationships in the available dataset; they do not independently establish causal relationships.
- Some analytical interpretations depend on the fields available in the original data.
- The currency of the monthly income field is not specified in the available source documentation.

## Project Outcome

The project brings together data preparation, relational database development, analytical modeling, and interactive visualization in one HR Analytics solution.

It demonstrates the application of data analysis and business intelligence techniques to real-world HR questions and communicates findings through structured reports, dashboards, and presentation materials.

---

**Project:** Human Resources Dataset Analysis  
**Initiative:** Digital Egypt Pioneers Initiative (DEPI)  
**Track:** Junior Data Analyst
