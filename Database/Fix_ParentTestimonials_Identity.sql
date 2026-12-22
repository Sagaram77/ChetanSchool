-- ==========================================================================
-- Chetan Public School - Safe Schema Fix for ParentTestimonials
-- Restores IDENTITY(1,1) on TestimonialId without deleting or modifying
-- any existing testimonial records. Safe to run multiple times (idempotent).
-- Target Online Database: aargeesc_ChetanCBSEbeta (or local Chetancbsehubli)
-- ==========================================================================

IF OBJECT_ID('dbo.ParentTestimonials', 'U') IS NOT NULL
   AND COLUMNPROPERTY(OBJECT_ID('dbo.ParentTestimonials'), 'TestimonialId', 'IsIdentity') = 0
BEGIN
    SET XACT_ABORT ON;
    BEGIN TRY
        BEGIN TRANSACTION;

        CREATE TABLE dbo.ParentTestimonials_New (
            TestimonialId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
            ParentName NVARCHAR(150) NOT NULL,
            ChildClass NVARCHAR(100) NOT NULL,
            Rating INT NOT NULL CONSTRAINT DF_ParentTestimonials_Rating DEFAULT 5,
            TestimonialText NVARCHAR(MAX) NOT NULL,
            PhotoUrl NVARCHAR(300) NULL,
            DisplayOrder INT NOT NULL CONSTRAINT DF_ParentTestimonials_DisplayOrder DEFAULT 1,
            IsActive BIT NOT NULL CONSTRAINT DF_ParentTestimonials_IsActive DEFAULT 1,
            CreatedDate DATETIME NOT NULL CONSTRAINT DF_ParentTestimonials_CreatedDate DEFAULT GETDATE()
        );

        SET IDENTITY_INSERT dbo.ParentTestimonials_New ON;

        INSERT INTO dbo.ParentTestimonials_New (
            TestimonialId, ParentName, ChildClass, Rating, TestimonialText,
            PhotoUrl, DisplayOrder, IsActive, CreatedDate
        )
        SELECT
            TestimonialId,
            ParentName,
            ChildClass,
            ISNULL(Rating, 5),
            TestimonialText,
            PhotoUrl,
            ISNULL(DisplayOrder, 1),
            ISNULL(IsActive, 1),
            ISNULL(CreatedDate, GETDATE())
        FROM dbo.ParentTestimonials
        ORDER BY TestimonialId ASC;

        SET IDENTITY_INSERT dbo.ParentTestimonials_New OFF;

        DROP TABLE dbo.ParentTestimonials;
        EXEC sp_rename 'dbo.ParentTestimonials_New', 'ParentTestimonials';

        COMMIT TRANSACTION;
        PRINT 'ParentTestimonials.TestimonialId converted to IDENTITY(1,1) successfully.';
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END
ELSE
BEGIN
    PRINT 'ParentTestimonials.TestimonialId is already IDENTITY(1,1) or table does not exist.';
END
GO
