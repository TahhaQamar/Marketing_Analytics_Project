SELECT *
FROM dbo.engagement_data

-- Query to clean and normalize engagement_data table

SELECT 
  EngagementID,
  ContentID,
  CampaignID,
  ProductID,

-- Replace 'Socialmedia' with 'Social Media'

  UPPER(REPLACE
   (ContentType,
   'Socialmedia','Social Media')) AS ContentType,

-- Extract 'Views' part from column ViewsClicksCombined 

  LEFT(ViewsClicksCombined, 
    CHARINDEX('-', ViewsClicksCombined) - 1) AS Views,

-- Extract 'Clicks' from column ViewClicksCombined

  RIGHT(ViewsClicksCombined,
    LEN(ViewsClicksCombined) - 
    CHARINDEX('-',ViewsClicksCombined)) AS Clicks,

 -- Select number of likes content received
  Likes, 

  -- Change date format

  FORMAT(CONVERT(
     DATE,EngagementDate),
     'dd.MM.yyyy') as EngagementDate

FROM dbo.engagement_data
WHERE 
  ContentType != 'Newsletter';