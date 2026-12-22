-- ==========================================================================
-- Chetan Public School - 2025-26 Prescribed Book List Seed (Classes I to X)
-- Idempotent insert: preserves all existing records and avoids duplicates.
-- Total Records: 95 books across 10 classes (Class I to Class X).
-- ==========================================================================

SET NOCOUNT ON;
SET XACT_ABORT ON;

IF OBJECT_ID('dbo.BookList', 'U') IS NULL
BEGIN
    RAISERROR('BookList table does not exist. Run Create_BookList_Table.sql first.', 16, 1);
    RETURN;
END

DECLARE @SeedBooks TABLE (
    AcademicYear NVARCHAR(20),
    ClassName NVARCHAR(30),
    ClassOrder INT,
    SubjectName NVARCHAR(100),
    BookName NVARCHAR(200),
    PublisherName NVARCHAR(150)
);

INSERT INTO @SeedBooks (AcademicYear, ClassName, ClassOrder, SubjectName, BookName, PublisherName)
VALUES
-- CLASS I (8)
(N'2025-26', N'Class I', 4, N'English', N'English 1 - Amber - Course book', N'Indiannica'),
(N'2025-26', N'Class I', 4, N'Mathematics', N'Maths 1 - MathSight', N'Indiannica'),
(N'2025-26', N'Class I', 4, N'EVS', N'EVS 1 - Wonderworld', N'Indiannica'),
(N'2025-26', N'Class I', 4, N'Hindi', N'Hindi - 1 - Naveen Sankalp', N'New Saraswati House'),
(N'2025-26', N'Class I', 4, N'Kannada', N'Kannada Ratna Textbook - 1', N'New Saraswati House'),
(N'2025-26', N'Class I', 4, N'Kannada', N'Kannada Ratna Workbook - 1', N'New Saraswati House'),
(N'2025-26', N'Class I', 4, N'Kannada', N'Kannada Ratna Copy Writing - 1', N'New Saraswati House'),
(N'2025-26', N'Class I', 4, N'Computer', N'Computer - Cyberlink 1', N'Kips Learning Pvt. Ltd.'),

-- CLASS II (8)
(N'2025-26', N'Class II', 5, N'English', N'English 2 - Amber - Course book', N'Indiannica'),
(N'2025-26', N'Class II', 5, N'Mathematics', N'Maths 2 - MathSight', N'Indiannica'),
(N'2025-26', N'Class II', 5, N'EVS', N'EVS 2 - Wonderworld', N'Indiannica'),
(N'2025-26', N'Class II', 5, N'Hindi', N'Hindi - 2 - Naveen Sankalp', N'New Saraswati House'),
(N'2025-26', N'Class II', 5, N'Kannada', N'Kannada Ratna Textbook - 2', N'New Saraswati House'),
(N'2025-26', N'Class II', 5, N'Kannada', N'Kannada Ratna Workbook - 2', N'New Saraswati House'),
(N'2025-26', N'Class II', 5, N'Kannada', N'Kannada Ratna Copy Writing - 2', N'New Saraswati House'),
(N'2025-26', N'Class II', 5, N'Computer', N'Computer - Cyberlink 2', N'Kips Learning Pvt. Ltd.'),

-- CLASS III (9)
(N'2025-26', N'Class III', 6, N'English', N'English 3 - Amber - Course book', N'Indiannica'),
(N'2025-26', N'Class III', 6, N'Mathematics', N'Maths 3 - MathSight', N'Indiannica'),
(N'2025-26', N'Class III', 6, N'Science', N'Science 3 - Galaxy', N'Indiannica'),
(N'2025-26', N'Class III', 6, N'Social Studies', N'Social Studies 3 - TimeTales', N'Indiannica'),
(N'2025-26', N'Class III', 6, N'Hindi', N'Hindi - 3 - Naveen Sankalp', N'Saraswati'),
(N'2025-26', N'Class III', 6, N'Kannada', N'Kannada Ratna Textbook - 3', N'Saraswati'),
(N'2025-26', N'Class III', 6, N'Kannada', N'Kannada Ratna Workbook - 3', N'Saraswati'),
(N'2025-26', N'Class III', 6, N'Kannada', N'Kannada Ratna Copy Writing - 3', N'Saraswati'),
(N'2025-26', N'Class III', 6, N'Computer', N'Computer - Cyberlink 3', N'Kips Learning Pvt. Ltd.'),

