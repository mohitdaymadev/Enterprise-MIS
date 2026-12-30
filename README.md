# Enterprise MIS (Excel, SQL, Python)

An integrated management information system for a six-branch electronics distributor, connecting **sales, purchases, inventory, HR and finance**.

> Practice project on randomly generated sample data. Not a real company.

![Executive dashboard](images/executive.png)

## Business questions
- Are branches meeting their sales targets?
- What is the monthly profit after payroll and branch expenses?
- Which products need reordering?
- How do headcount, attendance and pay compare by department?

## Headline figures (sample data)
| Measure | Value |
|---|---|
| Sales | ₹922,572,850 |
| Gross profit | ₹203,188,503 |
| Net profit (before tax and depreciation) | ₹59,082,918 |
| Net margin | 6.4% |

## Branch scorecard
| Branch | Sales (₹) | Achievement | Net profit (₹) | Rank | Status |
|---|---|---|---|---|---|
| Bhiwadi | 162,890,850 | 105.8% | 10,089,911 | 5 | Green |
| Gurugram | 138,437,750 | 89.9% | 3,872,386 | 6 | Red |
| Jaipur | 163,875,200 | 106.4% | 10,511,690 | 4 | Green |
| Noida | 156,221,500 | 101.4% | 12,351,533 | 1 | Green |
| Delhi | 151,445,900 | 98.3% | 11,308,620 | 2 | Amber |
| Dehradun | 149,701,650 | 97.2% | 10,948,778 | 3 | Amber |

## Modules
| Module | Sheets | What it does |
|---|---|---|
| Executive | Exec_Dashboard, PnL, Branch_Score, Branch_View | KPIs, profit and loss, ranking, branch dropdown |
| Sales | Sales_Dashboard, Sales_Report | Product, category and executive performance |
| Operations | Ops_Dashboard, Inventory | Purchases, stock, reorder flags, suppliers |
| HR | HR_Dashboard, HR_Report | Headcount, attrition, attendance, payroll |
| Data | Products, Branches, Employees, Sales, Purchases, Expenses, Attendance | Master and transaction tables |

## Dashboards
![Sales](images/sales.png)
![Operations](images/operations.png)
![HR](images/hr.png)

## Data model
```mermaid
erDiagram
    PRODUCTS ||--o{ SALES : sold
    PRODUCTS ||--o{ PURCHASES : bought
    EMPLOYEES ||--o{ SALES : makes
    EMPLOYEES ||--o{ ATTENDANCE : records
    BRANCHES ||--o{ SALES : has
    BRANCHES ||--o{ EXPENSES : incurs
```

## Dataset
| File | Rows |
|---|---|
| sales.csv | 12,000 |
| attendance.csv | 3,276 |
| purchases.csv | 720 |
| expenses.csv | 360 |
| employees.csv | 300 |
| products.csv | 20 |

## Business rules
- Gross profit = sales − cost of goods sold
- Net profit = gross profit − payroll − branch expenses
- Pay = salary × present days / 26
- Closing stock = opening + purchased − sold
- Status: Green at 100% of target or more, Amber from 95%, otherwise Red
- Targets, reorder level (100 units) and opening stock are assumed. No tax, PF or ESI.
- Active or Left is the year-end status; employees marked Left have no attendance rows.

## How to use
1. Open `Enterprise-MIS.xlsx` in Excel and start at **Home**.
2. Choose a branch from the yellow cell in **Branch_View**.
3. Run `python python/monthly_report.py Mar` for a month's branch report (needs pandas).
4. Import the CSVs as tables to run `sql/queries.sql` (window functions and joins).

Formulas cover the existing rows. Extend the ranges if you add data.

## Skills demonstrated
Excel (SUMIFS, COUNTIFS, AVERAGEIFS, RANK, data validation, conditional formatting, charts), SQL (joins, CTEs, window functions), Python (pandas), P&L and KPI design.

## Future work
Power BI version, Pivot Tables, Power Query refresh.

## Author
**Mohit Dayma** · BCA, Uttaranchal University · Bhiwadi, Rajasthan
