

-- Query to categorize products based on their price
SELECT
   ProductID,
   ProductName,
   Price,
  -- Categorizes the product into price categories
  CASE 
   WHEN Price < 50 Then 'Low'
   WHEN Price Between 50 AND 200 THEN 'Medium'
   Else 'High'
  END AS PriceCategory
FROM dbo.products;