-- CLASS IV (9)
(N'2025-26', N'Class IV', 7, N'English', N'English 4 - Amber - Course book', N'Indiannica'),
(N'2025-26', N'Class IV', 7, N'Mathematics', N'Maths 4 - MathSight', N'Indiannica'),
(N'2025-26', N'Class IV', 7, N'Science', N'Science 3 - Galaxy', N'Indiannica'),
(N'2025-26', N'Class IV', 7, N'Social Studies', N'Social Studies 4 - TimeTales', N'Indiannica'),
(N'2025-26', N'Class IV', 7, N'Hindi', N'Hindi - 4 - Naveen Sankalp', N'Saraswati'),
(N'2025-26', N'Class IV', 7, N'Kannada', N'Kannada Ratna Textbook - 4', N'Saraswati'),
(N'2025-26', N'Class IV', 7, N'Kannada', N'Kannada Ratna Workbook - 4', N'Saraswati'),
(N'2025-26', N'Class IV', 7, N'Kannada', N'Kannada Ratna Copy Writing - 4', N'Saraswati'),
(N'2025-26', N'Class IV', 7, N'Computer', N'Computer - Cyberlink 4', N'Kips Learning Pvt. Ltd.'),

-- CLASS V (9)
(N'2025-26', N'Class V', 8, N'English', N'English 5 - Amber - Course book', N'Indiannica'),
(N'2025-26', N'Class V', 8, N'Mathematics', N'Maths 5 - MathSight', N'Indiannica'),
(N'2025-26', N'Class V', 8, N'Science', N'Science 5 - Galaxy', N'Indiannica'),
(N'2025-26', N'Class V', 8, N'Social Studies', N'Social Studies 5 - TimeTales', N'Indiannica'),
(N'2025-26', N'Class V', 8, N'Hindi', N'Hindi 5 - Naveen Sankalp', N'New Saraswati House'),
(N'2025-26', N'Class V', 8, N'Kannada', N'Kannada Ratna Textbook - 5', N'New Saraswati House'),
(N'2025-26', N'Class V', 8, N'Kannada', N'Kannada Ratna Workbook - 5', N'New Saraswati House'),
(N'2025-26', N'Class V', 8, N'Kannada', N'Kannada Ratna Copy Writing - 5', N'New Saraswati House'),
(N'2025-26', N'Class V', 8, N'Computer', N'Computer - Cyberlink 5', N'Kips Learning Pvt. Ltd.'),

-- CLASS VI (9)
(N'2025-26', N'Class VI', 9, N'English', N'English 6 - Amber - Course book', N'Indiannica'),
(N'2025-26', N'Class VI', 9, N'Mathematics', N'Maths 6 - MathSight', N'Indiannica'),
(N'2025-26', N'Class VI', 9, N'Science', N'Science Marvel - 6', N'Indiannica'),
(N'2025-26', N'Class VI', 9, N'Social Studies', N'Social Studies 6 - TimeTales', N'Indiannica'),
(N'2025-26', N'Class VI', 9, N'Hindi', N'Hindi - 6 - Nayi Rangoli', N'New Saraswati House'),
(N'2025-26', N'Class VI', 9, N'Kannada', N'Kannada Ratna - 6', N'New Saraswati House'),
(N'2025-26', N'Class VI', 9, N'Kannada', N'Kannada Ratna Workbook - 6', N'New Saraswati House'),
(N'2025-26', N'Class VI', 9, N'Sanskrit', N'Sanskrit Textbook - Ruchira 1', N'NCERT'),
(N'2025-26', N'Class VI', 9, N'Computer', N'Computer - Cyberlink 6', N'Kips Learning Pvt. Ltd.'),

-- CLASS VII (9)
(N'2025-26', N'Class VII', 10, N'English', N'English 7 - Amber - Course book', N'Indiannica'),
(N'2025-26', N'Class VII', 10, N'Mathematics', N'Maths - 7 - MathSight', N'Indiannica'),
(N'2025-26', N'Class VII', 10, N'Science', N'Science Marvel - 7', N'Indiannica'),
(N'2025-26', N'Class VII', 10, N'Social Studies', N'Social Studies - 7 - TimeTales', N'Indiannica'),
(N'2025-26', N'Class VII', 10, N'Hindi', N'Hindi - 7 - Nayi Rangoli', N'New Saraswati House'),
(N'2025-26', N'Class VII', 10, N'Kannada', N'Kannada Ratna - 7', N'New Saraswati House'),
(N'2025-26', N'Class VII', 10, N'Kannada', N'Kannada Ratna Workbook - 7', N'New Saraswati House'),
(N'2025-26', N'Class VII', 10, N'Sanskrit', N'Sanskrit Textbook Ruchira - 2', N'NCERT'),
(N'2025-26', N'Class VII', 10, N'Computer', N'Computer - Cyberlink 7', N'Kips Learning Pvt. Ltd.'),

