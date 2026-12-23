-- 01   Order status
-- How large is the outstanding portfolio?
-- A. Summary
SELECT Status, COUNT(*) AS orders,
       ROUND(100.0*COUNT(*)/(SELECT COUNT(*) FROM Orders),2) AS pct
FROM Orders GROUP BY Status ORDER BY orders DESC;

-- B. Investigation
SELECT COUNT(*) AS outstanding, SUM(Status='Blocked') AS blocked,
       ROUND(100.0*SUM(Status='Blocked')/COUNT(*),2) AS blocked_pct
FROM Orders WHERE Status<>'Completed';
