-- 11   Financial performance
-- What margin was earned on invoices linked to 2025 orders?
-- A. Summary
SELECT ROUND(SUM(i.NetRevenueEUR),2) AS revenue,
       ROUND(SUM(i.SimulatedCostEUR),2) AS cost,
       ROUND(SUM(i.NetRevenueEUR-i.SimulatedCostEUR),2) AS gross_profit,
       ROUND(100.0*SUM(i.NetRevenueEUR-i.SimulatedCostEUR)
         /NULLIF(SUM(i.NetRevenueEUR),0),2) AS margin_pct
FROM Invoices i JOIN Orders o USING(OrderID)
WHERE o.OrderDate>='2025-01-01' AND o.OrderDate<'2026-01-01';

-- B. Investigation
SELECT substr(i.InvoiceDate,1,4) AS invoice_year,ROUND(SUM(i.NetRevenueEUR),2) AS eur
FROM Invoices i JOIN Orders o USING(OrderID)
WHERE o.OrderDate>='2025-01-01' AND o.OrderDate<'2026-01-01'
GROUP BY invoice_year;
