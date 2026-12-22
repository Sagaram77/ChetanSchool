using System;
using System.Collections.Generic;
using System.Data;
using Chetancbsewebsite.DAL;

namespace Chetancbsewebsite.BLL
{
    public class BookListService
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

        public static List<string> GetDistinctAcademicYears(bool onlyActive)
        {
            var years = new List<string>();
            string query = onlyActive
                ? "SELECT DISTINCT AcademicYear FROM BookList WHERE IsActive = 1 ORDER BY AcademicYear DESC"
                : "SELECT DISTINCT AcademicYear FROM BookList ORDER BY AcademicYear DESC";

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

        public static DataTable GetActiveBooksByYear(string academicYear)
        {
            string query = @"SELECT BookId, AcademicYear, ClassName, ClassOrder, SubjectName, BookName, PublisherName
                             FROM BookList
                             WHERE IsActive = 1 AND AcademicYear = @AcademicYear
                             ORDER BY ClassOrder ASC, BookId ASC";

            return DbHelper.ExecuteDataTable(query, CommandType.Text,
                DbHelper.CreateParameter("@AcademicYear", SqlDbType.NVarChar, academicYear, 20));
        }

        public static DataTable GetAllBooksForAdmin(string academicYear = null, string className = null)
        {
            string query = @"SELECT BookId, AcademicYear, ClassName, ClassOrder, SubjectName, BookName, PublisherName, IsActive, CreatedDate
                             FROM BookList
                             WHERE (@AcademicYear IS NULL OR @AcademicYear = '' OR AcademicYear = @AcademicYear)
                               AND (@ClassName IS NULL OR @ClassName = '' OR ClassName = @ClassName)
                             ORDER BY AcademicYear DESC, ClassOrder ASC, BookId ASC";

            return DbHelper.ExecuteDataTable(query, CommandType.Text,
                DbHelper.CreateParameter("@AcademicYear", SqlDbType.NVarChar, (object)academicYear ?? DBNull.Value, 20),
                DbHelper.CreateParameter("@ClassName", SqlDbType.NVarChar, (object)className ?? DBNull.Value, 30));
        }

        public static DataRow GetBookById(int bookId)
        {
            string query = "SELECT * FROM BookList WHERE BookId = @BookId";
            DataTable dt = DbHelper.ExecuteDataTable(query, CommandType.Text,
                DbHelper.CreateParameter("@BookId", SqlDbType.Int, bookId));
            return (dt != null && dt.Rows.Count > 0) ? dt.Rows[0] : null;
        }

        public static int AddBook(string academicYear, string className, string subjectName, string bookName, string publisherName, bool isActive = true)
        {
            int classOrder = GetClassOrder(className);
            string query = @"INSERT INTO BookList (AcademicYear, ClassName, ClassOrder, SubjectName, BookName, PublisherName, IsActive, CreatedDate)
                             VALUES (@AcademicYear, @ClassName, @ClassOrder, @SubjectName, @BookName, @PublisherName, @IsActive, GETDATE());
                             SELECT CAST(SCOPE_IDENTITY() AS INT);";

            object res = DbHelper.ExecuteScalar(query, CommandType.Text,
                DbHelper.CreateParameter("@AcademicYear", SqlDbType.NVarChar, academicYear.Trim(), 20),
                DbHelper.CreateParameter("@ClassName", SqlDbType.NVarChar, className.Trim(), 30),
                DbHelper.CreateParameter("@ClassOrder", SqlDbType.Int, classOrder),
                DbHelper.CreateParameter("@SubjectName", SqlDbType.NVarChar, subjectName.Trim(), 100),
                DbHelper.CreateParameter("@BookName", SqlDbType.NVarChar, bookName.Trim(), 200),
                DbHelper.CreateParameter("@PublisherName", SqlDbType.NVarChar, publisherName.Trim(), 150),
                DbHelper.CreateParameter("@IsActive", SqlDbType.Bit, isActive));

            return (res != null && res != DBNull.Value) ? Convert.ToInt32(res) : 0;
        }

        public static bool UpdateBook(int bookId, string academicYear, string className, string subjectName, string bookName, string publisherName)
        {
            int classOrder = GetClassOrder(className);
            string query = @"UPDATE BookList
                             SET AcademicYear = @AcademicYear,
                                 ClassName = @ClassName,
                                 ClassOrder = @ClassOrder,
                                 SubjectName = @SubjectName,
                                 BookName = @BookName,
                                 PublisherName = @PublisherName,
                                 UpdatedDate = GETDATE()
                             WHERE BookId = @BookId";

            int rows = DbHelper.ExecuteNonQuery(query, CommandType.Text,
                DbHelper.CreateParameter("@BookId", SqlDbType.Int, bookId),
                DbHelper.CreateParameter("@AcademicYear", SqlDbType.NVarChar, academicYear.Trim(), 20),
                DbHelper.CreateParameter("@ClassName", SqlDbType.NVarChar, className.Trim(), 30),
                DbHelper.CreateParameter("@ClassOrder", SqlDbType.Int, classOrder),
                DbHelper.CreateParameter("@SubjectName", SqlDbType.NVarChar, subjectName.Trim(), 100),
                DbHelper.CreateParameter("@BookName", SqlDbType.NVarChar, bookName.Trim(), 200),
                DbHelper.CreateParameter("@PublisherName", SqlDbType.NVarChar, publisherName.Trim(), 150));

            return rows > 0;
        }

        public static bool ToggleBookStatus(int bookId)
        {
            string query = @"UPDATE BookList
                             SET IsActive = CASE WHEN IsActive = 1 THEN 0 ELSE 1 END,
                                 UpdatedDate = GETDATE()
                             WHERE BookId = @BookId";

            int rows = DbHelper.ExecuteNonQuery(query, CommandType.Text,
                DbHelper.CreateParameter("@BookId", SqlDbType.Int, bookId));
            return rows > 0;
        }

        public static bool DeleteBook(int bookId)
        {
            string query = "DELETE FROM BookList WHERE BookId = @BookId";
            int rows = DbHelper.ExecuteNonQuery(query, CommandType.Text,
                DbHelper.CreateParameter("@BookId", SqlDbType.Int, bookId));
            return rows > 0;
        }
    }
}
