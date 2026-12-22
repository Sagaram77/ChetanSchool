<%@ Page Title="Manage Subject Staff" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageSubjectStaff.aspx.cs" Inherits="Chetancbsewebsite.Admin.ManageSubjectStaff" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
    <style>
        .staff-admin-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            box-shadow: 0 6px 20px rgba(29, 53, 87, 0.05);
            overflow: hidden;
        }
        .staff-admin-card-header {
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
        .staff-admin-card-header h5 {
            color: #1D3557;
            font-size: clamp(1rem, 1.5vw, 1.2rem);
            font-weight: 700;
            margin: 0;
        }
        .staff-map-table thead th {
            background: #f8fafc;
            color: #2B4C7E;
            font-size: 0.78rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.04em;
            border-bottom: 2px solid #e2e8f0;
            white-space: nowrap;
        }
        .staff-map-table tbody tr:hover {
            background-color: #FFF4ED;
        }
        .category-pill {
            display: inline-block;
            background: #EEF3F9;
            color: #1D3557;
            font-weight: 700;
            font-size: 0.76rem;
            padding: 3px 10px;
            border-radius: 6px;
            white-space: nowrap;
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
        .rollover-bar {
            background: #f8fafc;
            border-bottom: 1px solid #e2e8f0;
            padding: 12px clamp(16px, 2.5vw, 24px);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-4">
        <div>
            <h4 class="fw-bold text-primary mb-1"><i class="bi bi-diagram-3 me-2"></i>Subject-wise Staff Mapping</h4>
            <p class="text-muted small mb-0">Map existing Faculty &amp; Staff Directory members to subjects and academic years without duplicating profiles.</p>
        </div>
        <div class="d-flex flex-wrap gap-2">
            <a href="~/Admin/ManageStaff.aspx" runat="server" class="btn btn-outline-secondary btn-sm">
                <i class="bi bi-person-plus me-1"></i>Master Staff Directory
            </a>
            <a href="~/Academics/SubjectStaffList.aspx" target="_blank" runat="server" class="btn btn-outline-primary btn-sm">
                <i class="bi bi-box-arrow-up-right me-1"></i>Preview Public Staff List
            </a>
        </div>
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" role="alert">
        <asp:Literal ID="litAlert" runat="server" />
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </asp:Panel>

    <!-- Streamlined Assignment Card -->
    <div class="staff-admin-card mb-4">
        <div class="staff-admin-card-header">
            <h5>
                <i class="bi bi-person-check text-warning me-2"></i>
                <asp:Literal ID="litFormHeading" runat="server" Text="Assign Staff to Subject &amp; Academic Year" />
            </h5>
            <asp:Label ID="lblEditBadge" runat="server" Visible="false" CssClass="badge bg-warning text-dark">Editing Mapping</asp:Label>
        </div>
        <div class="p-3 p-md-4">
            <asp:HiddenField ID="hfMappingId" runat="server" Value="0" />
            <div class="row g-3">
                <!-- 1. Academic Year -->
                <div class="col-sm-6 col-lg-2">
                    <label for="<%= txtAcademicYear.ClientID %>" class="form-label small fw-bold text-dark">
                        1. Academic Year <span class="text-danger">*</span>
                    </label>
                    <asp:TextBox ID="txtAcademicYear" runat="server" CssClass="form-control" MaxLength="20" placeholder="e.g. 2025-26" />
                    <asp:RequiredFieldValidator ID="rfvYear" runat="server" ControlToValidate="txtAcademicYear"
                        ErrorMessage="Required" CssClass="text-danger small" Display="Dynamic" ValidationGroup="StaffMapForm" />
                </div>

                <!-- 2. Subject / Role Category -->
                <div class="col-sm-6 col-lg-3">
                    <label for="<%= ddlCategory.ClientID %>" class="form-label small fw-bold text-dark">
                        2. Subject / Role Category <span class="text-danger">*</span>
                    </label>
                    <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select" />
                </div>

                <!-- 3. Staff Member (Master Directory) -->
                <div class="col-md-6 col-lg-4">
                    <label for="<%= ddlStaffMember.ClientID %>" class="form-label small fw-bold text-dark">
                        3. Staff Member (Master Directory) <span class="text-danger">*</span>
                    </label>
                    <asp:DropDownList ID="ddlStaffMember" runat="server" CssClass="form-select" />
                    <asp:RequiredFieldValidator ID="rfvStaff" runat="server" ControlToValidate="ddlStaffMember" InitialValue=""
                        ErrorMessage="Select a staff member" CssClass="text-danger small" Display="Dynamic" ValidationGroup="StaffMapForm" />
                </div>

                <!-- 4. Display Order -->
                <div class="col-md-6 col-lg-3">
                    <label for="<%= txtDisplayOrder.ClientID %>" class="form-label small fw-bold text-dark">
                        4. Display Order (Sl.No)
                    </label>
                    <asp:TextBox ID="txtDisplayOrder" runat="server" CssClass="form-control" TextMode="Number" Text="1" />
                </div>

                <!-- 5. Teaching Subject (Optional) -->
                <div class="col-md-6">
                    <label for="<%= txtTeachingSubject.ClientID %>" class="form-label small fw-bold text-dark">
                        5. Teaching Subject <span class="text-muted fw-normal">(Optional &mdash; e.g., Biology for Principal)</span>
                    </label>
                    <asp:TextBox ID="txtTeachingSubject" runat="server" CssClass="form-control" MaxLength="100" placeholder="Leave blank unless needed (e.g. Leadership)" />
                </div>

                <!-- 6. Wing / Class Note (Optional) -->
                <div class="col-md-6">
                    <label for="<%= txtWingOrClass.ClientID %>" class="form-label small fw-bold text-dark">
                        6. Wing / Class Note <span class="text-muted fw-normal">(Optional &mdash; hidden on public page if blank)</span>
                    </label>
                    <asp:TextBox ID="txtWingOrClass" runat="server" CssClass="form-control" MaxLength="100" placeholder="e.g. Primary Wing, Classes IX-X" />
                </div>
            </div>

            <div class="d-flex flex-wrap gap-2 mt-3 pt-3 border-top">
                <asp:Button ID="btnSaveMapping" runat="server" Text="Save Assignment" CssClass="btn btn-warning px-4" OnClick="btnSaveMapping_Click" ValidationGroup="StaffMapForm" />
                <asp:Button ID="btnCancelEdit" runat="server" Text="Cancel" CssClass="btn btn-outline-secondary px-4" OnClick="btnCancelEdit_Click" Visible="false" CausesValidation="false" />
            </div>
        </div>
    </div>

    <!-- Staff Mapping Inventory Card -->
    <div class="staff-admin-card">
        <div class="staff-admin-card-header">
            <div class="d-flex align-items-center gap-2">
                <h5><i class="bi bi-table me-2"></i>Academic Year Staff Mappings</h5>
                <asp:Label ID="lblTotalCount" runat="server" CssClass="badge bg-primary text-white">0 Mappings</asp:Label>
            </div>
            <div class="d-flex flex-wrap align-items-center gap-2">
                <asp:DropDownList ID="ddlFilterYear" runat="server" CssClass="form-select form-select-sm" AutoPostBack="true" OnSelectedIndexChanged="ddlFilter_SelectedIndexChanged" Style="width: auto; min-width: 145px;" />
                <asp:DropDownList ID="ddlFilterCategory" runat="server" CssClass="form-select form-select-sm" AutoPostBack="true" OnSelectedIndexChanged="ddlFilter_SelectedIndexChanged" Style="width: auto; min-width: 185px;" />
            </div>
        </div>

        <!-- Year Rollover Utility -->
        <div class="rollover-bar d-flex flex-wrap align-items-center justify-content-between gap-2">
            <div class="small text-secondary fw-semibold">
                <i class="bi bi-copy text-warning me-1"></i>
                Quick Rollover: Copy active assignments from a previous year into a new academic session
            </div>
            <div class="d-flex flex-wrap align-items-center gap-2">
                <asp:DropDownList ID="ddlCopySourceYear" runat="server" CssClass="form-select form-select-sm" Style="width: auto; min-width: 120px;" />
                <span class="small text-muted fw-bold">&rarr;</span>
                <asp:TextBox ID="txtCopyTargetYear" runat="server" CssClass="form-control form-control-sm" MaxLength="20" placeholder="Target Year (e.g. 2026-27)" Style="width: 165px;" />
                <asp:Button ID="btnCopyYear" runat="server" Text="Copy Assignments" CssClass="btn btn-sm btn-outline-primary fw-semibold" OnClick="btnCopyYear_Click" CausesValidation="false"
                    OnClientClick="return confirm('Copy all active staff mappings from the selected source year to the target year? Existing target-year mappings will be preserved.');" />
            </div>
        </div>

        <div class="table-responsive">
            <asp:GridView ID="gvMappings" runat="server" AutoGenerateColumns="false" CssClass="table staff-map-table align-middle mb-0" GridLines="None" OnRowCommand="gvMappings_RowCommand" DataKeyNames="MappingId">
                <Columns>
                    <asp:BoundField DataField="AcademicYear" HeaderText="Year" HeaderStyle-CssClass="px-3" ItemStyle-CssClass="px-3 fw-semibold text-nowrap" />

                    <asp:TemplateField HeaderText="Subject / Role" HeaderStyle-CssClass="px-3" ItemStyle-CssClass="px-3">
                        <ItemTemplate>
                            <span class="category-pill"><%# Server.HtmlEncode(Eval("SubjectCategory").ToString()) %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="DisplayOrder" HeaderText="Order" HeaderStyle-CssClass="px-2 text-center" ItemStyle-CssClass="px-2 text-center text-muted fw-semibold" />

                    <asp:TemplateField HeaderText="Faculty / Staff (Master)" HeaderStyle-CssClass="px-3" ItemStyle-CssClass="px-3">
                        <ItemTemplate>
                            <div class="fw-bold text-dark"><%# Server.HtmlEncode(Eval("FullName").ToString()) %></div>
                            <div class="small text-secondary">
                                <%# Server.HtmlEncode(Eval("Designation").ToString()) %>
                                <%# !string.IsNullOrWhiteSpace(Convert.ToString(Eval("Qualifications"))) ? " &bull; " + Server.HtmlEncode(Eval("Qualifications").ToString()) : "" %>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Subject / Wing Note" HeaderStyle-CssClass="px-3" ItemStyle-CssClass="px-3 small text-secondary">
                        <ItemTemplate>
                            <%# FormatOptionalNotes(Eval("TeachingSubject"), Eval("WingOrClass")) %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Status" HeaderStyle-CssClass="px-3 text-center" ItemStyle-CssClass="px-3 text-center">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnToggleStatus" runat="server" CommandName="ToggleStatus" CommandArgument='<%# Eval("MappingId") %>' CausesValidation="false"
                                CssClass='<%# Convert.ToBoolean(Eval("IsActive")) ? "status-toggle-btn status-enabled text-decoration-none" : "status-toggle-btn status-disabled text-decoration-none" %>'
                                ToolTip="Click to Enable/Disable this mapping">
                                <i class='<%# Convert.ToBoolean(Eval("IsActive")) ? "bi bi-check-circle-fill me-1" : "bi bi-slash-circle me-1" %>'></i>
                                <%# Convert.ToBoolean(Eval("IsActive")) ? "Active" : "Inactive" %>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Actions" HeaderStyle-CssClass="px-3 text-end" ItemStyle-CssClass="px-3 text-end text-nowrap">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditMapping" CommandArgument='<%# Eval("MappingId") %>' CausesValidation="false"
                                CssClass="btn btn-sm btn-outline-primary me-1" ToolTip="Edit Mapping">
                                <i class="bi bi-pencil-square"></i> Edit
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteMapping" CommandArgument='<%# Eval("MappingId") %>' CausesValidation="false"
                                OnClientClick="return confirm('Remove this staff mapping for this academic year? (Master Staff Directory record will NOT be deleted.)');"
                                CssClass="btn btn-sm btn-outline-danger" ToolTip="Remove Mapping">
                                <i class="bi bi-trash"></i> Remove
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="text-center p-5 text-muted">
                        <i class="bi bi-people fs-1 d-block mb-2 opacity-50"></i>
                        No staff mappings found for the selected filter.
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
