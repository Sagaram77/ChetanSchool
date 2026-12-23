using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web.UI.WebControls;
using Chetancbsewebsite.BLL;

namespace Chetancbsewebsite.Admissions
{
    public partial class SchoolStrength : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string defaultYear = ResolveInitialAcademicYear();
                if (string.IsNullOrEmpty(defaultYear))
                {
                    pnlYearToolbar.Visible = false;
                    pnlStrengthContent.Visible = false;
                    pnlNoStrength.Visible = true;
                }
                else
                {
                    BindAcademicYears(defaultYear);
                    BindStrengthForYear(defaultYear);
                }
            }
        }

        private string ResolveInitialAcademicYear()
        {
            List<string> availableYears = SchoolStrengthService.GetDistinctAcademicYears(true);
            return availableYears.Count > 0 ? availableYears[0] : string.Empty;
        }

        private void BindAcademicYears(string selectedYear)
        {
            List<string> years = SchoolStrengthService.GetDistinctAcademicYears(true);
            if (years.Count == 0)
            {
                pnlYearToolbar.Visible = false;
                return;
            }

            pnlYearToolbar.Visible = true;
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
            litTableYear.Text = Server.HtmlEncode(selectedYear);
        }

        private void BindStrengthForYear(string academicYear)
        {
            DataTable dt = SchoolStrengthService.GetActiveStrengthByYear(academicYear);
            if (dt == null || dt.Rows.Count == 0)
            {
                pnlStrengthContent.Visible = false;
                pnlNoStrength.Visible = true;
                return;
            }

            pnlStrengthContent.Visible = true;
            pnlNoStrength.Visible = false;

            int totalBoys = 0;
            int totalGirls = 0;
            foreach (DataRow row in dt.Rows)
            {
                totalBoys += Convert.ToInt32(row["BoysCount"]);
                totalGirls += Convert.ToInt32(row["GirlsCount"]);
            }
            int grandTotal = totalBoys + totalGirls;

            litTotalBoys.Text = totalBoys.ToString("N0");
            litTotalGirls.Text = totalGirls.ToString("N0");
            litGrandTotal.Text = grandTotal.ToString("N0");

            litFooterBoys.Text = totalBoys.ToString("N0");
            litFooterGirls.Text = totalGirls.ToString("N0");
            litFooterTotal.Text = grandTotal.ToString("N0");

            int count = dt.Rows.Count;
            litSectionCount.Text = count + (count == 1 ? " Class-Section" : " Class-Sections");

            rptStrengthRows.DataSource = dt;
            rptStrengthRows.DataBind();
        }

        protected void btnSelectYear_Command(object sender, CommandEventArgs e)
        {
            string year = e.CommandArgument != null ? e.CommandArgument.ToString() : ResolveInitialAcademicYear();
            if (!string.IsNullOrEmpty(year))
            {
                BindAcademicYears(year);
                BindStrengthForYear(year);
            }
        }
    }
}
