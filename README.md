# Banking and Customer Analytics

This project analyses banking operations, customer demographics, transaction activity, account balances, investment behaviour, and branch financial performance using MySQL, Python, Excel and Power BI.

It combines branch, customer, and transaction data to investigate financial performance, understand customer behaviour, compare regional activity, and identify patterns that can support business reporting and decision-making.

## Project Objective

The goal of this project is to explore banking performance across branches, customers, and transactions, answering key business questions such as:

- Which cities and regions generate the highest transaction volumes and values?
- Which branches demonstrate the strongest financial performance?
- How do branch revenue, expenses, and profit margins vary?
- Which customer groups contribute most to banking activity?
- How do transaction amounts and account balances vary across account types?
- Which investment types are most commonly selected by customers?
- How does customer transaction behaviour differ across regions?
- How many customers have no recorded transactions?
- How do customer age groups relate to transaction and investment behaviour?

---

<hr>
<table>
  <tr>
    <td><img width="550" height="300" alt="image" src="final_report\pic1.jpg" /></td>
    <td><img width="550" height="300" alt="image" src="final_report\pic2.jpg"/></td>
  </tr>
   <tr>
    <td><img width="550" height="300" alt="image" src="final_report\pic3.jpg" /></td>
    <td><img width="550" height="300" alt="image" src="final_report\pic4.jpg"/></td>
  </tr>
</table>

---
## Project Structure
```mermaid
erDiagram
    BANK_DATA ||--o{ CUSTOMER_DATA : "has"
    CUSTOMER_DATA ||--o{ TRANSACTION_DATA : "makes"

    BANK_DATA {
        int Branch_ID PK
        string City
        string Region
        decimal Firm_Revenue
        decimal Expenses
        decimal Profit_Margin
    }

    CUSTOMER_DATA {
        int Customer_ID PK
        int Age
        string Customer_Type
        string City
        string Region
        string Bank_Name
        int Branch_ID FK
    }

    TRANSACTION_DATA {
        int Transaction_ID PK
        int Customer_ID FK
        string Account_Type
        decimal Total_Balance
        decimal Transaction_Amount
        decimal Investment_Amount
        string Investment_Type
        date Transaction_Date
    }
```


## Tools & Technologies

- **Python** – Data inspection, quality assessment, and preparation.
- **SQL / MySQL** – Data querying, aggregation, and business analysis.
- **Power BI** – Dashboard development, data visualisation, DAX measures, and interactive reporting.
- **Power Query** – Data import, inspection, and preparation.
- **Excel** – Data inspection, reporting, and automation logs.
- **Power Automate Desktop** – Automating monthly Power BI PDF report generation, file management, and reporting logs.
- **Git & GitHub** – Version control and project documentation.

## Dataset

The project uses a multi-table banking dataset containing three tables.

| Table | Description |
|---|---|
| `bank_data` | Branch information, including city, region, firm revenue, expenses, and profit margin. |
| `customer_data` | Customer information, including age, customer type, location, bank name, and branch assignment. |
| `transaction_data` | Transaction information, including account type, total balance, transaction amount, investment amount, investment type, and transaction date. |

### Data Relationships

The dataset contains three related tables:

- `bank_data`: One row represents a bank branch. Primary key: `Branch_ID`.
- `customer_data`: One row represents a customer. Primary key: `Customer_ID`. Foreign key: `Branch_ID`.
- `transaction_data`: One row represents a transaction. Primary key: `Transaction_ID`. Foreign key: `Customer_ID`.

These relationships support analysis at branch, customer, and transaction levels.

## Data Availability

The original dataset was obtained from Kaggle and used for this project.

The repository contains the project scripts and documentation rather than necessarily including the complete original datasets. Large source files may be excluded from GitHub.

## Data Preparation and Modelling

Key steps included:

- Inspecting the source tables, columns, and data types.
- Checking dataset dimensions and identifying missing values.
- Reviewing unique identifiers and potential duplicate records.
- Investigating missing financial and customer information.
- Assessing customer and branch relationships.
- Reviewing transaction date ranges and numerical distributions.
- Identifying customers without recorded transactions.
- Loading and querying data using MySQL.
- Establishing relationships between tables in Power BI.
- Developing calculations and measures for financial and customer analysis.
- Preparing visualisations to compare banking performance across branches and regions.

## Analysis Questions

The project investigates the following areas.

### 1. Branch Financial Performance

- Which branches generate the highest firm revenue?
- How do expenses vary between branches?
- Which branches have positive and negative profit margins?
- How does financial performance differ across cities and regions?
- Are there branches with missing financial information?

### 2. Transaction Performance

- What are the total transaction volumes and values?
- How do transaction amounts change over time?
- Which regions generate the highest transaction activity?
- How do transaction amounts vary across account types?
- Which customers contribute the highest transaction values?

### 3. Customer Behaviour and Demographics

- How many customers have recorded transactions?
- How many customers have no recorded transactions?
- How does customer activity differ across customer types?
- How does transaction behaviour vary across age groups?
- How are customers distributed across cities and regions?

