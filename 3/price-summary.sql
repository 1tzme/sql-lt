SELECT MIN(UnitPrice) AS MinPrice,
    MAX(UnitPrice) AS MaxPrice,
    ROUND(AVG(UnitPrice), 2) AS AvgPrice,
    COUNT(DISTINCT UnitPrice) AS PriceOptions
FROM tracks