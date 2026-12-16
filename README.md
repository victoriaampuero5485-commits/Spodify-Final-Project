# Spodify-Final-Project

## Project Goals
The goalof this project was to take messy Spodify streamingdata from Kaggle and clean it up using SQL on Debeaver. I wanted to organize the data so it wouldbe easier to analze which songs and artists were the most streamed.
## Data Strucucture 
I spilt the original Spodify Most streamed songs datset into  3 tables;

 1. **artists**- artist_id, artist_name
-One row per unique artist

  2. **tracks**- track_id, track_name. Artist_id, released_year, released_month, released_day, streams, in_spodify_playlists, in_spodify_charts;
   -One row per song, linked to artists by artists_id

3. ++audio_features** -track_id,bmp, key, mod, danceabillity_pct, valence_pct, energy_pct, acousticness_pct, instumental_pct, liveness_pct, speechiness_pct
   -One row per song, linked to tracks by track_id
   Relationships: artists --> tracks --> audio_features

##SQL Queries and key insights
-Used CREATE TABLE to build the 3 tables
-Used INSERT INTO... SELECT DISTICT to fill artists without duplicates
-Used JOINs to connect tracks to artists and audio_features to tracks
-Used SELECT queries to find top streamed songs, mostcommon keys/modes, and compares danceabillity and energy

Key insight:the most streamed songs tend to have high danceability and energy, and a few artists show up over and over in the top streamed list. 
   
