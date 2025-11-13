# Customer Behavior Analysis

This project analyzes customer behavior using **Python, PostgreSQL, and Power BI**. It demonstrates data cleaning, exploratory data analysis (EDA), and dashboard visualization for a dataset of customer purchases.

---

## 📊 Project Overview

- **Dataset:** 3900 customer records with 37 missing values.
- **Data Cleaning:** Handled missing values, added new column `age_group` for customer segmentation.
- **Analysis:** Performed exploratory data analysis (EDA) to identify trends and insights.
- **Database:** Wrapped Python code into PostgreSQL via pgAdmin 4 for structured storage and querying.
- **Visualization:** Loaded the cleaned data from PostgreSQL into Power BI and created an interactive dashboard to visualize customer insights.

---

## 🧰 Tools & Technologies

- **Python** (Pandas, NumPy, SQLAlchemy, psycopg2)  
- **PostgreSQL / pgAdmin 4**  
- **Power BI**  
- **Jupyter Notebook**  

---

## ⚙️ How to Run

1. **Python Analysis**
   - Install dependencies:
     ```bash
     pip install -r requirements.txt
     ```
   - Open and run the Jupyter Notebook:
     `notebooks/collab_and_sql.ipynb`

2. **SQL Database**
   - Use pgAdmin 4 to execute the SQL scripts:
     `sql/sql_Eda.sql`
   - Connect Python to PostgreSQL using SQLAlchemy for data insertion and queries.

3. **Power BI Dashboard**
   - Open `powerbi/customer_behavior.pbix` to explore visualizations.
   - Connect Power BI to the PostgreSQL database if needed.

---



