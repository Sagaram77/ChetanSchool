-- ==========================================================================
-- Chetan Public School - Dynamic Class-wise Book List Schema & Seed
-- Table: BookList
-- ==========================================================================

SET XACT_ABORT ON;
SET QUOTED_IDENTIFIER ON;
GO

IF OBJECT_ID('dbo.BookList', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.BookList (
        BookId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        AcademicYear NVARCHAR(20) NOT NULL,
        ClassName NVARCHAR(30) NOT NULL,
        ClassOrder INT NOT NULL CONSTRAINT DF_BookList_ClassOrder DEFAULT ((1)),
        SubjectName NVARCHAR(100) NOT NULL,
        BookName NVARCHAR(200) NOT NULL,
        PublisherName NVARCHAR(150) NOT NULL,
        IsActive BIT NOT NULL CONSTRAINT DF_BookList_IsActive DEFAULT ((1)),
        CreatedDate DATETIME NOT NULL CONSTRAINT DF_BookList_CreatedDate DEFAULT (GETDATE()),
        UpdatedDate DATETIME NULL
    );

    CREATE INDEX IX_BookList_Year_Order ON dbo.BookList (AcademicYear, ClassOrder, IsActive);

    -- Seed initial prescribed books for 2027-28 and 2026-27
    INSERT INTO dbo.BookList (AcademicYear, ClassName, ClassOrder, SubjectName, BookName, PublisherName, IsActive)
    VALUES
    -- 2027-28: Nursery
    (N'2027-28', N'Nursery', 1, N'Early Literacy', N'Kreedo Phonics & Picture Reader', N'Kreedo Learning', 1),
    (N'2027-28', N'Nursery', 1, N'Numeracy', N'Kreedo Number Fun Workbook', N'Kreedo Learning', 1),

    -- 2027-28: Class I
    (N'2027-28', N'Class I', 4, N'English', N'Amber - Course Book 1', N'Indiannica', 1),
    (N'2027-28', N'Class I', 4, N'Mathematics', N'MathSight 1', N'Indiannica', 1),
    (N'2027-28', N'Class I', 4, N'EVS', N'Wonderworld 1', N'Indiannica', 1),
    (N'2027-28', N'Class I', 4, N'Hindi', N'Naveen Sankalp 1', N'New Saraswati House', 1),
    (N'2027-28', N'Class I', 4, N'Kannada', N'Kannada Ratna Textbook 1', N'New Saraswati House', 1),
    (N'2027-28', N'Class I', 4, N'Computer', N'Cyberlink 1', N'Kips Learning Pvt. Ltd.', 1),

    -- 2027-28: Class II
    (N'2027-28', N'Class II', 5, N'English', N'Amber - Course Book 2', N'Indiannica', 1),
    (N'2027-28', N'Class II', 5, N'Mathematics', N'MathSight 2', N'Indiannica', 1),
    (N'2027-28', N'Class II', 5, N'EVS', N'Wonderworld 2', N'Indiannica', 1),
    (N'2027-28', N'Class II', 5, N'Hindi', N'Naveen Sankalp 2', N'New Saraswati House', 1),
    (N'2027-28', N'Class II', 5, N'Kannada', N'Kannada Ratna Textbook 2', N'New Saraswati House', 1),
    (N'2027-28', N'Class II', 5, N'Computer', N'Cyberlink 2', N'Kips Learning Pvt. Ltd.', 1),

    -- 2027-28: Class IX
    (N'2027-28', N'Class IX', 12, N'English', N'Beehive & Moments', N'NCERT', 1),
    (N'2027-28', N'Class IX', 12, N'Mathematics', N'Mathematics Textbook for Class IX', N'NCERT', 1),
    (N'2027-28', N'Class IX', 12, N'Science', N'Science Textbook for Class IX', N'NCERT', 1),
    (N'2027-28', N'Class IX', 12, N'Social Science', N'India & The Contemporary World I', N'NCERT', 1),

    -- 2027-28: Class X
    (N'2027-28', N'Class X', 13, N'English', N'First Flight & Footprints without Feet', N'NCERT', 1),
    (N'2027-28', N'Class X', 13, N'Mathematics', N'Mathematics Textbook for Class X', N'NCERT', 1),
    (N'2027-28', N'Class X', 13, N'Science', N'Science Textbook for Class X', N'NCERT', 1),

    -- 2026-27: Class I (for Academic Year switching demonstration)
    (N'2026-27', N'Class I', 4, N'English', N'Amber - Course Book 1', N'Indiannica', 1),
    (N'2026-27', N'Class I', 4, N'Mathematics', N'MathSight 1', N'Indiannica', 1),
    (N'2026-27', N'Class I', 4, N'EVS', N'Wonderworld 1', N'Indiannica', 1);

    PRINT 'BookList table created and seeded successfully.';
END
ELSE
BEGIN
    PRINT 'BookList table already exists.';
END
GO
