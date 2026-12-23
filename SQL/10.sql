-- 10   Invoice reconciliation
-- Do invoice amounts agree with quoted quantities and prices?
-- A. Summary
WITH expected AS (
 SELECT OrderID,SUM(Quantity*CAST(ROUND(QuotedUnitPriceEUR*100) AS INTEGER)) AS cents
 FROM OrderLines GROUP BY OrderID
), audit AS (
 SELECT i.InvoiceID,i.OrderID,i.NetRevenueEUR,e.cents,
        CAST(ROUND(i.NetRevenueEUR*100) AS INTEGER)-e.cents AS delta
 FROM Invoices i LEFT JOIN expected e USING(OrderID)
)

SELECT COUNT(*) AS invoices, SUM(delta=0) AS matched,
       SUM(delta<>0) AS flagged,SUM(delta IS NULL) AS missing,
       ROUND(100.0*SUM(delta=0)/COUNT(*),2) AS accuracy_pct,
       SUM(delta)/100.0 AS net_delta_eur FROM audit;

-- B. Investigation
WITH expected AS (
 SELECT OrderID,SUM(Quantity*CAST(ROUND(QuotedUnitPriceEUR*100) AS INTEGER)) AS cents
 FROM OrderLines GROUP BY OrderID
), audit AS (
 SELECT i.InvoiceID,i.OrderID,i.NetRevenueEUR,e.cents,
        CAST(ROUND(i.NetRevenueEUR*100) AS INTEGER)-e.cents AS delta
 FROM Invoices i LEFT JOIN expected e USING(OrderID)
)

SELECT InvoiceID,OrderID,cents/100.0 AS expected_eur,NetRevenueEUR,
       delta/100.0 AS difference_eur
FROM audit WHERE delta<>0 OR delta IS NULL ORDER BY ABS(delta) DESC;
