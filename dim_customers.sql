

-- SQL statment to join dim_customers with dim_geography 
-- to enrich customer data with geographic information

SELECT 
c.CustomerID,
c.CustomerName,
c.Email,
c.Age,
g.Country,
g.City
FROM dbo.customers as c
LEFT JOIN
dbo.geography as g
On
c.GeographyID = g.GeographyID;