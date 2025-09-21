create table users(
UserID serial Primary Key,
Username VARCHAR,
JoinDate DATE,
IsVerified BOOLEAN
)
select * from Users

INSERT INTO Users ( Username, JoinDate, IsVerified)
VALUES
('komal', '2023-01-10', TRUE),
('khushi', '2023-01-15', TRUE),
('kunika', '2023-02-20', FALSE),
('shardha', '2023-03-05', FALSE),
('bharti', '2023-04-12', TRUE),
('siddhi', '2023-05-18', TRUE),
('mrunmayi', '2023-06-25', FALSE),
('chinmayi', '2023-07-01', TRUE),
('vijaya', '2023-08-08', FALSE),
('sarita', '2023-09-14', TRUE);

select * from users

create table comments(
CommentID int primary Key,
CommentText varchar,
CommentDate date,
userID int,
Foreign Key (UserID) REFERENCES users(userID)
)
select * from comments

INSERT INTO Comments (CommentID, CommentText, CommentDate,UserID)
VALUES
(101, 'Great picture!', '2023-09-20', 2),
(102, 'I agree!', '2023-09-20', 3),
(103, 'Awesome post.', '2023-09-21', 4),
(104, 'Thanks for sharing!', '2023-09-21', 5),
(105, 'Very insightful.', '2023-09-22', 6),
(106, 'Love this!', '2023-09-22 15:00:00', 7),
(107, 'Nice!', '2023-09-23', 8),
(108, 'Interesting point.', '2023-09-23', 9),
(109, 'So true.', '2023-09-24', 10),
(110, 'Agreed!', '2023-09-24', 1);

select * from comments

create table posts(
PostID serial primary key,
PostTitle varchar,
Content text,
userID int,
LastCommentID int,
foreign key (UserID) REFERENCES users(UserID),
foreign key (LastCommentID) REFERENCES comments(CommentID) 
)

select * from posts

INSERT INTO Posts (PostTitle, Content, UserID, LastCommentID)
VALUES('My first post', 'Hello, world! This is my first post on the platform.', 1, 110),
('A beautiful sunset', 'I captured this beautiful sunset today. ', 2, 101),
('Tech innovations', 'Exploring the latest trends in technology.', 3, 102),
('Cooking new recipes', 'Just tried a new recipe for lasagna. It was delicious!', 4, 103),
('Travel memories', 'Throwback to my trip to Paris! ', 5, 104),
('Daily workout routine', 'Sharing my daily workout routine and tips.', 6, 105),
('Comic book review', 'A review of the new Batman comic.', 7, 106),
('Learning to code', 'My journey to become a software developer.', 8, 107),
('Gardening tips', 'Tips for growing your own vegetables.', 9, 108),
('Future of AI', 'Discussing the future of artificial intelligence.', 10, 109);

select * from posts