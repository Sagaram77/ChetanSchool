using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Chetancbsewebsite.BLL;

namespace Chetancbsewebsite.Admin
{
    public partial class ManageSchoolStrength : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindClassDropdowns();
                BindYearDropdowns();
                ResetForm();
                LoadStrengthGrid();
            }
        }

        private void BindClassDropdowns()
        {
            string[] classes = SchoolStrengthService.GetAllClasses();
            ddlClass.Items.Clear();
            ddlFilterClass.Items.Clear();
            ddlFilterClass.Items.Add(new ListItem("All Classes", ""));

            foreach (string cls in classes)
            {
                ddlClass.Items.Add(new ListItem(cls, cls));
                ddlFilterClass.Items.Add(new ListItem(cls, cls));
            }
        }

        private void BindYearDropdowns()
        {
            string selectedFilter = ddlFilterYear.SelectedValue;
            ddlFilterYear.Items.Clear();
            ddlFilterYear.Items.Add(new ListItem("All Academic Years", ""));

            ddlCopySourceYear.Items.Clear();

            List<string> years = SchoolStrengthService.GetDistinctAcademicYears(false);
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

        private void LoadStrengthGrid()
        {
            try
            {
                string yearFilter = ddlFilterYear.SelectedValue;
                string classFilter = ddlFilterClass.SelectedValue;
                DataTable dt = SchoolStrengthService.GetStrengthForAdmin(yearFilter, classFilter);
                gvStrength.DataSource = dt;
                gvStrength.DataBind();

                int count = dt != null ? dt.Rows.Count : 0;
                lblTotalCount.Text = count + (count == 1 ? " Record" : " Records");

                if (dt != null && dt.Rows.Count > 0 && gvStrength.FooterRow != null)
                {
                    int totalBoys = 0;
                    int totalGirls = 0;
                    foreach (DataRow row in dt.Rows)
                    {
                        if (Convert.ToBoolean(row["IsActive"]))
                        {
                            totalBoys += Convert.ToInt32(row["BoysCount"]);
                            totalGirls += Convert.ToInt32(row["GirlsCount"]);
                        }
                    }

                    gvStrength.FooterRow.Cells[3].Text = totalBoys.ToString("N0");
                    gvStrength.FooterRow.Cells[4].Text = totalGirls.ToString("N0");
                    gvStrength.FooterRow.Cells[5].Text = (totalBoys + totalGirls).ToString("N0");
                }
            }
            catch (Exception ex)
            {
                ShowAlert("danger", "Error loading School Strength records: " + Server.HtmlEncode(ex.Message));
            }
        }

        protected void ddlFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadStrengthGrid();
        }

        protected void btnSaveStrength_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            try
            {
                string year = txtAcademicYear.Text.Trim();
                string className = ddlClass.SelectedValue;
                string section = txtSection.Text.Trim().ToUpperInvariant();

                int boys = 0;
                int girls = 0;
                if (!int.TryParse(txtBoys.Text.Trim(), out boys) || boys < 0 ||
                    !int.TryParse(txtGirls.Text.Trim(), out girls) || girls < 0)
                {
                    ShowAlert("warning", "Boys and Girls counts must be valid non-negative whole numbers.");
                    return;
                }

                int strengthId = 0;
                int.TryParse(hfStrengthId.Value, out strengthId);

                if (SchoolStrengthService.RecordExists(year, className, section, strengthId))
                {
                    string displayClass = SchoolStrengthService.FormatClassSection(className, section);
                    ShowAlert("warning", "A strength record for <strong>" + Server.HtmlEncode(displayClass) + "</strong> already exists in academic year <strong>" + Server.HtmlEncode(year) + "</strong>.");
                    return;
                }

                if (strengthId > 0)
                {
                    bool updated = SchoolStrengthService.UpdateStrength(strengthId, year, className, section, boys, girls);
                    ShowAlert(updated ? "success" : "danger", updated ? "School Strength record updated successfully." : "Unable to update record.");
                }
                else
                {
                    int newId = SchoolStrengthService.AddStrength(year, className, section, boys, girls, true);
                    ShowAlert(newId > 0 ? "success" : "danger", newId > 0 ? "School Strength record added successfully." : "Unable to add record.");
                }

                ResetForm();
                BindYearDropdowns();
                if (ddlFilterYear.Items.FindByValue(year) != null)
                {
                    ddlFilterYear.SelectedValue = year;
                }
                LoadStrengthGrid();
            }
            catch (Exception ex)
            {
                ShowAlert("danger", "Error saving record: " + Server.HtmlEncode(ex.Message));
            }
        }

        protected void btnCancelEdit_Click(object sender, EventArgs e)
        {
            ResetForm();
        }

        protected void btnCopyStructure_Click(object sender, EventArgs e)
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

                int copied = SchoolStrengthService.CopyStructureFromYear(sourceYear, targetYear);
                BindYearDropdowns();
                if (ddlFilterYear.Items.FindByValue(targetYear) != null)
                {
                    ddlFilterYear.SelectedValue = targetYear;
                }
                LoadStrengthGrid();

                if (copied > 0)
                {
                    ShowAlert("success", string.Format("Copied <strong>{0}</strong> class-section row(s) with 0 counts from <strong>{1}</strong> to <strong>{2}</strong>.", copied, Server.HtmlEncode(sourceYear), Server.HtmlEncode(targetYear)));
                    txtCopyTargetYear.Text = "";
                }
                else
                {
                    ShowAlert("info", "No new rows were copied (matching class-sections already exist in " + Server.HtmlEncode(targetYear) + ").");
                }
            }
            catch (Exception ex)
            {
                ShowAlert("danger", "Error copying structure: " + Server.HtmlEncode(ex.Message));
            }
        }

        protected void gvStrength_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int strengthId = 0;
            if (!int.TryParse(Convert.ToString(e.CommandArgument), out strengthId) || strengthId <= 0) return;

            try
            {
                if (e.CommandName == "EditStrength")
                {
                    DataRow row = SchoolStrengthService.GetStrengthById(strengthId);
                    if (row != null)
                    {
                        hfStrengthId.Value = strengthId.ToString();
                        txtAcademicYear.Text = Convert.ToString(row["AcademicYear"]);

                        string cls = Convert.ToString(row["ClassName"]);
                        if (ddlClass.Items.FindByValue(cls) != null)
                        {
                            ddlClass.SelectedValue = cls;
                        }

                        txtSection.Text = Convert.ToString(row["SectionName"]);
                        txtBoys.Text = Convert.ToString(row["BoysCount"]);
                        txtGirls.Text = Convert.ToString(row["GirlsCount"]);

                        litFormHeading.Text = "Edit Class-Section Strength";
                        btnSaveStrength.Text = "Update Strength";
                        lblEditBadge.Visible = true;
                        btnCancelEdit.Visible = true;
                    }
                }
                else if (e.CommandName == "ToggleStatus")
                {
                    SchoolStrengthService.ToggleStrengthStatus(strengthId);
                    LoadStrengthGrid();
                    ShowAlert("success", "Record status updated.");
                }
                else if (e.CommandName == "DeleteStrength")
                {
                    SchoolStrengthService.DeleteStrength(strengthId);
                    if (hfStrengthId.Value == strengthId.ToString())
                    {
                        ResetForm();
                    }
                    BindYearDropdowns();
                    LoadStrengthGrid();
                    ShowAlert("success", "School Strength record deleted.");
                }
            }
            catch (Exception ex)
            {
                ShowAlert("danger", "Action failed: " + Server.HtmlEncode(ex.Message));
            }
        }

        private void ResetForm()
        {
            hfStrengthId.Value = "0";
            List<string> years = SchoolStrengthService.GetDistinctAcademicYears(false);
            txtAcademicYear.Text = years.Count > 0 ? years[0] : "2026-27";
            if (ddlClass.Items.Count > 0) ddlClass.SelectedIndex = 0;
            txtSection.Text = "";
            txtBoys.Text = "0";
            txtGirls.Text = "0";
            litFormHeading.Text = "Add Class-Section Strength";
            btnSaveStrength.Text = "Save Strength";
            lblEditBadge.Visible = false;
            btnCancelEdit.Visible = false;
        }

        private void ShowAlert(string type, string message)
        {
            pnlAlert.CssClass = "alert alert-" + type + " alert-dismissible fade show mb-4";
            litAlert.Text = message;
            pnlAlert.Visible = true;
        }
    }
}
