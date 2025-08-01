SELECT t.Name AS TrackName, (SELECT Name FROM genres WHERE GenreId = t.GenreId) AS Genre, t.UnitPrice AS TrackPrice
FROM tracks AS t
WHERE t.UnitPrice = (SELECT MAX(UnitPrice) FROM tracks WHERE GenreId = t.GenreId)
ORDER BY (SELECT Name FROM genres WHERE GenreId = t.GenreId) ASC, TrackName ASC