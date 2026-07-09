📊 Olist E-Commerce Data Analytics & Machine Learning Project

📝 Project Overview

This end-to-end data analytics project analyzes 100,000+ real anonymized orders from Olist, a Brazilian e-commerce marketplace. The goal of this project is to extract actionable business insights regarding logistics performance and to segment the customer base using unsupervised machine learning to drive targeted marketing strategies.

🎥 Dashboard Demonstration

![Power BI Dashboard Demo](dashboard_demo.gif)

🛠️ Tech Stack Used

Database Management: PostgreSQL, pgAdmin 4

Data Engineering & SQL: Complex Joins, CTEs, Date/Time Extraction, CASE WHEN logic

Data Manipulation & EDA: Python (Pandas, NumPy)

Machine Learning: Scikit-Learn (K-Means Clustering, StandardScaler)

Data Visualization: Power BI (DAX, Interactive Filtering), Seaborn, Matplotlib

📂 Project Phases

Phase 1: Data Engineering & Relational Database Design

Designed a relational database schema in PostgreSQL to house 4 core tables: customers, orders, order_items, and order_payments.

Engineered new logistical features using SQL, including calculating actual_delivery_days and categorizing order punctuality (delivery_status).

Consolidated the scattered data into a single master view using Common Table Expressions (CTEs).

Phase 2: Exploratory Data Analysis (EDA)

Connected a Jupyter Notebook directly to the PostgreSQL database using SQLAlchemy and psycopg2.

Cleaned the dataset by handling null values caused by canceled or lost logistics routing.

Calculated core executive KPIs: Total Revenue, Total Orders, and Average Order Value (AOV).

Phase 3: Machine Learning (Customer Segmentation)

Engineered Recency, Frequency, and Monetary (RFM) features for over 90,000 unique customers.

Standardized the data to ensure equal weighting across all three metrics.

Applied the K-Means Clustering Algorithm to group the customer base into 4 distinct segments:

Champions: High spenders, frequent buyers, recent activity.

Loyal Customers: Good spenders, but declining recency.

At Risk: High historical value, but haven't purchased recently.

Hibernating: Low value, one-time buyers from the distant past.

Phase 4: Business Intelligence Dashboard

Imported the final ML-labeled dataset into Power BI Desktop.

Wrote custom DAX measures for dynamic KPI tracking.

Designed an interactive dashboard allowing stakeholders to slice geographical, revenue, and product performance metrics strictly by the machine learning customer segments.

💡 Key Business Insights

Logistics Bottlenecks: Analysis reveals that while São Paulo (SP) handles the vast majority of volume efficiently, remote Northern states like Roraima (RR) and Amapá (AP) experience significantly longer delivery times and higher freight costs, directly correlating with lower customer review scores in those regions.

Customer Value Skew: A small percentage of "Champion" customers drive a disproportionately large percentage of total revenue.

Retention Strategy: The "At Risk" segment requires an immediate automated re-engagement campaign (e.g., discount vouchers), as they represent high historical monetary value that is currently bleeding out of the ecosystem.

Dataset provided by Olist via Kaggle.