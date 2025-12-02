# PlatinumRx Data Analyst Assignment

This repository contains the complete solution for the PlatinumRx Data Analyst Assignment.  
It demonstrates SQL proficiency, spreadsheet analysis, and Python scripting, following the structure and requirements provided.

---

## 📂 Project Structure

Data_Analyst_Assignment/
│
├── SQL/
│ ├── 01_Hotel_Schema_Setup.sql
│ ├── 02_Hotel_Queries.sql
│ ├── 03_Clinic_Schema_Setup.sql
│ └── 04_Clinic_Queries.sql
│
├── Spreadsheets/
│ └── Ticket_Analysis.xlsx
│
├── Python/
│ ├── 01_Time_Converter.py
│ └── 02_Remove_Duplicates.py
│
└── README.md


---

# 🏨 Phase 1 — SQL Proficiency

This phase includes working with two systems: **Hotel Management System** and **Clinic Management System**.

---

## A. Hotel Management System

### ✔ Tasks Completed

1. Retrieve each user’s last booked room  
2. Calculate booking amounts for November 2021  
3. Identify October bills with amount > 1000  
4. Determine the most & least ordered items for each month in 2021  
5. Identify customers with the second-highest bill for each month  

### ✔ SQL Concepts Used

- `JOIN`, `GROUP BY`, `SUM()`  
- `DATE()`, `YEAR()`, `MONTH()`  
- **Window Functions**: `RANK()`, `DENSE_RANK()`  
- Subqueries  
- CTEs (Common Table Expressions)  

### ✔ Files

- `01_Hotel_Schema_Setup.sql`  
- `02_Hotel_Queries.sql`

---

## B. Clinic Management System

### ✔ Tasks Completed

1. Revenue per sales channel  
2. Top 10 highest-paying customers  
3. Month-wise revenue, expenses, profit & profitability status  
4. Most profitable clinic per city per month  
5. Second least profitable clinic per state per month  

### ✔ SQL Concepts Used

- Aggregations  
- Monthly grouping using `DATE_FORMAT()`  
- Window functions  
- Profit calculations (Revenue - Expense)  
- Multi-CTE logic  

### ✔ Files

- `03_Clinic_Schema_Setup.sql`  
- `04_Clinic_Queries.sql`

---

# 📊 Phase 2 — Spreadsheet Proficiency

Two sheets were provided: **ticket** and **feedbacks**.

---

## ✔ 1. Populate `ticket_created_at` in feedbacks

Used `XLOOKUP` to retrieve `created_at` from the `ticket` sheet based on matching `cms_id`.

### Formula:

=XLOOKUP(A2, ticket!E:E, ticket!B:B)


This fills the `ticket_created_at` column automatically.

---

## ✔ 2. Fetch outlet-wise count of tickets:

### a. Tickets created **and** closed on the _same day_

### b. Tickets created **and** closed in the _same hour of the same day_

### Helper Columns Added in `ticket` Sheet:

**Same Day?**

=INT(B2)=INT(C2)


**Same Hour?**

=AND(INT(B2)=INT(C2), HOUR(B2)=HOUR(C2))


---

## Summary Sheet Formulas

### Same Day Count:

=COUNTIFS(ticket!$F:$F, TRUE, ticket!$D:$D, A2)


### Same Hour Count:

=COUNTIFS(ticket!$G:$G, TRUE, ticket!$D:$D, A2)


These formulas produce outlet-wise summary results.

---

# 🐍 Phase 3 — Python Proficiency

Two Python scripts were included.

---

## ✔ 1. Time Converter (Minutes → “X hrs Y minutes”)

### Logic:
- Hours = `minutes // 60`  
- Remaining minutes = `minutes % 60`  
- Handles plural/singular formats  

### Example:
- `130 → "2 hrs 10 minutes"`  
- `110 → "1 hr 50 minutes"`

---

## ✔ 2. Remove Duplicate Characters from String

### Logic:
- Loop through each character  
- Add to output string only if not already present  

### Files:
- `01_Time_Converter.py`
- `02_Remove_Duplicates.py`

---

# 🚀 Technologies Used

- **MySQL Workbench 8+**  
- **Google Sheets / Microsoft Excel**  
- **Python 3.x**  
- **GitHub**  

---

# 📎 How to Run the Project

### 🔹 SQL
1. Open MySQL Workbench  
2. Execute table creation scripts  
3. Insert dummy data  
4. Run query files for results  

### 🔹 Spreadsheet
Open `Ticket_Analysis.xlsx`  
All formulas and helper columns are already implemented.

### 🔹 Python
Run:

python 01_Time_Converter.py
python 02_Remove_Duplicates.py


---

# ✔ Project Status

- ✅ SQL tasks completed  
- ✅ Spreadsheet tasks completed  
- ✅ Python scripts working  
- ✅ All queries tested & validated  

---
<!-- 
# 🧑‍💻 Author

**Your Name**  
Email: your.email@example.com  
GitHub: https://github.com/yourusername  

--- -->


