/* Question 1
How many suppliers are there?
*/
SELECT
 COUNT(*)
FROM
 Suppliers;

/* Question 2
What is the sum of all employee salaries?
*/
SELECT SUM(Salary) 
FROM
 Employees;

/* Question 3
What is the price of the cheapest item that Northwind sells?
*/
SELECT 
MIN(UnitPrice)
FROM 
Products;

/* Question 4
What is the average price of items that Northwind sells?
*/
SELECT 
AVG(UnitPrice)
FROM 
Products;

/* Question 5
What is the price of the most expensive item that Northwind sells?
*/
SELECT
 MAX(UnitPrice)
FROM
 Products;

/* Question 6
What is the supplier ID of each supplier and the number of items they supply?
*/
SELECT
 SupplierID,
       COUNT(*) 
FROM 
Products
GROUP BY 
SupplierID;

/* Question 7
What is the category ID of each category and the average price of each item in the category?
*/
SELECT
 CategoryID,
       AVG(UnitPrice)
FROM 
Products
GROUP BY
 CategoryID;

/* Question 8
For suppliers that provide at least 5 items, show supplier ID and number of items supplied.
*/
SELECT
 SupplierID,
       COUNT(*)
FROM
 Products
GROUP BY 
SupplierID
HAVING COUNT(*) >= 5;

/* Question 9
List the product ID, product name, and inventory value
(UnitPrice * UnitsInStock).
Sort by value descending, then product name.
*/
SELECT 
ProductID,
       ProductName,
       UnitPrice * UnitsInStock
FROM 
Products
ORDER BY 
InventoryValue DESC,
         ProductName ASC;