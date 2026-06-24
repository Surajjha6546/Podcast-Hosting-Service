-- Create database and use it
CREATE DATABASE linux;
USE linux;
drop database linux

-- Podcast table
CREATE TABLE Podcast(
    Podcast_id INT PRIMARY KEY,
    Episode_id INT,
    Title VARCHAR(100),
    Created_date DATE,
    Podcast_language VARCHAR(50)
);

INSERT INTO Podcast (Podcast_id, Episode_id, Title, Created_date, Podcast_language) VALUES
(1,11, 'Tech Talk Daily', '2023-01-15', 'English'),
(2, 12,'Health & Wellness Hub', '2023-02-10', 'English'),
(3, 13,'Bollywood Beats', '2023-03-05', 'Hindi'),
(4, 14, 'Cricket Fever', '2023-04-12', 'English'),
(5, 15,'Finance Simplified', '2023-05-08', 'English'),
(6,16, 'History Untold', '2023-06-18', 'English'),
(7,17, 'Coding for Beginners', '2023-07-25', 'English'),
(8, 18,'Spiritual Talks', '2023-08-11', 'Hindi'),
(9, 19,'Travel India', '2023-09-20', 'English'),
(10, 20,'Foodies Paradise', '2023-10-02', 'English');

-- Episodes table
CREATE TABLE Episodes(
    Episode_id INT PRIMARY KEY,
    Comment_id INT,
    Title VARCHAR(100),
    Duration TIME,
    Release_date DATE
);

INSERT INTO Episodes (Episode_id, Comment_id,Title, Duration, Release_date) VALUES
(11, 1, 'AI in Daily Life', '00:45:30', '2023-01-20'),
(12, 2,'The Future of Startups', '00:38:10', '2023-02-05'),
(13, 3,'Yoga for Beginners', '00:50:00', '2023-02-15'),
(14, 4,'Healthy Eating Habits', '00:42:25', '2023-03-01'),
(15, 5,'Bollywood 2023 Hits', '01:05:40', '2023-03-10'),
(16, 6,'Actor Spotlight: Salman Khan', '00:55:15', '2023-03-25'),
(17, 7,'IPL 2023 Highlights', '01:15:00', '2023-04-18'),
(18, 8,'Finance Basics: Stock Market', '00:48:50', '2023-05-12'),
(19, 9,'World War II Secrets', '01:20:00', '2023-06-25'),
(20, 10, 'Python Programming 101', '00:52:40', '2023-07-30');
-- Comments table
CREATE TABLE Comments(
    Comment_id INT PRIMARY KEY,
    Listener_id INT,
    Comment_date DATE,
    Comment_text VARCHAR(255),
    Episode_id INT
);
INSERT INTO Comments (Comment_id, Listener_id, Comment_date, Comment_text,Episode_id) VALUES
(1, 101, '2023-01-22', 'Great insights on AI, very useful episode!',11),
(2,  102, '2023-02-06', 'Loved the discussion on startups, very motivating.',12),
(3,  103, '2023-02-16', 'Yoga tips were really easy to follow, thanks!',13),
(4,  104, '2023-03-02', 'Informative session on healthy eating.',14),
(5,  105, '2023-03-12', 'Fantastic episode, loved the Bollywood updates.',15),
(6,  106, '2023-03-28', 'Salman Khan interview was very entertaining!',16),
(7,  107, '2023-04-20', 'Great IPL highlights, enjoyed the analysis.',17),
(8, 108, '2023-05-13', 'Stock market basics explained really well.',18),
(9,  109, '2023-06-27', 'WWII secrets were fascinating, learned a lot!',19),
(10,  110, '2023-07-31', 'Loved the Python tutorial, very beginner-friendly.',20);

-- Listener table
CREATE TABLE Listener(
    Listener_id INT PRIMARY KEY,
    Subscription_id INT,
    Comment_id INT,
    Join_date DATE,
    Listener_age INT
);

INSERT INTO Listener (Listener_id, Subscription_id, Comment_id, Join_date, Listener_age) VALUES
(101, 201, 1, '2023-01-10', 22),
(102, 202, 2, '2023-01-18', 25),
(103, 203, 3, '2023-02-01', 28),
(104, 204, 4, '2023-02-20', 30),
(105, 205, 5, '2023-03-05', 27),
(106, 206, 6, '2023-03-18', 24),
(107, 207, 7, '2023-04-02', 29),
(108, 208, 8, '2023-05-01', 26),
(109, 209, 9, '2023-06-10', 23),
(110, 210, 10, '2023-07-15', 31);


-- Subscription table
CREATE TABLE Subscription(
    Subscription_id INT PRIMARY KEY,
    Listener_id INT,
    Comment_id INT,
    Subscribe_date DATE,
    Notification_enabled BOOLEAN
);

INSERT INTO Subscription (Subscription_id, Listener_id, Comment_id, Subscribe_date, Notification_enabled) VALUES
(201, 101, 1, '2023-01-12', 1),
(202, 102, 2, '2023-01-20', 0),
(203, 103, 3, '2023-02-03', 1),
(204, 104, 4, '2023-02-22', 1),
(205, 105, 5, '2023-03-07', 0),
(206, 106, 6, '2023-03-20', 1),
(207, 107, 7, '2023-04-05', 0),
(208, 108, 8, '2023-05-03', 1),
(209, 109, 9, '2023-06-12', 1),
(210, 110, 10, '2023-07-17', 0);

