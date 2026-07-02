
CREATE DATABASE BookMyShow

CREATE TABLE Theatre
(
    Theatre_Id INT PRIMARY KEY IDENTITY(1,1),
    Name VARCHAR(100) NOT NULL,
    Address VARCHAR(250),
    PIN CHAR(6),
    Multiplex BIT NOT NULL,
    OpeningTime Time(0),
    ClosingTime Time(0),
    CreatedDate DATETIME DEFAULT GETDATE(),
    IsActive BIT NOT NULL DEFAULT 1,
);

CREATE TABLE Movie
(
    Movie_Id INT PRIMARY KEY IDENTITY(1,1),
    Name VARCHAR(100),
    Language VARCHAR(50),
    Genre VARCHAR(50),
    [Certificate] VARCHAR(10),
    DisplayType VARCHAR(10),
    DubbedLanguage VARCHAR(50),
    SubTitleLanguage VARCHAR(50),
    ReleaseYear VARCHAR(50)
)

CREATE TABLE Date
(
    Date_Id INT PRIMARY KEY IDENTITY(1,1),
    [Day_Number] Int,
    [Month] VARCHAR(20),
    [Year] VARCHAR(5),
    [Day] VARCHAR(10) 
)

CREATE TABLE Show
(
    Show_Id INT PRIMARY KEY IDENTITY(1,1),
    Theatre_Id INT,
    Date_Id INT,
    Movie_Id INT,
    ShowTime Time(0)
);


INSERT INTO Theatre
(Name, Address, PIN, Multiplex, OpeningTime, ClosingTime)
VALUES
('PVR Phoenix Marketcity', 'Kurla, Mumbai', '400070', 1, '09:00:00', '23:30:00'),

('INOX R-City Mall', 'Ghatkopar, Mumbai', '400086', 1, '10:00:00', '23:00:00'),

('Cinepolis Nexus Seawoods', 'Seawoods, Navi Mumbai', '400706', 1, '09:30:00', '23:45:00'),

('Miraj Cinemas', 'Kharghar, Navi Mumbai', '410210', 0, '10:00:00', '22:30:00'),

('Carnival Cinemas', 'Panvel, Navi Mumbai', '410206', 0, '09:00:00', '22:00:00');



INSERT INTO Movie
(Name, Language, Genre, Certificate, DisplayType, DubbedLanguage, SubTitleLanguage, ReleaseYear)
VALUES
('UI', 'Kannada', 'Psychological Thriller', 'UA', '2D', 'Hindi', 'English', '2024'),

('Kalki 2898 AD', 'Telugu', 'Sci-Fi', 'UA', 'IMAX', 'Hindi', 'English', '2024'),

('Pushpa 2', 'Telugu', 'Action', 'UA', '2D', 'Hindi', 'English', '2024'),

('Interstellar', 'English', 'Sci-Fi', 'UA', 'IMAX', NULL, 'English', '2014'),

('The Dark Knight', 'English', 'Action', 'UA', '2D', NULL, 'English', '2008');



INSERT INTO Date
(Day_Number, Month, Year, Day)
VALUES
(1, 'July', '2026', 'Wednesday'),
(2, 'July', '2026', 'Thursday'),
(3, 'July', '2026', 'Friday'),
(4, 'July', '2026', 'Saturday'),
(5, 'July', '2026', 'Sunday');



INSERT INTO Show
(Theatre_Id, Date_Id, Movie_Id, ShowTime)
VALUES
(1, 1, 1, '10:00:00'),
(1, 1, 2, '13:30:00'),
(1, 1, 3, '17:00:00'),

(2, 2, 2, '11:00:00'),
(2, 2, 4, '15:00:00'),

(3, 3, 5, '18:30:00'),
(3, 3, 1, '21:15:00'),

(4, 4, 3, '14:00:00'),

(5, 5, 4, '19:00:00');


ALTER TABLE Show
ADD CONSTRAINT FK_Show_Theatre
FOREIGN KEY (Theatre_Id) REFERENCES Theatre(Theatre_Id);

ALTER TABLE Show
ADD CONSTRAINT FK_Show_Movie
FOREIGN KEY (Movie_Id) REFERENCES Movie(Movie_Id);

ALTER TABLE Show
ADD CONSTRAINT FK_Show_Date
FOREIGN KEY (Date_Id) REFERENCES Date(Date_Id);


SELECT * FROM Theatre;
SELECT * FROM Movie;
SELECT * FROM Date;
SELECT * FROM Show;

SELECT m.Name,m.Certificate,m.Language,m.DisplayType,s.ShowTime FROM 
Movie m INNER JOIN Show s
ON m.Movie_Id = s.Movie_Id
INNER JOIN Date d
ON s.Date_Id = d.Date_Id
INNER JOIN Theatre t
ON t.Theatre_Id = s.Theatre_Id
WHERE d.Date_Id = 1 AND t.Theatre_Id = 1;

