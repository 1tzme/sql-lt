SELECT p.Name AS Playlist, g.Name AS Genre, COUNT(t.TrackId) AS TrackCount
FROM playlists AS p
LEFT JOIN playlist_track AS pt
    ON p.PlaylistId = pt.PlaylistId
LEFT JOIN tracks AS t
    ON pt.TrackId = t.TrackId
LEFT JOIN genres AS g
    ON t.GenreId = g.GenreId
GROUP BY p.PlaylistId, p.Name, g.Name
ORDER BY p.Name ASC, TrackCount DESC