-- Table 1: MovieDetails
CREATE TABLE MovieDetails (
    MovieID INT PRIMARY KEY,
    Title VARCHAR(100),
    Genre VARCHAR(100),
    Director VARCHAR(100),
    ReleaseYear INT
);

-- Table 2: MovieFinancials
CREATE TABLE MovieFinancials (
    FinancialID INT PRIMARY KEY,
    BudgetUSD DECIMAL(12,2),
    BoxOfficeUSD DECIMAL(12,2),
    MovieID INT,
    FOREIGN KEY (MovieID) REFERENCES MovieDetails(MovieID)
);

-- Table 3: MovieRatingsDuration
CREATE TABLE MovieRatingsDuration (
    RatingID INT PRIMARY KEY,
    DurationMin INT,
    Rating DECIMAL(12,2),
    Language VARCHAR(100),
    Country VARCHAR(100),
    MovieID INT,
    FOREIGN KEY (MovieID) REFERENCES MovieDetails(MovieID)
);

-- Insert Sample Data into MovieDetails
INSERT INTO MovieDetails (MovieID, Title, Genre, Director, ReleaseYear) VALUES
(1, 'Inception', 'Sci-Fi', 'Christopher Nolan', 2010),
(2, 'The Dark Knight', 'Action', 'Christopher Nolan', 2008),
(3, 'Interstellar', 'Sci-Fi', 'Christopher Nolan', 2014),
(4, 'Parasite', 'Thriller', 'Bong Joon-ho', 2019),
(5, 'Spirited Away', 'Animation', 'Hayao Miyazaki', 2001),
(6, 'Avengers:Endgame', 'Sci-Fi', 'Anthony Russo', 2019),
(7, 'The Godfather', 'Crime', 'Francis Ford Coppola', 1972),
(8, 'Pulp Fiction', 'Crime', 'Quentin Tarantino', 1994),
(9, 'Django Unchained', 'Western', 'Quentin Tarantino', 2012),
(10, 'Amélie', 'Romance', 'Jean-Pierre Jeunet', 2001);

-- Insert Sample Data into MovieFinancials
INSERT INTO MovieFinancials (FinancialID, BudgetUSD, BoxOfficeUSD, MovieID) VALUES
(101, 160000000.00, 836800000.00, 1),
(102, 185000000.00, 1006000000.00, 2),
(103, 165000000.00, 701800000.00, 3),
(104, 11400000.00, 263100000.00, 4),
(105, 19000000.00, 395800000.00, 5),
(106, 356000000.00, 2799000000.00, 6),
(107, 6000000.00, 250000000.00, 7),
(108, 8500000.00, 213900000.00, 8),
(109, 100000000.00, 426000000.00, 9),
(110, 10000000.00, 174200000.00, 10);

-- Insert Sample Data into MovieRatingsDuration
INSERT INTO MovieRatingsDuration (RatingID, DurationMin, Rating, Language, Country, MovieID) VALUES
(201, 148, 8.8, 'English', 'USA', 1),
(202, 152, 9.0, 'English', 'USA', 2),
(203, 169, 8.7, 'English', 'USA', 3),
(204, 132, 8.5, 'Korean', 'South Korea', 4),
(205, 125, 8.6, 'Japanese', 'Japan', 5),
(206, 181, 8.4, 'English', 'USA', 6),
(207, 175, 9.2, 'English', 'USA', 7),
(208, 154, 8.9, 'English', 'USA', 8),
(209, 165, 8.5, 'English', 'USA', 9),
(210, 122, 8.3, 'French', 'France', 10);

-- 1. Retrieve first five distinct movies along with their title from MovieDetails table.
SELECT DISTINCT TOP 5 MovieID, Title 
FROM MovieDetails;

-- 2. Display the total of the BudgetUSD and BoxOfficeUSD assign the name TotalUSD from MovieFinancials.
SELECT BudgetUSD + BoxOfficeUSD AS TotalUSD 
FROM MovieFinancials;

-- 3. Insert the new row with this data (11, 'The Incredible Hulk', 'Action', 'Louis Leterrier', 2008) in MovieDetails table.
INSERT INTO MovieDetails (MovieID, Title, Genre, Director, ReleaseYear) 
VALUES (11, 'The Incredible Hulk', 'Action', 'Louis Leterrier', 2008);

