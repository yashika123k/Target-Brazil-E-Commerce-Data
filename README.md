# Target Brazil E-Commerce Data Analysis (2016–2018)

## Project Overview

This project analyses Brazilian e-commerce operations from 2016 to 2018 using SQL and MySQL Workbench.

The objective is to explore order trends, customer distribution, sales performance, freight costs, delivery efficiency and payment preferences to identify meaningful business insights and provide data-driven recommendations.

## Tools & Technologies

- **Database:** MySQL
- **SQL Environment:** MySQL Workbench
- **Skills:** Data Exploration, Data Analysis, Joins, Aggregations, Subqueries, Date Functions, Grouping and Sorting

## Business Questions

The analysis is divided into seven sections:

| Section | Analysis |
|---|---|
| Q1 | Initial Data Exploration |
| Q2 | In-depth Exploration – yearly and monthly order trends, ordering times |
| Q3 | E-commerce Orders in Brazil – state-wise order trends and customer distribution |
| Q4 | Impact on Economy – order prices, freight costs and cost changes |
| Q5 | Sales, Freight & Delivery – delivery performance and freight comparisons |
| Q6 | Payment Analysis – payment methods and installment preferences |
| Q7 | Actionable Insights & Recommendations |

## Key Business Findings

### 1. Order Growth
- Orders increased from 45,101 in 2017 to 54,011 in 2018.
- Year-over-year growth was approximately **19.76%**.
- November 2017 recorded the highest monthly order volume, with 7,544 orders.

### 2. Customer Distribution
- São Paulo (SP) accounts for **41.98%** of customers.
- Rio de Janeiro (RJ) accounts for 12.92%.
- Minas Gerais (MG) accounts for 11.70%.
- The top three states contribute **66.60%** of total customers.

### 3. Order Costs
- The calculated order-cost metric increased by **137.26%** between 2017 and 2018 (January–August).
- São Paulo recorded the highest total order price: R$5,202,955.05.
- Paraíba (PB) recorded the highest average order price: R$191.48.

### 4. Freight Costs
- Highest average freight in Q5: Roraima (RR) — R$29.34.
- Lowest average freight in Q5: São Paulo (SP) — R$8.70.
- Freight costs vary considerably across states.

### 5. Delivery Performance
- Longest average delivery time: Rondônia (RO) — 50.91 days.
- Shortest average delivery time: São Paulo (SP) — 18.45 days.
- São Paulo recorded 38,108 orders delivered faster than estimated.

### 6. Payment Preferences
- Credit cards were the most frequently used payment method.
- In November 2017, credit card payments accounted for 5,867 records, compared with 1,509 UPI records.

### 7. Installment Preferences
- One-installment payments recorded the highest count: 49,060.
- Two-installment payments: 12,389.
- Three-installment payments: 10,443.

## Business Recommendations

Based on the findings, the following actions are recommended:

1. **Strengthen major markets:** Focus on customer experience and operations in SP, RJ and MG.
2. **Improve logistics:** Review shipping partners and delivery routes in states with higher freight costs and longer delivery times.
3. **Optimise costs:** Monitor order costs, order volume and freight separately.
4. **Plan for demand:** Align inventory and staffing with seasonal and daily order patterns.
5. **Improve payment experience:** Maintain reliable credit card payments and flexible installment options.
6. **Explore expansion:** Investigate opportunities in underrepresented states while considering logistics feasibility.

## Project Structure

```text
Target-Brazil-Ecommerce-Analysis/
│
├── README.md
│
├── SQL/
│   ├── (Q1-Q6) project.sql
│
└── Reports/
    └── Q7_Insights_Recommendations.pdf
```

## Conclusion

This project demonstrates how SQL can be used to transform raw e-commerce data into meaningful business insights.

The analysis highlights order growth, regional customer concentration, differences in freight costs, delivery performance and customer payment behaviour.

The findings provide a foundation for improving logistics, managing operational costs, strengthening customer experience and supporting business growth.

---

**Disclaimer:** This is an analytical case study based on the provided Brazilian e-commerce dataset. The 137.26% figure refers to the specific order-cost metric calculated in Q4, not profit or revenue growth. Freight averages from Q4 and Q5 should be checked against their respective calculation methods. Installment counts should be treated as payment records unless distinct orders were counted.
