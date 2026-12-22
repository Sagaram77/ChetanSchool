using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web.UI.WebControls;
using Chetancbsewebsite.BLL;

namespace Chetancbsewebsite.Academics
{
    public partial class SubjectStaffList : System.Web.UI.Page
    {
        private DataTable _currentYearStaff;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string defaultYear = ResolveInitialAcademicYear();
                BindAcademicYears(defaultYear);
                BindStaffForYear(defaultYear);
            }
        }

        private string ResolveInitialAcademicYear()
        {
            string activeSession = SiteSettingsService.GetAcademicSession();
            List<string> availableYears = SubjectStaffService.GetDistinctAcademicYears(true);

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
            List<string> years = SubjectStaffService.GetDistinctAcademicYears(true);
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

        private void BindStaffForYear(string academicYear)
        {
            _currentYearStaff = SubjectStaffService.GetActiveSubjectStaffByYear(academicYear);

            if (_currentYearStaff == null || _currentYearStaff.Rows.Count == 0)
            {
                pnlLeadership.Visible = false;
                pnlStaffGrid.Visible = false;
                pnlCategoryJump.Visible = false;
                pnlNoStaff.Visible = true;
                return;
            }

            pnlNoStaff.Visible = false;

            // 1. Leadership Spotlight
            DataRow[] leadershipRows = _currentYearStaff.AsEnumerable()
                .Where(r => string.Equals(r["SubjectCategory"].ToString(), "Leadership", StringComparison.OrdinalIgnoreCase))
                .OrderBy(r => Convert.ToInt32(r["DisplayOrder"]))
                .ToArray();

            if (leadershipRows.Length > 0)
            {
                pnlLeadership.Visible = true;
                rptLeadership.DataSource = leadershipRows.CopyToDataTable();
                rptLeadership.DataBind();
            }
            else
            {
                pnlLeadership.Visible = false;
            }

            // 2. Subject / Role Two-Up Cards (excluding Leadership)
            DataTable dtCategories = new DataTable();
            dtCategories.Columns.Add("CategoryOrder", typeof(int));
            dtCategories.Columns.Add("SubjectCategory", typeof(string));
            dtCategories.Columns.Add("StaffCount", typeof(int));

            var grouped = _currentYearStaff.AsEnumerable()
                .Where(r => !string.Equals(r["SubjectCategory"].ToString(), "Leadership", StringComparison.OrdinalIgnoreCase))
                .GroupBy(r => new
                {
                    CategoryOrder = Convert.ToInt32(r["CategoryOrder"]),
                    SubjectCategory = r["SubjectCategory"].ToString()
                })
                .OrderBy(g => g.Key.CategoryOrder);

            foreach (var grp in grouped)
            {
                dtCategories.Rows.Add(grp.Key.CategoryOrder, grp.Key.SubjectCategory, grp.Count());
            }

            pnlStaffGrid.Visible = dtCategories.Rows.Count > 0;
            pnlCategoryJump.Visible = dtCategories.Rows.Count > 1;

            rptCategoryJump.DataSource = dtCategories;
            rptCategoryJump.DataBind();

            rptSubjectGroups.DataSource = dtCategories;
            rptSubjectGroups.DataBind();
        }

        protected void rptSubjectGroups_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType != ListItemType.Item && e.Item.ItemType != ListItemType.AlternatingItem) return;
            if (_currentYearStaff == null) return;

            DataRowView drv = (DataRowView)e.Item.DataItem;
            string category = drv["SubjectCategory"].ToString();

            Repeater rptInner = (Repeater)e.Item.FindControl("rptSubjectStaff");
            if (rptInner == null) return;

            DataRow[] rows = _currentYearStaff.AsEnumerable()
                .Where(r => string.Equals(r["SubjectCategory"].ToString(), category, StringComparison.OrdinalIgnoreCase))
                .OrderBy(r => Convert.ToInt32(r["DisplayOrder"]))
                .ToArray();

            if (rows.Length > 0)
            {
                rptInner.DataSource = rows.CopyToDataTable();
                rptInner.DataBind();
            }
        }

        protected string FormatQualification(object qualObj)
        {
            string qual = Convert.ToString(qualObj).Trim();
            if (string.IsNullOrEmpty(qual))
            {
                return "<span class='text-muted'>&mdash;</span>";
            }
            return "<span class='staff-qual-pill'>" + Server.HtmlEncode(qual) + "</span>";
        }

        protected void btnSelectYear_Command(object sender, CommandEventArgs e)
        {
            string year = e.CommandArgument != null ? e.CommandArgument.ToString() : SiteSettingsService.GetAcademicSession();
            BindAcademicYears(year);
            BindStaffForYear(year);
        }
    }
}
