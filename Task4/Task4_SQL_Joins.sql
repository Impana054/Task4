-- Task 4: SQL Intermediate – Joins
-- Dataset: Chinook Database

-- 1. INNER JOIN: Customers with Orders
SELECT
    c.CustomerId,
    c.FirstName,
    c.LastName,
    i.InvoiceId,
    i.InvoiceDate,
    i.Total
FROM Customer c
INNER JOIN Invoice i
    ON c.CustomerId = i.CustomerId;

-- 2. LEFT JOIN: Customers without Orders
SELECT
    c.CustomerId,
    c.FirstName,
    c.LastName,
    c.Email
FROM Customer c
LEFT JOIN Invoice i
    ON c.CustomerId = i.CustomerId
WHERE i.InvoiceId IS NULL;

-- 3. Revenue per Product
SELECT
    t.Name AS ProductName,
    SUM(il.Quantity * il.UnitPrice) AS TotalRevenue
FROM InvoiceLine il
JOIN Track t
    ON il.TrackId = t.TrackId
GROUP BY t.Name
ORDER BY TotalRevenue DESC;

-- 4. Category-wise Revenue
SELECT
    g.Name AS Category,
    SUM(il.Quantity * il.UnitPrice) AS Revenue
FROM InvoiceLine il
JOIN Track t ON il.TrackId = t.TrackId
JOIN Genre g ON t.GenreId = g.GenreId
GROUP BY g.Name
ORDER BY Revenue DESC;


-- 5. Sales in USA between specific dates
SELECT
    i.InvoiceId,
    i.InvoiceDate,
    c.Country,
    i.Total
FROM Invoice i
INNER JOIN Customer c
    ON i.CustomerId = c.CustomerId
WHERE c.Country = 'USA'
  AND i.InvoiceDate BETWEEN '2013-01-01' AND '2014-12-31';

  