-- CLASS VIII (8)
(N'2025-26', N'Class VIII', 11, N'English', N'English 8 - Honeydew', N'NCERT'),
(N'2025-26', N'Class VIII', 11, N'English', N'English 8 - It So Happened', N'NCERT'),
(N'2025-26', N'Class VIII', 11, N'Mathematics', N'Maths - 8', N'NCERT'),
(N'2025-26', N'Class VIII', 11, N'Science', N'Science - 8', N'NCERT'),
(N'2025-26', N'Class VIII', 11, N'Social Studies', N'Social Studies - 8', N'NCERT'),
(N'2025-26', N'Class VIII', 11, N'Hindi', N'Hindi - 8 - Nayi Rangoli', N'New Saraswati House'),
(N'2025-26', N'Class VIII', 11, N'Sanskrit', N'Sanskrit - Textbook Ruchira 3', N'NCERT'),
(N'2025-26', N'Class VIII', 11, N'Computer', N'Computer - Eprompt 8', N'Kips Learning Pvt. Ltd.'),

-- CLASS IX (13)
(N'2025-26', N'Class IX', 12, N'English', N'English - Beehive', N'NCERT'),
(N'2025-26', N'Class IX', 12, N'English', N'English - Moments', N'NCERT'),
(N'2025-26', N'Class IX', 12, N'English', N'English Words & Expressions', N'NCERT'),
(N'2025-26', N'Class IX', 12, N'Mathematics', N'Mathematics 9', N'NCERT'),
(N'2025-26', N'Class IX', 12, N'Science', N'Science 9', N'NCERT'),
(N'2025-26', N'Class IX', 12, N'Social Science', N'Social Science History - India and Contemporary World - I', N'NCERT'),
(N'2025-26', N'Class IX', 12, N'Social Science', N'Social Science Geography - Contemporary India - I', N'NCERT'),
(N'2025-26', N'Class IX', 12, N'Economics', N'Economics', N'NCERT'),
(N'2025-26', N'Class IX', 12, N'Social Science', N'Social Science - Democratic Politics - I', N'NCERT'),
(N'2025-26', N'Class IX', 12, N'Hindi', N'Hindi - Sparsh', N'NCERT'),
(N'2025-26', N'Class IX', 12, N'Hindi', N'Hindi - Sanchayan', N'NCERT'),
(N'2025-26', N'Class IX', 12, N'Information Technology', N'Information Technology - 402', N'Kips Learning Pvt. Ltd.'),
(N'2025-26', N'Class IX', 12, N'Health & Physical Education', N'Health & Physical Education Activity and Project Record Book - 9', N'Ratna Sagar'),

-- CLASS X (13)
(N'2025-26', N'Class X', 13, N'English', N'English - First Flight', N'NCERT'),
(N'2025-26', N'Class X', 13, N'English', N'English - Footprints Without Feet', N'NCERT'),
(N'2025-26', N'Class X', 13, N'English', N'English Words & Expressions', N'NCERT'),
(N'2025-26', N'Class X', 13, N'Mathematics', N'Mathematics 10', N'NCERT'),
(N'2025-26', N'Class X', 13, N'Science', N'Science 10', N'NCERT'),
(N'2025-26', N'Class X', 13, N'Social Science', N'Social Science History - India and Contemporary World - II', N'NCERT'),
(N'2025-26', N'Class X', 13, N'Social Science', N'Social Science Geography - Contemporary India - II', N'NCERT'),
(N'2025-26', N'Class X', 13, N'Social Science', N'Social Science Economics - Understanding Economic Development - II', N'NCERT'),
(N'2025-26', N'Class X', 13, N'Social Science', N'Social Science - Democratic Politics - II', N'NCERT'),
(N'2025-26', N'Class X', 13, N'Hindi', N'Hindi - Sparsh', N'NCERT'),
(N'2025-26', N'Class X', 13, N'Hindi', N'Hindi - Sanchayan', N'NCERT'),
(N'2025-26', N'Class X', 13, N'Information Technology', N'Information Technology - 402', N'Kips Learning Pvt. Ltd.'),
(N'2025-26', N'Class X', 13, N'Health & Physical Education', N'Health & Physical Education Activity and Project Record Book - 10', N'Ratna Sagar');

INSERT INTO dbo.BookList (AcademicYear, ClassName, ClassOrder, SubjectName, BookName, PublisherName, IsActive)
SELECT s.AcademicYear, s.ClassName, s.ClassOrder, s.SubjectName, s.BookName, s.PublisherName, 1
FROM @SeedBooks s
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.BookList b
    WHERE b.AcademicYear = s.AcademicYear
      AND b.ClassName = s.ClassName
      AND b.BookName = s.BookName
);

SELECT ClassName, COUNT(*) AS BookCount
FROM dbo.BookList
WHERE AcademicYear = N'2025-26'
GROUP BY ClassName, ClassOrder
ORDER BY ClassOrder ASC;
GO
