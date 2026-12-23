-- 05   Delivery reliability by site
-- How do the sites compare?
-- A. Summary
SELECT s.SiteName,COUNT(*) AS deliveries,
       SUM(f.DeliveryDate<=f.PromisedDate) AS on_time,
       SUM(f.DeliveryDate>f.PromisedDate) AS late,
       ROUND(100.0*AVG(f.DeliveryDate<=f.PromisedDate),2) AS on_time_pct
FROM Fulfillment f JOIN Sites s USING(SiteID)
GROUP BY s.SiteID,s.SiteName ORDER BY on_time_pct DESC;

-- B. Investigation
SELECT COUNT(*) AS deliveries,SUM(DeliveryDate<=PromisedDate) AS on_time,
       SUM(DeliveryDate>PromisedDate) AS late,
       ROUND(100.0*AVG(DeliveryDate<=PromisedDate),2) AS on_time_pct
FROM Fulfillment;
