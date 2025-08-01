SELECT al.Title AS AlbumTitle, ar.Name AS Artist, COUNT(t.TrackId) AS TrackCount, ROUND(SUM(t.UnitPrice), 2) AS TotalPrice
FROM albums AS al
JOIN artists AS ar
    ON al.ArtistId = ar.ArtistId
JOIN tracks AS t
    ON a.AlbumId = t.AlbumId
GROUP BY al.AlbumId, al.Title, ar.Name
HAVING COUNT(t.TracksId) >= 5
ORDER BY TrackCount DESC