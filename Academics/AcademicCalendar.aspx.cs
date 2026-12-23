using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web.UI.WebControls;
using Chetancbsewebsite.BLL;

namespace Chetancbsewebsite.Academics
{
    public partial class AcademicCalendar : System.Web.UI.Page
    {
        private DataTable _activeEvents;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindActiveCalendar();
            }
        }

        private void BindActiveCalendar()
        {
            DataRow calRow = AcademicCalendarService.GetActiveCalendar();
            if (calRow == null)
            {
                pnlCalendarContent.Visible = false;
                pnlNoCalendar.Visible = true;
                return;
            }

            pnlCalendarContent.Visible = true;
            pnlNoCalendar.Visible = false;

            int calendarId = Convert.ToInt32(calRow["CalendarId"]);
            litCalendarYear.Text = Server.HtmlEncode(Convert.ToString(calRow["AcademicYear"]));
            litTerm1Title.Text = Server.HtmlEncode(Convert.ToString(calRow["Term1Title"]));
            litTerm1Period.Text = Server.HtmlEncode(Convert.ToString(calRow["Term1Period"]));
            litTerm1Summary.Text = Server.HtmlEncode(Convert.ToString(calRow["Term1Summary"]));
            litTerm2Title.Text = Server.HtmlEncode(Convert.ToString(calRow["Term2Title"]));
            litTerm2Period.Text = Server.HtmlEncode(Convert.ToString(calRow["Term2Period"]));
            litTerm2Summary.Text = Server.HtmlEncode(Convert.ToString(calRow["Term2Summary"]));

            string docUrl = Convert.ToString(calRow["DocumentUrl"]).Trim();
            if (!string.IsNullOrEmpty(docUrl))
            {
                lnkCalendarDocument.HRef = docUrl;
                lnkCalendarDocument.Target = "_blank";
                lnkCalendarDocument.InnerHtml = "<i class=\"bi bi-download me-1\"></i> Download Calendar PDF";
            }

            _activeEvents = AcademicCalendarService.GetActiveEventsByCalendar(calendarId);
            if (_activeEvents == null || _activeEvents.Rows.Count == 0)
            {
                rptMonths.DataSource = null;
                rptMonths.DataBind();
                return;
            }

            DataTable dtMonths = new DataTable();
            dtMonths.Columns.Add("MonthOrder", typeof(int));
            dtMonths.Columns.Add("MonthName", typeof(string));

            var months = _activeEvents.AsEnumerable()
                .GroupBy(r => new
                {
                    MonthOrder = Convert.ToInt32(r["MonthOrder"]),
                    MonthName = r["MonthName"].ToString()
                })
                .OrderBy(g => g.Key.MonthOrder);

            foreach (var grp in months)
            {
                dtMonths.Rows.Add(grp.Key.MonthOrder, grp.Key.MonthName);
            }

            rptMonths.DataSource = dtMonths;
            rptMonths.DataBind();
        }

        protected void rptMonths_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType != ListItemType.Item && e.Item.ItemType != ListItemType.AlternatingItem) return;
            if (_activeEvents == null) return;

            DataRowView drv = (DataRowView)e.Item.DataItem;
            string monthName = drv["MonthName"].ToString();

            Literal litAcademic = (Literal)e.Item.FindControl("litAcademicEvents");
            Literal litHolidays = (Literal)e.Item.FindControl("litHolidayEvents");

            DataRow[] monthRows = _activeEvents.AsEnumerable()
                .Where(r => string.Equals(r["MonthName"].ToString(), monthName, StringComparison.OrdinalIgnoreCase))
                .OrderBy(r => Convert.ToInt32(r["DisplayOrder"]))
                .ThenBy(r => Convert.ToInt32(r["EventId"]))
                .ToArray();

            var academicRows = monthRows.Where(r => !string.Equals(r["EventType"].ToString(), "Holiday", StringComparison.OrdinalIgnoreCase)).ToList();
            var holidayRows = monthRows.Where(r => string.Equals(r["EventType"].ToString(), "Holiday", StringComparison.OrdinalIgnoreCase)).ToList();

            if (litAcademic != null)
            {
                litAcademic.Text = FormatEventsHtml(academicRows, false);
            }
            if (litHolidays != null)
            {
                litHolidays.Text = FormatEventsHtml(holidayRows, true);
            }
        }

        private string FormatEventsHtml(List<DataRow> rows, bool isHoliday)
        {
            if (rows == null || rows.Count == 0)
            {
                return "<span class='text-muted'>&mdash;</span>";
            }

            bool hasAnyDatesOrDescriptions = rows.Any(r =>
                !string.IsNullOrWhiteSpace(Convert.ToString(r["EventDateLabel"])) ||
                !string.IsNullOrWhiteSpace(Convert.ToString(r["EventDescription"])));

            if (!hasAnyDatesOrDescriptions)
            {
                // Compact comma-separated presentation matching original static table
                return string.Join(", ", rows.Select(r => Server.HtmlEncode(Convert.ToString(r["EventTitle"]))));
            }

            StringBuilder sb = new StringBuilder();
            sb.Append("<ul class='cal-event-list'>");
            string badgeClass = isHoliday ? "cal-holiday-date" : "cal-event-date";

            foreach (DataRow r in rows)
            {
                string dateLabel = Convert.ToString(r["EventDateLabel"]).Trim();
                string title = Convert.ToString(r["EventTitle"]).Trim();
                string desc = Convert.ToString(r["EventDescription"]).Trim();

                sb.Append("<li>");
                if (!string.IsNullOrEmpty(dateLabel))
                {
                    sb.Append("<span class='").Append(badgeClass).Append("'>")
                      .Append(Server.HtmlEncode(dateLabel)).Append("</span>");
                }
                sb.Append("<span class='fw-semibold text-dark'>").Append(Server.HtmlEncode(title)).Append("</span>");
                if (!string.IsNullOrEmpty(desc))
                {
                    sb.Append(" <span class='text-muted'>(").Append(Server.HtmlEncode(desc)).Append(")</span>");
                }
                sb.Append("</li>");
            }
            sb.Append("</ul>");
            return sb.ToString();
        }
    }
}
