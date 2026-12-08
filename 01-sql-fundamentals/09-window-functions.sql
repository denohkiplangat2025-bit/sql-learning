  --TIME GAP ANALYSIS
--find the number of days between each order and previous order
SELECT
    OrderID,
    OrderDate CurrentOrderDate,
    LAG(OrderDate) OVER(ORDER BY OrderDate)PreviousOrderDate,
    DATEDIFF(day, LAG(OrderDate) OVER(ORDER BY OrderDate),OrderDate)NrOfDays
FROM Sales.Orders

====================================================================================================================================
-- AGGREGATE FUNCTIONS
--find the total number of orders
SELECT
COUNT(*)
FROM Sales.Orders

===================================================================================================================================
--find the total sales of all orders
SELECT
COUNT(*) AS total_nr_orders,
SUM(Sales) AS total_orders
FROM Sales.Orders

===================================================================================================================================

--find the average sales of all orders
SELECT
COUNT(*) AS total_nr_orders,
SUM(Sales) AS total_sales,
AVG(Sales) AS avg_sales
FROM Sales.Orders

====================================================================================================================================
--find the highest sales of all orders
SELECT
	COUNT(*) AS total_nr_orders,
	SUM(Sales) AS total_sales,
	AVG(Sales) AS avg_sales,
	MAX(Sales) AS highest_sales
FROM Sales.Orders

===================================================================================================================================
--find the lowest sales of all orders
SELECT
    COUNT(*) AS total_nr_orders,
    SUM(Sales) AS total_sales,
    AVG(Sales) AS avg_sales,
    MAX(Sales) AS highest_sales,
    MIN(Sales) AS lowest_sales
FROM Sales.Orders

====================================================================================================================================
/*
               WINDOW FUNCTION
perform calculations(e.g aggregation) on a specific subset of data, without losing the level of details of rows
    GROUP BY
simple aggregation
    WINDOW
aggregation + keep details
   GROUP BY Functions, Aggregate Functions
COUNT(expr)
SUM(expr)
AVG(expr)
MIN(expr)
MAX(expr)
   WINDOW Functions, Aggregate Functions
COUNT(expr)
SUM(expr)
AVG(expr)
MIN(expr)
MAX(expr)
   WINDOW Functions, Rank Functions
ROW_NUMBER()
RANK()
DENSE_RANK()
CUME_DIST()
PERCENT_RANK()
NTILE(n)
*/
=======================================================================================================================================
/*
        WINDOW  FUNCTIONS, Value(Analytics) Functions
LEAD(expr, offset, default)
LAG(expr, offset, default)
FIRST_VALUE(expr)
*/
--find the total Sales Across all orders
SELECT
SUM(Sales)
FROM Sales.Orders
========================================================================================================================================
--find the total sales for each product
SELECT
	ProductID,
	SUM(Sales) TotalSales
FROM Sales.Orders
GROUP BY ProductID

========================================================================================================================================

--find the total sales for each product, additionally provide details such orderID and order date
SELECT
OrderID,
OrderDate,
ProductID,
SUM(Sales) OVER(PARTITION BY ProductID) TotalSalesByProducts
FROM Sales.Orders

========================================================================================================================================

/*
              OVER CLAUSE
tells sql that function used is a window function.
it defines a window or subset of data

PARTITION CLAUSE
divides the dataset into windows (Partitions)
PARTITION BY divides the rows into groups, based on the columns
              syntax
SUM(Sales) OVER(PARTITION BY Product)
calculation is done individually on each window 
SUM(Sales) OVER- Total sales across all rows(Entire Result Set)
*/
--find the total sales across all orders additionally provide details such order id & order date
SELECT
    OrderID,
    OrderDate,
    SUM(Sales) OVER() TotalSales
FROM Sales.Orders

========================================================================================================================================

--find the total sales for each product, additionally provide details such order id and order date
SELECT
	OrderID,
	OrderDate,
	ProductID,
	SUM(Sales) OVER(PARTITION BY ProductID) TotalSales
FROM Sales.Orders

=======================================================================================================================================

--find the total sales across all orders
--find the total sales for each product
--additionally provide details such order Id, order date
SELECT
	OrderID,
	OrderID,
	Sales,
	SUM(Sales) OVER() TotalSales,
    SUM(Sales) OVER(PARTITION BY ProductID) TotalSalesByProducts
