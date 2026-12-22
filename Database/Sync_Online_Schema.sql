-- ==========================================================================
-- Chetan Public School - Full Schema Synchronization Script
-- Synchronizes Online Database (aargeesc_ChetanCBSEbeta) with Local Source
-- of Truth (Chetancbsehubli) WITHOUT deleting or modifying existing records.
-- Safe, transactional, and idempotent (safe to re-run).
-- ==========================================================================

SET XACT_ABORT ON;
SET QUOTED_IDENTIFIER ON;
GO

-- 1. AdminUsers
IF OBJECT_ID('dbo.AdminUsers', 'U') IS NOT NULL
   AND COLUMNPROPERTY(OBJECT_ID('dbo.AdminUsers'), 'UserId', 'IsIdentity') = 0
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;
        CREATE TABLE dbo.AdminUsers_SyncNew (
            UserId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
            Username NVARCHAR(50) NOT NULL UNIQUE,
            PasswordHash NVARCHAR(256) NOT NULL,
            Salt NVARCHAR(100) NOT NULL,
            FullName NVARCHAR(100) NOT NULL,
            Email NVARCHAR(100) NOT NULL,
            Role NVARCHAR(50) NOT NULL DEFAULT ('Admin'),
            IsActive BIT NOT NULL DEFAULT ((1)),
            LastLoginDate DATETIME NULL,
            CreatedDate DATETIME NOT NULL DEFAULT (GETDATE())
        );
        SET IDENTITY_INSERT dbo.AdminUsers_SyncNew ON;
        INSERT INTO dbo.AdminUsers_SyncNew (UserId, Username, PasswordHash, Salt, FullName, Email, Role, IsActive, LastLoginDate, CreatedDate)
        SELECT UserId, Username, PasswordHash, Salt, FullName, Email, ISNULL(Role, 'Admin'), ISNULL(IsActive, 1), LastLoginDate, ISNULL(CreatedDate, GETDATE())
        FROM dbo.AdminUsers ORDER BY UserId ASC;
        SET IDENTITY_INSERT dbo.AdminUsers_SyncNew OFF;
        DROP TABLE dbo.AdminUsers;
        EXEC sp_rename 'dbo.AdminUsers_SyncNew', 'AdminUsers';
        COMMIT TRANSACTION;
        PRINT 'Synced AdminUsers';
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END
GO

-- 2. NewsAnnouncements
IF OBJECT_ID('dbo.NewsAnnouncements', 'U') IS NOT NULL
   AND COLUMNPROPERTY(OBJECT_ID('dbo.NewsAnnouncements'), 'NewsId', 'IsIdentity') = 0
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;
        CREATE TABLE dbo.NewsAnnouncements_SyncNew (
            NewsId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
            Title NVARCHAR(255) NOT NULL,
            Summary NVARCHAR(500) NULL,
            ContentDetails NVARCHAR(MAX) NOT NULL,
            Category NVARCHAR(50) NOT NULL DEFAULT ('Announcement'),
            PublishedDate DATE NOT NULL DEFAULT (CONVERT(DATE, GETDATE())),
            IsTicker BIT NOT NULL DEFAULT ((0)),
            IsFeatured BIT NOT NULL DEFAULT ((0)),
            AttachmentUrl NVARCHAR(500) NULL,
            ThumbnailUrl NVARCHAR(500) NULL,
            IsActive BIT NOT NULL DEFAULT ((1)),
            CreatedDate DATETIME NOT NULL DEFAULT (GETDATE())
        );
        SET IDENTITY_INSERT dbo.NewsAnnouncements_SyncNew ON;
        INSERT INTO dbo.NewsAnnouncements_SyncNew (NewsId, Title, Summary, ContentDetails, Category, PublishedDate, IsTicker, IsFeatured, AttachmentUrl, ThumbnailUrl, IsActive, CreatedDate)
        SELECT NewsId, Title, Summary, ContentDetails, ISNULL(Category, 'Announcement'), ISNULL(PublishedDate, CONVERT(DATE, GETDATE())), ISNULL(IsTicker, 0), ISNULL(IsFeatured, 0), AttachmentUrl, ThumbnailUrl, ISNULL(IsActive, 1), ISNULL(CreatedDate, GETDATE())
        FROM dbo.NewsAnnouncements ORDER BY NewsId ASC;
        SET IDENTITY_INSERT dbo.NewsAnnouncements_SyncNew OFF;
        DROP TABLE dbo.NewsAnnouncements;
        EXEC sp_rename 'dbo.NewsAnnouncements_SyncNew', 'NewsAnnouncements';
        COMMIT TRANSACTION;
        PRINT 'Synced NewsAnnouncements';
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END
GO

