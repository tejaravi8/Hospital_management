🏥 Hospital Treatment Outcome Dashboard

📌 Overview
This project simulates and analyzes hospital treatment data across multiple branches using MySQL, Excel, and Power BI. It focuses on cleaning messy real-world data, exporting it for visualization, and uncovering operational insights — all without using pandas.

🎯 Objectives
- Clean and transform messy treatment records using SQL only
- Export cleaned data to Excel
- Build a dynamic Power BI dashboard to visualize hospital performance

🧱 Database Schema
| Table | Description | 
| Hospitals | Branch details with location variants | 
| Departments | Medical departments (Cardiology, etc.) | 
| Doctors | Linked to departments and hospitals | 
| Patients | Demographics with gender inconsistencies | 
| Treatments | Core table with outcomes, costs, and links | 

🧼 Data Challenges Simulated
- Outcome variants: **succ**, **succes**, **ok**, **done**, **faild**
- Location variants: **hyd**, **Hybd**, **hybd**, **HYDERABAD**
- Missing values: **NULL**, blank strings, **0** cost
- Gender inconsistencies:** M**, **F**, **male**, **female**
- Duplicate entries across patients and doctors

🧹 SQL Cleaning Techniques
- **UPDATE** with **LOWER()** to standardize values
- **TRIM()** and **IS NULL** checks for blanks
- **GROUP BY** and **HAVING COUNT(*) > 1** to detect duplicates
- Joins across tables to enrich treatment records

📤 Export Workflow
- Cleaned data exported from MySQL Workbench as **.csv**
- Imported into Power BI for visualization

📊 Power BI Visuals
| Visualization | Insight | 
| Success Rate by Hospital | Compare treatment outcomes | 
| Avg Treatment Cost by Location | Spot cost variations | 
| Top Doctors by Patient Count | Identify high-volume practitioners | 
| Patient Demographics | Gender and age distribution | 
| Department-wise Success Matrix | Evaluate departmental performance |

🧠 Skills Demonstrated
- SQL data cleaning without pandas
- Real-world data simulation and normalization
- Power BI dashboard design and storytelling
- Relational schema design with foreign keys
- End-to-end data pipeline: messy → clean → visual

📁 Folder Structure
HospitalDashboard/
├── SQL_Scripts/
│   ├── schema.sql
│   ├── insert_messy_data.sql
│   └── cleaning_queries.sql
├── Excel_Exports/
│   └── cleaned_treatments.xlsx
├── PowerBI/
│   └── dashboard.pbix
├── Documentation/
│   └── README.md



🚀 Future Enhancements
- Add patient feedback and satisfaction scores
- Introduce treatment types and severity levels
- Expand to multi-city hospital networks
- Automate data refresh with real-time integration

Here’s a clean and professional example of a Contact section you can include at the bottom of your README.md file on GitHub:

📬 Contact
If you have any questions, feedback, or would like to collaborate on similar data-driven projects, feel free to reach out:
Raviteja
🌐 LinkedIn: linkedin.com/in/botsaraviteja
📍 Location: Hyderabad, India

- [![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-blue)](https://linkedin.com/in/botsaraviteja)
