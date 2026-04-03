Use salesdb;
select * from sales;
SELECT 
  SUM(Price) AS TotalRevenue,
  COUNT(*) AS TotalOrders,
  AVG(Price) AS AverageOrderValue
FROM sales;

SELECT
Category,
  SUM(Quantity) AS TotalQuantitySold,
  COUNT(*) AS NumberOfOrders,
  SUM(Price) AS CategoryRevenue,
  ROUND(AVG(Price), 2) AS AvgProductPrice
FROM Sales
GROUP BY Category
ORDER BY TotalQuantitySold DESC;

SELECT 
  OrderID,
  CustomerName,
  COUNT(*) AS NumberOfOrders,
  SUM(Price) AS TotalSpending,
  AVG(Price) AS AvgOrderValue,
  MAX(OrderDate) AS LastPurchaseDate
FROM sales
GROUP BY OrderID, CustomerName
ORDER BY TotalSpending DESC
LIMIT 3;

SELECT
  OrderID,
  Product,
  Category,
  SUM(Quantity) AS TotalUnitsSold,
  COUNT(*) AS NumberOfOrders,
  SUM(Price) AS TotalRevenue,
  ROUND(AVG(Price), 2) AS AvgPrice
FROM sales
GROUP BY OrderID, Product, Category
ORDER BY TotalUnitsSold DESC
LIMIT 10; -- Top 10 products

SELECT 
  DATE_FORMAT(OrderDate, '%Y-%m') AS Month,
  COUNT(*) AS TotalOrders,
  SUM(Quantity) AS TotalUnitsSold,
  SUM(Price) AS MonthlyRevenue,
  ROUND(AVG(Price), 2) AS AvgOrderValue,
  COUNT(DISTINCT OrderID) AS UniqueCustomers
FROM sales
GROUP BY DATE_FORMAT(OrderDate, '%Y-%m')
ORDER BY Month;

SELECT 
    DATE_FORMAT(STR_TO_DATE(OrderDate, '%m/%d/%Y'), '%Y-%m') AS Month,
    COUNT(OrderID) AS TotalOrders,
    SUM(Quantity) AS TotalUnitsSold,
    ROUND(SUM(Price), 2) AS MonthlyRevenue,
    ROUND(AVG(Price), 2) AS AvgOrderValue,
    COUNT(DISTINCT CustomerName) AS UniqueCustomers
FROM sales
GROUP BY Month
ORDER BY Month ASC;