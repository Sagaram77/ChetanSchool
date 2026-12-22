using System;
using System.Collections.Generic;
using System.Data;
using Chetancbsewebsite.DAL;

namespace Chetancbsewebsite.BLL
{
    /// <summary>
    /// Manages academic year-wise, subject-wise staff assignments mapped to master StaffDirectory records.
    /// </summary>
    public class SubjectStaffService
    {
        private static readonly string[] OrderedCategories = new string[]
        {
            "Leadership",
            "English Teachers",
            "Hindi Teachers",
            "Kannada Teachers",
            "Samskrit Teacher",
            "Mathematics Teachers",
            "Science Teachers",
            "Social Science/EVS Teachers",
            "Computer Teachers",
            "PE Teachers",
            "Art Teachers",
            "Librarian",
            "Special Educator/Wellness Counsellor",
            "Office Staff"
        };

        public static string[] GetAllSubjectCategories()
        {
            return (string[])OrderedCategories.Clone();
        }

        public static int GetCategoryOrder(string subjectCategory)
        {
            if (string.IsNullOrWhiteSpace(subjectCategory)) return 99;
            string trimmed = subjectCategory.Trim();
            for (int i = 0; i < OrderedCategories.Length; i++)
            {
                if (string.Equals(OrderedCategories[i], trimmed, StringComparison.OrdinalIgnoreCase))
                {
                    return i + 1;
                }
            }
            return 99;
        }

