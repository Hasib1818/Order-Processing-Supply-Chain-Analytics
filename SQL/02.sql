-- 02   Recorded reasons for holds
-- Which issues are most often recorded against blocked orders?
-- A. Summary
SELECT COALESCE(e.IssueType,'No ticket') AS reason,
       COUNT(DISTINCT o.OrderID) AS blocked
FROM Orders o LEFT JOIN Exceptions e USING(OrderID)
WHERE o.Status='Blocked'
GROUP BY e.IssueType ORDER BY blocked DESC, reason;

-- B. Investigation
SELECT o.OrderID,e.ExceptionID,e.IssueType,e.AssignedTeam
FROM Orders o LEFT JOIN Exceptions e USING(OrderID)
WHERE o.Status='Blocked' ORDER BY e.IssueType,o.OrderID;
