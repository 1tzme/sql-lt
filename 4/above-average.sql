SELECT t.Name AS TrackName, t.UnitPrice AS TrackPrice,
    (SELECT Name FROM genres WHERE GenreId = t.GenreId) AS Genre
FROM tracks AS t
WHERE t.UnitPrice > (SELECT AVG(UnitPrice) FROM tracks)
ORDER BY t.UnitPrice DESC