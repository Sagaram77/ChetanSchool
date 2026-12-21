-- ==============================================================
-- Chetan Public School - Homepage Carousel Schema & Seed
-- Table: HomeCarouselSlides
-- ==============================================================

USE [Chetancbsehubli];
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'HomeCarouselSlides')
BEGIN
    CREATE TABLE HomeCarouselSlides (
        SlideId INT IDENTITY(1,1) PRIMARY KEY,
        BadgeText NVARCHAR(80) NOT NULL,
        BadgeStyle NVARCHAR(30) NOT NULL DEFAULT 'yellow',
        Title NVARCHAR(160) NOT NULL,
        Subtitle NVARCHAR(400) NOT NULL,
        ImageUrl NVARCHAR(500) NOT NULL,
        ImageAlt NVARCHAR(200) NOT NULL,
        Highlight1 NVARCHAR(80) NULL,
        Highlight2 NVARCHAR(80) NULL,
        CtaText NVARCHAR(60) NULL,
        CtaUrl NVARCHAR(300) NULL,
        DisplayOrder INT NOT NULL DEFAULT 1,
        IsActive BIT NOT NULL DEFAULT 1,
        CreatedDate DATETIME NOT NULL DEFAULT GETDATE()
    );

    INSERT INTO HomeCarouselSlides (BadgeText, BadgeStyle, Title, Subtitle, ImageUrl, ImageAlt, Highlight1, Highlight2, CtaText, CtaUrl, DisplayOrder, IsActive)
    VALUES
    (N'Smart Classrooms', N'teal', N'Interactive Tata ClassEdge Digital Learning', N'Every classroom at CPS Hubballi is equipped with interactive audio-visual smart boards that turn complex CBSE concepts into engaging visual discoveries.', N'https://images.unsplash.com/photo-1509062522246-3755977927d7?auto=format&fit=crop&w=1200&q=80', N'Students engaged in interactive smart classroom learning', N'100% Smart Classes', N'Audio-Visual Modules', N'Explore Academics', N'~/Academics/Curriculum.aspx', 1, 1),
    (N'STEM & Innovation', N'purple', N'Hands-On Science, Math & Robotics Labs', N'From dedicated Physics, Chemistry, and Biology laboratories to computational thinking and robotics, students learn by experimenting and building.', N'https://images.unsplash.com/photo-1532094349884-543bc11b234d?auto=format&fit=crop&w=1200&q=80', N'Students performing hands-on science experiments in laboratory', N'Physics, Chem & Bio Labs', N'Robotics & Coding', N'View Laboratories', N'~/Campus/Laboratories.aspx', 2, 1),
    (N'Sports & Discipline', N'coral', N'Champions on the Field & in Life', N'Guided by our 4-House system, students train in Taekwondo, skating, basketball, athletics, and yoga to build resilience, teamwork, and sportsmanship.', N'https://images.unsplash.com/photo-1577896851231-70ef18881754?auto=format&fit=crop&w=1200&q=80', N'Students participating in outdoor sports and physical education', N'Taekwondo & Skating', N'4-House Competitions', N'Explore Sports', N'~/StudentLife/Sports.aspx', 3, 1),
    (N'Early Childhood', N'yellow', N'Joyful Kreedo Pre-Primary Foundation', N'Our Nursery, LKG, and UKG learners thrive in a warm, play-based environment featuring tactile Kreedo learning kits, phonics, and creative expression.', N'https://images.unsplash.com/photo-1503454537195-1dcabb73ffb9?auto=format&fit=crop&w=1200&q=80', N'Young pre-primary children enjoying play-based learning activities', N'Kreedo Play-Based', N'Caring Mentors', N'Admission Criteria', N'~/Admissions/AdmissionProcedure.aspx', 4, 1),
    (N'Knowledge & Culture', N'mint', N'Spacious Library, Auditorium & Safe Campus', N'A rich library of encyclopedias and storybooks, an AV auditorium for cultural celebrations, and a GPS-enabled school bus fleet ensure complete student growth.', N'https://images.unsplash.com/photo-1521587760476-6c12a4b040da?auto=format&fit=crop&w=1200&q=80', N'Well-stocked school library and reading space', N'Rich Library & AV Hall', N'GPS Bus Fleet', N'Campus Facilities', N'~/Campus/Facilities.aspx', 5, 1);
END
GO