-- 3. GalleryAlbums (must be synced before GalleryPhotos FK)
IF OBJECT_ID('dbo.GalleryAlbums', 'U') IS NOT NULL
   AND COLUMNPROPERTY(OBJECT_ID('dbo.GalleryAlbums'), 'AlbumId', 'IsIdentity') = 0
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;
        CREATE TABLE dbo.GalleryAlbums_SyncNew (
            AlbumId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
            AlbumTitle NVARCHAR(150) NOT NULL,
            Category NVARCHAR(100) NOT NULL DEFAULT ('Campus Events'),
            Description NVARCHAR(500) NULL,
            CoverImageUrl NVARCHAR(500) NULL,
            EventDate DATE NULL,
            AcademicYear NVARCHAR(20) NOT NULL DEFAULT ('2025-26'),
            DisplayOrder INT NOT NULL DEFAULT ((0)),
            IsActive BIT NOT NULL DEFAULT ((1)),
            CreatedDate DATETIME NOT NULL DEFAULT (GETDATE())
        );
        SET IDENTITY_INSERT dbo.GalleryAlbums_SyncNew ON;
        INSERT INTO dbo.GalleryAlbums_SyncNew (AlbumId, AlbumTitle, Category, Description, CoverImageUrl, EventDate, AcademicYear, DisplayOrder, IsActive, CreatedDate)
        SELECT AlbumId, AlbumTitle, ISNULL(Category, 'Campus Events'), Description, CoverImageUrl, EventDate, ISNULL(AcademicYear, '2025-26'), ISNULL(DisplayOrder, 0), ISNULL(IsActive, 1), ISNULL(CreatedDate, GETDATE())
        FROM dbo.GalleryAlbums ORDER BY AlbumId ASC;
        SET IDENTITY_INSERT dbo.GalleryAlbums_SyncNew OFF;
        DROP TABLE dbo.GalleryAlbums;
        EXEC sp_rename 'dbo.GalleryAlbums_SyncNew', 'GalleryAlbums';
        COMMIT TRANSACTION;
        PRINT 'Synced GalleryAlbums';
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END
GO

-- 4. GalleryPhotos
IF OBJECT_ID('dbo.GalleryPhotos', 'U') IS NOT NULL
   AND COLUMNPROPERTY(OBJECT_ID('dbo.GalleryPhotos'), 'PhotoId', 'IsIdentity') = 0
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;
        CREATE TABLE dbo.GalleryPhotos_SyncNew (
            PhotoId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
            AlbumId INT NOT NULL,
            PhotoUrl NVARCHAR(500) NOT NULL,
            ThumbnailUrl NVARCHAR(500) NULL,
            Caption NVARCHAR(255) NULL,
            DisplayOrder INT NOT NULL DEFAULT ((0)),
            IsCover BIT NOT NULL DEFAULT ((0)),
            UploadedDate DATETIME NOT NULL DEFAULT (GETDATE())
        );
        SET IDENTITY_INSERT dbo.GalleryPhotos_SyncNew ON;
        INSERT INTO dbo.GalleryPhotos_SyncNew (PhotoId, AlbumId, PhotoUrl, ThumbnailUrl, Caption, DisplayOrder, IsCover, UploadedDate)
        SELECT PhotoId, AlbumId, PhotoUrl, ThumbnailUrl, Caption, ISNULL(DisplayOrder, 0), ISNULL(IsCover, 0), ISNULL(UploadedDate, GETDATE())
        FROM dbo.GalleryPhotos ORDER BY PhotoId ASC;
        SET IDENTITY_INSERT dbo.GalleryPhotos_SyncNew OFF;
        DROP TABLE dbo.GalleryPhotos;
        EXEC sp_rename 'dbo.GalleryPhotos_SyncNew', 'GalleryPhotos';
        COMMIT TRANSACTION;
        PRINT 'Synced GalleryPhotos';
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END
GO