### 4. Account and Investment Analysis

- Which account types are most common?
- How do account balances differ across account types?
- Which investment types are most frequently selected?
- How much do customers allocate towards investments?
- How does investment behaviour vary across regions and customer groups?

### 5. Regional and Branch Analysis

- Which regions have the highest customer numbers?
- Which cities generate the highest transaction activity?
- How does branch financial performance compare with customer activity?
- Which regions may require additional banking support?
- Are there differences in investment preferences across regions?

## Power BI Dashboard

The Power BI report presents the results of the analysis through interactive visualisations.

The dashboard is designed to provide an overview of banking performance, customer activity, transaction behaviour, and investment patterns.

### Dashboard Overview



### Branch Financial Performance

- Firm revenue and expenses.
- Profit margin comparisons.
- Branch performance by city and region.
- Identification of branches with negative profit margins.

### Customer and Transaction Insights

- Customer distribution by region and customer type.
- Customers with and without recorded transactions.
- Transaction volumes and values.
- Transaction activity by account type.
- Customer activity across age groups.

### Account and Investment Analysis

- Distribution of account types.
- Total account balances.
- Investment amounts by investment type.
- Investment preferences across customer groups and regions.

## Power Automate Desktop

A desktop automation workflow was developed using Microsoft Power Automate Desktop to automate the monthly banking performance reporting process.

### Workflow Features

- Launches Power BI Desktop and opens the banking analysis report.
- Exports the Power BI report to PDF.
- Saves the generated PDF in the project's `reports/` folder.
- Records report generation details in an Excel log.
- Maintains a record of generated reports and their processing status.

The workflow uses locally stored files and is currently launched manually through Power Automate Desktop.

### Workflow
```mermaid
flowchart TD
    A([Start]) --> B["Launch Power BI Desktop"]
    B --> C["Open Banking Analysis Report"]
    C --> D["Export Report to PDF"]
    D --> E["Save PDF in Reports Folder"]
    E --> F{"Does PDF Exist?"}
    F -->|Yes| G["Record Successful Status in Excel"]
    F -->|No| H["Record Failed Status in Excel"]
    G --> I([End])
    H --> I
```
## Key Findings

The initial data inspection identified several data quality and customer activity observations:

- **Branch financial data:** The `bank_data` table contains 1,000 branch records, with 50 missing `Firm_Revenue` values.
- **Profit margin distribution:** 334 branches have negative recorded profit margins, while 666 have positive margins.
- **Customer information:** The `customer_data` table contains 10,000 customer records, with 500 missing age values, 500 missing customer types, and 500 missing city values.
- **Customer transaction activity:** Of the 10,000 customers, 6,335 have at least one recorded transaction, while 3,665 have no recorded transactions.
- **Transaction coverage:** The transaction data covers the period from March 2022 to March 2025.
- **Investment activity:** Customers hold investments across three investment types: Recurring Deposits, Fixed Deposits, and Mutual Funds.

Further analysis investigates financial performance, regional differences, account balances, transaction patterns, and investment behaviour.

## Analysis Workflow

The project follows a structured analytical process:

1. Data inspection and quality assessment using Python.
2. Data loading and relational modelling using MySQL.
3. SQL queries to investigate business questions.
4. Data preparation and modelling in Power BI.
5. Development of DAX measures and interactive dashboards.
6. Interpretation of results and identification of business patterns.
7. Automated monthly report generation using Power Automate Desktop.

# 
```mermaid
flowchart TD
    A["Source Banking Dataset"] --> B["Python: Data Inspection"]
    B --> C["Data Quality Assessment"]
    C --> D["MySQL: Data Loading and SQL Analysis"]
    D --> E["Power BI: Data Modelling"]
    E --> F["DAX Measures and Visualisations"]
    F --> G["Interactive Banking Dashboard"]
    G --> H["Business Insights and Reporting"]
```
## Files Included

### SQL

SQL scripts used to investigate branch financial performance, transaction activity, customer behaviour, account types, and investment patterns.

### Python

The `python/` folder contains notebooks and scripts for data inspection, quality assessment, and preparation.

### Power BI

The Power BI report contains visualisations covering branch performance, customer activity, transaction analysis, and investment behaviour.

### Reports

The `reports/` folder contains generated PDF reports and the Excel reporting log used by the Power Automate Desktop workflow.

### Final report

The `final_report/` folder can contain dashboard screenshots and supporting project documentation.

## Conclusion

This project demonstrates the use of SQL, Python, Excel, and Power BI to investigate banking performance across related branch, customer, and transaction datasets.

It moves beyond basic transaction reporting to explore branch financial performance, customer activity, account balances, investment preferences, and regional differences.

The project also demonstrates how Power Automate Desktop can support recurring business reporting by automating PDF exports and maintaining an Excel record of report generation.

Together, these tools show how data analysis and automation can support financial reporting, improve visibility of business performance, and provide insights for operational decision-making.

## Author

Lucy

Aspiring Data Analyst | SQL | MySQL | Python | Power BI | Data Analysis | Business Intelligence
