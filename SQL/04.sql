-- 04   ERP and CRM reconciliation
-- Which lines have conflicting quantities?
-- A. Summary
SELECT COUNT(*) AS lines, COUNT(DISTINCT OrderID) AS orders,
       SUM(CRMQuantity) AS crm, SUM(ERPQuantity) AS erp,
       SUM(ERPQuantity-CRMQuantity) AS net_units
FROM SystemMirror WHERE ERPQuantity<>CRMQuantity;

-- B. Investigation
SELECT m.OrderID,m.LineID,m.CRMQuantity,m.ERPQuantity,
       EXISTS(SELECT 1 FROM Exceptions e WHERE e.OrderID=m.OrderID
              AND e.IssueType='Cross-system quantity mismatch') AS has_ticket
FROM SystemMirror m WHERE m.ERPQuantity<>m.CRMQuantity
ORDER BY m.LineID;
