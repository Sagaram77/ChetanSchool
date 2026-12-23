<%@ Page Title="Manage School Strength" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageSchoolStrength.aspx.cs" Inherits="Chetancbsewebsite.Admin.ManageSchoolStrength" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
    <style>
        .strength-admin-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            box-shadow: 0 6px 20px rgba(29, 53, 87, 0.05);
            overflow: hidden;
        }
        .strength-admin-card-header {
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
        .strength-admin-card-header h5 {
            color: #1D3557;
            font-size: clamp(1rem, 1.5vw, 1.2rem);
            font-weight: 700;
            margin: 0;
        }
        .strength-table thead th {
            background: #f8fafc;
            color: #2B4C7E;
            font-size: 0.78rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.04em;
            border-bottom: 2px solid #e2e8f0;
            white-space: nowrap;
        }
        .strength-table tbody tr:hover {
            background-color: #FFF4ED;
        }
        .strength-table tfoot td {
            background: #EEF3F9;
            color: #1D3557;
            font-weight: 800;
            border-top: 2px solid #cbd5e1;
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
        .total-preview-box {
            background: #EEF3F9;
            color: #1D3557;
            font-weight: 800;
            border: 1px solid #cbd5e1;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-4">
        <div>
            <h4 class="fw-bold text-primary mb-1"><i class="bi bi-bar-chart-steps me-2"></i>Academic Year-wise School Strength</h4>
            <p class="text-muted small mb-0">Enter Boys &amp; Girls counts per class-section. Row totals and overall School Strength are calculated automatically.</p>
        </div>
        <a href="~/Admissions/SchoolStrength.aspx" target="_blank" runat="server" class="btn btn-outline-primary btn-sm">
            <i class="bi bi-box-arrow-up-right me-1"></i>Preview Public School Strength
        </a>
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" role="alert">
        <asp:Literal ID="litAlert" runat="server" />
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </asp:Panel>

    <!-- Add / Edit Strength Record Card -->
    <div class="strength-admin-card mb-4">
        <div class="strength-admin-card-header">
            <h5>
                <i class="bi bi-plus-square text-warning me-2"></i>
                <asp:Literal ID="litFormHeading" runat="server" Text="Add Class-Section Strength" />
            </h5>
            <asp:Label ID="lblEditBadge" runat="server" Visible="false" CssClass="badge bg-warning text-dark">Editing Record</asp:Label>
        </div>
        <div class="p-3 p-md-4">
            <asp:HiddenField ID="hfStrengthId" runat="server" Value="0" />
            <div class="row g-3">
                <div class="col-sm-6 col-lg-2">
                    <label for="<%= txtAcademicYear.ClientID %>" class="form-label small fw-bold text-dark">
                        Academic Year <span class="text-danger">*</span>
                    </label>
                    <asp:TextBox ID="txtAcademicYear" runat="server" CssClass="form-control" MaxLength="20" placeholder="e.g. 2026-27" />
                    <asp:RequiredFieldValidator ID="rfvYear" runat="server" ControlToValidate="txtAcademicYear"
                        ErrorMessage="Required" CssClass="text-danger small" Display="Dynamic" ValidationGroup="StrengthForm" />
                </div>

                <div class="col-sm-6 col-lg-3">
                    <label for="<%= ddlClass.ClientID %>" class="form-label small fw-bold text-dark">
                        Class <span class="text-danger">*</span>
                    </label>
                    <asp:DropDownList ID="ddlClass" runat="server" CssClass="form-select" />
                </div>

                <div class="col-sm-4 col-lg-2">
                    <label for="<%= txtSection.ClientID %>" class="form-label small fw-bold text-dark">
                        Section <span class="text-muted fw-normal">(e.g. A, B)</span>
                    </label>
                    <asp:TextBox ID="txtSection" runat="server" CssClass="form-control text-uppercase" MaxLength="10" placeholder="e.g. A" />
                </div>

                <div class="col-sm-4 col-lg-2">
                    <label for="<%= txtBoys.ClientID %>" class="form-label small fw-bold text-dark">
                        Boys <span class="text-danger">*</span>
                    </label>
                    <asp:TextBox ID="txtBoys" runat="server" CssClass="form-control" TextMode="Number" min="0" Text="0" />
                    <asp:RequiredFieldValidator ID="rfvBoys" runat="server" ControlToValidate="txtBoys"
                        ErrorMessage="Required" CssClass="text-danger small" Display="Dynamic" ValidationGroup="StrengthForm" />
                    <asp:RangeValidator ID="rvBoys" runat="server" ControlToValidate="txtBoys" MinimumValue="0" MaximumValue="10000" Type="Integer"
                        ErrorMessage="Must be 0 or more" CssClass="text-danger small" Display="Dynamic" ValidationGroup="StrengthForm" />
                </div>

                <div class="col-sm-4 col-lg-2">
                    <label for="<%= txtGirls.ClientID %>" class="form-label small fw-bold text-dark">
                        Girls <span class="text-danger">*</span>
                    </label>
                    <asp:TextBox ID="txtGirls" runat="server" CssClass="form-control" TextMode="Number" min="0" Text="0" />
                    <asp:RequiredFieldValidator ID="rfvGirls" runat="server" ControlToValidate="txtGirls"
                        ErrorMessage="Required" CssClass="text-danger small" Display="Dynamic" ValidationGroup="StrengthForm" />
                    <asp:RangeValidator ID="rvGirls" runat="server" ControlToValidate="txtGirls" MinimumValue="0" MaximumValue="10000" Type="Integer"
                        ErrorMessage="Must be 0 or more" CssClass="text-danger small" Display="Dynamic" ValidationGroup="StrengthForm" />
                </div>

                <div class="col-sm-12 col-lg-1">
                    <label class="form-label small fw-bold text-dark">Total</label>
                    <input type="text" id="txtTotalPreview" class="form-control total-preview-box text-center" value="0" readonly="readonly" aria-label="Auto-calculated total" />
                </div>
            </div>

            <div class="d-flex flex-wrap gap-2 mt-3 pt-3 border-top">
                <asp:Button ID="btnSaveStrength" runat="server" Text="Save Strength" CssClass="btn btn-warning px-4" OnClick="btnSaveStrength_Click" ValidationGroup="StrengthForm" />
                <asp:Button ID="btnCancelEdit" runat="server" Text="Cancel" CssClass="btn btn-outline-secondary px-4" OnClick="btnCancelEdit_Click" Visible="false" CausesValidation="false" />
            </div>
        </div>
    </div>

    <!-- Strength Inventory Table Card -->
    <div class="strength-admin-card">
        <div class="strength-admin-card-header">
            <div class="d-flex align-items-center gap-2">
                <h5><i class="bi bi-table me-2"></i>Class-Section Strength Records</h5>
                <asp:Label ID="lblTotalCount" runat="server" CssClass="badge bg-primary text-white">0 Records</asp:Label>
            </div>
            <div class="d-flex flex-wrap align-items-center gap-2">
                <asp:DropDownList ID="ddlFilterYear" runat="server" CssClass="form-select form-select-sm" AutoPostBack="true" OnSelectedIndexChanged="ddlFilter_SelectedIndexChanged" Style="width: auto; min-width: 145px;" />
                <asp:DropDownList ID="ddlFilterClass" runat="server" CssClass="form-select form-select-sm" AutoPostBack="true" OnSelectedIndexChanged="ddlFilter_SelectedIndexChanged" Style="width: auto; min-width: 135px;" />
            </div>
        </div>

        <!-- Copy Structure Utility -->
        <div class="rollover-bar d-flex flex-wrap align-items-center justify-content-between gap-2">
            <div class="small text-secondary fw-semibold">
                <i class="bi bi-copy text-warning me-1"></i>
                Quick Setup: Copy class-section structure (with 0 counts) from an existing year into a new session
            </div>
            <div class="d-flex flex-wrap align-items-center gap-2">
                <asp:DropDownList ID="ddlCopySourceYear" runat="server" CssClass="form-select form-select-sm" Style="width: auto; min-width: 120px;" />
                <span class="small text-muted fw-bold">&rarr;</span>
                <asp:TextBox ID="txtCopyTargetYear" runat="server" CssClass="form-control form-control-sm" MaxLength="20" placeholder="Target Year (e.g. 2027-28)" Style="width: 165px;" />
                <asp:Button ID="btnCopyStructure" runat="server" Text="Copy Structure" CssClass="btn btn-sm btn-outline-primary fw-semibold" OnClick="btnCopyStructure_Click" CausesValidation="false"
                    OnClientClick="return confirm('Copy active class-section rows (with 0 Boys and 0 Girls) into the target year?');" />
            </div>
        </div>

        <div class="table-responsive">
            <asp:GridView ID="gvStrength" runat="server" AutoGenerateColumns="false" CssClass="table strength-table align-middle mb-0" GridLines="None"
                ShowFooter="true" OnRowCommand="gvStrength_RowCommand" DataKeyNames="StrengthId">
                <Columns>
                    <asp:TemplateField HeaderText="Sl No" HeaderStyle-CssClass="px-3 text-center" ItemStyle-CssClass="px-3 text-center text-muted fw-semibold">
                        <ItemTemplate><%# Container.DataItemIndex + 1 %></ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="AcademicYear" HeaderText="Academic Year" HeaderStyle-CssClass="px-3" ItemStyle-CssClass="px-3 fw-semibold text-nowrap" />

                    <asp:TemplateField HeaderText="Class &amp; Section" HeaderStyle-CssClass="px-3" ItemStyle-CssClass="px-3 fw-bold text-primary text-nowrap">
                        <ItemTemplate>
                            <%# Server.HtmlEncode(Chetancbsewebsite.BLL.SchoolStrengthService.FormatClassSection(Convert.ToString(Eval("ClassName")), Convert.ToString(Eval("SectionName")))) %>
                        </ItemTemplate>
                        <FooterTemplate>Enabled Totals (Filtered)</FooterTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="BoysCount" HeaderText="Boys" HeaderStyle-CssClass="px-3 text-center" ItemStyle-CssClass="px-3 text-center fw-semibold" FooterStyle-CssClass="px-3 text-center" />
                    <asp:BoundField DataField="GirlsCount" HeaderText="Girls" HeaderStyle-CssClass="px-3 text-center" ItemStyle-CssClass="px-3 text-center fw-semibold" FooterStyle-CssClass="px-3 text-center" />
                    <asp:BoundField DataField="TotalCount" HeaderText="Total" HeaderStyle-CssClass="px-3 text-center" ItemStyle-CssClass="px-3 text-center fw-bold text-dark" FooterStyle-CssClass="px-3 text-center" />

                    <asp:TemplateField HeaderText="Status" HeaderStyle-CssClass="px-3 text-center" ItemStyle-CssClass="px-3 text-center">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnToggleStatus" runat="server" CommandName="ToggleStatus" CommandArgument='<%# Eval("StrengthId") %>' CausesValidation="false"
                                CssClass='<%# Convert.ToBoolean(Eval("IsActive")) ? "status-toggle-btn status-enabled text-decoration-none" : "status-toggle-btn status-disabled text-decoration-none" %>'
                                ToolTip="Click to Enable/Disable">
                                <i class='<%# Convert.ToBoolean(Eval("IsActive")) ? "bi bi-check-circle-fill me-1" : "bi bi-slash-circle me-1" %>'></i>
                                <%# Convert.ToBoolean(Eval("IsActive")) ? "Enabled" : "Disabled" %>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Actions" HeaderStyle-CssClass="px-3 text-end" ItemStyle-CssClass="px-3 text-end text-nowrap">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditStrength" CommandArgument='<%# Eval("StrengthId") %>' CausesValidation="false"
                                CssClass="btn btn-sm btn-outline-primary me-1">
                                <i class="bi bi-pencil-square"></i> Edit
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteStrength" CommandArgument='<%# Eval("StrengthId") %>' CausesValidation="false"
                                OnClientClick="return confirm('Delete this class-section strength record?');"
                                CssClass="btn btn-sm btn-outline-danger">
                                <i class="bi bi-trash"></i> Delete
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="text-center p-5 text-muted">
                        <i class="bi bi-bar-chart-steps fs-1 d-block mb-2 opacity-50"></i>
                        No School Strength records found. Use the form above to enter class-section Boys &amp; Girls counts.
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>

    <script>
        (function () {
            var boysEl = document.getElementById('<%= txtBoys.ClientID %>');
            var girlsEl = document.getElementById('<%= txtGirls.ClientID %>');
            var totalEl = document.getElementById('txtTotalPreview');

            function updateTotal() {
                if (!boysEl || !girlsEl || !totalEl) return;
                var b = Math.max(0, parseInt(boysEl.value, 10) || 0);
                var g = Math.max(0, parseInt(girlsEl.value, 10) || 0);
                totalEl.value = b + g;
            }

            if (boysEl) boysEl.addEventListener('input', updateTotal);
            if (girlsEl) girlsEl.addEventListener('input', updateTotal);
            updateTotal();
        })();
    </script>
</asp:Content>
