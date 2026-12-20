# FreshMart Supermarkets – Retail Sales & Customer Behaviour Analytics

## 1. Project Overview

### Background

FreshMart Supermarkets is a retail analytics case study focused on understanding supermarket sales performance, customer purchasing behaviour, store performance and product availability.

This project analyses FreshMart's 2025 retail data to identify trends, evaluate business performance across stores and provinces, explore purchasing patterns and investigate stockout activity.

The analysis uses sales transaction data, store information and stockout records to generate insights that can support informed retail business decisions.

### Business Problem

Retail businesses need to understand what drives sales performance, how customers purchase products, how individual stores perform and where product availability challenges occur.

This project addresses these areas by analysing FreshMart's sales, store and stockout data to identify patterns and highlight opportunities for operational improvement.

### Project Objectives

- Analyse overall revenue and transaction performance.
- Evaluate revenue performance across provinces, store formats and individual stores.
- Examine basket sizes and customer purchasing behaviour.
- Analyse loyalty participation and payment method usage.
- Investigate stockout frequency and duration across stores.
- Develop interactive dashboards to communicate findings.
- Provide data-driven recommendations to support business decisions.

## 2. Dataset Overview

The project uses three main areas of retail information:

| Dataset | Description |
|---|---|
| Sales Transactions | Transaction dates, store IDs, basket values, number of items, payment methods and loyalty indicators. |
| Store Information | Store locations, provinces, store formats, floor areas, opening years and competitor information. |
| Stockout Records | Stockout dates, product categories, durations and associated store information. |

### Dataset Summary

- **Sales transactions:** 64,330 records.
- **Stores:** 42 stores.
- **Stockout events:** 119 records.
- **Reporting period:** January – December 2025 for sales transactions.

The stockout records cover 6 September to 20 December 2025.

## 3. Project Methodology

The project followed a structured data analytics process.

### 3.1 Project Planning

The project scope, objectives, tasks and deliverables were organised before the data analysis process began.

### 3.2 Data Exploration

The source datasets were inspected to understand their structure, columns, data types, record counts, missing values and potential data quality issues.

### 3.3 Data Cleaning and Preparation

SQL was used to prepare the datasets for analysis. This included checking data quality, handling relevant inconsistencies, preparing analysis-ready tables and creating useful calculated fields.

### 3.4 Data Transformation

Additional analytical fields were created to support reporting, including:

- Month names and month numbers.
- Weekend indicators.
- Average item value.
- Basket size categories.
- Store age.
- Competitor status.

### 3.5 Data Validation

The prepared datasets were checked using record counts, duplicate checks, missing-value checks and validation queries to confirm the reliability of the analysis tables.

### 3.6 Exploratory Data Analysis (EDA)

SQL queries were used to investigate revenue trends, transaction activity, store performance, purchasing behaviour, loyalty participation, payment methods and stockout patterns.

### 3.7 Dashboard Development

The prepared data was used to develop interactive dashboards and visual reports to communicate the findings.

### 3.8 Presentation and Recommendations

The final findings were organised into a business presentation, with recommendations based on the patterns identified during the analysis.

## 4. Tools & Technologies Used

| Tool | Purpose |
|---|---|
| Miro | Project planning and organising the project workflow. |
| Gantt Chart | Scheduling project activities and tracking progress. |
| Databricks SQL | Data inspection, cleaning, transformation, validation and exploratory data analysis. |
| Microsoft Excel | Pivot tables, charts, slicers, data summaries and dashboard development. |
| Looker Studio | Interactive data visualisation and dashboard reporting. |
| Power BI | Building interactive dashboards and analysing retail performance. |
| Lovable | Developing an additional interactive retail analytics dashboard. |
| PowerPoint | Presenting the project, findings and business recommendations. |
| GitHub | Version control, project documentation and portfolio presentation. |

## 5. Key Findings & Business Insights

The analysis produced several findings across sales performance, customer purchasing behaviour and product availability.

### 5.1 Overall Sales Performance

