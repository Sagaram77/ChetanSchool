using System;
using System.Data;
using Chetancbsewebsite.BLL;

namespace Chetancbsewebsite.Admin
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["AdminFullName"] != null)
                {
                    litAdminName.Text = Session["AdminFullName"].ToString();
                }

                LoadStatistics();
                LoadRecentTestimonials();
                LoadAcademicSession();
            }
        }

        private void LoadAcademicSession()
        {
            string activeSession = SiteSettingsService.GetAcademicSession();
            litActiveSession.Text = activeSession;
            txtAcademicSession.Text = activeSession;
        }

        protected void btnSaveSession_Click(object sender, EventArgs e)
        {
            if (Session["AdminUserId"] == null && !User.Identity.IsAuthenticated)
            {
                Response.Redirect("~/Admin/Login.aspx");
                return;
            }

            string input = (txtAcademicSession.Text ?? string.Empty).Trim();
            if (!System.Text.RegularExpressions.Regex.IsMatch(input, @"^\d{4}-\d{2,4}$"))
            {
                ShowSessionAlert("Invalid format. Please enter the session as YYYY-YY (e.g., 2026-27 or 2027-28).", false);
                return;
            }

            try
            {
                bool saved = SiteSettingsService.UpdateAcademicSession(input);
                if (saved)
                {
                    litActiveSession.Text = input;
                    txtAcademicSession.Text = input;
                    ShowSessionAlert("Academic session updated to <strong>" + Server.HtmlEncode(input) + "</strong> across the website.", true);
                }
                else
                {
                    ShowSessionAlert("Unable to save academic session. Please check database connectivity.", false);
                }
            }
            catch (Exception)
            {
                ShowSessionAlert("Database error occurred while saving the academic session.", false);
            }
        }

        private void ShowSessionAlert(string message, bool isSuccess)
        {
            pnlSessionAlert.Visible = true;
            pnlSessionAlert.CssClass = isSuccess
                ? "alert alert-success alert-dismissible fade show mb-3 py-2 px-3 small"
                : "alert alert-danger alert-dismissible fade show mb-3 py-2 px-3 small";
            litSessionAlert.Text = (isSuccess
                ? "<i class='bi bi-check-circle-fill me-1'></i>"
                : "<i class='bi bi-exclamation-triangle-fill me-1'></i>") + message;
        }

        private void LoadStatistics()
        {
            try
            {
                DataTable dt = AdminService.GetDashboardStats();
                if (dt != null && dt.Rows.Count > 0)
                {
                    DataRow r = dt.Rows[0];
                    litTotalStaff.Text = r["TotalStaff"].ToString();
                    litTotalNews.Text = r["TotalNews"].ToString();
                    litTotalAlbums.Text = r["TotalAlbums"].ToString();
                    litTotalDisclosures.Text = r["TotalDisclosures"].ToString();
                }
            }
            catch (Exception)
            {
                // In case DB is offline or not yet seeded
            }
        }

        private void LoadRecentTestimonials()
        {
            try
            {
                DataTable dt = TestimonialService.GetAllTestimonialsForAdmin();
                if (dt != null)
                {
                    // Take top 5 rows
                    if (dt.Rows.Count > 5)
                    {
                        DataTable top5 = dt.Clone();
                        for (int i = 0; i < 5; i++)
                        {
                            top5.ImportRow(dt.Rows[i]);
                        }
                        gvRecentTestimonials.DataSource = top5;
                    }
                    else
                    {
                        gvRecentTestimonials.DataSource = dt;
                    }
                    gvRecentTestimonials.DataBind();
                }
            }
            catch (Exception)
            {
                // Fallback gracefully
            }
        }
    }
}
