-- 07   Inventory availability
-- Which stock positions need review?
-- A. Summary
SELECT SiteID, SUM(OnHandQty) AS on_hand,SUM(ReservedQty) AS reserved,
       SUM(OnHandQty-ReservedQty) AS available
FROM Inventory WHERE SnapshotDate='2025-12-31' GROUP BY SiteID;

-- B. Investigation
SELECT i.SiteID,p.SKU,i.OnHandQty-i.ReservedQty AS available
FROM Inventory i JOIN Products p USING(ProductID)
WHERE i.SnapshotDate='2025-12-31' AND i.OnHandQty-i.ReservedQty<20
ORDER BY available;
