using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using Chetancbsewebsite.DAL;

namespace Chetancbsewebsite.BLL
{
    /// <summary>
    /// Manages independent Academic Year-wise Annual Academic Calendars and their monthly events/holidays.
    /// Completely independent of SiteSettings.AcademicSession.
    /// </summary>
    public class AcademicCalendarService
    {
        private static readonly string[] OrderedMonths = new string[]
        {
            "June", "July", "August", "September", "October", "November",
            "December", "January", "February", "March", "April", "May"
        };

        public static string[] GetAllMonths()
        {
            return (string[])OrderedMonths.Clone();
        }

        public static int GetMonthOrder(string monthName)
        {
            if (string.IsNullOrWhiteSpace(monthName)) return 99;
            string trimmed = monthName.Trim();
            for (int i = 0; i < OrderedMonths.Length; i++)
            {
                if (string.Equals(OrderedMonths[i], trimmed, StringComparison.OrdinalIgnoreCase))
                {
                    return i + 1;
                }
            }
            return 99;
        }

        // ====================================================================
        // Calendar Header Operations (No Delete Allowed)
        // ====================================================================

        public static DataRow GetActiveCalendar()
        {
            string query = "SELECT TOP 1 * FROM AcademicCalendars WHERE IsActive = 1 ORDER BY CalendarId DESC";
            DataTable dt = DbHelper.ExecuteDataTable(query);
            return (dt != null && dt.Rows.Count > 0) ? dt.Rows[0] : null;
        }

        public static DataTable GetAllCalendarsForAdmin()
        {
            string query = @"SELECT
                                c.CalendarId,
                                c.AcademicYear,
                                c.Term1Title,
                                c.Term1Period,
                                c.Term1Summary,
                                c.Term2Title,
                                c.Term2Period,
                                c.Term2Summary,
                                c.DocumentUrl,
                                c.IsActive,
                                c.CreatedDate,
                                (SELECT COUNT(1) FROM AcademicCalendarEvents e WHERE e.CalendarId = c.CalendarId) AS EventCount
                             FROM AcademicCalendars c
                             ORDER BY c.IsActive DESC, c.AcademicYear DESC, c.CalendarId DESC";
            return DbHelper.ExecuteDataTable(query);
        }

        public static DataRow GetCalendarById(int calendarId)
        {
            string query = "SELECT * FROM AcademicCalendars WHERE CalendarId = @CalendarId";
            DataTable dt = DbHelper.ExecuteDataTable(query, CommandType.Text,
                DbHelper.CreateParameter("@CalendarId", SqlDbType.Int, calendarId));
            return (dt != null && dt.Rows.Count > 0) ? dt.Rows[0] : null;
        }

        public static bool CalendarYearExists(string academicYear, int excludeCalendarId = 0)
        {
            string query = @"SELECT COUNT(1)
                             FROM AcademicCalendars
                             WHERE AcademicYear = @AcademicYear
                               AND CalendarId <> @ExcludeCalendarId";

            object res = DbHelper.ExecuteScalar(query, CommandType.Text,
                DbHelper.CreateParameter("@AcademicYear", SqlDbType.NVarChar, academicYear.Trim(), 20),
                DbHelper.CreateParameter("@ExcludeCalendarId", SqlDbType.Int, excludeCalendarId));

            return res != null && res != DBNull.Value && Convert.ToInt32(res) > 0;
        }

