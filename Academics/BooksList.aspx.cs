using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web.UI.WebControls;
using Chetancbsewebsite.BLL;

namespace Chetancbsewebsite.Academics
{
    public partial class BooksList : System.Web.UI.Page
    {
        private DataTable _currentYearBooks;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string defaultYear = ResolveInitialAcademicYear();
                BindAcademicYears(defaultYear);
                BindBooksForYear(defaultYear);
            }
        }

        private string ResolveInitialAcademicYear()
        {
            string activeSession = SiteSettingsService.GetAcademicSession();
            List<string> availableYears = BookListService.GetDistinctAcademicYears(true);

            if (availableYears.Count == 0)
            {
                return activeSession;
            }

            string matched = availableYears.FirstOrDefault(y =>
                string.Equals(y, activeSession, StringComparison.OrdinalIgnoreCase));

            return !string.IsNullOrEmpty(matched) ? matched : availableYears[0];
        }

        private void BindAcademicYears(string selectedYear)
        {
            List<string> years = BookListService.GetDistinctAcademicYears(true);
            if (!years.Any(y => string.Equals(y, selectedYear, StringComparison.OrdinalIgnoreCase))
                && !string.IsNullOrWhiteSpace(selectedYear))
            {
                years.Insert(0, selectedYear);
            }

            DataTable dtYears = new DataTable();
            dtYears.Columns.Add("AcademicYear", typeof(string));
            dtYears.Columns.Add("IsSelected", typeof(bool));

            foreach (string yr in years)
            {
                dtYears.Rows.Add(yr, string.Equals(yr, selectedYear, StringComparison.OrdinalIgnoreCase));
            }

            rptAcademicYears.DataSource = dtYears;
            rptAcademicYears.DataBind();
            litSelectedYear.Text = Server.HtmlEncode(selectedYear);
        }

        private void BindBooksForYear(string academicYear)
        {
            _currentYearBooks = BookListService.GetActiveBooksByYear(academicYear);

            if (_currentYearBooks == null || _currentYearBooks.Rows.Count == 0)
            {
                pnlBooksGrid.Visible = false;
                pnlClassJump.Visible = false;
                pnlNoBooks.Visible = true;
                return;
            }

            pnlBooksGrid.Visible = true;
            pnlNoBooks.Visible = false;

            DataTable dtClasses = new DataTable();
            dtClasses.Columns.Add("ClassOrder", typeof(int));
            dtClasses.Columns.Add("ClassName", typeof(string));
            dtClasses.Columns.Add("BookCount", typeof(int));

            var grouped = _currentYearBooks.AsEnumerable()
                .GroupBy(r => new
                {
                    ClassOrder = Convert.ToInt32(r["ClassOrder"]),
                    ClassName = r["ClassName"].ToString()
                })
                .OrderBy(g => g.Key.ClassOrder);

            foreach (var grp in grouped)
            {
                dtClasses.Rows.Add(grp.Key.ClassOrder, grp.Key.ClassName, grp.Count());
            }

            pnlClassJump.Visible = dtClasses.Rows.Count > 1;
            rptClassJump.DataSource = dtClasses;
            rptClassJump.DataBind();

            rptClassGroups.DataSource = dtClasses;
            rptClassGroups.DataBind();
        }

        protected void rptClassGroups_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType != ListItemType.Item && e.Item.ItemType != ListItemType.AlternatingItem) return;
            if (_currentYearBooks == null) return;

            DataRowView drv = (DataRowView)e.Item.DataItem;
            string className = drv["ClassName"].ToString();

            Repeater rptInner = (Repeater)e.Item.FindControl("rptClassBooks");
            if (rptInner == null) return;

            DataRow[] rows = _currentYearBooks.AsEnumerable()
                .Where(r => string.Equals(r["ClassName"].ToString(), className, StringComparison.OrdinalIgnoreCase))
                .ToArray();

            if (rows.Length > 0)
            {
                rptInner.DataSource = rows.CopyToDataTable();
                rptInner.DataBind();
            }
        }

        protected void btnSelectYear_Command(object sender, CommandEventArgs e)
        {
            string year = e.CommandArgument != null ? e.CommandArgument.ToString() : SiteSettingsService.GetAcademicSession();
            BindAcademicYears(year);
            BindBooksForYear(year);
        }
    }
}
