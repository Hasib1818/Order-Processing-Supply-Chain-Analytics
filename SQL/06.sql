-- 06   Delay duration
-- How late were delayed deliveries?
-- A. Summary
WITH late AS (
 SELECT julianday(DeliveryDate)-julianday(PromisedDate) AS days
 FROM Fulfillment WHERE DeliveryDate>PromisedDate
)
SELECT COUNT(*) AS delayed,ROUND(AVG(days),2) AS mean_days,
       MAX(days) AS longest_days,SUM(days>3) AS over_three_days FROM late;

-- B. Investigation
SELECT OrderID,SiteID,PromisedDate,DeliveryDate,
       CAST(julianday(DeliveryDate)-julianday(PromisedDate) AS INT) AS days_late
FROM Fulfillment WHERE DeliveryDate>PromisedDate
ORDER BY days_late DESC,OrderID;
