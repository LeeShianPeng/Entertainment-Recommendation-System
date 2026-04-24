CREATE DATABASE IF NOT EXISTS entertainment_db;
USE entertainment_db;

CREATE TABLE Content (
    content_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    release_year INT NOT NULL,
    avg_rating DECIMAL(3, 2) DEFAULT 0.00,
    content_type ENUM('Movie', 'TV Series') NOT NULL

);

CREATE TABLE Genres (
    genre_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL UNIQUE
);

//Bridge table 
CREATE TABLE Content_Genres (
    content_id INT,
    genre_id INT,
    PRIMARY KEY (content_id, genre_id), -- Prevents duplicate links
    FOREIGN KEY (content_id) REFERENCES Content(content_id) ON DELETE CASCADE,
    FOREIGN KEY (genre_id) REFERENCES Genre(genre_id) ON DELETE CASCADE
);

INSERT INTO Genres (name) VALUES
    ('Animation'), //1
    ('Action'), //2
    ('Comedy'), //3
    ('Drama'), //4
    ('Romance'), //5
    ('Sci-Fi'), //6
    ('Horror'), //7
    ('Mystery'); //8


INSERT INTO Content (title,release_year, content_type) VALUES
    ('Her Story', 2024, 'Movie'),
    ('Zootopia', 2016, 'Movie'),
    ('Spider-Man: No Way Home', 2021, 'Movie'),
    ('Stranger Things', 2016, 'TV Series');

INSERT INTO Content_Genres (content_id, genre_id) VALUES
    (1, 4), -- Her Story: Drama
    (1, 3), -- Her Story: Comedy
    (2, 1), -- Zootopia: Animation
    (3, 2), -- Spider-Man: No Way Home: Action
    (4, 6), -- Stranger Things: Sci-Fi
    (4, 7); -- Stranger Things: Horror

