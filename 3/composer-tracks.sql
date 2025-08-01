SELECT Composer, COUNT(TrackId) AS TrackCount
FROM tracks
WHERE Composer IS NOT NULL
GROUP BY Composer
HAVING TrackCount > 10
ORDER BY TrackCount DESC