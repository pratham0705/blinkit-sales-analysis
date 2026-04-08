SELECT * FROM Blinkit_data

--data cleaning
SELECT DISTINCT Item_Fat_Content FROM Blinkit_data
--item fat content column update
UPDATE Blinkit_data
SET Item_Fat_Content = 
CASE
WHEN Item_Fat_Content IN ('LF' , 'LOW FAT') THEN 'Low Fat'
WHEN Item_Fat_Content = 'reg' THEN 'Regular'
ELSE Item_Fat_Content
END
--total sales
SELECT SUM(Sales) AS Total_Sales FROM Blinkit_data
SELECT CONCAT(CAST(SUM(Sales)/1000000 AS DECIMAL(10,2)),' M') AS Total_Sales_Millions FROM Blinkit_data
--average sales
SELECT CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales FROM Blinkit_data
--no. of items
SELECT COUNT(*) AS Total_Items FROM Blinkit_data
--avg rating
SELECT CAST(AVG(rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM Blinkit_data
WHERE Outlet_Establishment_Year = 2020
--KPI's by fat content
SELECT Item_Fat_Content,
	CONCAT(CAST(SUM(Sales)/1000 AS DECIMAL(10,2)),' K') AS Total_Sales_Thousands,
	CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
	COUNT(*) AS Total_Items,
	CAST(AVG(rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM Blinkit_data
GROUP BY Item_Fat_Content
ORDER BY Total_Sales_Thousands DESC
--KPI's by item type
SELECT TOP 5 Item_Type,
	CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
	CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
	COUNT(*) AS Total_Items,
	CAST(AVG(rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM Blinkit_data
GROUP BY Item_Type
ORDER BY Total_Sales DESC
--Fat Content by Outlet for Total Sales
SELECT Outlet_Location_type,
	ISNULL([Low Fat],0) AS Low_Fat,
	ISNULL([Regular],0) AS Regular
FROM
(
SELECT Item_Fat_Content,Outlet_Location_Type,CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales
FROM Blinkit_data
GROUP BY Item_Fat_Content,Outlet_Location_Type
) AS SourceTable
PIVOT
(
SUM (Total_Sales)
FOR Item_Fat_Content IN ([Low Fat],[Regular])
) AS PivotTable
ORDER BY Outlet_Location_Type
--Total Sales By Outlet Establishment
SELECT Outlet_Establishment_Year,CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales
FROM Blinkit_data
GROUP BY Outlet_Establishment_Year
ORDER BY Outlet_Establishment_Year 
--%sales by outlet size
SELECT Outlet_Size,
       CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
       CAST(SUM(Sales) * 100.0 / SUM(SUM(Sales)) OVER() AS DECIMAL(10,2)) AS Sales_Percentage
FROM Blinkit_data
GROUP BY Outlet_Size
ORDER BY Sales_Percentage DESC;
--sales by oulet location
SELECT Outlet_Location_Type,
	CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
	CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
	COUNT(*) AS Total_Items,
	CAST(AVG(rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM Blinkit_data
GROUP BY Outlet_Location_Type
ORDER BY Total_Sales DESC
--all metrics by outlet type
SELECT Outlet_Type,
	CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
	CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
	COUNT(*) AS Total_Items,
	CAST(AVG(rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM Blinkit_data
GROUP BY Outlet_Type
ORDER BY Total_Sales DESC
