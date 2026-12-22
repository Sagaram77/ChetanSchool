using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Chetancbsewebsite.BLL;

namespace Chetancbsewebsite.Admin
{
    public partial class ManageBooks : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindClassDropdowns();
                BindYearFilter();
                ResetForm();
                LoadBooksGrid();
            }
        }

        private void BindClassDropdowns()
        {
            string[] classes = BookListService.GetAllClasses();
            ddlClass.Items.Clear();
            ddlFilterClass.Items.Clear();
            ddlFilterClass.Items.Add(new ListItem("All Classes", ""));

            foreach (string cls in classes)
            {
                ddlClass.Items.Add(new ListItem(cls, cls));
                ddlFilterClass.Items.Add(new ListItem(cls, cls));
            }
        }

        private void BindYearFilter()
        {
            string selected = ddlFilterYear.SelectedValue;
            ddlFilterYear.Items.Clear();
            ddlFilterYear.Items.Add(new ListItem("All Academic Years", ""));

            List<string> years = BookListService.GetDistinctAcademicYears(false);
            foreach (string yr in years)
            {
                ddlFilterYear.Items.Add(new ListItem(yr, yr));
            }

            if (!string.IsNullOrEmpty(selected) && ddlFilterYear.Items.FindByValue(selected) != null)
            {
                ddlFilterYear.SelectedValue = selected;
            }
        }

        private void LoadBooksGrid()
        {
            try
            {
                string yearFilter = ddlFilterYear.SelectedValue;
                string classFilter = ddlFilterClass.SelectedValue;
                DataTable dt = BookListService.GetAllBooksForAdmin(yearFilter, classFilter);
                gvBooks.DataSource = dt;
                gvBooks.DataBind();

                int count = dt != null ? dt.Rows.Count : 0;
                lblTotalCount.Text = count + (count == 1 ? " Record" : " Records");
            }
            catch (Exception ex)
            {
                ShowAlert("danger", "Error loading book records: " + Server.HtmlEncode(ex.Message));
            }
        }

        protected void ddlFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadBooksGrid();
        }

        protected void btnSaveBook_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            try
            {
                string year = txtAcademicYear.Text.Trim();
                string className = ddlClass.SelectedValue;
                string subject = txtSubjectName.Text.Trim();
                string bookName = txtBookName.Text.Trim();
                string publisher = txtPublisherName.Text.Trim();

                int bookId = 0;
                int.TryParse(hfBookId.Value, out bookId);

                if (bookId > 0)
                {
                    bool updated = BookListService.UpdateBook(bookId, year, className, subject, bookName, publisher);
                    if (updated)
                    {
                        ShowAlert("success", "Book record updated successfully.");
                    }
                    else
                    {
                        ShowAlert("danger", "Unable to update book record.");
                    }
                }
                else
                {
                    int newId = BookListService.AddBook(year, className, subject, bookName, publisher, true);
                    if (newId > 0)
                    {
                        ShowAlert("success", "New book record added successfully.");
                    }
                    else
                    {
                        ShowAlert("danger", "Unable to add book record.");
                    }
                }

                ResetForm();
                BindYearFilter();
                LoadBooksGrid();
            }
            catch (Exception ex)
            {
                ShowAlert("danger", "Error saving book record: " + Server.HtmlEncode(ex.Message));
            }
        }

        protected void btnCancelEdit_Click(object sender, EventArgs e)
        {
            ResetForm();
        }

        protected void gvBooks_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int bookId = 0;
            if (!int.TryParse(e.CommandArgument.ToString(), out bookId) || bookId <= 0) return;

            try
            {
                if (e.CommandName == "EditBook")
                {
                    DataRow dr = BookListService.GetBookById(bookId);
                    if (dr != null)
                    {
                        hfBookId.Value = bookId.ToString();
                        txtAcademicYear.Text = dr["AcademicYear"].ToString();
                        string cls = dr["ClassName"].ToString();
                        if (ddlClass.Items.FindByValue(cls) != null)
                        {
                            ddlClass.SelectedValue = cls;
                        }
                        txtSubjectName.Text = dr["SubjectName"].ToString();
                        txtBookName.Text = dr["BookName"].ToString();
                        txtPublisherName.Text = dr["PublisherName"].ToString();

                        litFormHeading.Text = "Edit Book Record";
                        btnSaveBook.Text = "Update Book";
                        btnCancelEdit.Visible = true;
                        lblEditBadge.Visible = true;
                    }
                }
                else if (e.CommandName == "ToggleStatus")
                {
                    if (BookListService.ToggleBookStatus(bookId))
                    {
                        ShowAlert("success", "Book visibility status updated.");
                        LoadBooksGrid();
                    }
                }
                else if (e.CommandName == "DeleteBook")
                {
                    if (BookListService.DeleteBook(bookId))
                    {
                        ShowAlert("success", "Book record deleted successfully.");
                        if (hfBookId.Value == bookId.ToString())
                        {
                            ResetForm();
                        }
                        BindYearFilter();
                        LoadBooksGrid();
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert("danger", "Operation failed: " + Server.HtmlEncode(ex.Message));
            }
        }

        private void ResetForm()
        {
            hfBookId.Value = "0";
            txtAcademicYear.Text = SiteSettingsService.GetAcademicSession();
            if (ddlClass.Items.Count > 0) ddlClass.SelectedIndex = 0;
            txtSubjectName.Text = string.Empty;
            txtBookName.Text = string.Empty;
            txtPublisherName.Text = string.Empty;

            litFormHeading.Text = "Add New Book Record";
            btnSaveBook.Text = "Save Book";
            btnCancelEdit.Visible = false;
            lblEditBadge.Visible = false;
        }

        private void ShowAlert(string type, string message)
        {
            pnlAlert.Visible = true;
            pnlAlert.CssClass = string.Format("alert alert-{0} alert-dismissible fade show mb-4", type);
            litAlert.Text = message;
        }
    }
}