        public static int AddCalendar(
            string academicYear,
            string term1Title,
            string term1Period,
            string term1Summary,
            string term2Title,
            string term2Period,
            string term2Summary,
            string documentUrl,
            bool activateImmediately)
        {
            string connStr = ConfigurationManager.ConnectionStrings["ChetanSchoolDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                using (SqlTransaction tx = conn.BeginTransaction())
                {
                    try
                    {
                        if (activateImmediately)
                        {
                            using (SqlCommand cmdDeactivate = new SqlCommand("UPDATE AcademicCalendars SET IsActive = 0, UpdatedDate = GETDATE() WHERE IsActive = 1;", conn, tx))
                            {
                                cmdDeactivate.ExecuteNonQuery();
                            }
                        }

                        string insertSql = @"
                            INSERT INTO AcademicCalendars
                                (AcademicYear, Term1Title, Term1Period, Term1Summary, Term2Title, Term2Period, Term2Summary, DocumentUrl, IsActive, CreatedDate)
                            VALUES
                                (@AcademicYear, @Term1Title, @Term1Period, @Term1Summary, @Term2Title, @Term2Period, @Term2Summary, @DocumentUrl, @IsActive, GETDATE());
                            SELECT CAST(SCOPE_IDENTITY() AS INT);";

                        using (SqlCommand cmdInsert = new SqlCommand(insertSql, conn, tx))
                        {
                            cmdInsert.Parameters.Add(DbHelper.CreateParameter("@AcademicYear", SqlDbType.NVarChar, academicYear.Trim(), 20));
                            cmdInsert.Parameters.Add(DbHelper.CreateParameter("@Term1Title", SqlDbType.NVarChar, string.IsNullOrWhiteSpace(term1Title) ? "TERM I" : term1Title.Trim(), 50));
                            cmdInsert.Parameters.Add(DbHelper.CreateParameter("@Term1Period", SqlDbType.NVarChar, string.IsNullOrWhiteSpace(term1Period) ? "June - September" : term1Period.Trim(), 100));
                            cmdInsert.Parameters.Add(DbHelper.CreateParameter("@Term1Summary", SqlDbType.NVarChar, (term1Summary ?? string.Empty).Trim(), 300));
                            cmdInsert.Parameters.Add(DbHelper.CreateParameter("@Term2Title", SqlDbType.NVarChar, string.IsNullOrWhiteSpace(term2Title) ? "TERM II" : term2Title.Trim(), 50));
                            cmdInsert.Parameters.Add(DbHelper.CreateParameter("@Term2Period", SqlDbType.NVarChar, string.IsNullOrWhiteSpace(term2Period) ? "October - March" : term2Period.Trim(), 100));
                            cmdInsert.Parameters.Add(DbHelper.CreateParameter("@Term2Summary", SqlDbType.NVarChar, (term2Summary ?? string.Empty).Trim(), 300));
                            cmdInsert.Parameters.Add(DbHelper.CreateParameter("@DocumentUrl", SqlDbType.NVarChar, string.IsNullOrWhiteSpace(documentUrl) ? (object)DBNull.Value : documentUrl.Trim(), 500));
                            cmdInsert.Parameters.Add(DbHelper.CreateParameter("@IsActive", SqlDbType.Bit, activateImmediately));

                            object res = cmdInsert.ExecuteScalar();
                            tx.Commit();
                            return (res != null && res != DBNull.Value) ? Convert.ToInt32(res) : 0;
                        }
                    }
                    catch
                    {
                        tx.Rollback();
                        throw;
                    }
                }
            }
        }

