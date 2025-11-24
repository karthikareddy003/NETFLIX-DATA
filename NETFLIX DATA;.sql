DROP TABLE IF EXISTS netflix;
CREATE TABLE netflix (
    show_id VARCHAR(10) PRIMARY KEY,
	title VARCHAR(255),
	director VARCHAR(255),
	"cast" TEXT,
	country VARCHAR(255),
	date_added VARCHAR(50),
	release_year INT,
	rating VARCHAR(10),
	duration VARCHAR(50),
	listed_in VARCHAR(255),
	description TEXT,
	type VARCHAR(50)
);
TRUNCATE TABLE netflix RESTART IDENTITY;
INSERT INTO netflix (show_id, title,
director, "cast", country, date_added,
release_year, rating, duration, listed_in,
description, type) VALUES
('s1', 'Money Heist', 'Alex Pina', 'Ursula
Corbero, Alvaro Morte', 'Spain', '2017-01-01',
'2017', 'TV-MA', '5 Seasons', 'Action, Crime',
'A group of robbers...', 'TV Show'),
('s2', 'Stranger Things', 'The Duffer Brothers',
'Millie Bobby Brown', 'USA', '2016-01-01', '2016', 'TV-14',
'4 Seasons', 'Sci-Fi', 'Kids disappear...', 'TV Show'),
('s3', 'Extraction', 'Sam Hargrave', 'Chris Hemsworth',
'USA', '2020-02-20', '2020', 'R', '117 min', 'Action',
'A black-market mercenary...', 'Movie'),
('s4', 'The Irishman', 'Martin Scorsese', 'Robert De 
Niro', 'USA', '2019-03-10', '2019', 'R', '209 min', 'Crime, 
Drama', 'A hitman recalls...', 'Movie'),
('s5', 'You', 'Greg Berlanti', 'Penn Badgley', 'USA',
'2018-10-10', '2018', 'TV-MA', '4 Seasons', 'Drama, Thriller',
'A bookstore manager...', 'TV show');
SELECT * FROM netflix;
UPDATE netflix
SET date_added =
TO_CHAR(TO_DATE(date_added, '2019'),
'2017-01-23')
WHERE date_added ~ '^\d{4}$';
ALTER TABLE netflix ADD COLUMN
duration_minutes INT;
UPDATE netflix
SET duration_minutes = CASE
    WHEN duration LIKE '%min%' THEN
CAST(split_part(duration, ' ', 1) AS INT)
    ELSE NULL
END;
ALTER TABLE netflix ADD COLUMN seasons
INT;
UPDATE netflix
SET seasons = CASE
    When duration LIKE '%Season%' THEN
CAST(split_part(duration, ' ', 1) AS INT)
    ELSE NULL
END;
SELECT type, COUNT(*) AS total
FROM netflix
GROUP BY type;
SELECT country, COUNT(*) AS total
FROM netflix
GROUP BY country
ORDER BY total DESC
LIMIT 5;
SELECT listed_in, COUNT(*) AS total
FROM netflix
GROUP BY listed_in
ORDER BY total DESC;
SELECT title, duration_minutes
FROM netflix
WHERE duration_minutes > 150;
SELECT title, seasons
FROM netflix
WHERE seasons > 3;
SELECT SUBSTRING(date_added, 1, 4) AS
year_added,
       COUNT(*) AS total_titles
FROM netflix
GROUP BY year_added
ORDER BY year_added;
SELECT type, COUNT(*) AS total
FROM netflix
GROUP BY type;
SELECT country, COUNT(*) AS total
FROM netflix
GROUP BY country
ORDER BY total DESC;
SELECT SUBSTRING(date_added, 1, 4) AS
year_added,
       COUNT(*) AS total
FROM netflix
GROUP BY year_added
ORDER BY year_added;