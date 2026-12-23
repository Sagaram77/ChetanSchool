using System;
using System.Data;
using Chetancbsewebsite.DAL;

namespace Chetancbsewebsite.BLL
{
    public class CarouselService
    {
        /// <summary>
        /// Retrieves active homepage carousel slides from SQL Server, falling back to
        /// curated school slides if the table is not yet created or empty.
        /// </summary>
        public static DataTable GetActiveSlides()
        {
            try
            {
                string query = "SELECT SlideId, BadgeText, BadgeStyle, Title, Subtitle, ImageUrl, ImageAlt, Highlight1, Highlight2, CtaText, CtaUrl FROM HomeCarouselSlides WHERE IsActive = 1 ORDER BY DisplayOrder ASC, SlideId ASC";
                DataTable dt = DbHelper.ExecuteDataTable(query);
                if (dt != null && dt.Rows.Count > 0)
                {
                    return dt;
                }
            }
            catch (Exception)
            {
                // Fall back gracefully if HomeCarouselSlides table is not yet provisioned
            }

            return GetDefaultSlides();
        }

        private static DataTable GetDefaultSlides()
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("SlideId", typeof(int));
            dt.Columns.Add("BadgeText", typeof(string));
            dt.Columns.Add("BadgeStyle", typeof(string));
            dt.Columns.Add("Title", typeof(string));
            dt.Columns.Add("Subtitle", typeof(string));
            dt.Columns.Add("ImageUrl", typeof(string));
            dt.Columns.Add("ImageAlt", typeof(string));
            dt.Columns.Add("Highlight1", typeof(string));
            dt.Columns.Add("Highlight2", typeof(string));
            dt.Columns.Add("CtaText", typeof(string));
            dt.Columns.Add("CtaUrl", typeof(string));

            dt.Rows.Add(
                1,
                "Smart Classrooms",
                "teal",
                "Interactive Tata ClassEdge Digital Learning",
                "Every classroom at CPS Hubballi is equipped with interactive audio-visual smart boards that turn complex CBSE concepts into engaging visual discoveries.",
                "https://images.unsplash.com/photo-1509062522246-3755977927d7?auto=format&fit=crop&w=960&q=75&fm=webp",
                "Students engaged in interactive smart classroom learning",
                "100% Smart Classes",
                "Audio-Visual Modules",
                "Explore Academics",
                "~/Academics/Curriculum.aspx"
            );

            dt.Rows.Add(
                2,
                "STEM & Innovation",
                "purple",
                "Hands-On Science, Math & Robotics Labs",
                "From dedicated Physics, Chemistry, and Biology laboratories to computational thinking and robotics, students learn by experimenting and building.",
                "https://images.unsplash.com/photo-1532094349884-543bc11b234d?auto=format&fit=crop&w=960&q=75&fm=webp",
                "Students performing hands-on science experiments in laboratory",
                "Physics, Chem & Bio Labs",
                "Robotics & Coding",
                "View Laboratories",
                "~/Campus/Laboratories.aspx"
            );

            dt.Rows.Add(
                3,
                "Sports & Discipline",
                "coral",
                "Champions on the Field & in Life",
                "Guided by our 4-House system, students train in Taekwondo, skating, basketball, athletics, and yoga to build resilience, teamwork, and sportsmanship.",
                "https://images.unsplash.com/photo-1577896851231-70ef18881754?auto=format&fit=crop&w=960&q=75&fm=webp",
                "Students participating in outdoor sports and physical education",
                "Taekwondo & Skating",
                "4-House Competitions",
                "Explore Sports",
                "~/StudentLife/Sports.aspx"
            );

            dt.Rows.Add(
                4,
                "Early Childhood",
                "yellow",
                "Joyful Kreedo Pre-Primary Foundation",
                "Our Nursery, LKG, and UKG learners thrive in a warm, play-based environment featuring tactile Kreedo learning kits, phonics, and creative expression.",
                "https://images.unsplash.com/photo-1503454537195-1dcabb73ffb9?auto=format&fit=crop&w=960&q=75&fm=webp",
                "Young pre-primary children enjoying play-based learning activities",
                "Kreedo Play-Based",
                "Caring Mentors",
                "Admission Criteria",
                "~/Admissions/AdmissionProcedure.aspx"
            );

            dt.Rows.Add(
                5,
                "Knowledge & Culture",
                "mint",
                "Spacious Library, Auditorium & Safe Campus",
                "A rich library of encyclopedias and storybooks, an AV auditorium for cultural celebrations, and a GPS-enabled school bus fleet ensure complete student growth.",
                "https://images.unsplash.com/photo-1521587760476-6c12a4b040da?auto=format&fit=crop&w=960&q=75&fm=webp",
                "Well-stocked school library and reading space",
                "Rich Library & AV Hall",
                "GPS Bus Fleet",
                "Campus Facilities",
                "~/Campus/Facilities.aspx"
            );

            return dt;
        }
    }
}
