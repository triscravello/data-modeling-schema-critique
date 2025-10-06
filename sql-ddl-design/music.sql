-- from the terminal run:
-- psql < music.sql

DROP DATABASE IF EXISTS music;

CREATE DATABASE music;

\c music

CREATE TABLE artists (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE albums (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  release_date DATE NOT NULL
);

CREATE TABLE producers (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE songs
(
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  duration_in_seconds INTEGER NOT NULL,
  album_id INTEGER REFERENCES albums(id)
);

CREATE TABLE song_artists (
  song_id INTEGER REFERENCES songs(id),
  artist_id INTEGER REFERENCES artists(id),
  PRIMARY KEY (song_id, artist_id)
);

CREATE TABLE song_producers (
  song_id INTEGER REFERENCES songs(id),
  producer_id INTEGER REFERENCES producers(id),
  PRIMARY KEY (song_id, producer_id)
);

INSERT INTO artists (name) VALUES 
  ('Hanson'),
  ('Queen'),
  ('Mariah Cary'),
  ('Boyz II'),
  ('Lady Gaga'),
  ('Bradley Cooper'),
  ('Nickelback'),
  ('Jay Z'),
  ('Alicia Keys'),
  ('Katy Perry'),
  ('Juicy J'),
  ('Maroon 5'),
  ('Christina Aguilera'),
  ('Avril Lavigne'),
  ('Destiny''s Child');

INSERT INTO albums (title, release_date) VALUES 
  ('Middle of Nowhere', '1997-04-15'),
  ('A Night at the Opera', '1975-10-31'),
  ('Daydream', '1995-11-14'),
  ('A Star Is Born', '2018-09-27'),
  ('Silver Side Up', '2001-08-21'),
  ('The Blueprint 3', '2009-10-20'),
  ('Prism', '2013-12-17'),
  ('Hands All Over', '2011-06-21'),
  ('Let Go', '2002-05-14'),
  ('The Writing''s on the Wall', '1999-11-07');

INSERT INTO producers (name) VALUES 
  ('Dust Brothers'),
  ('Stephen Lironi'),
  ('Roy Thomas Baker'),
  ('Walter Afanasieff'),
  ('Benjamin Rice'),
  ('Rick Parashar'),
  ('Al Shux'),
  ('Max Martin'),
  ('Cirkut'),
  ('Shellback'),
  ('Benny Blanco'),
  ('The Matrix'),
  ('Darkchild');

INSERT INTO songs (title, duration_in_seconds, album_id) VALUES
  ('MMMBop', 197, 1),
  ('I Want It That Way', 213, 1),
  ('Bohemian Rhapsody', 354, 2),
  ('Love of My Life', 217, 2),
  ('Fantasy', 257, 3),
  ('One Sweet Day', 276, 3),
  ('Shallow', 215, 4),
  ('Always Remember Us This Way', 215, 4),
  ('How You Remind Me', 242, 5),
  ('Too Bad', 244, 5),
  ('Empire State of Mind', 273, 6),
  ('Run This Town', 262, 6),
  ('Roar', 223, 7),
  ('Dark Horse', 215, 7),
  ('Moves Like Jagger', 207, 8),
  ('Payphone', 231, 8),
  ('Complicated', 220, 9),
  ('Sk8er Boi', 200, 9),
  ('Say My Name', 240,10),
  ('Bills Bills Bills', 241,10);

INSERT INTO song_artists (song_id, artist_id) VALUES
  (1, 1),
  (2, 1),
  (3, 2),
  (4, 2),
  (5, 3),
  (6, 3),
  (7, 5), 
  (7, 6),
  (8, 5),
  (9, 7),
  (10, 7),
  (11, 8),
  (11, 9),
  (12, 8),
  (13, 10),
  (14, 10),
  (15, 12),
  (16, 12), 
  (17, 14), 
  (18, 14),
  (19, 15),
  (20, 15);

INSERT INTO song_producers (song_id, producer_id) VALUES 
  (1, 1),
  (2, 2),
  (3, 3),
  (4, 3),
  (5, 4),
  (6, 4),
  (7, 5),
  (8, 5),
  (9, 6),
  (10, 6),
  (11, 7),
  (12, 7),
  (13, 8),
  (14, 9),
  (15,10),
  (16,11),
  (17,12),
  (18,12),
  (19,13),
  (20,13);
