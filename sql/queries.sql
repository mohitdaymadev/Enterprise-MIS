-- 1. Monthly sales and gross profit
SELECT Month,SUM(Sales),SUM(Gross_Profit) FROM sales GROUP BY Month;

-- 2. Branch ranking
SELECT Branch,SUM(Sales) s,RANK() OVER(ORDER BY SUM(Sales) DESC) FROM sales GROUP BY Branch;

-- 3. Top 10 executives with join
SELECT s.Emp_ID,e.Branch,SUM(s.Sales) t FROM sales s JOIN employees e ON e.Emp_ID=s.Emp_ID GROUP BY s.Emp_ID,e.Branch ORDER BY t DESC LIMIT 10;

-- 4. Best product per category
SELECT Category,Product,t FROM (SELECT Category,Product,SUM(Sales) t,ROW_NUMBER() OVER(PARTITION BY Category ORDER BY SUM(Sales) DESC) k FROM sales GROUP BY Category,Product) WHERE k=1;

-- 5. Running total of sales by branch
WITH m AS (SELECT Branch,Month,SUM(Sales) s FROM sales GROUP BY Branch,Month) SELECT Branch,Month,SUM(s) OVER(PARTITION BY Branch ORDER BY instr('JanFebMarAprMayJunJulAugSepOctNovDec',Month)) FROM m;

-- 6. Supplier performance
SELECT Supplier,SUM(Amount),AVG(Lead_Days) FROM purchases GROUP BY Supplier;

-- 7. Expense by head
SELECT Head,SUM(Amount) FROM expenses GROUP BY Head;

-- 8. Low attendance months by employee
SELECT Emp_ID,COUNT(*) FROM attendance WHERE Attendance_pct<0.8 GROUP BY Emp_ID HAVING COUNT(*)>=3;