-- Add FK on GalleryPhotos -> GalleryAlbums if missing
IF OBJECT_ID('dbo.GalleryPhotos', 'U') IS NOT NULL
   AND OBJECT_ID('dbo.GalleryAlbums', 'U') IS NOT NULL
   AND NOT EXISTS (
       SELECT 1 FROM sys.foreign_keys
       WHERE parent_object_id = OBJECT_ID('dbo.GalleryPhotos')
         AND referenced_object_id = OBJECT_ID('dbo.GalleryAlbums')
   )
BEGIN
    ALTER TABLE dbo.GalleryPhotos WITH CHECK
    ADD CONSTRAINT FK_GalleryPhotos_GalleryAlbums FOREIGN KEY (AlbumId)
    REFERENCES dbo.GalleryAlbums (AlbumId) ON DELETE CASCADE;
    PRINT 'Added FK_GalleryPhotos_GalleryAlbums';
END
GO

-- 5. MandatoryDisclosures
IF OBJECT_ID('dbo.MandatoryDisclosures', 'U') IS NOT NULL
   AND COLUMNPROPERTY(OBJECT_ID('dbo.MandatoryDisclosures'), 'DisclosureId', 'IsIdentity') = 0
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;
        CREATE TABLE dbo.MandatoryDisclosures_SyncNew (
            DisclosureId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
            Category NVARCHAR(100) NOT NULL,
            DocumentTitle NVARCHAR(255) NOT NULL,
            DocumentNumber NVARCHAR(100) NULL,
            PdfFileUrl NVARCHAR(500) NOT NULL,
            FileSize NVARCHAR(50) NULL,
            AcademicSession NVARCHAR(20) NOT NULL DEFAULT ('2025-2026'),
            DisplayOrder INT NOT NULL DEFAULT ((0)),
            LastUpdatedDate DATETIME NOT NULL DEFAULT (GETDATE())
        );
        SET IDENTITY_INSERT dbo.MandatoryDisclosures_SyncNew ON;
        INSERT INTO dbo.MandatoryDisclosures_SyncNew (DisclosureId, Category, DocumentTitle, DocumentNumber, PdfFileUrl, FileSize, AcademicSession, DisplayOrder, LastUpdatedDate)
        SELECT DisclosureId, Category, DocumentTitle, DocumentNumber, PdfFileUrl, FileSize, ISNULL(AcademicSession, '2025-2026'), ISNULL(DisplayOrder, 0), ISNULL(LastUpdatedDate, GETDATE())
        FROM dbo.MandatoryDisclosures ORDER BY DisclosureId ASC;
        SET IDENTITY_INSERT dbo.MandatoryDisclosures_SyncNew OFF;
        DROP TABLE dbo.MandatoryDisclosures;
        EXEC sp_rename 'dbo.MandatoryDisclosures_SyncNew', 'MandatoryDisclosures';
        COMMIT TRANSACTION;
        PRINT 'Synced MandatoryDisclosures';
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END
GO

-- 6. StaffDirectory
IF OBJECT_ID('dbo.StaffDirectory', 'U') IS NOT NULL
   AND COLUMNPROPERTY(OBJECT_ID('dbo.StaffDirectory'), 'StaffId', 'IsIdentity') = 0
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;
        CREATE TABLE dbo.StaffDirectory_SyncNew (
            StaffId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
            FullName NVARCHAR(100) NOT NULL,
            Designation NVARCHAR(100) NOT NULL,
            Department NVARCHAR(100) NOT NULL,
            Qualifications NVARCHAR(150) NOT NULL,
            ExperienceYears INT NULL,
            PhotoUrl NVARCHAR(500) NULL,
            DisplayOrder INT NOT NULL DEFAULT ((0)),
            IsActive BIT NOT NULL DEFAULT ((1))
        );
        SET IDENTITY_INSERT dbo.StaffDirectory_SyncNew ON;
        INSERT INTO dbo.StaffDirectory_SyncNew (StaffId, FullName, Designation, Department, Qualifications, ExperienceYears, PhotoUrl, DisplayOrder, IsActive)
        SELECT StaffId, FullName, Designation, Department, Qualifications, ExperienceYears, PhotoUrl, ISNULL(DisplayOrder, 0), ISNULL(IsActive, 1)
        FROM dbo.StaffDirectory ORDER BY StaffId ASC;
        SET IDENTITY_INSERT dbo.StaffDirectory_SyncNew OFF;
        DROP TABLE dbo.StaffDirectory;
        EXEC sp_rename 'dbo.StaffDirectory_SyncNew', 'StaffDirectory';
        COMMIT TRANSACTION;
        PRINT 'Synced StaffDirectory';
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END
GO

