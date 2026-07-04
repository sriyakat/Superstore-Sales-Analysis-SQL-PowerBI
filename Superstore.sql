Select * From SuperStore;

--checking the how many category
Select Distinct Category from Superstore;


Select Distinct Region From Superstore; --NO DIFFERNT TYPE OF REGION AVAILABLE IN COLUMN

--Checking Null value in Table
Select * From Superstore
Where Sales is Null;                --No Null Value Present in Table 

--Calculate the Total Sales
Select Sum(Sales) as Total_Sales
from Superstore;                   --Total_sales is 2297200.85584933

--Total Profit
Select SUM(Profit) as Total_Profit
From Superstore;                   --Total_Profit is 286817.020810917

--Calculat AVG Sales
Select AVG(Sales) as Avg_Sales
From Superstore;                    --Avg_Sales is 229.858000385164

--Calculate Max Sales
Select MAX(Sales) AS Max_Sales
From Superstore;                    --Max_Sales is 22638.48046875


--Calculate MIN sales
Select MIN(Sales) as Min_Sales
From Superstore;                   --Min_Sales is 0.444000005722046


--Now Calculate Categories wise Sales & Profit
Select Category, 
Sum(Sales) as Total_Sales
From Superstore
Group BY Category;       --Office Supplies  719047.031283677
                         --Furniture        741999.793703437
                         --Technology       836154.030862212


Select Category,
Sum(Profit) As Total_Profit           --Office Supplies      122490.800647236
From Superstore                       --Furniture            18871.2727106512
Group BY Category;                    --Technology           145454.947453029


--Calculate region Wise Sales
Select Region,                                  --East         678781.237776518  
SUM(Sales) as Total_Sales                       --South        391721.905365348
From Superstore                                 --West         725457.823114276
Group BY Region;                                --Central      501239.889593184

Select * From Superstore;

--State Wise Sales
Select State,
Sum(Sales) as sales
From Superstore
Group By State
Order BY Sales DESC;


--Top 10 Customer 
Select Top 10 Customer_Name,
Sum(Sales) As Sales
From Superstore
Group BY Customer_Name
Order BY Sales DESC;


--Top 10 Product by Sales
SELECT Top 10
Product_Name,
SUM(Sales) AS Sales
FROM superstore
GROUP BY Product_Name
ORDER BY Sales DESC;


--Finaly calculate monthly sales
Select MONTH(Order_Date) as Month,
Sum(Sales) as Sales
From Superstore
Group BY MONTH(Order_Date)
Order BY Month;

SELECT
    Category,
    SUM(Sales) AS TotalSales,
    RANK() OVER (ORDER BY SUM(Sales) DESC) AS SalesRank
FROM Superstore
GROUP BY Category;