        public static bool UpdateCalendar(
            int calendarId,
            string academicYear,
            string term1Title,
            string term1Period,
            string term1Summary,
            string term2Title,
            string term2Period,
            string term2Summary,
            string documentUrl)
        {
            string query = @"UPDATE AcademicCalendars
                             SET AcademicYear = @AcademicYear,
                                 Term1Title = @Term1Title,
                                 Term1Period = @Term1Period,
                                 Term1Summary = @Term1Summary,
                                 Term2Title = @Term2Title,
                                 Term2Period = @Term2Period,
                                 Term2Summary = @Term2Summary,
                                 DocumentUrl = @DocumentUrl,
                                 UpdatedDate = GETDATE()
                             WHERE CalendarId = @CalendarId";

            int rows = DbHelper.ExecuteNonQuery(query, CommandType.Text,
                DbHelper.CreateParameter("@CalendarId", SqlDbType.Int, calendarId),
                DbHelper.CreateParameter("@AcademicYear", SqlDbType.NVarChar, academicYear.Trim(), 20),
                DbHelper.CreateParameter("@Term1Title", SqlDbType.NVarChar, string.IsNullOrWhiteSpace(term1Title) ? "TERM I" : term1Title.Trim(), 50),
                DbHelper.CreateParameter("@Term1Period", SqlDbType.NVarChar, string.IsNullOrWhiteSpace(term1Period) ? "June - September" : term1Period.Trim(), 100),
                DbHelper.CreateParameter("@Term1Summary", SqlDbType.NVarChar, (term1Summary ?? string.Empty).Trim(), 300),
                DbHelper.CreateParameter("@Term2Title", SqlDbType.NVarChar, string.IsNullOrWhiteSpace(term2Title) ? "TERM II" : term2Title.Trim(), 50),
                DbHelper.CreateParameter("@Term2Period", SqlDbType.NVarChar, string.IsNullOrWhiteSpace(term2Period) ? "October - March" : term2Period.Trim(), 100),
                DbHelper.CreateParameter("@Term2Summary", SqlDbType.NVarChar, (term2Summary ?? string.Empty).Trim(), 300),
                DbHelper.CreateParameter("@DocumentUrl", SqlDbType.NVarChar, string.IsNullOrWhiteSpace(documentUrl) ? (object)DBNull.Value : documentUrl.Trim(), 500));

            return rows > 0;
        }

        /// <summary>
        /// Atomically activates the selected calendar and deactivates all other calendars.
        /// </summary>
        public static bool ActivateCalendar(int calendarId)
        {
            string connStr = ConfigurationManager.ConnectionStrings["ChetanSchoolDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                using (SqlTransaction tx = conn.BeginTransaction())
                {
                    try
                    {
                        using (SqlCommand cmdDeactivate = new SqlCommand("UPDATE AcademicCalendars SET IsActive = 0, UpdatedDate = GETDATE() WHERE IsActive = 1;", conn, tx))
                        {
                            cmdDeactivate.ExecuteNonQuery();
                        }

                        using (SqlCommand cmdActivate = new SqlCommand("UPDATE AcademicCalendars SET IsActive = 1, UpdatedDate = GETDATE() WHERE CalendarId = @CalendarId;", conn, tx))
                        {
                            cmdActivate.Parameters.Add(DbHelper.CreateParameter("@CalendarId", SqlDbType.Int, calendarId));
                            int rows = cmdActivate.ExecuteNonQuery();
                            tx.Commit();
                            return rows > 0;
                        }
                    }
                    catch
                    {
                        tx.Rollback();
                        throw;
                    }
                }
            }
        }

        public static bool DeactivateCalendar(int calendarId)
        {
            string query = "UPDATE AcademicCalendars SET IsActive = 0, UpdatedDate = GETDATE() WHERE CalendarId = @CalendarId";
            int rows = DbHelper.ExecuteNonQuery(query, CommandType.Text,
                DbHelper.CreateParameter("@CalendarId", SqlDbType.Int, calendarId));
            return rows > 0;
        }

        // ====================================================================
        // Individual Event & Holiday Operations (Multiple Per Month Allowed)
        // ====================================================================

        public static DataTable GetActiveEventsByCalendar(int calendarId)
        {
            string query = @"SELECT EventId, CalendarId, MonthName, MonthOrder, EventType, EventDateLabel, EventTitle, EventDescription, DisplayOrder
                             FROM AcademicCalendarEvents
                             WHERE CalendarId = @CalendarId
                               AND IsActive = 1
                             ORDER BY MonthOrder ASC, EventType ASC, DisplayOrder ASC, EventId ASC";

            return DbHelper.ExecuteDataTable(query, CommandType.Text,
                DbHelper.CreateParameter("@CalendarId", SqlDbType.Int, calendarId));
        }

