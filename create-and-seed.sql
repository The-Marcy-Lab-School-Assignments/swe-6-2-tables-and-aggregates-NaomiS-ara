-- create-and-seed.sql
-- Design and seed a table for ONE of the following scenarios:
--
--   A. A restaurant menu
--      Suggested columns: name, cuisine, price, vegetarian, calories, available
--
--   B. A music library
--      Suggested columns: title, artist, genre, year, duration_seconds, streams
--
--   C. A gym class schedule
--      Suggested columns: class_name, instructor, day_of_week, capacity, enrolled, difficulty
--
--   D. A movie collection
--      Suggested columns: title, director, genre, year, runtime_minutes, rating
--
--   E. A bookstore inventory
--      Suggested columns: title, author, genre, price, pages, in_stock
--
-- Requirements:
--   [ ] Creates a new database with an appropriate name
--   [ ] Connects to the database after creating it
--   [ ] Creates a new table with an appropriate name
--   [ ] The seed file can be executed multiple times without causing errors related to the database and/or table already existing
--   [ ] The table has a primary key column with unique, auto-generated, and sequential values
--   [ ] The table has at least 5 additional columns beyond the primary key
--   [ ] The table has at least 3 different data types used
--   [ ] The table has at least one `NOT NULL` constraint
--   [ ] The table has at least one `DEFAULT` value
--   [ ] The table has at least one `UNIQUE` constraint
--   [ ] The table has at least 8 rows of seed data inserted

-- ============================================================
-- Step 1: Create the database
-- ============================================================
CREATE DATABASE movies_db;


-- ============================================================
-- Step 2: Create the table
-- ============================================================
CREATE TABLE movies (
    movie_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    director VARCHAR(255) NOT NULL,
    genre VARCHAR(100),
    release_year INT,
    rating DECIMAL(3,1),
    in_theaters BOOLEAN DEFAULT TRUE,
    unique_code VARCHAR(50) UNIQUE
);


-- ============================================================
-- Step 3: Insert seed data (at least 8 rows)
-- ============================================================
INSERT INTO movies (title, director, genre, release_year, rating, in_theaters, unique_code)
VALUES
('Inception', 'Christopher Nolan', 'sci-fi', 2010, 9.0, FALSE, 'MOV001'),
('Interstellar', 'Christopher Nolan', 'sci-fi', 2014, 9.2, FALSE, 'MOV002'),
('The Dark Knight', 'Christopher Nolan', 'action', 2008, 9.1, FALSE, 'MOV003'),
('Parasite', 'Bong Joon-ho', 'thriller', 2019, 9.3, FALSE, 'MOV004'),
('Get Out', 'Jordan Peele', 'horror', 2017, 8.8, FALSE, 'MOV005'),
('Avengers: Endgame', 'Anthony Russo', 'action', 2019, 8.9, FALSE, 'MOV006'),
('La La Land', 'Damien Chazelle', 'romance', 2016, 8.5, FALSE, 'MOV007'),
('The Matrix', 'Wachowskis', 'sci-fi', 1999, 9.4, FALSE, 'MOV008');