SELECT Name, UnitPrice
FROM tracks
WHERE LOWER(Name) LIKE "%love%"
ORDER BY Name ASC