        public static DataTable GetEventsForAdmin(int calendarId, string monthName = null, string eventType = null)
        {
            string query = @"SELECT EventId, CalendarId, MonthName, MonthOrder, EventType, EventDateLabel, EventTitle, EventDescription, DisplayOrder, IsActive, CreatedDate
                             FROM AcademicCalendarEvents
                             WHERE CalendarId = @CalendarId
                               AND (@MonthName IS NULL OR @MonthName = '' OR MonthName = @MonthName)
                               AND (@EventType IS NULL OR @EventType = '' OR EventType = @EventType)
                             ORDER BY MonthOrder ASC, EventType ASC, DisplayOrder ASC, EventId ASC";

            return DbHelper.ExecuteDataTable(query, CommandType.Text,
                DbHelper.CreateParameter("@CalendarId", SqlDbType.Int, calendarId),
                DbHelper.CreateParameter("@MonthName", SqlDbType.NVarChar, (object)monthName ?? DBNull.Value, 30),
                DbHelper.CreateParameter("@EventType", SqlDbType.NVarChar, (object)eventType ?? DBNull.Value, 30));
        }

        public static DataRow GetEventById(int eventId)
        {
            string query = "SELECT * FROM AcademicCalendarEvents WHERE EventId = @EventId";
            DataTable dt = DbHelper.ExecuteDataTable(query, CommandType.Text,
                DbHelper.CreateParameter("@EventId", SqlDbType.Int, eventId));
            return (dt != null && dt.Rows.Count > 0) ? dt.Rows[0] : null;
        }

        public static int AddEvent(int calendarId, string monthName, string eventType, string eventDateLabel, string eventTitle, string eventDescription, int displayOrder, bool isActive = true)
        {
            int monthOrder = GetMonthOrder(monthName);
            string normalizedType = string.Equals(eventType, "Holiday", StringComparison.OrdinalIgnoreCase) ? "Holiday" : "Academic";

            string query = @"INSERT INTO AcademicCalendarEvents
                                (CalendarId, MonthName, MonthOrder, EventType, EventDateLabel, EventTitle, EventDescription, DisplayOrder, IsActive, CreatedDate)
                             VALUES
                                (@CalendarId, @MonthName, @MonthOrder, @EventType, @EventDateLabel, @EventTitle, @EventDescription, @DisplayOrder, @IsActive, GETDATE());
                             SELECT CAST(SCOPE_IDENTITY() AS INT);";

            object res = DbHelper.ExecuteScalar(query, CommandType.Text,
                DbHelper.CreateParameter("@CalendarId", SqlDbType.Int, calendarId),
                DbHelper.CreateParameter("@MonthName", SqlDbType.NVarChar, monthName.Trim(), 30),
                DbHelper.CreateParameter("@MonthOrder", SqlDbType.Int, monthOrder),
                DbHelper.CreateParameter("@EventType", SqlDbType.NVarChar, normalizedType, 30),
                DbHelper.CreateParameter("@EventDateLabel", SqlDbType.NVarChar, string.IsNullOrWhiteSpace(eventDateLabel) ? (object)DBNull.Value : eventDateLabel.Trim(), 50),
                DbHelper.CreateParameter("@EventTitle", SqlDbType.NVarChar, eventTitle.Trim(), 250),
                DbHelper.CreateParameter("@EventDescription", SqlDbType.NVarChar, string.IsNullOrWhiteSpace(eventDescription) ? (object)DBNull.Value : eventDescription.Trim(), 500),
                DbHelper.CreateParameter("@DisplayOrder", SqlDbType.Int, displayOrder > 0 ? displayOrder : 1),
                DbHelper.CreateParameter("@IsActive", SqlDbType.Bit, isActive));

            return (res != null && res != DBNull.Value) ? Convert.ToInt32(res) : 0;
        }