1. Podcast & Episodes
Relation: Podcast.Episode_id = Episodes.Episode_id
INNER JOIN
SELECT p.Podcast_id, p.Title AS Podcast_Title, e.Episode_id, e.Title AS Episode_Title, e.Duration
FROM Podcast p
INNER JOIN Episodes e ON p.Episode_id = e.Episode_id;

LEFT JOIN / RIGHT JOIN / UNION
SELECT p.Podcast_id, p.Title AS Podcast_Title, e.Episode_id, e.Title AS Episode_Title
FROM Podcast p
LEFT JOIN Episodes e ON p.Episode_id = e.Episode_id
UNION
SELECT p.Podcast_id, p.Title AS Podcast_Title, e.Episode_id, e.Title AS Episode_Title
FROM Podcast p
RIGHT JOIN Episodes e ON p.Episode_id = e.Episode_id;

2. Episodes & Comments
Relation: Episodes.Episode_id = Comments.Episode_id

INNER JOIN
SELECT e.Episode_id, e.Title AS Episode_Title, c.Comment_id, c.Comment_text
FROM Episodes e
INNER JOIN Comments c ON e.Episode_id = c.Episode_id;

LEFT JOIN / RIGHT JOIN / UNION
SELECT e.Episode_id, e.Title AS Episode_Title, c.Comment_id, c.Comment_text
FROM Episodes e
LEFT JOIN Comments c ON e.Episode_id = c.Episode_id;
UNION
RIGHT JOIN
SELECT e.Episode_id, e.Title AS Episode_Title, c.Comment_id, c.Comment_text
FROM Episodes e
RIGHT JOIN Comments c ON e.Episode_id = c.Episode_id;

3. Listener & Comments
Relation: Listener.Comment_id = Comments.Comment_id

INNER JOIN
SELECT l.Listener_id, l.Join_date, c.Comment_id, c.Comment_text
FROM Listener l
INNER JOIN Comments c ON l.Comment_id = c.Comment_id;

LEFT JOIN / RIGHT JOIN / UNION
SELECT l.Listener_id, l.Join_date, c.Comment_id, c.Comment_text
FROM Listener l
LEFT JOIN Comments c ON l.Comment_id = c.Comment_id;
UNION
RIGHT JOIN
SELECT l.Listener_id, l.Join_date, c.Comment_id, c.Comment_text
FROM Listener l
RIGHT JOIN Comments c ON l.Comment_id = c.Comment_id;

4. Listener & Subscription
Relation: Listener.Listener_id = Subscription.Listener_id

INNER JOIN
SELECT l.Listener_id, l.Join_date, s.Subscription_id, s.Subscribe_date
FROM Listener l
INNER JOIN Subscription s ON l.Listener_id = s.Listener_id;

LEFT JOIN / RIGHT JOIN / UNION
SELECT l.Listener_id, l.Join_date, s.Subscription_id, s.Subscribe_date
FROM Listener l
LEFT JOIN Subscription s ON l.Listener_id = s.Listener_id;
UNION
RIGHT JOIN
SELECT l.Listener_id, l.Join_date, s.Subscription_id, s.Subscribe_date
FROM Listener l
RIGHT JOIN Subscription s ON l.Listener_id = s.Listener_id;

-- Basic Retrieval
SELECT * FROM Podcast; 
SELECT Podcast_id, created_date FROM Podcast; 
SELECT DISTINCT Created_date FROM Podcast; 
SELECT COUNT(*) AS Total_episodes FROM Podcast; 

-- Filtering with WHERE
SELECT * FROM Podcast WHERE Podcast_language= 'Hindi'; 
SELECT Title, Created_date FROM Podcast WHERE Created_date > 2023-04-12; 
SELECT Title FROM Podcast WHERE Episode_id BETWEEN 13 AND 17; 
SELECT * FROM Podcast WHERE Podcast_language LIKE '%English%';


-- Sorting
SELECT * FROM Podcast ORDER BY Created_date DESC; 
SELECT Title, Episode_id FROM Podcast ORDER BY Episode_id ASC; 

-- Aggregate Functions
SELECT AVG(Duration) AS avg_duration FROM Episodes; 
SELECT MAX(Duration) AS highest_Duration FROM Episodes; 
SELECT SUM(Duration) AS total_Duration FROM Episodes WHERE Episode_id= '5';
SELECT COUNT(*) AS count_Title FROM Episodes WHERE Title = 'The Future of Startups';


-- Grouping
SELECT Episode_id, COUNT(Comment_id) AS total_comments FROM Episodes GROUP BY Episode_id;
SELECT Title, AVG(Duration) AS avg_Duration FROM Episodes GROUP BY Title; 
SELECT Title, MAX(Duration) AS highest_Duration FROM Episodes GROUP BY Title; 

