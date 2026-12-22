using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Chetancbsewebsite.BLL;

namespace Chetancbsewebsite.Admin
{
    public partial class ManageSubjectStaff : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCategoryDropdowns();
                BindMasterStaffDropdown();
                BindYearDropdowns();
                ResetForm();
                LoadMappingsGrid();
            }
        }

        private void BindCategoryDropdowns()
        {
            string[] categories = SubjectStaffService.GetAllSubjectCategories();
            ddlCategory.Items.Clear();
            ddlFilterCategory.Items.Clear();
            ddlFilterCategory.Items.Add(new ListItem("All Subject Categories", ""));

            foreach (string cat in categories)
            {
                ddlCategory.Items.Add(new ListItem(cat, cat));
                ddlFilterCategory.Items.Add(new ListItem(cat, cat));
            }
        }

        private void BindMasterStaffDropdown()
        {
            DataTable dt = SubjectStaffService.GetActiveMasterStaffForDropdown();
            ddlStaffMember.Items.Clear();
            ddlStaffMember.Items.Add(new ListItem("-- Select Staff Member --", ""));

            if (dt != null)
            {
                foreach (DataRow row in dt.Rows)
                {
                    string name = Convert.ToString(row["FullName"]);
                    string quals = Convert.ToString(row["Qualifications"]);
                    string label = string.IsNullOrWhiteSpace(quals) ? name : string.Format("{0} ({1})", name, quals);
                    ddlStaffMember.Items.Add(new ListItem(label, row["StaffId"].ToString()));
                }
            }
        }

        private void BindYearDropdowns()
        {
            string selectedFilter = ddlFilterYear.SelectedValue;
            ddlFilterYear.Items.Clear();
            ddlFilterYear.Items.Add(new ListItem("All Academic Years", ""));

            ddlCopySourceYear.Items.Clear();

            List<string> years = SubjectStaffService.GetDistinctAcademicYears(false);
            foreach (string yr in years)
            {
                ddlFilterYear.Items.Add(new ListItem(yr, yr));
                ddlCopySourceYear.Items.Add(new ListItem(yr, yr));
            }

            if (!string.IsNullOrEmpty(selectedFilter) && ddlFilterYear.Items.FindByValue(selectedFilter) != null)
            {
                ddlFilterYear.SelectedValue = selectedFilter;
            }
        }

        private void LoadMappingsGrid()
        {
            try
            {
                string yearFilter = ddlFilterYear.SelectedValue;
                string catFilter = ddlFilterCategory.SelectedValue;
                DataTable dt = SubjectStaffService.GetMappingsForAdmin(yearFilter, catFilter);
                gvMappings.DataSource = dt;
                gvMappings.DataBind();

                int count = dt != null ? dt.Rows.Count : 0;
                lblTotalCount.Text = count + (count == 1 ? " Mapping" : " Mappings");
            }
            catch (Exception ex)
            {
                ShowAlert("danger", "Error loading staff mappings: " + Server.HtmlEncode(ex.Message));
            }
        }

        protected void ddlFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadMappingsGrid();
        }

        protected void btnSaveMapping_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            try
            {
                string year = txtAcademicYear.Text.Trim();
                string category = ddlCategory.SelectedValue;
                int staffId = 0;
                if (!int.TryParse(ddlStaffMember.SelectedValue, out staffId) || staffId <= 0)
                {
                    ShowAlert("warning", "Please select a staff member from the Master Directory.");
                    return;
                }

                int displayOrder = 1;
                if (!int.TryParse(txtDisplayOrder.Text.Trim(), out displayOrder) || displayOrder < 1)
                {
                    displayOrder = 1;
                }

                string teachingSubject = txtTeachingSubject.Text.Trim();
                string wingOrClass = txtWingOrClass.Text.Trim();

                int mappingId = 0;
                int.TryParse(hfMappingId.Value, out mappingId);

                if (SubjectStaffService.MappingExists(year, staffId, category, mappingId))
                {
                    ShowAlert("warning", "This staff member is already assigned to <strong>" + Server.HtmlEncode(category) + "</strong> for academic year <strong>" + Server.HtmlEncode(year) + "</strong>.");
                    return;
                }

                if (mappingId > 0)
                {
                    bool updated = SubjectStaffService.UpdateMapping(mappingId, year, staffId, category, teachingSubject, wingOrClass, displayOrder);
                    ShowAlert(updated ? "success" : "danger", updated ? "Staff mapping updated successfully." : "Unable to update staff mapping.");
                }
                else
                {
                    int newId = SubjectStaffService.AddMapping(year, staffId, category, teachingSubject, wingOrClass, displayOrder, true);
                    ShowAlert(newId > 0 ? "success" : "danger", newId > 0 ? "Staff member assigned successfully." : "Unable to save staff assignment.");
                }

                ResetForm();
                BindYearDropdowns();
                LoadMappingsGrid();
            }
            catch (Exception ex)
            {
                ShowAlert("danger", "Error saving mapping: " + Server.HtmlEncode(ex.Message));
            }
        }

        protected void btnCancelEdit_Click(object sender, EventArgs e)
        {
            ResetForm();
        }

        protected void btnCopyYear_Click(object sender, EventArgs e)
        {
            try
            {
                string sourceYear = ddlCopySourceYear.SelectedValue;
                string targetYear = txtCopyTargetYear.Text.Trim();

                if (string.IsNullOrEmpty(sourceYear) || string.IsNullOrEmpty(targetYear))
                {
                    ShowAlert("warning", "Please select a source academic year and enter a target academic year.");
                    return;
                }

                if (string.Equals(sourceYear, targetYear, StringComparison.OrdinalIgnoreCase))
                {
                    ShowAlert("warning", "Source and target academic years cannot be the same.");
                    return;
                }

                int copied = SubjectStaffService.CopyMappingsFromYear(sourceYear, targetYear);
                BindYearDropdowns();
                if (ddlFilterYear.Items.FindByValue(targetYear) != null)
                {
                    ddlFilterYear.SelectedValue = targetYear;
                }
                LoadMappingsGrid();

                if (copied > 0)
                {
                    ShowAlert("success", string.Format("Copied <strong>{0}</strong> active staff assignment(s) from <strong>{1}</strong> to <strong>{2}</strong>.", copied, Server.HtmlEncode(sourceYear), Server.HtmlEncode(targetYear)));
                    txtCopyTargetYear.Text = "";
                }
                else
                {
                    ShowAlert("info", "No new mappings were copied (all active assignments from " + Server.HtmlEncode(sourceYear) + " already exist in " + Server.HtmlEncode(targetYear) + ").");
                }
            }
            catch (Exception ex)
            {
                ShowAlert("danger", "Error copying year assignments: " + Server.HtmlEncode(ex.Message));
            }
        }

        protected void gvMappings_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int mappingId = 0;
            if (!int.TryParse(Convert.ToString(e.CommandArgument), out mappingId) || mappingId <= 0) return;

            try
            {
                if (e.CommandName == "EditMapping")
                {
                    DataRow row = SubjectStaffService.GetMappingById(mappingId);
                    if (row != null)
                    {
                        hfMappingId.Value = mappingId.ToString();
                        txtAcademicYear.Text = Convert.ToString(row["AcademicYear"]);

                        string cat = Convert.ToString(row["SubjectCategory"]);
                        if (ddlCategory.Items.FindByValue(cat) != null)
                        {
                            ddlCategory.SelectedValue = cat;
                        }

                        string staffId = Convert.ToString(row["StaffId"]);
                        if (ddlStaffMember.Items.FindByValue(staffId) != null)
                        {
                            ddlStaffMember.SelectedValue = staffId;
                        }

                        txtDisplayOrder.Text = Convert.ToString(row["DisplayOrder"]);
                        txtTeachingSubject.Text = Convert.ToString(row["TeachingSubject"]);
                        txtWingOrClass.Text = Convert.ToString(row["WingOrClass"]);

                        litFormHeading.Text = "Edit Staff Mapping";
                        btnSaveMapping.Text = "Update Mapping";
                        lblEditBadge.Visible = true;
                        btnCancelEdit.Visible = true;
                    }
                }
                else if (e.CommandName == "ToggleStatus")
                {
                    SubjectStaffService.ToggleMappingStatus(mappingId);
                    LoadMappingsGrid();
                    ShowAlert("success", "Mapping visibility status updated.");
                }
                else if (e.CommandName == "DeleteMapping")
                {
                    SubjectStaffService.DeleteMapping(mappingId);
                    if (hfMappingId.Value == mappingId.ToString())
                    {
                        ResetForm();
                    }
                    BindYearDropdowns();
                    LoadMappingsGrid();
                    ShowAlert("success", "Staff mapping removed for this academic year.");
                }
            }
            catch (Exception ex)
            {
                ShowAlert("danger", "Action failed: " + Server.HtmlEncode(ex.Message));
            }
        }

        protected string FormatOptionalNotes(object teachingSubjectObj, object wingOrClassObj)
        {
            string subj = Convert.ToString(teachingSubjectObj).Trim();
            string wing = Convert.ToString(wingOrClassObj).Trim();

            if (string.IsNullOrEmpty(subj) && string.IsNullOrEmpty(wing))
            {
                return "<span class='text-muted'>&mdash;</span>";
            }

            var parts = new List<string>();
            if (!string.IsNullOrEmpty(subj))
            {
                parts.Add("<span class='badge bg-light text-dark border'>Subj: " + Server.HtmlEncode(subj) + "</span>");
            }
            if (!string.IsNullOrEmpty(wing))
            {
                parts.Add("<span class='badge bg-light text-primary border'>" + Server.HtmlEncode(wing) + "</span>");
            }
            return string.Join(" ", parts);
        }

        private void ResetForm()
        {
            hfMappingId.Value = "0";
            txtAcademicYear.Text = SiteSettingsService.GetAcademicSession();
            if (ddlCategory.Items.Count > 0) ddlCategory.SelectedIndex = 0;
            if (ddlStaffMember.Items.Count > 0) ddlStaffMember.SelectedIndex = 0;
            txtDisplayOrder.Text = "1";
            txtTeachingSubject.Text = "";
            txtWingOrClass.Text = "";
            litFormHeading.Text = "Assign Staff to Subject &amp; Academic Year";
            btnSaveMapping.Text = "Save Assignment";
            lblEditBadge.Visible = false;
            btnCancelEdit.Visible = false;
        }

        private void ShowAlert(string type, string message)
        {
            pnlAlert.CssClass = "alert alert-" + type + " alert-dismissible fade show";
            litAlert.Text = message;
            pnlAlert.Visible = true;
        }
    }
}