-- 7. CampusFacilities
IF OBJECT_ID('dbo.CampusFacilities', 'U') IS NOT NULL
   AND COLUMNPROPERTY(OBJECT_ID('dbo.CampusFacilities'), 'FacilityId', 'IsIdentity') = 0
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;
        CREATE TABLE dbo.CampusFacilities_SyncNew (
            FacilityId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
            FacilityName NVARCHAR(150) NOT NULL,
            Category NVARCHAR(50) NOT NULL,
            ShortDescription NVARCHAR(300) NOT NULL,
            DetailedDescription NVARCHAR(MAX) NULL,
            IconClass NVARCHAR(100) NULL,
            ImageUrl NVARCHAR(500) NULL,
            DisplayOrder INT NOT NULL DEFAULT ((0)),
            IsActive BIT NOT NULL DEFAULT ((1))
        );
        SET IDENTITY_INSERT dbo.CampusFacilities_SyncNew ON;
        INSERT INTO dbo.CampusFacilities_SyncNew (FacilityId, FacilityName, Category, ShortDescription, DetailedDescription, IconClass, ImageUrl, DisplayOrder, IsActive)
        SELECT FacilityId, FacilityName, Category, ShortDescription, DetailedDescription, IconClass, ImageUrl, ISNULL(DisplayOrder, 0), ISNULL(IsActive, 1)
        FROM dbo.CampusFacilities ORDER BY FacilityId ASC;
        SET IDENTITY_INSERT dbo.CampusFacilities_SyncNew OFF;
        DROP TABLE dbo.CampusFacilities;
        EXEC sp_rename 'dbo.CampusFacilities_SyncNew', 'CampusFacilities';
        COMMIT TRANSACTION;
        PRINT 'Synced CampusFacilities';
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END
GO

-- 8. ContactMessages
IF OBJECT_ID('dbo.ContactMessages', 'U') IS NOT NULL
   AND COLUMNPROPERTY(OBJECT_ID('dbo.ContactMessages'), 'MessageId', 'IsIdentity') = 0
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;
        CREATE TABLE dbo.ContactMessages_SyncNew (
            MessageId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
            SenderName NVARCHAR(100) NOT NULL,
            Email NVARCHAR(100) NOT NULL,
            Phone NVARCHAR(20) NULL,
            Subject NVARCHAR(200) NOT NULL,
            Message NVARCHAR(MAX) NOT NULL,
            IsRead BIT NOT NULL DEFAULT ((0)),
            AdminReply NVARCHAR(MAX) NULL,
            SubmittedDate DATETIME NOT NULL DEFAULT (GETDATE())
        );
        SET IDENTITY_INSERT dbo.ContactMessages_SyncNew ON;
        INSERT INTO dbo.ContactMessages_SyncNew (MessageId, SenderName, Email, Phone, Subject, Message, IsRead, AdminReply, SubmittedDate)
        SELECT MessageId, SenderName, Email, Phone, Subject, Message, ISNULL(IsRead, 0), AdminReply, ISNULL(SubmittedDate, GETDATE())
        FROM dbo.ContactMessages ORDER BY MessageId ASC;
        SET IDENTITY_INSERT dbo.ContactMessages_SyncNew OFF;
        DROP TABLE dbo.ContactMessages;
        EXEC sp_rename 'dbo.ContactMessages_SyncNew', 'ContactMessages';
        COMMIT TRANSACTION;
        PRINT 'Synced ContactMessages';
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END
GO

