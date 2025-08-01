SELECT Composer AS ComposerName, COUNT(TrackId) AS TrackCount, COUNT(DISTINCT GenreId) AS GenreCount
FROM tracks
WHERE Composer IS NOT NULL
GROUP BY Composer
HAVING COUNT(DISTINCT GenreId) > 1
ORDER BY GenreCount DESC