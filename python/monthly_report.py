"""Monthly MIS summary. Run from the project folder: python python/monthly_report.py Mar"""
import sys
import pandas as pd

month = sys.argv[1] if len(sys.argv) > 1 else "Dec"
sales = pd.read_csv("data/sales.csv")
expenses = pd.read_csv("data/expenses.csv")
pay = pd.read_csv("data/attendance.csv")

def by_branch(df, column):
    return df[df["Month"] == month].groupby("Branch")[column].sum()

report = pd.DataFrame({
    "Sales": by_branch(sales, "Sales"),
    "Gross Profit": by_branch(sales, "Gross Profit"),
    "Payroll": by_branch(pay, "Pay"),
    "Expenses": by_branch(expenses, "Amount"),
})
report["Net Profit"] = report["Gross Profit"] - report["Payroll"] - report["Expenses"]
report.to_csv(f"MIS_{month}.csv")
print(report)
