<%@ Page Title="Manage Book List" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageBooks.aspx.cs" Inherits="Chetancbsewebsite.Admin.ManageBooks" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
    <style>
        .books-admin-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            box-shadow: 0 6px 20px rgba(29, 53, 87, 0.05);
            overflow: hidden;
        }
        .books-admin-card-header {
            background: #EEF3F9;
            border-left: 4px solid #E76F51;
            border-bottom: 1px solid #e2e8f0;
            padding: clamp(12px, 2vw, 18px) clamp(16px, 2.5vw, 24px);
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
        }
        .books-admin-card-header h5 {
            color: #1D3557;
            font-size: clamp(1rem, 1.5vw, 1.2rem);
            font-weight: 700;
            margin: 0;
        }
        .books-table thead th {
            background: #f8fafc;
            color: #2B4C7E;
            font-size: 0.78rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.04em;
            border-bottom: 2px solid #e2e8f0;
            white-space: nowrap;
        }
        .books-table tbody tr:hover {
            background-color: #FFF4ED;
        }
        .status-toggle-btn {
            border-radius: 50px;
            font-size: 0.76rem;
            font-weight: 700;
            padding: 4px 12px;
            border: none;
            transition: transform 0.2s ease, opacity 0.2s ease;
        }
        .status-toggle-btn:hover {
            transform: translateY(-1px);
            opacity: 0.92;
        }
        .status-enabled {
            background: #dcfce7;
            color: #166534;
        }
        .status-disabled {
            background: #f1f5f9;
            color: #64748b;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-4">
        <div>
            <h4 class="fw-bold text-primary mb-1"><i class="bi bi-book me-2"></i>Class-wise Book List Management</h4>
            <p class="text-muted small mb-0">Add, edit, enable/disable, or delete prescribed textbooks by academic year and class (Nursery to XII).</p>
        </div>
        <a href="~/Academics/BooksList.aspx" target="_blank" runat="server" class="btn btn-outline-primary btn-sm">
            <i class="bi bi-box-arrow-up-right me-1"></i>Preview Public Book List
        </a>
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" role="alert">
        <asp:Literal ID="litAlert" runat="server" />
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </asp:Panel>

    <!-- Add / Edit Book Form Card (Exact 5-field order) -->
    <div class="books-admin-card mb-4">
        <div class="books-admin-card-header">
            <h5>
                <i class="bi bi-journal-plus text-warning me-2"></i>
                <asp:Literal ID="litFormHeading" runat="server" Text="Add New Book Record" />
            </h5>
            <asp:Label ID="lblEditBadge" runat="server" Visible="false" CssClass="badge bg-warning text-dark">Editing Mode</asp:Label>
        </div>
        <div class="p-3 p-md-4">
            <asp:HiddenField ID="hfBookId" runat="server" Value="0" />
            <div class="row g-3">
                <!-- 1. Academic Year -->
                <div class="col-md-6 col-lg-2">
                    <label for="<%= txtAcademicYear.ClientID %>" class="form-label small fw-bold text-dark">
                        1. Academic Year <span class="text-danger">*</span>
                    </label>
                    <asp:TextBox ID="txtAcademicYear" runat="server" CssClass="form-control" MaxLength="20" placeholder="e.g. 2027-28" />
                    <asp:RequiredFieldValidator ID="rfvYear" runat="server" ControlToValidate="txtAcademicYear"
                        ErrorMessage="Required" CssClass="text-danger small" Display="Dynamic" ValidationGroup="BookForm" />
                </div>

                <!-- 2. Class (Nursery to XII) -->
                <div class="col-md-6 col-lg-2">
                    <label for="<%= ddlClass.ClientID %>" class="form-label small fw-bold text-dark">
                        2. Class <span class="text-danger">*</span>
                    </label>
                    <asp:DropDownList ID="ddlClass" runat="server" CssClass="form-select" />
                </div>

                <!-- 3. Subject Name -->
                <div class="col-md-6 col-lg-2">
                    <label for="<%= txtSubjectName.ClientID %>" class="form-label small fw-bold text-dark">
                        3. Subject Name <span class="text-danger">*</span>
                    </label>
                    <asp:TextBox ID="txtSubjectName" runat="server" CssClass="form-control" MaxLength="100" placeholder="e.g. English" />
                    <asp:RequiredFieldValidator ID="rfvSubject" runat="server" ControlToValidate="txtSubjectName"
                        ErrorMessage="Required" CssClass="text-danger small" Display="Dynamic" ValidationGroup="BookForm" />
                </div>

                <!-- 4. Book Name -->
                <div class="col-md-6 col-lg-3">
                    <label for="<%= txtBookName.ClientID %>" class="form-label small fw-bold text-dark">
                        4. Book Name <span class="text-danger">*</span>
                    </label>
                    <asp:TextBox ID="txtBookName" runat="server" CssClass="form-control" MaxLength="200" placeholder="e.g. Amber - Course Book 1" />
                    <asp:RequiredFieldValidator ID="rfvBook" runat="server" ControlToValidate="txtBookName"
                        ErrorMessage="Required" CssClass="text-danger small" Display="Dynamic" ValidationGroup="BookForm" />
                </div>

                <!-- 5. Publisher Name -->
                <div class="col-md-12 col-lg-3">
                    <label for="<%= txtPublisherName.ClientID %>" class="form-label small fw-bold text-dark">
                        5. Publisher Name <span class="text-danger">*</span>
                    </label>
                    <asp:TextBox ID="txtPublisherName" runat="server" CssClass="form-control" MaxLength="150" placeholder="e.g. Indiannica" />
                    <asp:RequiredFieldValidator ID="rfvPublisher" runat="server" ControlToValidate="txtPublisherName"
                        ErrorMessage="Required" CssClass="text-danger small" Display="Dynamic" ValidationGroup="BookForm" />
                </div>
            </div>

            <div class="d-flex flex-wrap gap-2 mt-3 pt-2 border-top">
                <asp:Button ID="btnSaveBook" runat="server" Text="Save Book" CssClass="btn btn-warning px-4" OnClick="btnSaveBook_Click" ValidationGroup="BookForm" />
                <asp:Button ID="btnCancelEdit" runat="server" Text="Cancel" CssClass="btn btn-outline-secondary px-4" OnClick="btnCancelEdit_Click" Visible="false" CausesValidation="false" />
            </div>
        </div>
    </div>

    <!-- Book Inventory Table Card -->
    <div class="books-admin-card">
        <div class="books-admin-card-header">
            <div class="d-flex align-items-center gap-2">
                <h5><i class="bi bi-table me-2"></i>Book List Inventory</h5>
                <asp:Label ID="lblTotalCount" runat="server" CssClass="badge bg-primary text-white">0 Records</asp:Label>
            </div>
            <div class="d-flex flex-wrap align-items-center gap-2">
                <asp:DropDownList ID="ddlFilterYear" runat="server" CssClass="form-select form-select-sm" AutoPostBack="true" OnSelectedIndexChanged="ddlFilter_SelectedIndexChanged" Style="width: auto; min-width: 140px;" />
                <asp:DropDownList ID="ddlFilterClass" runat="server" CssClass="form-select form-select-sm" AutoPostBack="true" OnSelectedIndexChanged="ddlFilter_SelectedIndexChanged" Style="width: auto; min-width: 135px;" />
            </div>
        </div>
        <div class="table-responsive">
            <asp:GridView ID="gvBooks" runat="server" AutoGenerateColumns="false" CssClass="table books-table align-middle mb-0" GridLines="None" OnRowCommand="gvBooks_RowCommand" DataKeyNames="BookId">
                <Columns>
                    <asp:BoundField DataField="AcademicYear" HeaderText="Academic Year" HeaderStyle-CssClass="px-3" ItemStyle-CssClass="px-3 fw-semibold text-nowrap" />
                    <asp:BoundField DataField="ClassName" HeaderText="Class" HeaderStyle-CssClass="px-3" ItemStyle-CssClass="px-3 fw-bold text-primary text-nowrap" />
                    <asp:BoundField DataField="SubjectName" HeaderText="Subject Name" HeaderStyle-CssClass="px-3" ItemStyle-CssClass="px-3" />
                    <asp:BoundField DataField="BookName" HeaderText="Book Name" HeaderStyle-CssClass="px-3" ItemStyle-CssClass="px-3 fw-semibold text-dark" />
                    <asp:BoundField DataField="PublisherName" HeaderText="Publisher Name" HeaderStyle-CssClass="px-3" ItemStyle-CssClass="px-3 text-secondary" />

                    <asp:TemplateField HeaderText="Status" HeaderStyle-CssClass="px-3 text-center" ItemStyle-CssClass="px-3 text-center">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnToggleStatus" runat="server" CommandName="ToggleStatus" CommandArgument='<%# Eval("BookId") %>' CausesValidation="false"
                                CssClass='<%# Convert.ToBoolean(Eval("IsActive")) ? "status-toggle-btn status-enabled text-decoration-none" : "status-toggle-btn status-disabled text-decoration-none" %>'
                                ToolTip="Click to Enable/Disable this record">
                                <i class='<%# Convert.ToBoolean(Eval("IsActive")) ? "bi bi-check-circle-fill me-1" : "bi bi-slash-circle me-1" %>'></i>
                                <%# Convert.ToBoolean(Eval("IsActive")) ? "Enabled" : "Disabled" %>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Actions" HeaderStyle-CssClass="px-3 text-end" ItemStyle-CssClass="px-3 text-end text-nowrap">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditBook" CommandArgument='<%# Eval("BookId") %>' CausesValidation="false"
                                CssClass="btn btn-sm btn-outline-primary me-1" ToolTip="Edit">
                                <i class="bi bi-pencil-square"></i> Edit
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteBook" CommandArgument='<%# Eval("BookId") %>' CausesValidation="false"
                                OnClientClick="return confirm('Are you sure you want to delete this book record?');"
                                CssClass="btn btn-sm btn-outline-danger" ToolTip="Delete">
                                <i class="bi bi-trash"></i> Delete
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="text-center p-5 text-muted">
                        <i class="bi bi-book fs-1 d-block mb-2 opacity-50"></i>
                        No book records found for the selected filter.
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
