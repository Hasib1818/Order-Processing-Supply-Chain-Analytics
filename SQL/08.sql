-- 08   Return record validation
-- Which returns lack an original order and product match?
-- A. Summary
WITH checks AS (
 SELECT r.ReturnID,EXISTS(
  SELECT 1 FROM OrderLines l
  WHERE l.OrderID=r.OrderID AND l.ProductID=r.ProductID
 ) AS found FROM Returns r
)
SELECT COUNT(*) AS requests,SUM(found) AS matched,SUM(1-found) AS unmatched,
       ROUND(100.0*AVG(1-found),2) AS unmatched_pct FROM checks;

-- B. Investigation
SELECT r.ReturnID,r.OrderID,r.ProductID,r.ReturnReason,r.ReturnStatus
FROM Returns r WHERE NOT EXISTS (
 SELECT 1 FROM OrderLines l
 WHERE l.OrderID=r.OrderID AND l.ProductID=r.ProductID
) ORDER BY r.ReturnReason,r.ReturnID;
