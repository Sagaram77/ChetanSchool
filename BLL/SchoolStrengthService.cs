using System;
using System.Collections.Generic;
using System.Data;
using Chetancbsewebsite.DAL;

namespace Chetancbsewebsite.BLL
{
    /// <summary>
    /// Manages academic year-wise, class-section-wise student strength counts.
    /// Completely independent of SiteSettings.AcademicSession.
    /// </summary>
    public class SchoolStrengthService
    {
        private static readonly string[] OrderedClasses = new string[]
        {
            "Nursery", "LKG", "UKG",
            "Class I", "Class II", "Class III", "Class IV", "Class V",
            "Class VI", "Class VII", "Class VIII", "Class IX", "Class X",
            "Class XI", "Class XII"
        };

        public static string[] GetAllClasses()
        {
            return (string[])OrderedClasses.Clone();
        }

        public static int GetClassOrder(string className)
        {
            if (string.IsNullOrWhiteSpace(className)) return 99;
            string trimmed = className.Trim();
            for (int i = 0; i < OrderedClasses.Length; i++)
            {
                if (string.Equals(OrderedClasses[i], trimmed, StringComparison.OrdinalIgnoreCase))
                {
                    return i + 1;
                }
            }
            return 99;
        }

        public static string FormatClassSection(string className, string sectionName)
        {
            string cls = (className ?? string.Empty).Trim();
            string sec = (sectionName ?? string.Empty).Trim().ToUpperInvariant();
            return string.IsNullOrEmpty(sec) ? cls : (cls + " " + sec);
        }

        public static List<string> GetDistinctAcademicYears(bool onlyActive)
        {
            var years = new List<string>();
            string query = onlyActive
                ? "SELECT DISTINCT AcademicYear FROM SchoolStrength WHERE IsActive = 1 ORDER BY AcademicYear DESC"
                : "SELECT DISTINCT AcademicYear FROM SchoolStrength ORDER BY AcademicYear DESC";

            DataTable dt = DbHelper.ExecuteDataTable(query);
            if (dt != null)
            {
                foreach (DataRow row in dt.Rows)
                {
                    string yr = row["AcademicYear"] != null ? row["AcademicYear"].ToString().Trim() : "";
                    if (!string.IsNullOrEmpty(yr))
                    {
                        years.Add(yr);
                    }
                }
            }
            return years;
        }

        public static DataTable GetActiveStrengthByYear(string academicYear)
        {
            string query = @"SELECT StrengthId, AcademicYear, ClassName, ClassOrder, SectionName, BoysCount, GirlsCount, TotalCount
                             FROM SchoolStrength
                             WHERE IsActive = 1 AND AcademicYear = @AcademicYear
                             ORDER BY ClassOrder ASC, SectionName ASC, StrengthId ASC";

            return DbHelper.ExecuteDataTable(query, CommandType.Text,
                DbHelper.CreateParameter("@AcademicYear", SqlDbType.NVarChar, academicYear, 20));
        }

        public static DataTable GetStrengthForAdmin(string academicYear = null, string className = null)
        {
            string query = @"SELECT StrengthId, AcademicYear, ClassName, ClassOrder, SectionName, BoysCount, GirlsCount, TotalCount, IsActive, CreatedDate
                             FROM SchoolStrength
                             WHERE (@AcademicYear IS NULL OR @AcademicYear = '' OR AcademicYear = @AcademicYear)
                               AND (@ClassName IS NULL OR @ClassName = '' OR ClassName = @ClassName)
                             ORDER BY AcademicYear DESC, ClassOrder ASC, SectionName ASC, StrengthId ASC";

            return DbHelper.ExecuteDataTable(query, CommandType.Text,
                DbHelper.CreateParameter("@AcademicYear", SqlDbType.NVarChar, (object)academicYear ?? DBNull.Value, 20),
                DbHelper.CreateParameter("@ClassName", SqlDbType.NVarChar, (object)className ?? DBNull.Value, 30));
        }

        public static DataRow GetStrengthById(int strengthId)
        {
            string query = "SELECT * FROM SchoolStrength WHERE StrengthId = @StrengthId";
            DataTable dt = DbHelper.ExecuteDataTable(query, CommandType.Text,
                DbHelper.CreateParameter("@StrengthId", SqlDbType.Int, strengthId));
            return (dt != null && dt.Rows.Count > 0) ? dt.Rows[0] : null;
        }

        public static bool RecordExists(string academicYear, string className, string sectionName, int excludeStrengthId = 0)
        {
            string normalizedSection = (sectionName ?? string.Empty).Trim().ToUpperInvariant();
            string query = @"SELECT COUNT(1)
                             FROM SchoolStrength
                             WHERE AcademicYear = @AcademicYear
                               AND ClassName = @ClassName
                               AND SectionName = @SectionName
                               AND StrengthId <> @ExcludeStrengthId";

            object res = DbHelper.ExecuteScalar(query, CommandType.Text,
                DbHelper.CreateParameter("@AcademicYear", SqlDbType.NVarChar, academicYear.Trim(), 20),
                DbHelper.CreateParameter("@ClassName", SqlDbType.NVarChar, className.Trim(), 30),
                DbHelper.CreateParameter("@SectionName", SqlDbType.NVarChar, normalizedSection, 10),
                DbHelper.CreateParameter("@ExcludeStrengthId", SqlDbType.Int, excludeStrengthId));

            return res != null && res != DBNull.Value && Convert.ToInt32(res) > 0;
        }

