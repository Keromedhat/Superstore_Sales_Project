

---

# 📊 Superstore Sales Project

This project aims to analyze and visualize the performance of a retail superstore using real-world sales data. The analysis helps identify trends, key performance indicators, and customer behavior to drive informed business decisions.


---

## 📁 Dataset

The dataset includes information on customer orders, sales, product categories, shipping modes, and geographic data (regions/states) for several years.

---

## 📷 Dashboard Previews

### 🧾 Dashboard 1 – Executive Overview

![Superstore Dashboard 1](superstore%20dashboard_1.png)

This dashboard provides a concise overview for business executives to track overall performance and seasonal trends.

**Key Insights:**

- 💰 **Total Sales:** 728.7K  
- 📦 **Units Sold:** 380 units across all transactions  
- 📆 **Monthly Sales Trend:** A line chart showing fluctuations in sales across months, helping identify peak seasons and low-performing periods  
- 🧩 **Sales by Category:** A donut chart visualizing the sales share for product categories like Furniture, Technology, and Office Supplies  
- 🌍 **Top States by Sales:** A bar chart displaying the top-performing U.S. states in terms of revenue contribution  
- 🚚 **Sales by Shipping Mode:** Understand how different delivery methods impact sales  

**Purpose:**  
This dashboard helps managers make strategic decisions about inventory, marketing timing, and sales forecasting.

---

### 🧾 Dashboard 2 – Customer & Regional Insights

![Superstore Dashboard 2](superstore%20dashboard_2.png)

This dashboard focuses on customer segmentation and regional sales performance to support more targeted business actions.

**Key Insights:**

- 👥 **Sales by Segment:** A breakdown of sales across different customer segments (e.g., Consumer, Corporate, Home Office), useful for customizing marketing efforts  
- 🌎 **Regional Performance:** A map or bar chart comparing total sales across regions (e.g., West, East, Central, South)  
- 🧑‍💼 **Customer Analysis:** Ranking of top customers by their total spending – helps in identifying loyal or high-value customers for potential rewards or retention strategies  

**Purpose:**  
Ideal for the marketing and customer success teams to understand where and to whom to focus efforts, such as promotions or loyalty programs.

---

## 📌 Project Goals

- Analyze historical sales data to identify trends and patterns  
- Gain insights into customer behavior and product performance  
- Improve business decision-making through visual storytelling

---



---

## 🧠 Insights & Recommendations

- Focus on top-performing states and categories during peak months  
- Invest in better shipping logistics for improved customer satisfaction  
- Run targeted campaigns for high-spending segments and customers

---
## 🚀 Tools & Technologies Used

- **SQL** – For data extraction and answering analytical sales questions  
- **Python (Pandas, Matplotlib, Seaborn)** – For data cleaning, preprocessing, and visualization  
- **Power BI** – For building interactive, dynamic dashboards  



---

## How to run

The raw Superstore export is not committed here (it is a Kaggle dataset, not mine to redistribute). Get it here:

https://www.kaggle.com/datasets/vivek468/superstore-dataset-final

Save the CSV as `Superstore Sales Dataset.csv` in this folder, then:

1. `Superstore Sales Project.ipynb` reads that file, fills the missing postal codes and writes `Superstore_Cleaned.csv`.
2. `load_superstore.sql` loads the raw CSV into MySQL as `Superstore_Cleaned`, with the two date columns converted to real DATE types (run with `--local-infile=1`).
3. `superstore analysis.sql` holds the business queries against that table.
4. `dashboard final project.pbix` is the Power BI report built on the cleaned data.
