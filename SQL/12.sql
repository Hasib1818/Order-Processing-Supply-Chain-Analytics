-- 12   Contract expiry
-- Which agreements need renewal review?
-- A. Summary
SELECT c.CustomerSegment, COUNT(*) AS contracts,
       SUM(k.ExpiryDate<'2025-12-31') AS expired,
       SUM('2025-12-31' BETWEEN k.StartDate AND k.ExpiryDate) AS active,
       SUM(k.StartDate<='2025-12-31' AND k.ExpiryDate BETWEEN
           '2025-12-31' AND date('2025-12-31','+30 days')) AS due_0_to_30
FROM Contracts k JOIN Customers c USING(CustomerID)
GROUP BY c.CustomerSegment;

-- B. Investigation
SELECT ContractID,CustomerID,Entitlement,ExpiryDate FROM Contracts
WHERE StartDate<='2025-12-31'
 AND ExpiryDate BETWEEN '2025-12-31' AND date('2025-12-31','+30 days')
ORDER BY ExpiryDate;
