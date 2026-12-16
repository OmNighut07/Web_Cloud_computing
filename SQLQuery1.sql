--CREATE TABLE dbo.Users
--(
--    UserID   int           IDENTITY(1, 1) CONSTRAINT PK_Users PRIMARY KEY,
--    FullName nvarchar(150) NOT NULL,
--    Email    nvarchar(255) NOT NULL CONSTRAINT UQ_Users_Email UNIQUE (Email)
--);

---- Categories are stored separately so each name is defined only once.
--CREATE TABLE dbo.Categories
--(
--    -- Generate and uniquely identify each category.
--    CategoryID   int           IDENTITY(1, 1) CONSTRAINT PK_Categories PRIMARY KEY,
--    CategoryName nvarchar(100) NOT NULL,

--    -- Prevents duplicate category names, such as two "Work" rows.
--    CONSTRAINT UQ_Categories_CategoryName UNIQUE (CategoryName)
--);

--CREATE TABLE dbo.Tasks
--(
--    -- Generate and uniquely identify each task.
--    TaskID      int           IDENTITY(1, 1) CONSTRAINT PK_Tasks PRIMARY KEY,
--    Title       nvarchar(150) NOT NULL,

--    -- Description is optional; SQL NULL means "no value supplied".
--    Description nvarchar(500) NULL,

--    -- Every task must have an owner.
--    UserID      int           NOT NULL,

--    -- A task may have no category.
--    CategoryID  int           NULL,

--    -- Use Pending when an INSERT does not specify a status.
--    Status      nvarchar(20)  NOT NULL
--        CONSTRAINT DF_Tasks_Status DEFAULT N'Pending',

--    DueDate     date          NULL,

--    -- Record the server's local date and time when the task is created.
--    CreatedAt   datetime2     NOT NULL
--        CONSTRAINT DF_Tasks_CreatedAt DEFAULT GETDATE(),

--    -- Require Task.UserID to match an existing Users.UserID.
--    CONSTRAINT FK_Tasks_Users
--        FOREIGN KEY (UserID) REFERENCES dbo.Users(UserID),

--    -- A non-NULL Task.CategoryID must match an existing category.
--    CONSTRAINT FK_Tasks_Categories
--        FOREIGN KEY (CategoryID) REFERENCES dbo.Categories(CategoryID),

--    -- Reject any status outside the agreed workflow values.
--    CONSTRAINT CK_Tasks_Status
--        CHECK (Status IN (N'Pending', N'In Progress', N'Completed'))
--);

--INSERT INTO dbo.Users (FullName, Email)
--VALUES
--    (N'KIRAN PADWAL',  N'123@gmail.com'),
--    (N'OM NIGHUT',     N'143@gmail.com'),
--    (N'SIDDHI MALKAR', N'567@gmail.com');

---- CategoryIDs will auto-generate as 1, 2, 3, 4 matching Tasks.CategoryID
--INSERT INTO dbo.Categories (CategoryName)
--VALUES
--    (N'PERSONAL'),
--    (N'WORK'),
--    (N'LEARNING'),
--    (N'SHOPPING');

--INSERT INTO dbo.Tasks (Title, Description, UserID, CategoryID)
--VALUES
--    (N'pay bill',         N'electricity bill',       2, 1),
--    (N'vehicle services', N'book appointment',       3, 1),
--    (N'send email',       N'apply for leave',        1, 2),
--    (N'farewell',         N'colleague farewell',     3, 2),
--    (N'team lunch',       N'team lunch',             2, 2),
--    (N'learn js',         N'learn javascript',       3, 3),
--    (N'learn html',       N'learn html from utube',  2, 3),
--    (N'learn css',        N'learn bootstrap5',       1, 3),
--    (N'headphones',       N'buy a new headphone',    3, 4),
--    (N'groceries',        N'order the grocert',      2, 4),
--    (N'bootstrap',        N'learn bootstrap5',       1, 3);

--SELECT * FROM dbo.Tasks where UserID = 1;

--UPDATE Tasks SET DueDate= '2026-12-12' WHERE TaskID= 4;

--UPDATE Tasks SET DueDate= '2027-01-15' WHERE CategoryID= 1;

--UPDATE Tasks SET DueDate= '2026-01-20' WHERE TaskID= 10;

SELECT * FROM dbo.Tasks;
--SELECT fULLNAME FROM dbo.users ORDER BY fULLNAME DESC;

UPDATE Tasks SET Status= 'Completed' WHERE UserID= 2;


SELECT * FROM Tasks where Status='Completed';

SELECT CategoryID ,COUNT(*) AS TOTALTASKS FROM dbo.Tasks GROUP BY CategoryID;

SELECT 
    T.TaskID, 
    T.Title, 
    U.UserID, 
    U.fULLNAME, 
    C.CategoryName, 
    C.CategoryID
FROM Tasks T
INNER JOIN users U 
    ON T.UserID = U.UserID
LEFT JOIN Categories C 
    ON T.CategoryID = C.CategoryID;