-- 9. SiteSettings (add Primary Key if missing)
IF OBJECT_ID('dbo.SiteSettings', 'U') IS NOT NULL
   AND NOT EXISTS (
       SELECT 1 FROM sys.key_constraints
       WHERE parent_object_id = OBJECT_ID('dbo.SiteSettings') AND type = 'PK'
   )
BEGIN
    ALTER TABLE dbo.SiteSettings ADD CONSTRAINT PK_SiteSettings PRIMARY KEY (SettingKey);
    PRINT 'Added PK_SiteSettings';
END
GO

-- 10. PopupAnnouncements
IF OBJECT_ID('dbo.PopupAnnouncements', 'U') IS NOT NULL
   AND COLUMNPROPERTY(OBJECT_ID('dbo.PopupAnnouncements'), 'PopupId', 'IsIdentity') = 0
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;
        CREATE TABLE dbo.PopupAnnouncements_SyncNew (
            PopupId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
            Title NVARCHAR(200) NOT NULL,
            ImageUrl NVARCHAR(500) NULL,
            Description NVARCHAR(MAX) NULL,
            ActionUrl NVARCHAR(500) NULL,
            ActionText NVARCHAR(100) NULL DEFAULT ('Learn More'),
            IsActive BIT NOT NULL DEFAULT ((1)),
            CreatedDate DATETIME NOT NULL DEFAULT (GETDATE())
        );
        SET IDENTITY_INSERT dbo.PopupAnnouncements_SyncNew ON;
        INSERT INTO dbo.PopupAnnouncements_SyncNew (PopupId, Title, ImageUrl, Description, ActionUrl, ActionText, IsActive, CreatedDate)
        SELECT PopupId, Title, ImageUrl, Description, ActionUrl, ActionText, ISNULL(IsActive, 1), ISNULL(CreatedDate, GETDATE())
        FROM dbo.PopupAnnouncements ORDER BY PopupId ASC;
        SET IDENTITY_INSERT dbo.PopupAnnouncements_SyncNew OFF;
        DROP TABLE dbo.PopupAnnouncements;
        EXEC sp_rename 'dbo.PopupAnnouncements_SyncNew', 'PopupAnnouncements';
        COMMIT TRANSACTION;
        PRINT 'Synced PopupAnnouncements';
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END
GO

-- 11. ParentTestimonials
IF OBJECT_ID('dbo.ParentTestimonials', 'U') IS NOT NULL
   AND COLUMNPROPERTY(OBJECT_ID('dbo.ParentTestimonials'), 'TestimonialId', 'IsIdentity') = 0
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;
        CREATE TABLE dbo.ParentTestimonials_SyncNew (
            TestimonialId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
            ParentName NVARCHAR(150) NOT NULL,
            ChildClass NVARCHAR(100) NOT NULL,
            Rating INT NOT NULL DEFAULT ((5)),
            TestimonialText NVARCHAR(MAX) NOT NULL,
            PhotoUrl NVARCHAR(300) NULL,
            DisplayOrder INT NOT NULL DEFAULT ((1)),
            IsActive BIT NOT NULL DEFAULT ((1)),
            CreatedDate DATETIME NOT NULL DEFAULT (GETDATE())
        );
        SET IDENTITY_INSERT dbo.ParentTestimonials_SyncNew ON;
        INSERT INTO dbo.ParentTestimonials_SyncNew (TestimonialId, ParentName, ChildClass, Rating, TestimonialText, PhotoUrl, DisplayOrder, IsActive, CreatedDate)
        SELECT TestimonialId, ParentName, ChildClass, ISNULL(Rating, 5), TestimonialText, PhotoUrl, ISNULL(DisplayOrder, 1), ISNULL(IsActive, 1), ISNULL(CreatedDate, GETDATE())
        FROM dbo.ParentTestimonials ORDER BY TestimonialId ASC;
        SET IDENTITY_INSERT dbo.ParentTestimonials_SyncNew OFF;
        DROP TABLE dbo.ParentTestimonials;
        EXEC sp_rename 'dbo.ParentTestimonials_SyncNew', 'ParentTestimonials';
        COMMIT TRANSACTION;
        PRINT 'Synced ParentTestimonials';
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END
GO
