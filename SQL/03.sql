-- 03   Resolved tickets on blocked orders
-- Which cases still need release verification?
-- A. Summary
SELECT e.ResolutionStatus,COUNT(DISTINCT o.OrderID) AS orders
FROM Orders o JOIN Exceptions e USING(OrderID)
WHERE o.Status='Blocked' GROUP BY e.ResolutionStatus;

-- B. Investigation
SELECT o.OrderID,e.ExceptionID,e.Priority,e.AssignedTeam,e.OpenedDate
FROM Orders o JOIN Exceptions e USING(OrderID)
WHERE o.Status='Blocked' AND e.ResolutionStatus='Resolved'
ORDER BY CASE e.Priority WHEN 'High' THEN 1 WHEN 'Medium' THEN 2 ELSE 3 END,
         e.OpenedDate,o.OrderID;
