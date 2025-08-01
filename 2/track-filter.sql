SELECT Name, UnitPrice
FROM tracks
WHERE UnitPrice > 0.99 AND Name LIKE "W%"
ORDER BY Name