        public static bool UpdateEvent(int eventId, int calendarId, string monthName, string eventType, string eventDateLabel, string eventTitle, string eventDescription, int displayOrder)
        {
            int monthOrder = GetMonthOrder(monthName);
            string normalizedType = string.Equals(eventType, "Holiday", StringComparison.OrdinalIgnoreCase) ? "Holiday" : "Academic";

            string query = @"UPDATE AcademicCalendarEvents
                             SET CalendarId = @CalendarId,
                                 MonthName = @MonthName,
                                 MonthOrder = @MonthOrder,
                                 EventType = @EventType,
                                 EventDateLabel = @EventDateLabel,
                                 EventTitle = @EventTitle,
                                 EventDescription = @EventDescription,
                                 DisplayOrder = @DisplayOrder,
                                 UpdatedDate = GETDATE()
                             WHERE EventId = @EventId";

            int rows = DbHelper.ExecuteNonQuery(query, CommandType.Text,
                DbHelper.CreateParameter("@EventId", SqlDbType.Int, eventId),
                DbHelper.CreateParameter("@CalendarId", SqlDbType.Int, calendarId),
                DbHelper.CreateParameter("@MonthName", SqlDbType.NVarChar, monthName.Trim(), 30),
                DbHelper.CreateParameter("@MonthOrder", SqlDbType.Int, monthOrder),
                DbHelper.CreateParameter("@EventType", SqlDbType.NVarChar, normalizedType, 30),
                DbHelper.CreateParameter("@EventDateLabel", SqlDbType.NVarChar, string.IsNullOrWhiteSpace(eventDateLabel) ? (object)DBNull.Value : eventDateLabel.Trim(), 50),
                DbHelper.CreateParameter("@EventTitle", SqlDbType.NVarChar, eventTitle.Trim(), 250),
                DbHelper.CreateParameter("@EventDescription", SqlDbType.NVarChar, string.IsNullOrWhiteSpace(eventDescription) ? (object)DBNull.Value : eventDescription.Trim(), 500),
                DbHelper.CreateParameter("@DisplayOrder", SqlDbType.Int, displayOrder > 0 ? displayOrder : 1));

            return rows > 0;
        }

        public static bool ToggleEventStatus(int eventId)
        {
            string query = @"UPDATE AcademicCalendarEvents
                             SET IsActive = CASE WHEN IsActive = 1 THEN 0 ELSE 1 END,
                                 UpdatedDate = GETDATE()
                             WHERE EventId = @EventId";

            int rows = DbHelper.ExecuteNonQuery(query, CommandType.Text,
                DbHelper.CreateParameter("@EventId", SqlDbType.Int, eventId));
            return rows > 0;
        }

        public static bool DeleteEvent(int eventId)
        {
            string query = "DELETE FROM AcademicCalendarEvents WHERE EventId = @EventId";
            int rows = DbHelper.ExecuteNonQuery(query, CommandType.Text,
                DbHelper.CreateParameter("@EventId", SqlDbType.Int, eventId));
            return rows > 0;
        }

        public static int CloneEventsBetweenCalendars(int sourceCalendarId, int targetCalendarId)
        {
            if (sourceCalendarId <= 0 || targetCalendarId <= 0 || sourceCalendarId == targetCalendarId) return 0;

            string query = @"INSERT INTO AcademicCalendarEvents
                                (CalendarId, MonthName, MonthOrder, EventType, EventDateLabel, EventTitle, EventDescription, DisplayOrder, IsActive, CreatedDate)
                             SELECT
                                @TargetCalendarId,
                                e.MonthName,
                                e.MonthOrder,
                                e.EventType,
                                e.EventDateLabel,
                                e.EventTitle,
                                e.EventDescription,
                                e.DisplayOrder,
                                e.IsActive,
                                GETDATE()
                             FROM AcademicCalendarEvents e
                             WHERE e.CalendarId = @SourceCalendarId
                               AND NOT EXISTS (
                                   SELECT 1 FROM AcademicCalendarEvents existing
                                   WHERE existing.CalendarId = @TargetCalendarId
                                     AND existing.MonthName = e.MonthName
                                     AND existing.EventType = e.EventType
                                     AND existing.EventTitle = e.EventTitle
                               );";

            return DbHelper.ExecuteNonQuery(query, CommandType.Text,
                DbHelper.CreateParameter("@SourceCalendarId", SqlDbType.Int, sourceCalendarId),
                DbHelper.CreateParameter("@TargetCalendarId", SqlDbType.Int, targetCalendarId));
        }
    }
}
