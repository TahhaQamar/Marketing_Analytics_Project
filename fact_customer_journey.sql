
-- THIS QUERY IS ONLY FOR UNDERSTANDING DATA LIKE DUPLICATES ETC
--****************************************************************

-- Common Table Expression(CTE) to identify & tag duplicate records

WITH DuplicateRecords AS(
   SELECT 
   JourneyID,
   CustomerID,
   ProductID,
   VisitDate, -- Select date of visit, which helps in determining the timeline of customer
   Stage,     -- Select stage of customer journey(e.g Awareness, Consideration etc)
   Action,    -- Select  action taken by customer(e.g View, clicks & purchase)
   Duration,  -- Select duration of action and interactions

   -- Use ROW_NUMBER() to assign a unique number to each records within the partition defined below
   ROW_NUMBER() OVER(
       -- PARTITION BY groups the row based on specified columns that should be unique
       PARTITION BY CustomerID, ProductID, VisitDate,Stage,Action
       -- ORDER By define how to order the rows within each partition(usually by unique identifier like JourneyID)
       ORDER BY JourneyID
   ) AS row_num -- This create a new column 'row_num'that numbers each row within its partition
FROM dbo.customer_journey
)


-- Select all records from CTEs where row_num >1 which indicated duplicate entries
SELECT * 
FROM DuplicateRecords
WHERE row_num > 1 --filters out first occurance(row_num=1) and only show duplicates(row_num>1)
ORDER BY JourneyID

-- *****************************************************************************
-- THIS QUERY IS 'TO FIXING' THE DATA  " The Main Query "
-- *****************************************************************************

-- Outer query selects the final cleaned and standardize data

SELECT 
    JourneyID,
    CustomerID,
    ProductID,
    VisitDate, 
    Stage,     
    Action, 
    COALESCE(Duration, avg_duration) AS Duration -- Replaces missing duartion with avg_duration
    FROM (
     -- Subquery to process and clean the data
    SELECT
    JourneyID,
    CustomerID,
    ProductID,
    VisitDate, 
    UPPER(Stage) AS Stage, -- Convet stage value to uppercase     
    Action,
    Duration, -- use duration directly  assuming its numeric value
    AVG(Duration) OVER (PARTITION BY VisitDate) AS avg_duration,
    ROW_NUMBER() OVER(
         PARTITION BY CustomerID, ProductID,VisitDate,UPPER(Stage), Action
         ORDER BY JourneyID
      )AS row_num -- Assigns a row number to each row within the partition to identify duplicates
   FROM dbo.customer_journey
  ) AS subquery -- Name the subquery for reference in the outer query
WHERE 
  row_num = 1; -- Keeps only the first occurance of each duplicate group identified in subquery