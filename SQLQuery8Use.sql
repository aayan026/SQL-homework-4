INSERT INTO Users (UserID, Username, Rating) VALUES 
(1, 'ayan', 0),
(2, 'murad', 0),
(3, 'lale', 0),
(4, 'tural', 0);

INSERT INTO Posts (PostID, UserID, Content, Rating) VALUES 
(1, 1, 'Bu mənim ilk postumdur!', 0),
(2, 2, 'Kitablar ruhun qidasıdır.', 0),
(3, 3, 'Bugünkü dərs çox maraqlı idi.', 0);

INSERT INTO PostRatings (PostID, UserID, Score) VALUES 
(1, 2, 5),
(1, 3, 4),
(2, 1, 3),
(3, 4, 5);

INSERT INTO Comments (CommentID, UserID, PostID, Content, Rating) VALUES
(1, 2, 1, 'Maraqlı yazıdır!', 0),
(2, 3, 1, 'Əla izah edilib.', 0),
(3, 1, 2, 'Bir az daha geniş yazılsa yaxşı olar.', 0),
(4, 2, 3, 'Təşəkkürlər, çox faydalı oldu.', 0);