-- 4. Set the value of the genre to 'Action' of 'Avengers:Endgame' movie from MovieDetails table.
UPDATE MovieDetails 
SET Genre = 'Action' 
WHERE Title = 'Avengers:Endgame';

-- 5. Delete the records with duration of 181 minutes from MovieRatingsDuration table.
DELETE FROM MovieRatingsDuration 
WHERE DurationMin = 181;

-- 6. Add a new column 'Producer' into the MovieDetails table.
ALTER TABLE MovieDetails 
ADD Producer VARCHAR(100);

-- 7. Delete records of MovieFinancials table without removing its table structure.
TRUNCATE TABLE MovieFinancials;

-- 8. Retrieve all the movies from MovieDetails table with title starting with 'The'.
SELECT * 
FROM MovieDetails 
WHERE Title LIKE 'The%';

-- 9. Retrieve name of directors includes 'son' from MovieDetails table.
SELECT Director 
FROM MovieDetails 
WHERE Director LIKE '%son%';

-- 10. Convert and display title of all movies in uppercase.
SELECT UPPER(Title) AS Title 
FROM MovieDetails;

-- 11. Display the highest rating from the MovieRatingsDuration table.
SELECT MAX(Rating) AS HighestRating 
FROM MovieRatingsDuration;

-- 12. Calculate the years between current year and movies release year.
SELECT Title, (YEAR(GETDATE()) - ReleaseYear) AS YearsElapsed 
FROM MovieDetails;

-- 13. Find the languages in which movies have an average rating of greater than 8.0. Display the language and the average rating.
SELECT Language, AVG(Rating) AS AverageRating 
FROM MovieRatingsDuration 
GROUP BY Language 
HAVING AVG(Rating) > 8.0;

-- 14. Retrieve the minimum, maximum, and average movie duration for each language in the MovieRatingsDuration table, but display only those languages where the average rating is greater than 7.5.
SELECT 
    Language,
    MIN(DurationMin) AS MinDuration,
    MAX(DurationMin) AS MaxDuration,
    AVG(DurationMin) AS AvgDuration
FROM MovieRatingsDuration
GROUP BY Language
HAVING AVG(Rating) > 7.5;

-- 15. Find the titles of movies whose budget is higher than the average budget of all movies. (Do not use JOINS)
SELECT Title 
FROM MovieDetails 
WHERE MovieID IN (
    SELECT MovieID 
    FROM MovieFinancials 
    WHERE BudgetUSD > (SELECT AVG(BudgetUSD) FROM MovieFinancials)
);

-- 16. Find the titles of movies that have a box office revenue greater than the average box office revenue of all movies.
SELECT md.Title 
FROM MovieDetails md
JOIN MovieFinancials mf ON md.MovieID = mf.MovieID
WHERE mf.BoxOfficeUSD > (SELECT AVG(BoxOfficeUSD) FROM MovieFinancials);

-- 17. Create a view with Rating, Language and Country columns with no data and named it MovieReview.
GO
CREATE VIEW MovieReview AS
SELECT Rating, Language, Country
FROM MovieRatingsDuration
WHERE 1 = 0;
GO

-- 18. List all movies that have the same director but different genres, displaying the director's name, both movie titles, and their respective genres.
SELECT 
    m1.Director,
    m1.Title AS Movie1_Title,
    m1.Genre AS Movie1_Genre,
    m2.Title AS Movie2_Title,
    m2.Genre AS Movie2_Genre
FROM MovieDetails m1
JOIN MovieDetails m2 
    ON m1.Director = m2.Director 
    AND m1.MovieID < m2.MovieID
WHERE m1.Genre <> m2.Genre;

-- 19. Retrieve the title, director, and box office earnings for all movies that were released after 2010, along with their ratings.
SELECT 
    md.Title,
    md.Director,
    mf.BoxOfficeUSD,
    mrd.Rating
FROM MovieDetails md
JOIN MovieFinancials mf ON md.MovieID = mf.MovieID
JOIN MovieRatingsDuration mrd ON md.MovieID = mrd.MovieID
WHERE md.ReleaseYear > 2010;

-- 20. List all directors and the number of movies they have directed, but only include directors who have directed more than 1 movie.
SELECT 
    Director, 
    COUNT(MovieID) AS MovieCount
FROM MovieDetails
GROUP BY Director
HAVING COUNT(MovieID) > 1;