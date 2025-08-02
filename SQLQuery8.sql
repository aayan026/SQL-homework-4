CREATE PROCEDURE SP_RateComment
    @CommentID INT,
    @UserID INT,
    @Score INT
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        BEGIN TRANSACTION;

        INSERT INTO CommentRatings (CommentID, UserID, Score)
        VALUES (@CommentID, @UserID, @Score);

        UPDATE Comments
        SET Rating = (
            SELECT AVG(CAST(Score AS FLOAT))
            FROM CommentRatings
            WHERE CommentID = @CommentID
        )
        WHERE CommentID = @CommentID;

        DECLARE @AuthorID INT;
        SELECT @AuthorID = UserID FROM Comments WHERE CommentID = @CommentID;

        UPDATE Users
        SET Rating = (
            SELECT AVG(Rating)
            FROM (
                SELECT Rating FROM Posts WHERE UserID = @AuthorID
                UNION ALL
                SELECT Rating FROM Comments WHERE UserID = @AuthorID
            ) AS AllRatings
        )
        WHERE UserID = @AuthorID;

        COMMIT;
    END TRY
    BEGIN CATCH
        ROLLBACK;
        THROW;
    END CATCH
END;

CREATE PROCEDURE SP_RatePost
    @PostID INT,
    @UserID INT,
    @Score INT
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        BEGIN TRANSACTION;

        INSERT INTO PostRatings (PostID, UserID, Score)
        VALUES (@PostID, @UserID, @Score);

        UPDATE Posts
        SET Rating = (
            SELECT AVG(CAST(Score AS FLOAT))
            FROM PostRatings
            WHERE PostID = @PostID
        )
        WHERE PostID = @PostID;

        DECLARE @AuthorID INT;
        SELECT @AuthorID = UserID FROM Posts WHERE PostID = @PostID;

        UPDATE Users
        SET Rating = (
            SELECT AVG(Rating)
            FROM (
                SELECT Rating FROM Posts WHERE UserID = @AuthorID
                UNION ALL
                SELECT Rating FROM Comments WHERE UserID = @AuthorID
            ) AS AllRatings
        )
        WHERE UserID = @AuthorID;

        COMMIT;
    END TRY
    BEGIN CATCH
        ROLLBACK;
        THROW;
    END CATCH
END;