        public static List<string> GetDistinctAcademicYears(bool onlyActive)
        {
            var years = new List<string>();
            string query = onlyActive
                ? @"SELECT DISTINCT a.AcademicYear
                    FROM AcademicSubjectStaff a
                    INNER JOIN StaffDirectory s ON a.StaffId = s.StaffId
                    WHERE a.IsActive = 1 AND s.IsActive = 1
                    ORDER BY a.AcademicYear DESC"
                : "SELECT DISTINCT AcademicYear FROM AcademicSubjectStaff ORDER BY AcademicYear DESC";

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

        public static DataTable GetActiveSubjectStaffByYear(string academicYear)
        {
            string query = @"SELECT
                                a.MappingId,
                                a.AcademicYear,
                                a.StaffId,
                                s.FullName,
                                s.Designation,
                                s.Qualifications,
                                s.PhotoUrl,
                                a.SubjectCategory,
                                a.CategoryOrder,
                                a.TeachingSubject,
                                a.WingOrClass,
                                a.DisplayOrder
                             FROM AcademicSubjectStaff a
                             INNER JOIN StaffDirectory s ON a.StaffId = s.StaffId
                             WHERE a.IsActive = 1
                               AND s.IsActive = 1
                               AND a.AcademicYear = @AcademicYear
                             ORDER BY a.CategoryOrder ASC, a.DisplayOrder ASC, a.MappingId ASC";

            return DbHelper.ExecuteDataTable(query, CommandType.Text,
                DbHelper.CreateParameter("@AcademicYear", SqlDbType.NVarChar, academicYear, 20));
        }

        public static DataTable GetMappingsForAdmin(string academicYear = null, string subjectCategory = null)
        {
            string query = @"SELECT
                                a.MappingId,
                                a.AcademicYear,
                                a.StaffId,
                                s.FullName,
                                s.Designation,
                                s.Qualifications,
                                s.IsActive AS MasterIsActive,
                                a.SubjectCategory,
                                a.CategoryOrder,
                                a.TeachingSubject,
                                a.WingOrClass,
                                a.DisplayOrder,
                                a.IsActive,
                                a.CreatedDate
                             FROM AcademicSubjectStaff a
                             INNER JOIN StaffDirectory s ON a.StaffId = s.StaffId
                             WHERE (@AcademicYear IS NULL OR @AcademicYear = '' OR a.AcademicYear = @AcademicYear)
                               AND (@SubjectCategory IS NULL OR @SubjectCategory = '' OR a.SubjectCategory = @SubjectCategory)
                             ORDER BY a.AcademicYear DESC, a.CategoryOrder ASC, a.DisplayOrder ASC, a.MappingId ASC";

            return DbHelper.ExecuteDataTable(query, CommandType.Text,
                DbHelper.CreateParameter("@AcademicYear", SqlDbType.NVarChar, (object)academicYear ?? DBNull.Value, 20),
                DbHelper.CreateParameter("@SubjectCategory", SqlDbType.NVarChar, (object)subjectCategory ?? DBNull.Value, 100));
        }

        public static DataTable GetActiveMasterStaffForDropdown()
        {
            string query = @"SELECT StaffId, FullName, Designation, Qualifications
                             FROM StaffDirectory
                             WHERE IsActive = 1
                             ORDER BY FullName ASC";
            return DbHelper.ExecuteDataTable(query);
        }

        public static DataRow GetMappingById(int mappingId)
        {
            string query = "SELECT * FROM AcademicSubjectStaff WHERE MappingId = @MappingId";
            DataTable dt = DbHelper.ExecuteDataTable(query, CommandType.Text,
                DbHelper.CreateParameter("@MappingId", SqlDbType.Int, mappingId));
            return (dt != null && dt.Rows.Count > 0) ? dt.Rows[0] : null;
        }

        public static bool MappingExists(string academicYear, int staffId, string subjectCategory, int excludeMappingId = 0)
        {
            string query = @"SELECT COUNT(1)
                             FROM AcademicSubjectStaff
                             WHERE AcademicYear = @AcademicYear
                               AND StaffId = @StaffId
                               AND SubjectCategory = @SubjectCategory
                               AND MappingId <> @ExcludeMappingId";

            object res = DbHelper.ExecuteScalar(query, CommandType.Text,
                DbHelper.CreateParameter("@AcademicYear", SqlDbType.NVarChar, academicYear.Trim(), 20),
                DbHelper.CreateParameter("@StaffId", SqlDbType.Int, staffId),
                DbHelper.CreateParameter("@SubjectCategory", SqlDbType.NVarChar, subjectCategory.Trim(), 100),
                DbHelper.CreateParameter("@ExcludeMappingId", SqlDbType.Int, excludeMappingId));

            return res != null && res != DBNull.Value && Convert.ToInt32(res) > 0;
        }

        public static int AddMapping(string academicYear, int staffId, string subjectCategory, string teachingSubject, string wingOrClass, int displayOrder, bool isActive = true)
        {
            int categoryOrder = GetCategoryOrder(subjectCategory);
            string query = @"INSERT INTO AcademicSubjectStaff
                                (AcademicYear, StaffId, SubjectCategory, CategoryOrder, TeachingSubject, WingOrClass, DisplayOrder, IsActive, CreatedDate)
                             VALUES
                                (@AcademicYear, @StaffId, @SubjectCategory, @CategoryOrder, @TeachingSubject, @WingOrClass, @DisplayOrder, @IsActive, GETDATE());
                             SELECT CAST(SCOPE_IDENTITY() AS INT);";

            object res = DbHelper.ExecuteScalar(query, CommandType.Text,
                DbHelper.CreateParameter("@AcademicYear", SqlDbType.NVarChar, academicYear.Trim(), 20),
                DbHelper.CreateParameter("@StaffId", SqlDbType.Int, staffId),
                DbHelper.CreateParameter("@SubjectCategory", SqlDbType.NVarChar, subjectCategory.Trim(), 100),
                DbHelper.CreateParameter("@CategoryOrder", SqlDbType.Int, categoryOrder),
                DbHelper.CreateParameter("@TeachingSubject", SqlDbType.NVarChar, string.IsNullOrWhiteSpace(teachingSubject) ? (object)DBNull.Value : teachingSubject.Trim(), 100),
                DbHelper.CreateParameter("@WingOrClass", SqlDbType.NVarChar, string.IsNullOrWhiteSpace(wingOrClass) ? (object)DBNull.Value : wingOrClass.Trim(), 100),
                DbHelper.CreateParameter("@DisplayOrder", SqlDbType.Int, displayOrder > 0 ? displayOrder : 1),
                DbHelper.CreateParameter("@IsActive", SqlDbType.Bit, isActive));

            return (res != null && res != DBNull.Value) ? Convert.ToInt32(res) : 0;
        }

        public static bool UpdateMapping(int mappingId, string academicYear, int staffId, string subjectCategory, string teachingSubject, string wingOrClass, int displayOrder)
        {
            int categoryOrder = GetCategoryOrder(subjectCategory);
            string query = @"UPDATE AcademicSubjectStaff
                             SET AcademicYear = @AcademicYear,
                                 StaffId = @StaffId,
                                 SubjectCategory = @SubjectCategory,
                                 CategoryOrder = @CategoryOrder,
                                 TeachingSubject = @TeachingSubject,
                                 WingOrClass = @WingOrClass,
                                 DisplayOrder = @DisplayOrder,
                                 UpdatedDate = GETDATE()
                             WHERE MappingId = @MappingId";

            int rows = DbHelper.ExecuteNonQuery(query, CommandType.Text,
                DbHelper.CreateParameter("@MappingId", SqlDbType.Int, mappingId),
                DbHelper.CreateParameter("@AcademicYear", SqlDbType.NVarChar, academicYear.Trim(), 20),
                DbHelper.CreateParameter("@StaffId", SqlDbType.Int, staffId),
                DbHelper.CreateParameter("@SubjectCategory", SqlDbType.NVarChar, subjectCategory.Trim(), 100),
                DbHelper.CreateParameter("@CategoryOrder", SqlDbType.Int, categoryOrder),
                DbHelper.CreateParameter("@TeachingSubject", SqlDbType.NVarChar, string.IsNullOrWhiteSpace(teachingSubject) ? (object)DBNull.Value : teachingSubject.Trim(), 100),
                DbHelper.CreateParameter("@WingOrClass", SqlDbType.NVarChar, string.IsNullOrWhiteSpace(wingOrClass) ? (object)DBNull.Value : wingOrClass.Trim(), 100),
                DbHelper.CreateParameter("@DisplayOrder", SqlDbType.Int, displayOrder > 0 ? displayOrder : 1));

            return rows > 0;
        }

        public static bool ToggleMappingStatus(int mappingId)
        {
            string query = @"UPDATE AcademicSubjectStaff
                             SET IsActive = CASE WHEN IsActive = 1 THEN 0 ELSE 1 END,
                                 UpdatedDate = GETDATE()
                             WHERE MappingId = @MappingId";

            int rows = DbHelper.ExecuteNonQuery(query, CommandType.Text,
                DbHelper.CreateParameter("@MappingId", SqlDbType.Int, mappingId));
            return rows > 0;
        }

        public static bool DeleteMapping(int mappingId)
        {
            string query = "DELETE FROM AcademicSubjectStaff WHERE MappingId = @MappingId";
            int rows = DbHelper.ExecuteNonQuery(query, CommandType.Text,
                DbHelper.CreateParameter("@MappingId", SqlDbType.Int, mappingId));
            return rows > 0;
        }

        public static int CopyMappingsFromYear(string sourceYear, string targetYear)
        {
            if (string.IsNullOrWhiteSpace(sourceYear) || string.IsNullOrWhiteSpace(targetYear)) return 0;
            if (string.Equals(sourceYear.Trim(), targetYear.Trim(), StringComparison.OrdinalIgnoreCase)) return 0;

            string query = @"INSERT INTO AcademicSubjectStaff
                                (AcademicYear, StaffId, SubjectCategory, CategoryOrder, TeachingSubject, WingOrClass, DisplayOrder, IsActive, CreatedDate)
                             SELECT
                                @TargetYear,
                                a.StaffId,
                                a.SubjectCategory,
                                a.CategoryOrder,
                                a.TeachingSubject,
                                a.WingOrClass,
                                a.DisplayOrder,
                                1,
                                GETDATE()
                             FROM AcademicSubjectStaff a
                             WHERE a.AcademicYear = @SourceYear
                               AND a.IsActive = 1
                               AND NOT EXISTS (
                                   SELECT 1 FROM AcademicSubjectStaff existing
                                   WHERE existing.AcademicYear = @TargetYear
                                     AND existing.StaffId = a.StaffId
                                     AND existing.SubjectCategory = a.SubjectCategory
                               );";

            return DbHelper.ExecuteNonQuery(query, CommandType.Text,
                DbHelper.CreateParameter("@SourceYear", SqlDbType.NVarChar, sourceYear.Trim(), 20),
                DbHelper.CreateParameter("@TargetYear", SqlDbType.NVarChar, targetYear.Trim(), 20));
        }
    }
}
