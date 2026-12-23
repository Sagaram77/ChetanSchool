<%@ Page Title="School Strength" Language="C#" MasterPageFile="~/MasterPages/Site.Master" AutoEventWireup="true" CodeBehind="SchoolStrength.aspx.cs" Inherits="Chetancbsewebsite.Admissions.SchoolStrength" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .strength-toolbar {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: clamp(14px, 2vw, 22px);
            box-shadow: 0 6px 20px rgba(29, 53, 87, 0.05);
        }

        .strength-year-pills {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 8px;
        }

        .strength-year-pill {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: clamp(6px, 1.2vw, 8px) clamp(14px, 2vw, 20px);
            border-radius: 50px;
            font-size: clamp(0.78rem, 1.1vw, 0.9rem);
            font-weight: 700;
            text-decoration: none;
            border: 1px solid #cbd5e1;
            background: #f8fafc;
            color: #1D3557;
            transition: all 0.2s ease;
            white-space: nowrap;
        }

        .strength-year-pill:hover {
            background: #FFF4ED;
            border-color: #E76F51;
            color: #1D3557;
        }

        .strength-year-pill.active {
            background: #E76F51;
            border-color: #E76F51;
            color: #ffffff;
            box-shadow: 0 4px 12px rgba(231, 111, 81, 0.3);
        }

        .strength-kpi-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: clamp(14px, 2vw, 20px);
            box-shadow: 0 6px 20px rgba(29, 53, 87, 0.05);
            height: 100%;
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .strength-kpi-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.35rem;
            flex-shrink: 0;
        }

        .kpi-boys { background: #EEF3F9; color: #1D3557; }
        .kpi-girls { background: #FFF4ED; color: #E76F51; }
        .kpi-total { background: #dcfce7; color: #166534; }

        .strength-kpi-value {
            font-size: clamp(1.35rem, 2.2vw, 1.85rem);
            font-weight: 800;
            color: #1D3557;
            line-height: 1.1;
        }

        .strength-kpi-label {
            font-size: clamp(0.75rem, 1vw, 0.84rem);
            font-weight: 700;
            color: #64748b;
            text-transform: uppercase;
            letter-spacing: 0.04em;
        }

        .strength-sheet-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            box-shadow: 0 6px 22px rgba(29, 53, 87, 0.05);
            overflow: hidden;
        }

        .strength-sheet-header {
            background: #EEF3F9;
            border-left: 4px solid #E76F51;
            border-bottom: 1px solid #e2e8f0;
            padding: clamp(12px, 1.8vw, 16px) clamp(14px, 2vw, 22px);
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
        }

        .strength-sheet-title {
            color: #1D3557;
            font-size: clamp(0.95rem, 1.4vw, 1.15rem);
            font-weight: 800;
            letter-spacing: 0.03em;
            margin: 0;
        }

        .strength-public-table {
            width: 100%;
            border-collapse: collapse;
            margin: 0;
        }

        .strength-public-table thead th {
            background: #2B4C7E;
            color: #ffffff;
            font-size: clamp(0.74rem, 1vw, 0.85rem);
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.04em;
            padding: 12px 14px;
            white-space: nowrap;
        }

        .strength-public-table tbody td {
            padding: 11px 14px;
            font-size: clamp(0.84rem, 1.05vw, 0.95rem);
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
        }

        .strength-public-table tbody tr:hover {
            background-color: #FFF4ED;
        }

        .strength-public-table tfoot td {
            background: #EEF3F9;
            color: #1D3557;
            font-size: clamp(0.88rem, 1.1vw, 1rem);
            font-weight: 800;
            padding: 13px 14px;
            border-top: 2px solid #2B4C7E;
        }

        @media (max-width: 575.98px) {
            .strength-public-table thead th,
            .strength-public-table tbody td,
            .strength-public-table tfoot td {
                padding: 9px 8px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Breadcrumb Banner -->
    <section class="bg-primary text-white py-4 mb-4">
        <div class="container">
            <h1 class="fw-bold mb-1">School Strength</h1>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb m-0 text-white-50 small">
                    <li class="breadcrumb-item"><a href="~/Default.aspx" runat="server" class="text-white text-decoration-none">Home</a></li>
                    <li class="breadcrumb-item text-white-50">Admissions</li>
                    <li class="breadcrumb-item active text-warning" aria-current="page">School Strength</li>
                </ol>
            </nav>
        </div>
    </section>

    <div class="container pb-5">
        <div class="row g-4 mb-4">
            <div class="col-lg-8">
                <span class="section-tag">Enrollment Overview</span>
                <h2 class="fw-bold text-primary mb-3">Class &amp; Section-wise Student Strength</h2>
                <p class="text-secondary mb-0">
                    Chetan Public School maintains transparent, academic year-wise student enrollment records across all classes and sections. Select an academic year below to view the class-wise distribution of boys, girls, and total student strength.
                </p>
            </div>

            <!-- In Admissions Sidebar (hidden on mobile via style.css) -->
            <div class="col-lg-4">
                <div class="card border-0 shadow-sm rounded-4">
                    <div class="card-header bg-white py-3 border-bottom">
                        <h6 class="fw-bold text-primary m-0"><i class="bi bi-journal-check me-2"></i> In Admissions</h6>
                    </div>
                    <div class="card-body p-3">
                        <div class="list-group list-group-flush">
                            <a href="~/Admissions/AdmissionProcedure.aspx" runat="server" class="list-group-item list-group-item-action">Admission Procedure</a>
                            <a href="~/Admissions/FeeStructure.aspx" runat="server" class="list-group-item list-group-item-action">Fee Structure</a>
                            <a href="~/Admissions/SchoolStrength.aspx" runat="server" class="list-group-item list-group-item-action active fw-bold">School Strength</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Academic Year Selector Toolbar -->
        <asp:Panel ID="pnlYearToolbar" runat="server" CssClass="strength-toolbar mb-4" Visible="false">
            <div class="d-flex flex-wrap justify-content-between align-items-center gap-3">
                <div>
                    <h4 class="fw-bold text-primary mb-0">
                        <i class="bi bi-bar-chart-steps text-warning me-2"></i>
                        School Strength &ndash; <asp:Literal ID="litSelectedYear" runat="server" />
                    </h4>
                </div>
                <div class="strength-year-pills">
                    <span class="small fw-bold text-muted me-1">Academic Year:</span>
                    <asp:Repeater ID="rptAcademicYears" runat="server">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnSelectYear" runat="server"
                                CommandName="SelectYear"
                                CommandArgument='<%# Eval("AcademicYear") %>'
                                OnCommand="btnSelectYear_Command"
                                CssClass='<%# Convert.ToBoolean(Eval("IsSelected")) ? "strength-year-pill active" : "strength-year-pill" %>'>
                                <%# Eval("AcademicYear") %>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </asp:Panel>

        <!-- Dynamic Strength Content -->
        <asp:Panel ID="pnlStrengthContent" runat="server" Visible="false">
            <!-- 3 Summary KPI Cards -->
            <div class="row g-3 mb-4">
                <div class="col-12 col-sm-4">
                    <div class="strength-kpi-card">
                        <div class="strength-kpi-icon kpi-boys"><i class="bi bi-gender-male"></i></div>
                        <div>
                            <div class="strength-kpi-label">Total Boys</div>
                            <div class="strength-kpi-value"><asp:Literal ID="litTotalBoys" runat="server" /></div>
                        </div>
                    </div>
                </div>
                <div class="col-12 col-sm-4">
                    <div class="strength-kpi-card">
                        <div class="strength-kpi-icon kpi-girls"><i class="bi bi-gender-female"></i></div>
                        <div>
                            <div class="strength-kpi-label">Total Girls</div>
                            <div class="strength-kpi-value"><asp:Literal ID="litTotalGirls" runat="server" /></div>
                        </div>
                    </div>
                </div>
                <div class="col-12 col-sm-4">
                    <div class="strength-kpi-card">
                        <div class="strength-kpi-icon kpi-total"><i class="bi bi-people-fill"></i></div>
                        <div>
                            <div class="strength-kpi-label">School Strength</div>
                            <div class="strength-kpi-value"><asp:Literal ID="litGrandTotal" runat="server" /></div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- 5-Column Class-Section Strength Table -->
            <div class="strength-sheet-card">
                <div class="strength-sheet-header">
                    <h3 class="strength-sheet-title">
                        CLASS-WISE STUDENT STRENGTH (<asp:Literal ID="litTableYear" runat="server" />)
                    </h3>
                    <span class="badge bg-white text-primary border px-3 py-2 rounded-pill">
                        <asp:Literal ID="litSectionCount" runat="server" />
                    </span>
                </div>
                <div class="table-responsive">
                    <table class="strength-public-table">
                        <thead>
                            <tr>
                                <th class="text-center" style="width: 75px;">Sl No</th>
                                <th>Class</th>
                                <th class="text-center">Boys</th>
                                <th class="text-center">Girls</th>
                                <th class="text-center">Total</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptStrengthRows" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td class="text-center fw-semibold text-muted"><%# Container.ItemIndex + 1 %></td>
                                        <td class="fw-bold text-primary">
                                            <%# Server.HtmlEncode(Chetancbsewebsite.BLL.SchoolStrengthService.FormatClassSection(Convert.ToString(Eval("ClassName")), Convert.ToString(Eval("SectionName")))) %>
                                        </td>
                                        <td class="text-center fw-semibold"><%# Eval("BoysCount") %></td>
                                        <td class="text-center fw-semibold"><%# Eval("GirlsCount") %></td>
                                        <td class="text-center fw-bold text-dark"><%# Eval("TotalCount") %></td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                        <tfoot>
                            <tr>
                                <td class="text-center">School</td>
                                <td>Strength</td>
                                <td class="text-center"><asp:Literal ID="litFooterBoys" runat="server" /></td>
                                <td class="text-center"><asp:Literal ID="litFooterGirls" runat="server" /></td>
                                <td class="text-center"><asp:Literal ID="litFooterTotal" runat="server" /></td>
                            </tr>
                        </tfoot>
                    </table>
                </div>
            </div>
        </asp:Panel>

        <!-- Empty State -->
        <asp:Panel ID="pnlNoStrength" runat="server" Visible="false" CssClass="card border-0 shadow-sm rounded-4 p-5 text-center text-muted">
            <i class="bi bi-bar-chart-steps fs-1 d-block mb-2 opacity-50"></i>
            <h5 class="fw-bold text-primary mb-1">School Strength Details Coming Soon</h5>
            <p class="small mb-0">Class-wise student strength records for the academic session will be published shortly.</p>
        </asp:Panel>
    </div>
</asp:Content>
