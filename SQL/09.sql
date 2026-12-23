-- 09   Pricing differences
-- Which product categories account for the most quote deviations?
-- A. Summary
SELECT p.Category,COUNT(*) AS lines
FROM OrderLines l JOIN Rates r USING(ProductID) JOIN Products p USING(ProductID)
WHERE ROUND(l.QuotedUnitPriceEUR*100)<>ROUND(r.SimulatedUnitPriceEUR*100)
GROUP BY p.Category ORDER BY lines DESC;

-- B. Investigation
SELECT l.LineID,l.Quantity,l.QuotedUnitPriceEUR,r.SimulatedUnitPriceEUR,
 ROUND(l.Quantity*(l.QuotedUnitPriceEUR-r.SimulatedUnitPriceEUR),2) AS delta_eur
FROM OrderLines l JOIN Rates r USING(ProductID)
WHERE ROUND(l.QuotedUnitPriceEUR*100)<>ROUND(r.SimulatedUnitPriceEUR*100)
ORDER BY delta_eur DESC;