-- Nested Queries
SELECT Title FROM Episodes WHERE Duration > (SELECT AVG(Duration) FROM Episodes);
SELECT * FROM Episodes WHERE Duration = (SELECT MIN(Duration) FROM Episodes);
SELECT * FROM Episodes WHERE Duration IN (SELECT MAX(Duration) FROM Episodes); 

-- Deleting Data
DELETE FROM Comments WHERE Comment_id < 8; 
DELETE FROM Comments WHERE Episode_id = '16'; 

-- Analytical Queries
SELECT Comment_date, COUNT(*) AS comment_count FROM Comments GROUP BY Comment_date ORDER BY comment_count DESC;
SELECT Comment_date, COUNT(Listener_id) AS total_Listeners FROM Comments GROUP BY Comment_date;

-- Random Sampling
SELECT * FROM Comments ORDER BY RAND() LIMIT 3; 

-- Conditional Logic
SELECT Listener_id, 
       CASE 
           WHEN Subscription_id > 207 THEN 'High Member'
           WHEN Subscription_id  BETWEEN 205 AND 207 THEN 'Middle Earner'
           ELSE 'Low Member'
       END AS Subscription_id
FROM Listener; -- Categorize citizens by income

-- Extended Aggregates
SELECT Listener_id, MAX(Listener_age) AS oldest_age, MIN(Listener_age) AS youngest_age 
FROM Listener GROUP BY Listener_id; 

-- Advanced Filters
SELECT * FROM Listener WHERE Join_date IN ('2023-01-10', '2023-02-20');
SELECT * FROM Listener WHERE Listener_age = '30' OR Listener_age = '28'


--Trigger 1: Before Insert
--This trigger sets the Podcast_language to 'unknown' if it is not provided during the insert.



DELIMITER //
CREATE TRIGGER before_insert_Podcast
BEFORE INSERT ON Podcast
FOR EACH ROW
BEGIN
    IF NEW.Podcast_language IS NULL THEN
        SET NEW.Podcast_language = 'unknown';
    END IF;
END; //
DELIMITER ;



-- Correct INSERT (skip Podcast_language, trigger will set it automatically)
INSERT INTO Podcast  (Podcast_id, Episode_id, Title, Created_date)
VALUES (11, 21, 'Tech Talk Dailly', '2023-01-15')

-- View results
SELECT * FROM Podcast;


--Trigger 2: After Insert
--This trigger sets the release_date to the current date if it is not provided during the insert.

DELIMITER //
CREATE TRIGGER after_insert_Episodes
AFTER INSERT ON Episodes
FOR EACH ROW
BEGIN
    IF NEW.release_date IS NULL THEN
        UPDATE Episodes
        SET release_date = CURDATE()
        WHERE release_date = NEW.release_date;
    END IF;
END; //
DELIMITER ;

INSERT INTO Episodes (Episode_id, Comment_id,Title, Duration) VALUES
(511, 31, 'AI in Dailly Life', '00:45:30')




Trigger 3: Before Update
This trigger checks if the score is being updated to a value less than 0 or greater than 100, and if so, raises an error.


DELIMITER //
CREATE TRIGGER before_update_Comments
BEFORE UPDATE ON Comments
FOR EACH ROW
BEGIN
    IF NEW.Episode_id < 0 OR NEW.Episode_id > 10 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Episode_id must be between 1 and 10';
    END IF;
END; //
DELIMITER ;

INSERT INTO Comments
INSERT INTO Comments (Comment_id, Listener_id, Comment_date, Comment_text,Episode_id) VALUES
(151, 101, '2023-01-22', 'Great insights on AI, very useful episode!',156)
select * from Comments
Trigger 4: After Update
This trigger updates the Join_date to 'current date' if the age is greater than 40.

DELIMITER //
CREATE TRIGGER before_update_Listener
BEFORE UPDATE ON Listener
FOR EACH ROW
BEGIN
    IF NEW.Subscription_id > 208 THEN
        SET NEW.Join_date = CURDATE();
    END IF;
END;
//
DELIMITER ;
DELIMITER //
CREATE TRIGGER after_update_Listener
AFTER UPDATE ON Listener
FOR EACH ROW
BEGIN
    IF NEW.Subscription_id > 208 THEN
        UPDATE Listener
        SET Comment_id = 'unknown'
        WHERE Subscription_id = NEW.Subscription_id;
    END IF;
END; //
DELIMITER ;


INSERT INTO Listener (Listener_id, Subscription_id, Comment_id, Join_date, Listener_age) VALUES
(14, 255, 1, '2023-02-20',42)
select * from Listener

--Trigger 5: Before Delete
--This trigger prevents the deletion of a record if the Notification_enabled is '1'.

DELIMITER //
CREATE TRIGGER before_delete_Subscription
BEFORE DELETE ON Subscription
FOR EACH ROW
BEGIN
    IF OLD.Notification_enabled = '1' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot delete subscription with notifications enabled';
    END IF;
END; //
DELIMITER ;


INSERT INTO Subscription (Subscription_id, Listener_id, Comment_id, Subscribe_date, Notification_enabled) VALUES
(21, 101, 1, '2023-01-12', 0)
select * from Subscription