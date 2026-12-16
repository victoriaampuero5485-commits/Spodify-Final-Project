CREATE TABLE SpodifyMostStreamedSongs (
track_name TEXT,
artist_name TEXT, 
artist_count INTEGER,
released_year INTEGER, 
released_month INTEGER, 
released_day INTEGER, 
in_spodify_playlists INTEGER, 
in_apple_charts INTEGER,
in_apple_playlists INTEGER, 
in_deezer_playlists INTEGER,
in_deezer_charts INTEGER,
in_shazam_charts INTEGER,
bpm INTEGER, 
key TEXT,
mode TEXT,
danceability_pct INTEGER,
valence_pct INTEGER,
energy_pct INTEGER,
acousticness_pct INTEGER,
instrumentalness_pct INTEGER,
liveness_pct INTEGER,
speechies_pct INTEGER,
cover_url TEXT
);



DROP TABLE IF EXISTS 
audio_features;
DROP TABLE IF EXISTS tracks;
DROP TALBE IF EXISTS artists; 

--1. ARTIST 
CREATE TABLE artists( 
artists_id INTEGER PRIMARY KEY 
AUTOINCREMENT, 
artist_name TEXT UNIQUE 
); 
INSERT INTO artists 
(artist_name)
SELECT DISTINCT artist_name
FROM Spodify_Most_Streamed_Songs
WHERE artist_name IS NOT NULL;

SELECT COUNT(*) AS songs_in_source FROM SpodifyMostStreamedSongs;


--2. TRACKS
CREATE TABLE tracks(
track_id INTEGER PRIMARY KEY 
AUTOINCREMENT,
track_name TEXT, 
artist_id INTEGER,
released_year INTEGER,
released_month INTEGER,
released_day INTEGER,
streams INTEGER,
in_spodify_playlists INTEGER,
in_spodify_charts INTEGER,
cover_url TEXT,
FOREIGN KEY(artist_id)
REFERENCES artists(artist_id)
);


INSERT INTO tracks (track_name,
artist_id, released_year, 
released_month, released_day,
streams, in_spodify_playlists, 
in_spodify_charts, cover_url)
SELECT 
s.track_name,
a. artist_id,
s. released_year,
s. released_month, 
s.released_day,
CAST(REPLACE(s.treams, ',',
'') AS INTEGER), 
s.in_spodify_playlists,
s,in_spodify_charts,
s.cover_url
FROM SpodifyMostStreamedSongs s
JOIN artists a ON a.artist_name
=s.artist_name;






--3. AUDIO_FEATURES
CREATE TABLE audio_features(
track_id INTEGER PRIMARY KEY,
bpm INTEGER,
key TEXT,
mode TEXT,
danceability_pct INTEGER,
valence_pct INTEGER,
energy_pct INTEGER,
acousticness_pct INTEGER,
instrumentalness_pct INTEGER,
liveness_pct INTEGER,
speechiness_pct INTEGER,
FOREIGN KEY(track_id)
REFERENCES tracks(track_id)
);

INSERT INTO audio_features
(track_id, bpm, key, mode, danceability_pct, valence_pct, energy_pct, acousticness_pct,
instrumentalness_pct, liveness_pct, speechiness_pct)
SELECT 
t. tracks_id,
s.bqm,
s.key,
s.mode,
s.danceability_pct,
s.valence_pct,
s.energy_pct, 
s.acousticness_pct,
s.instrumentalness_pct,
liveness_pct,
s.speechiness_pct
FROM SpodifyMostStreamedSongs s
JOIN artists on a.artist_name 
= s.artist_name
JOIN tracks t ON t.track_name=
s.track_name and t.artist_id=a.artist_id;