FROM Sales.Orders

======================================================================================================================================

--find the total sales for each combination of product and order status
SELECT
	OrderID,
	OrderDate,
	ProductID,
	OrderStatus,
	Sales,
	SUM(Sales) OVER() TotalSales,
	SUM(Sales) OVER(PARTITION BY ProductID) SalesByProducts,
	SUM(Sales) OVER(PARTITION BY ProductID, OrderStatus) SalesByProductsAndStatus
FROM Sales.Orders

=======================================================================================================================================
/*    WINDOW FRAME CLAUSE
--defines a subset of rows within each window that is relevant for the calculation
      EXAMPLES
  AVG(Sales) OVER(PARTITION BY Category ORDER BY OrderDate Rows BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING)

     FRAME TYPES
rows
range

    Frame Boundary(Lower Value)
CURRENT ROW
N PRECEDING
UNBOUNDED PRECEDING

   Frame Boundary(Higher Value)
CURRENT ROW
N FOLLOING
UNBOUNDED FOLLOWING 

*/
===========================================================================================================================
SELECT
OrderID,
OrderDate,
OrderStatus,
Sales,
SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) TotalSales
FROM Sales.Orders
===========================================================================================================================
/*
         COMPACT FRAME
for only PRECEDING , the CURRENT ROW can be skipped
         NORMAL FORM
(ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING)
         SHORT FORM 
(ROWS 2 FOLLOWING)
         DEFAULT FRAME
sql used default frame , if ORDER BY is used without FRAME
*/

==========================================================================================================================
/*
       WINDOW FUNCTIONS
           4#. RULES
   #1 RULE
window functions can only be used in SELECT and ORDER BY clauses
   #2 RULE
nesting window functions is not allowed!
   #3 RULE
sql execute window functions after WHERE clause

*/
==========================================================================================================================
-- find the total sales for each order status, onlyfor two products 101 and 102
SELECT
    OrderID,
    OrderDate,
    OrderStatus,
    ProductID,
    Sales,
    SUM(Sales) OVER(PARTITION BY OrderStatus) TotalSales
FROM Sales.Orders
WHERE ProductID IN (101,102)

==========================================================================================================================
 #4 RULE
window function can be used together with GROUP BY in the same query , ONLY if the same columns are used.

--rank customer based on their total sales
SELECT
CustomerID,
SUM(Sales)TotalSales,
RANK() OVER(ORDER BY SUM(Sales) DESC) RankCustomers
FROM Sales.Orders
GROUP BY CustomerID

==========================================================================================================================
/*
         AGGREGATE WINDOW FUNCTION
syntax example
AVG(Sales) OVER(PARTITION BY ProductID ORDER BY Sales)
         COUNT()
returns the number of rows within a window
syntax examples
         COUNT(*) OVER(PARTITION BY Product)
finds the total number of orders for each product.
counts all the rows in a table, regardeless of wether any value is NULL.
         COUNT(Sales) OVER(PARTITION BY Product)
finds the total number of sales for each product
        COUNT(column)
counts the number of non-NULL values in the column
        COUNT(Product) OVER(PARTITION BY Product)
counts the total number of rows, including duplicates, not the unique values!    
*/

===========================================================================================================================
--find the total number of Orders
SELECT
COUNT(*) TotalOrders
FROM Sales.Orders

===========================================================================================================================
--find the total number of orders additionally provide details such as Order id & order date
SELECT
	OrderID,
	OrderDate,
	COUNT(*) OVER() TotalOrders
FROM Sales.Orders

===========================================================================================================================
--find the total orders for each customers
SELECT
	OrderID,
	OrderDate,
	CustomerID,
	COUNT(*) OVER() TotalOrders,
	COUNT(*) OVER(PARTITION BY CustomerID) OrdersByCustomers
FROM Sales.Orders

==========================================================================================================================
--find the total number of customers, additionally provide all customers details
SELECT
*,
COUNT(*) OVER() TotalCustomers
FROM Sales.Customers

==========================================================================================================================
--find the total number of scores for the customers
SELECT
*,
COUNT(*) OVER() TotalCustomers,
COUNT(Score) OVER() TotalScores
FROM Sales.Customers

=========================================================================================================================