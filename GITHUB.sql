#1.TABLE VIEW
SELECT * FROM chocolate_shipments;
#2.NUMBER OF TABLE COUNT
SELECT COUNT(*) AS Total_Rows
FROM chocolate_shipments;
#3.the first 10 records
SELECT *
FROM chocolate_shipments
LIMIT 10;
#4.table structure
DESCRIBE chocolate_shipments;
#5.Find the date range
SELECT
MIN(Shipdate) AS First_Shipment,
MAX(Shipdate) AS Last_Shipment
FROM chocolate_shipments;
#6.Count unique products
SELECT COUNT(DISTINCT PID) AS Total_Products
FROM chocolate_shipments; 
#7.Count unique salespersons
SELECT COUNT(DISTINCT SPID) AS Total_Salespersons
FROM chocolate_shipments;
#8.Count unique geographic locations
SELECT COUNT(DISTINCT GID) AS Total_Regions
FROM chocolate_shipments;
#9.Check for missing values
SELECT *
FROM chocolate_shipments
WHERE ShipmentID IS NULL
   OR SPID IS NULL
   OR PID IS NULL
   OR GID IS NULL
   OR Shipdate IS NULL
   OR Amount IS NULL
   OR Boxes IS NULL
   OR Order_Status IS NULL;
#10. Count each order status
SELECT
Order_Status,
COUNT(*) AS Total_Orders
FROM chocolate_shipments
GROUP BY Order_Status;
#11.Summary statistics
SELECT
MIN(Amount) AS Minimum_Sale,
MAX(Amount) AS Maximum_Sale,
AVG(Amount) AS Average_Sale,
SUM(Amount) AS Total_Sales
FROM chocolate_shipments;
#12.Box statistics
SELECT
MIN(Boxes) AS Minimum_Boxes,
MAX(Boxes) AS Maximum_Boxes,
AVG(Boxes) AS Average_Boxes,
SUM(Boxes) AS Total_Boxes
FROM chocolate_shipments;
#13.Top 10 largest shipments
SELECT *
FROM chocolate_shipments
ORDER BY Amount DESC
LIMIT 10;
#14.Top 10 largest box shipments
SELECT *
FROM chocolate_shipments
ORDER BY Boxes DESC
LIMIT 10;
#15.Total sales by product
SELECT
PID,
SUM(Amount) AS Total_Sales
FROM chocolate_shipments
GROUP BY PID
ORDER BY Total_Sales DESC;
#16.Total sales by salesperson
SELECT
SPID,
SUM(Amount) AS Total_Sales
FROM chocolate_shipments
GROUP BY SPID
ORDER BY Total_Sales DESC;
#17.Total sales by region
SELECT
GID,
SUM(Amount) AS Total_Sales
FROM chocolate_shipments
GROUP BY GID
ORDER BY Total_Sales DESC;
#18.Monthly sales
SELECT
YEAR(Shipdate) AS Year,
MONTH(Shipdate) AS Month,
SUM(Amount) AS Total_Sales
FROM chocolate_shipments
GROUP BY YEAR(Shipdate), MONTH(Shipdate)
ORDER BY Year, Month;
#19.Daily shipment count
SELECT
Shipdate,
COUNT(*) AS Shipments
FROM chocolate_shipments
GROUP BY Shipdate
ORDER BY Shipdate;
#20.Find duplicate Shipment IDs
SELECT
ShipmentID,
COUNT(*) AS Duplicate_Count
FROM chocolate_shipments
GROUP BY ShipmentID
HAVING COUNT(*) > 1;
#21.Top 5 shipment dates by sales
SELECT
Shipdate,
SUM(Amount) AS Total_Sales
FROM chocolate_shipments
GROUP BY Shipdate
ORDER BY Total_Sales DESC
LIMIT 5;