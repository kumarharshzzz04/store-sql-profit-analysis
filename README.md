# 📊 Superstore Sales Analysis (SQL)

## 📌 About This Project
In this project, I analyzed a retail sales dataset using MySQL to understand category performance and identify why certain segments were underperforming.

The main focus was on profitability — not just revenue.

---

## 🛠 Tools Used
- MySQL
- SQL (GROUP BY, Aggregations, Filtering)

---

## 📂 Dataset
- Superstore retail dataset (2017)
- 9,694 rows
- Includes Sales, Profit, Discount, Category, Sub-Category, Region, Customer data

---

## 🎯 Problem Identified

While analyzing category-level performance, I found that:

- Technology and Office Supplies had strong profit margins (~17%)
- Furniture had a very low margin (~2.3%)

This required deeper investigation.

---

## 🔎 Investigation Process

### 1️⃣ Sub-Category Analysis (Furniture)

Breaking down Furniture showed:

- Chairs and Furnishings were profitable
- Tables and Bookcases were generating losses

Tables were the biggest loss contributor.

---

### 2️⃣ Discount Impact on Tables

I analyzed profit against discount levels and found:

- Tables were profitable at 0% discount
- Around 20% discount was near break-even
- 30%–50% discounts consistently led to losses

This indicated aggressive discounting was hurting profitability.

---

### 3️⃣ Regional Analysis

Further breakdown by region showed:

- East region had the highest average discount (~37%)
- East region contributed the largest losses
- West region had lower discounts (~20%) and remained profitable

This confirmed that pricing strategy varied by region and directly impacted margins.

---

## 💡 Conclusion

The low profitability of Furniture was primarily caused by excessive discounting in the Tables sub-category, especially in the East region.

A discount cap strategy (around 20%) could significantly improve margins.

---

## 📁 Project Files

```
superstore-sql-analysis/
├── superstore_analysis.sql
└── README.md
```

---

## 🧠 What I Learned

- Revenue alone doesn’t tell the full story
- Discounts have a strong impact on profitability
- SQL can be used to perform structured business investigations
- Drill-down analysis helps uncover root causes