- Total revenue: **R17,696,114.00**
- Total transactions: **64,330**
- Total stores: **42**
- Total recorded stockout events: **119**

### 5.2 Quarterly Revenue Comparison

- Quarter 1 revenue: **R4,532,540.75**
- Quarter 4 revenue: **R4,314,943.81**

Quarter 1 recorded higher revenue than Quarter 4. This provides an opportunity to investigate seasonal demand, customer activity and other factors that may explain the difference.

### 5.3 Customer Loyalty

The analysis identified the following revenue contributions:

- Non-loyalty transactions: **R9,267,823.80**
- Loyalty transactions: **R8,428,290.20**

Both groups contributed substantially to sales revenue.

### 5.4 Competitor Analysis

Stores without a nearby competitor accounted for:

- 30 stores.
- 43,728 transactions.
- An average basket value of R278.91.

Stores with a nearby competitor accounted for:

- 12 stores.
- 31.08% of transactions.
- An average basket value of R266.97.

These results provide an opportunity to investigate whether nearby competition is associated with differences in purchasing activity and average basket value.

### 5.5 Stockout Analysis

- 119 stockout events were recorded.
- All recorded events were in the household cleaning category.
- Stockout durations ranged from 5 to 10 hours.
- The average stockout duration was approximately 7.58 hours.
- Saturday recorded 60 stockout events, while Sunday recorded 59.

These findings highlight the importance of monitoring product availability and reviewing replenishment practices.

### 5.6 Customer Data Quality Consideration

The customer ID field contained 35,674 missing values in the sales dataset.

As a result, transaction counts were used when analysing purchasing activity rather than treating the available customer IDs as a complete representation of unique customers.

## 6. Business Recommendations

Based on the findings, the following recommendations are proposed:

1. **Improve inventory monitoring:** Review stockout frequency and duration to identify stores requiring improved replenishment processes, particularly for household cleaning products.

2. **Investigate store performance:** Examine the operational practices and characteristics of higher-performing stores to identify practices that could be applied elsewhere.

3. **Support purchasing behaviour:** Use basket-size patterns to inform product placement, promotions and merchandising strategies.

4. **Strengthen loyalty engagement:** Continue evaluating loyalty participation and identify opportunities to encourage customer engagement.

5. **Improve customer data quality:** Address missing customer identifiers to support more reliable customer-level analysis in future reporting.

6. **Monitor competitive environments:** Investigate how nearby competitors may influence store performance and purchasing patterns.

## 7. Dashboards & Visualisations

The project produced multiple dashboard outputs to present the analysis findings.

- **Microsoft Excel Dashboard:** Executive summary, detailed analysis, interactive slicers and supporting visualisations.
- **Looker Studio Dashboard:** Interactive retail performance and stockout reporting.
- **Power BI Dashboard:** Executive summary, detailed analysis, stockout analysis and supporting visualisations.
- **Databricks SQL Dashboard:** Retail performance reporting using the prepared analytical tables.
- **Lovable Dashboard:** An additional interactive presentation of the FreshMart analysis.

## 8. Repository Structure

The repository is organised into the following sections:

```text
FreshMart-Sales-Analytics/
│
├── README.md
│
├── 01_Project_Description/
│
├── 02_Project_Planning/
│
├── 03_Data_Processing/
│
└── 04_Project_Presentation/
```

Each folder contains the relevant project documentation, planning materials, data processing work and presentation deliverables.

## 9. Conclusion

The FreshMart Supermarkets analytics project demonstrates how retail data can be transformed into meaningful business insights through structured data preparation, SQL analysis and interactive visualisation.

By examining sales performance, store characteristics, purchasing behaviour and stockout activity, the project highlights areas that can support improved business monitoring, inventory planning and operational decision-making.

This case study also demonstrates the application of foundational data analytics skills, including data cleaning, SQL querying, exploratory data analysis, dashboard development, data storytelling and business reporting.

---

**Project:** FreshMart Supermarkets – Retail Sales & Customer Behaviour Analytics  
**Reporting Period:** January – December 2025  
**Prepared by:** Mbali Ndlovu
