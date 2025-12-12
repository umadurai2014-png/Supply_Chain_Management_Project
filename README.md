# 📦 Supply Chain Management Dashboard Report

## 📘 1. Project Overview
This project provides a comprehensive analysis of supply chain operations, focusing on inventory flow, supplier performance, transportation efficiency, product demand, and overall operational health.  
The Tableau dashboard delivers actionable insights to help identify bottlenecks, improve logistics, and support faster, data-driven decision-making.

---

## 📊 2. Dataset Summary
### Key Features Include:

🧴 **Product Details:** Product Type, SKU, Number of Products Sold, Average Selling Price  
📦 **Inventory Metrics:** Stock Levels, Order Quantities  
🏭 **Manufacturing:** Lead Time, Production Volumes, Manufacturing Cost, Defect Rate  
🚚 **Logistics:** Shipping Times, Carriers, Transportation Modes, Routes  
👥 **Customer Information:** Demographics, Location  
💰 **Financial Metrics:** Revenue, Costs  

---

## 🐍 3. Python Data Cleaning & Preparation
Data cleaning and preprocessing were performed using **Pandas** and **NumPy** to prepare the dataset for SQL analysis and Tableau visualizations.

### ✔ Steps Performed:
🧾 Loaded dataset and reviewed structure using `.info()` and `.describe()`  
🔠 Standardized column names to **snake_case** for consistency  
🔢 Converted data types (numeric and categorical fields) for accurate analysis  
➕ Added two derived columns:  
- `average_selling_price`  
- `defect_count`  

🗄️ Exported the cleaned dataset to **PostgreSQL** for SQL analytics and Tableau reporting  

---

## 🧮 4. Data Analysis using SQL
SQL queries were used to generate KPIs and extract supply chain insights.

### ✔ Key Insights:
💰 **Total Revenue:** ₹577,604.82  
📈 **Total Units Sold:** 46,099  
📦 **Inventory Turnover:** 965  
🏭 **Supplier Lead Time:** Supplier 4 is the fastest (274 days)  
🧴 **Product Revenue Ranking:** Skincare is the highest contributor (~₹242K)  
🚚 **Shipping Carrier Performance:** Carrier B leads with ~₹250K revenue  
🧪 **Defect Insights:** Haircare shows slightly higher defect rates  
🌍 **Regional Performance:** Delhi underperforms compared to other major locations  

---

## 📈 5. Tableau Dashboard
A fully interactive Tableau dashboard visualizes all major KPIs and supply chain metrics.

### ✔ Key Visuals:
💰 Revenue by Product Type, Supplier, Region  
📦 Stock Levels, Order Quantities & Inventory Turnover  
🏭 Supplier Lead Time vs Stock Availability  
🚛 Transportation Mode Cost Distribution  
📮 Shipping Carrier Revenue Analysis  
🧪 Defect Rate by Product Type & Supplier  
⏱️ Order Fulfillment & On-Time Delivery Metrics  

---

## 💡 6. Business Recommendations
✔ Improve delivery reliability by optimizing carrier allocation  
✔ Reduce supplier lead times, especially for Supplier 1 & Supplier 2  
✔ Optimize transportation costs by shifting non-urgent shipments to Rail/Sea  
✔ Improve performance in low-performing regions (e.g., Delhi)  
✔ Increase production of high-demand products, especially Skincare  

---

## 🧰 7. Tools & Technologies Used
| Tool / Technology | Purpose |
|-------------------|---------|
| 🐍 Python | Data cleaning & preparation |
| 🗃️ PostgreSQL | SQL-based analysis and KPI extraction |
| 📊 Tableau | Dashboard creation & KPI visualization |
| 💻 GitHub | Version control & project documentation |

---

## 🔗 Connect With Me
📧 **Email:** umadurai2014@gmail.com  
💼 **LinkedIn:** https://www.linkedin.com/in/uma-maheswari-d  
🌟 **GitHub:** https://github.com/umadurai2014-png  
