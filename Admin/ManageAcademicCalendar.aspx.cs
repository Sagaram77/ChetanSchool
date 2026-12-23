using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Chetancbsewebsite.BLL;

namespace Chetancbsewebsite.Admin
{
    public partial class ManageAcademicCalendar : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindMonthDropdowns();
                BindCalendars(true);
                ResetCalendarForm();
                ResetEventForm();
                LoadEventsGrid();
            }
        }

        private void BindMonthDropdowns()
        {
            string[] months = AcademicCalendarService.GetAllMonths();
            ddlMonth.Items.Clear();
            ddlFilterMonth.Items.Clear();
            ddlFilterMonth.Items.Add(new ListItem("All Months", ""));

            foreach (string m in months)
            {
                ddlMonth.Items.Add(new ListItem(m, m));
                ddlFilterMonth.Items.Add(new ListItem(m, m));
            }
        }

        private void BindCalendars(bool selectActiveDefault)
        {
            DataTable dt = AcademicCalendarService.GetAllCalendarsForAdmin();
            gvCalendars.DataSource = dt;
            gvCalendars.DataBind();

            string currentSelection = ddlSelectedCalendar.SelectedValue;
            ddlSelectedCalendar.Items.Clear();
            ddlCloneSource.Items.Clear();

            string activeId = null;
            if (dt != null)
            {
                foreach (DataRow row in dt.Rows)
                {
                    string calId = row["CalendarId"].ToString();
                    bool isActive = Convert.ToBoolean(row["IsActive"]);
                    string label = row["AcademicYear"].ToString() + (isActive ? " (Active)" : " (Inactive)");
                    ddlSelectedCalendar.Items.Add(new ListItem(label, calId));
                    ddlCloneSource.Items.Add(new ListItem(row["AcademicYear"].ToString(), calId));
                    if (isActive && activeId == null)
                    {
                        activeId = calId;
                    }
                }
            }

            if (ddlSelectedCalendar.Items.Count > 0)
            {
                if (!selectActiveDefault && !string.IsNullOrEmpty(currentSelection) && ddlSelectedCalendar.Items.FindByValue(currentSelection) != null)
                {
                    ddlSelectedCalendar.SelectedValue = currentSelection;
                }
                else if (activeId != null && ddlSelectedCalendar.Items.FindByValue(activeId) != null)
                {
                    ddlSelectedCalendar.SelectedValue = activeId;
                }
            }
        }

        private int GetSelectedCalendarId()
        {
            int id = 0;
            int.TryParse(ddlSelectedCalendar.SelectedValue, out id);
            return id;
        }

        private void LoadEventsGrid()
        {
            try
            {
                int calId = GetSelectedCalendarId();
                if (calId <= 0)
                {
                    gvEvents.DataSource = null;
                    gvEvents.DataBind();
                    lblEventCount.Text = "0 Events";
                    return;
                }

                string monthFilter = ddlFilterMonth.SelectedValue;
                string typeFilter = ddlFilterType.SelectedValue;
                DataTable dt = AcademicCalendarService.GetEventsForAdmin(calId, monthFilter, typeFilter);
                gvEvents.DataSource = dt;
                gvEvents.DataBind();

                int count = dt != null ? dt.Rows.Count : 0;
                lblEventCount.Text = count + (count == 1 ? " Event" : " Events");
            }
            catch (Exception ex)
            {
                ShowAlert("danger", "Error loading events: " + Server.HtmlEncode(ex.Message));
            }
        }

        // ====================================================================
        // Calendar Header Actions
        // ====================================================================

        protected void btnSaveCalendar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            try
            {
                string year = txtCalAcademicYear.Text.Trim();
                int calId = 0;
                int.TryParse(hfCalendarId.Value, out calId);

                if (AcademicCalendarService.CalendarYearExists(year, calId))
                {
                    ShowAlert("warning", "An academic calendar for <strong>" + Server.HtmlEncode(year) + "</strong> already exists.");
                    return;
                }

                if (calId > 0)
                {
                    bool updated = AcademicCalendarService.UpdateCalendar(
                        calId,
                        year,
                        "TERM I",
                        txtTerm1Period.Text,
                        txtTerm1Summary.Text,
                        "TERM II",
                        txtTerm2Period.Text,
                        txtTerm2Summary.Text,
                        txtDocumentUrl.Text);

                    ShowAlert(updated ? "success" : "danger", updated ? "Academic calendar updated successfully." : "Unable to update academic calendar.");
                    ResetCalendarForm();
                    BindCalendars(false);
                }
                else
                {
                    bool activateNow = chkActivateImmediately.Checked;
                    int newId = AcademicCalendarService.AddCalendar(
                        year,
                        "TERM I",
                        txtTerm1Period.Text,
                        txtTerm1Summary.Text,
                        "TERM II",
                        txtTerm2Period.Text,
                        txtTerm2Summary.Text,
                        txtDocumentUrl.Text,
                        activateNow);

                    if (newId > 0)
                    {
                        ShowAlert("success", "Academic calendar <strong>" + Server.HtmlEncode(year) + "</strong> created" + (activateNow ? " and set as Active." : "."));
                        ResetCalendarForm();
                        BindCalendars(false);
                        if (ddlSelectedCalendar.Items.FindByValue(newId.ToString()) != null)
                        {
                            ddlSelectedCalendar.SelectedValue = newId.ToString();
                        }
                        LoadEventsGrid();
                    }
                    else
                    {
                        ShowAlert("danger", "Unable to create academic calendar.");
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert("danger", "Error saving calendar: " + Server.HtmlEncode(ex.Message));
            }
        }

        protected void btnCancelCalendarEdit_Click(object sender, EventArgs e)
        {
            ResetCalendarForm();
        }

        protected void gvCalendars_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int calId = 0;
            if (!int.TryParse(Convert.ToString(e.CommandArgument), out calId) || calId <= 0) return;

            try
            {
                if (e.CommandName == "ActivateCalendar")
                {
                    if (AcademicCalendarService.ActivateCalendar(calId))
                    {
                        BindCalendars(false);
                        if (ddlSelectedCalendar.Items.FindByValue(calId.ToString()) != null)
                        {
                            ddlSelectedCalendar.SelectedValue = calId.ToString();
                        }
                        LoadEventsGrid();
                        ShowAlert("success", "Selected academic calendar is now <strong>Active</strong>. All other calendars have been automatically deactivated.");
                    }
                }
                else if (e.CommandName == "DeactivateCalendar")
                {
                    if (AcademicCalendarService.DeactivateCalendar(calId))
                    {
                        BindCalendars(false);
                        ShowAlert("info", "Academic calendar deactivated. No calendar is currently active on the public page until you activate one.");
                    }
                }
                else if (e.CommandName == "EditCalendar")
                {
                    DataRow row = AcademicCalendarService.GetCalendarById(calId);
                    if (row != null)
                    {
                        hfCalendarId.Value = calId.ToString();
                        txtCalAcademicYear.Text = Convert.ToString(row["AcademicYear"]);
                        txtTerm1Period.Text = Convert.ToString(row["Term1Period"]);
                        txtTerm1Summary.Text = Convert.ToString(row["Term1Summary"]);
                        txtTerm2Period.Text = Convert.ToString(row["Term2Period"]);
                        txtTerm2Summary.Text = Convert.ToString(row["Term2Summary"]);
                        txtDocumentUrl.Text = Convert.ToString(row["DocumentUrl"]);

                        litCalendarFormHeading.Text = "Edit Academic Year Calendar";
                        btnSaveCalendar.Text = "Update Calendar";
                        lblCalendarEditBadge.Visible = true;
                        btnCancelCalendarEdit.Visible = true;
                        pnlActivateOnCreate.Visible = false;
                    }
                }
                else if (e.CommandName == "SelectCalendarEvents")
                {
                    if (ddlSelectedCalendar.Items.FindByValue(calId.ToString()) != null)
                    {
                        ddlSelectedCalendar.SelectedValue = calId.ToString();
                        ResetEventForm();
                        LoadEventsGrid();
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert("danger", "Calendar action failed: " + Server.HtmlEncode(ex.Message));
            }
        }

        // ====================================================================
        // Monthly Events & Holidays Actions
        // ====================================================================

        protected void ddlSelectedCalendar_SelectedIndexChanged(object sender, EventArgs e)
        {
            ResetEventForm();
            LoadEventsGrid();
        }

        protected void ddlEventFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadEventsGrid();
        }

        protected void btnCloneEvents_Click(object sender, EventArgs e)
        {
            try
            {
                int targetCalId = GetSelectedCalendarId();
                int sourceCalId = 0;
                int.TryParse(ddlCloneSource.SelectedValue, out sourceCalId);

                if (targetCalId <= 0 || sourceCalId <= 0)
                {
                    ShowAlert("warning", "Please select valid source and target calendars.");
                    return;
                }

                if (sourceCalId == targetCalId)
                {
                    ShowAlert("warning", "Source and target calendars cannot be the same.");
                    return;
                }

                int copied = AcademicCalendarService.CloneEventsBetweenCalendars(sourceCalId, targetCalId);
                BindCalendars(false);
                LoadEventsGrid();

                if (copied > 0)
                {
                    ShowAlert("success", string.Format("Copied <strong>{0}</strong> event(s) into the selected calendar.", copied));
                }
                else
                {
                    ShowAlert("info", "No new events were copied (matching events already exist in the target calendar).");
                }
            }
            catch (Exception ex)
            {
                ShowAlert("danger", "Error copying events: " + Server.HtmlEncode(ex.Message));
            }
        }

        protected void btnSaveEvent_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            int calId = GetSelectedCalendarId();
            if (calId <= 0)
            {
                ShowAlert("warning", "Please create or select an academic calendar first.");
                return;
            }

            try
            {
                string month = ddlMonth.SelectedValue;
                string eventType = ddlEventType.SelectedValue;
                string dateLabel = txtDateLabel.Text.Trim();
                string title = txtEventTitle.Text.Trim();
                string desc = txtEventDescription.Text.Trim();
                int order = 1;
                if (!int.TryParse(txtEventOrder.Text.Trim(), out order) || order < 1)
                {
                    order = 1;
                }

                int eventId = 0;
                int.TryParse(hfEventId.Value, out eventId);

                if (eventId > 0)
                {
                    bool updated = AcademicCalendarService.UpdateEvent(eventId, calId, month, eventType, dateLabel, title, desc, order);
                    ShowAlert(updated ? "success" : "danger", updated ? "Event updated successfully." : "Unable to update event.");
                }
                else
                {
                    int newId = AcademicCalendarService.AddEvent(calId, month, eventType, dateLabel, title, desc, order, true);
                    ShowAlert(newId > 0 ? "success" : "danger", newId > 0 ? "New event added to calendar." : "Unable to add event.");
                }

                ResetEventForm();
                BindCalendars(false);
                LoadEventsGrid();
            }
            catch (Exception ex)
            {
                ShowAlert("danger", "Error saving event: " + Server.HtmlEncode(ex.Message));
            }
        }

        protected void btnCancelEventEdit_Click(object sender, EventArgs e)
        {
            ResetEventForm();
        }

        protected void gvEvents_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int eventId = 0;
            if (!int.TryParse(Convert.ToString(e.CommandArgument), out eventId) || eventId <= 0) return;

            try
            {
                if (e.CommandName == "EditEvent")
                {
                    DataRow row = AcademicCalendarService.GetEventById(eventId);
                    if (row != null)
                    {
                        hfEventId.Value = eventId.ToString();
                        string month = Convert.ToString(row["MonthName"]);
                        if (ddlMonth.Items.FindByValue(month) != null) ddlMonth.SelectedValue = month;

                        string type = Convert.ToString(row["EventType"]);
                        if (ddlEventType.Items.FindByValue(type) != null) ddlEventType.SelectedValue = type;

                        txtDateLabel.Text = Convert.ToString(row["EventDateLabel"]);
                        txtEventTitle.Text = Convert.ToString(row["EventTitle"]);
                        txtEventDescription.Text = Convert.ToString(row["EventDescription"]);
                        txtEventOrder.Text = Convert.ToString(row["DisplayOrder"]);

                        litEventFormHeading.Text = "Edit Event / Holiday";
                        btnSaveEvent.Text = "Update Event";
                        lblEventEditBadge.Visible = true;
                        btnCancelEventEdit.Visible = true;
                    }
                }
                else if (e.CommandName == "ToggleEvent")
                {
                    AcademicCalendarService.ToggleEventStatus(eventId);
                    LoadEventsGrid();
                    ShowAlert("success", "Event visibility updated.");
                }
                else if (e.CommandName == "DeleteEvent")
                {
                    AcademicCalendarService.DeleteEvent(eventId);
                    if (hfEventId.Value == eventId.ToString())
                    {
                        ResetEventForm();
                    }
                    BindCalendars(false);
                    LoadEventsGrid();
                    ShowAlert("success", "Event deleted.");
                }
            }
            catch (Exception ex)
            {
                ShowAlert("danger", "Event action failed: " + Server.HtmlEncode(ex.Message));
            }
        }

        private void ResetCalendarForm()
        {
            hfCalendarId.Value = "0";
            txtCalAcademicYear.Text = "";
            txtTerm1Period.Text = "June - September";
            txtTerm1Summary.Text = "Instructional days, Periodic Assessment 1, Half-Yearly / Mid-Term Exams";
            txtTerm2Period.Text = "October - March";
            txtTerm2Summary.Text = "Periodic Assessment 2, Sports Meet, Pre-Boards & Annual Final Exams";
            txtDocumentUrl.Text = "";
            chkActivateImmediately.Checked = false;
            litCalendarFormHeading.Text = "Create New Academic Year Calendar";
            btnSaveCalendar.Text = "Create Calendar";
            lblCalendarEditBadge.Visible = false;
            btnCancelCalendarEdit.Visible = false;
            pnlActivateOnCreate.Visible = true;
        }

        private void ResetEventForm()
        {
            hfEventId.Value = "0";
            if (ddlMonth.Items.Count > 0) ddlMonth.SelectedIndex = 0;
            if (ddlEventType.Items.Count > 0) ddlEventType.SelectedIndex = 0;
            txtDateLabel.Text = "";
            txtEventTitle.Text = "";
            txtEventDescription.Text = "";
            txtEventOrder.Text = "1";
            litEventFormHeading.Text = "Add New Event / Holiday";
            btnSaveEvent.Text = "Add Event";
            lblEventEditBadge.Visible = false;
            btnCancelEventEdit.Visible = false;
        }

        private void ShowAlert(string type, string message)
        {
            pnlAlert.CssClass = "alert alert-" + type + " alert-dismissible fade show mb-4";
            litAlert.Text = message;
            pnlAlert.Visible = true;
        }
    }
}