        public static int AddStrength(string academicYear, string className, string sectionName, int boysCount, int girlsCount, bool isActive = true)
        {
            if (boysCount < 0 || girlsCount < 0)
            {
                throw new ArgumentOutOfRangeException("Student counts cannot be negative.");
            }

            int classOrder = GetClassOrder(className);
            string normalizedSection = (sectionName ?? string.Empty).Trim().ToUpperInvariant();

            string query = @"INSERT INTO SchoolStrength (AcademicYear, ClassName, ClassOrder, SectionName, BoysCount, GirlsCount, IsActive, CreatedDate)
                             VALUES (@AcademicYear, @ClassName, @ClassOrder, @SectionName, @BoysCount, @GirlsCount, @IsActive, GETDATE());
                             SELECT CAST(SCOPE_IDENTITY() AS INT);";

            object res = DbHelper.ExecuteScalar(query, CommandType.Text,
                DbHelper.CreateParameter("@AcademicYear", SqlDbType.NVarChar, academicYear.Trim(), 20),
                DbHelper.CreateParameter("@ClassName", SqlDbType.NVarChar, className.Trim(), 30),
                DbHelper.CreateParameter("@ClassOrder", SqlDbType.Int, classOrder),
                DbHelper.CreateParameter("@SectionName", SqlDbType.NVarChar, normalizedSection, 10),
                DbHelper.CreateParameter("@BoysCount", SqlDbType.Int, boysCount),
                DbHelper.CreateParameter("@GirlsCount", SqlDbType.Int, girlsCount),
                DbHelper.CreateParameter("@IsActive", SqlDbType.Bit, isActive));

            return (res != null && res != DBNull.Value) ? Convert.ToInt32(res) : 0;
        }

        public static bool UpdateStrength(int strengthId, string academicYear, string className, string sectionName, int boysCount, int girlsCount)
        {
            if (boysCount < 0 || girlsCount < 0)
            {
                throw new ArgumentOutOfRangeException("Student counts cannot be negative.");
            }

            int classOrder = GetClassOrder(className);
            string normalizedSection = (sectionName ?? string.Empty).Trim().ToUpperInvariant();

            string query = @"UPDATE SchoolStrength
                             SET AcademicYear = @AcademicYear,
                                 ClassName = @ClassName,
                                 ClassOrder = @ClassOrder,
                                 SectionName = @SectionName,
                                 BoysCount = @BoysCount,
                                 GirlsCount = @GirlsCount,
                                 UpdatedDate = GETDATE()
                             WHERE StrengthId = @StrengthId";

            int rows = DbHelper.ExecuteNonQuery(query, CommandType.Text,
                DbHelper.CreateParameter("@StrengthId", SqlDbType.Int, strengthId),
                DbHelper.CreateParameter("@AcademicYear", SqlDbType.NVarChar, academicYear.Trim(), 20),
                DbHelper.CreateParameter("@ClassName", SqlDbType.NVarChar, className.Trim(), 30),
                DbHelper.CreateParameter("@ClassOrder", SqlDbType.Int, classOrder),
                DbHelper.CreateParameter("@SectionName", SqlDbType.NVarChar, normalizedSection, 10),
                DbHelper.CreateParameter("@BoysCount", SqlDbType.Int, boysCount),
                DbHelper.CreateParameter("@GirlsCount", SqlDbType.Int, girlsCount));

            return rows > 0;
        }

        public static bool ToggleStrengthStatus(int strengthId)
        {
            string query = @"UPDATE SchoolStrength
                             SET IsActive = CASE WHEN IsActive = 1 THEN 0 ELSE 1 END,
                                 UpdatedDate = GETDATE()
                             WHERE StrengthId = @StrengthId";

            int rows = DbHelper.ExecuteNonQuery(query, CommandType.Text,
                DbHelper.CreateParameter("@StrengthId", SqlDbType.Int, strengthId));
            return rows > 0;
        }

        public static bool DeleteStrength(int strengthId)
        {
            string query = "DELETE FROM SchoolStrength WHERE StrengthId = @StrengthId";
            int rows = DbHelper.ExecuteNonQuery(query, CommandType.Text,
                DbHelper.CreateParameter("@StrengthId", SqlDbType.Int, strengthId));
            return rows > 0;
        }

        public static int CopyStructureFromYear(string sourceYear, string targetYear)
        {
            if (string.IsNullOrWhiteSpace(sourceYear) || string.IsNullOrWhiteSpace(targetYear)) return 0;
            if (string.Equals(sourceYear.Trim(), targetYear.Trim(), StringComparison.OrdinalIgnoreCase)) return 0;

            string query = @"INSERT INTO SchoolStrength
                                (AcademicYear, ClassName, ClassOrder, SectionName, BoysCount, GirlsCount, IsActive, CreatedDate)
                             SELECT
                                @TargetYear,
                                s.ClassName,
                                s.ClassOrder,
                                s.SectionName,
                                0,
                                0,
                                1,
                                GETDATE()
                             FROM SchoolStrength s
                             WHERE s.AcademicYear = @SourceYear
                               AND s.IsActive = 1
                               AND NOT EXISTS (
                                   SELECT 1 FROM SchoolStrength existing
                                   WHERE existing.AcademicYear = @TargetYear
                                     AND existing.ClassName = s.ClassName
                                     AND existing.SectionName = s.SectionName
                               );";

            return DbHelper.ExecuteNonQuery(query, CommandType.Text,
                DbHelper.CreateParameter("@SourceYear", SqlDbType.NVarChar, sourceYear.Trim(), 20),
                DbHelper.CreateParameter("@TargetYear", SqlDbType.NVarChar, targetYear.Trim(), 20));
        }
    }
}
