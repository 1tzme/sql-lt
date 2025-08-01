SELECT g.Name, (SELECT COUNT(*) FROM tracks WHERE GenreId = g.GenreId) AS TrackCount
FROM genres AS g
ORDER BY TrackCount DESC