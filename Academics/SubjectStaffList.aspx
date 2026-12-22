<%@ Page Title="Subject-wise Staff List" Language="C#" MasterPageFile="~/MasterPages/Site.Master" AutoEventWireup="true" CodeBehind="SubjectStaffList.aspx.cs" Inherits="Chetancbsewebsite.Academics.SubjectStaffList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        /* Concept A: Two-Up Subject Sheets (Concept 6 + Concept 10 in Theme 6) */
        .staff-toolbar {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: clamp(14px, 2vw, 22px);
            box-shadow: 0 6px 20px rgba(29, 53, 87, 0.05);
        }

        .staff-year-pills {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 8px;
        }

        .staff-year-pill {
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

        .staff-year-pill:hover {
            background: #FFF4ED;
            border-color: #E76F51;
            color: #1D3557;
        }

        .staff-year-pill.active {
            background: #E76F51;
            border-color: #E76F51;
            color: #ffffff;
            box-shadow: 0 4px 12px rgba(231, 111, 81, 0.3);
        }

        .staff-jump-pills {
            display: flex;
            flex-wrap: wrap;
            gap: 6px;
            margin-top: 12px;
            padding-top: 12px;
            border-top: 1px solid #f1f5f9;
        }

        .staff-jump-pill {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 50px;
            font-size: clamp(0.72rem, 1vw, 0.82rem);
            font-weight: 600;
            background: #EEF3F9;
            color: #1D3557;
            text-decoration: none;
            transition: background-color 0.2s ease, color 0.2s ease;
            white-space: nowrap;
        }

        .staff-jump-pill:hover {
            background: #E76F51;
            color: #ffffff;
        }

        /* Leadership Spotlight & Two-Up Subject Sheet Cards */
        .subject-sheet-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            box-shadow: 0 6px 22px rgba(29, 53, 87, 0.05);
            overflow: hidden;
            height: 100%;
            display: flex;
            flex-direction: column;
        }

        .subject-sheet-header {
            background: #EEF3F9;
            border-left: 4px solid #E76F51;
            border-bottom: 1px solid #e2e8f0;
            padding: clamp(12px, 1.8vw, 16px) clamp(14px, 2vw, 20px);
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
        }

        .subject-sheet-title {
            color: #1D3557;
            font-size: clamp(0.95rem, 1.4vw, 1.12rem);
            font-weight: 800;
            letter-spacing: 0.03em;
            margin: 0;
        }

        .subject-sheet-count {
            background: #ffffff;
            color: #2B4C7E;
            border: 1px solid #cbd5e1;
            font-size: clamp(0.7rem, 1vw, 0.78rem);
            font-weight: 700;
            padding: 3px 10px;
            border-radius: 50px;
            white-space: nowrap;
        }

        .leadership-item {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            padding: clamp(12px, 1.8vw, 18px);
            height: 100%;
        }

        .leadership-role {
            display: inline-block;
            background: #2B4C7E;
            color: #ffffff;
            font-size: clamp(0.68rem, 0.95vw, 0.75rem);
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            padding: 3px 10px;
            border-radius: 50px;
            margin-bottom: 8px;
        }

        .leadership-subject-badge {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            background: #FFF4ED;
            color: #c2410c;
            border: 1px solid #fed7aa;
            font-size: clamp(0.72rem, 1vw, 0.8rem);
            font-weight: 700;
            padding: 3px 10px;
            border-radius: 50px;
        }

        .subject-sheet-table-wrap {
            width: 100%;
            overflow-x: auto;
            -webkit-overflow-scrolling: touch;
        }

        .subject-sheet-table {
            width: 100%;
            border-collapse: collapse;
            margin: 0;
        }

        .subject-sheet-table thead th {
            background: #f8fafc;
            color: #2B4C7E;
            font-size: clamp(0.68rem, 0.95vw, 0.76rem);
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.04em;
            padding: 10px 12px;
            border-bottom: 1px solid #e2e8f0;
            white-space: nowrap;
        }

        .subject-sheet-table tbody td {
            padding: 10px 12px;
            font-size: clamp(0.8rem, 1.05vw, 0.9rem);
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
        }

        .subject-sheet-table tbody tr:last-child td {
            border-bottom: none;
        }

        .subject-sheet-table tbody tr:hover {
            background: #FFF4ED;
        }

        .staff-qual-pill {
            display: inline-block;
            background: #EEF3F9;
            color: #1D3557;
            font-weight: 600;
            font-size: clamp(0.72rem, 0.95vw, 0.8rem);
            padding: 3px 9px;
            border-radius: 6px;
        }

        .staff-wing-badge {
            display: inline-block;
            background: #FFF4ED;
            color: #c2410c;
            border: 1px solid #fed7aa;
            font-size: clamp(0.66rem, 0.9vw, 0.74rem);
            font-weight: 700;
            padding: 1px 7px;
            border-radius: 50px;
            margin-left: 6px;
            vertical-align: middle;
        }

        @media (max-width: 575.98px) {
            .subject-sheet-table thead th,
            .subject-sheet-table tbody td {
                padding: 8px 8px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Breadcrumb Banner -->
    <section class="bg-primary text-white py-4 mb-4">
        <div class="container">
            <h1 class="fw-bold mb-1">Subject-wise Staff List</h1>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb m-0 text-white-50 small">
                    <li class="breadcrumb-item"><a href="~/Default.aspx" runat="server" class="text-white text-decoration-none">Home</a></li>
                    <li class="breadcrumb-item text-white-50">Academics</li>
                    <li class="breadcrumb-item active text-warning" aria-current="page">Subject-wise Staff List</li>
                </ol>
            </nav>
        </div>
    </section>

    <div class="container pb-5">
        <!-- Intro + Academics Sidebar -->
        <div class="row g-4 mb-4">
            <div class="col-lg-8">
                <span class="section-tag">Academic Faculty</span>
                <h2 class="fw-bold text-primary mb-3">Department &amp; Subject-wise Teaching Faculty</h2>
                <p class="text-secondary mb-3">
                    Chetan Public School is guided by an accomplished team of educators committed to academic excellence, joyful learning, and holistic student development across all wings from Nursery to Class XII.
                </p>
                <div class="card border-0 bg-light rounded-4 p-4 mb-0 border-start border-4 border-primary shadow-sm">
                    <h6 class="fw-bold text-primary mb-2"><i class="bi bi-award me-2 text-warning"></i>Qualified &amp; Dedicated CBSE Faculty</h6>
                    <p class="small text-secondary mb-0">
                        Select an academic session below to view the complete subject-wise allocation of our Principal, Vice Principal, teaching faculty, co-curricular mentors, and administrative support team.
                    </p>
                </div>
            </div>

            <!-- Sidebar Column -->
            <div class="col-lg-4">
                <div class="card border-0 shadow-sm rounded-4 mb-3">
                    <div class="card-header bg-white py-3 border-bottom">
                        <h6 class="fw-bold text-primary m-0"><i class="bi bi-journal-bookmark me-2"></i> In Academics</h6>
                    </div>
                    <div class="card-body p-3">
                        <div class="list-group list-group-flush">
                            <a href="~/Academics/Curriculum.aspx" runat="server" class="list-group-item list-group-item-action">CBSE Curriculum</a>
                            <a href="~/Academics/CompetitiveCoaching.aspx" runat="server" class="list-group-item list-group-item-action">IIT-JEE &amp; NTSE Coaching</a>
                            <a href="~/Academics/Faculty.aspx" runat="server" class="list-group-item list-group-item-action">Faculty &amp; Staff Directory</a>
                            <a href="~/Academics/SubjectStaffList.aspx" runat="server" class="list-group-item list-group-item-action active fw-bold">Subject-wise Staff List</a>
                            <a href="~/Academics/AcademicCalendar.aspx" runat="server" class="list-group-item list-group-item-action">Academic Calendar</a>
                            <a href="~/Academics/BooksList.aspx" runat="server" class="list-group-item list-group-item-action">Prescribed Books List</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Academic Year Selector & Subject Jump Pills -->
        <div class="staff-toolbar mb-4">
            <div class="d-flex flex-wrap justify-content-between align-items-center gap-3">
                <div>
                    <h4 class="fw-bold text-primary mb-0">
                        <i class="bi bi-people-fill text-warning me-2"></i>
                        Staff List &ndash; <asp:Literal ID="litSelectedYear" runat="server" />
                    </h4>
                </div>
                <div class="staff-year-pills">
                    <span class="small fw-bold text-muted me-1">Academic Year:</span>
                    <asp:Repeater ID="rptAcademicYears" runat="server">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnSelectYear" runat="server"
                                CommandName="SelectYear"
                                CommandArgument='<%# Eval("AcademicYear") %>'
                                OnCommand="btnSelectYear_Command"
                                CssClass='<%# Convert.ToBoolean(Eval("IsSelected")) ? "staff-year-pill active" : "staff-year-pill" %>'>
                                <%# Eval("AcademicYear") %>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>

            <asp:Panel ID="pnlCategoryJump" runat="server" CssClass="staff-jump-pills" Visible="false">
                <span class="small fw-semibold text-muted align-self-center me-1">Jump to Subject:</span>
                <asp:Repeater ID="rptCategoryJump" runat="server">
                    <ItemTemplate>
                        <a href='<%# "#subject-section-" + Eval("CategoryOrder") %>' class="staff-jump-pill">
                            <%# Eval("SubjectCategory") %>
                        </a>
                    </ItemTemplate>
                </asp:Repeater>
            </asp:Panel>
        </div>

        <!-- Leadership Spotlight -->
        <asp:Panel ID="pnlLeadership" runat="server" Visible="false" CssClass="mb-4">
            <div class="subject-sheet-card">
                <div class="subject-sheet-header">
                    <h3 class="subject-sheet-title"><i class="bi bi-stars text-warning me-2"></i>ACADEMIC LEADERSHIP</h3>
                    <span class="subject-sheet-count">Principal &amp; Vice Principal</span>
                </div>
                <div class="p-3 p-md-4">
                    <div class="row g-3">
                        <asp:Repeater ID="rptLeadership" runat="server">
                            <ItemTemplate>
                                <div class="col-12 col-md-6">
                                    <div class="leadership-item">
                                        <span class="leadership-role"><%# Server.HtmlEncode(Eval("Designation").ToString()) %></span>
                                        <h5 class="fw-bold text-primary mb-1"><%# Server.HtmlEncode(Eval("FullName").ToString()) %></h5>
                                        <p class="small text-secondary mb-2">
                                            <%# Server.HtmlEncode(Convert.ToString(Eval("Qualifications"))) %>
                                        </p>
                                        <asp:PlaceHolder runat="server" Visible='<%# !string.IsNullOrWhiteSpace(Convert.ToString(Eval("TeachingSubject"))) %>'>
                                            <span class="leadership-subject-badge">
                                                <i class="bi bi-book"></i> Teaching Subject: <%# Server.HtmlEncode(Convert.ToString(Eval("TeachingSubject"))) %>
                                            </span>
                                        </asp:PlaceHolder>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            </div>
        </asp:Panel>

        <!-- Two-Up Subject-Wise Staff Sheets -->
        <asp:Panel ID="pnlStaffGrid" runat="server">
            <div class="row row-cols-1 row-cols-lg-2 g-4">
                <asp:Repeater ID="rptSubjectGroups" runat="server" OnItemDataBound="rptSubjectGroups_ItemDataBound">
                    <ItemTemplate>
                        <div class="col" id='<%# "subject-section-" + Eval("CategoryOrder") %>'>
                            <div class="subject-sheet-card">
                                <div class="subject-sheet-header">
                                    <h3 class="subject-sheet-title"><%# Eval("SubjectCategory").ToString().ToUpper() %></h3>
                                    <span class="subject-sheet-count">
                                        <%# Eval("StaffCount") %> <%# Convert.ToInt32(Eval("StaffCount")) == 1 ? "Member" : "Members" %>
                                    </span>
                                </div>
                                <div class="subject-sheet-table-wrap">
                                    <table class="subject-sheet-table">
                                        <thead>
                                            <tr>
                                                <th style="width: 54px;">Sl.No</th>
                                                <th>Name of Faculty / Staff</th>
                                                <th>Qualification</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <asp:Repeater ID="rptSubjectStaff" runat="server">
                                                <ItemTemplate>
                                                    <tr>
                                                        <td class="fw-semibold text-muted"><%# Container.ItemIndex + 1 %></td>
                                                        <td class="fw-semibold text-dark">
                                                            <%# Server.HtmlEncode(Eval("FullName").ToString()) %>
                                                            <asp:PlaceHolder runat="server" Visible='<%# !string.IsNullOrWhiteSpace(Convert.ToString(Eval("WingOrClass"))) %>'>
                                                                <span class="staff-wing-badge"><%# Server.HtmlEncode(Convert.ToString(Eval("WingOrClass"))) %></span>
                                                            </asp:PlaceHolder>
                                                        </td>
                                                        <td>
                                                            <%# FormatQualification(Eval("Qualifications")) %>
                                                        </td>
                                                    </tr>
                                                </ItemTemplate>
                                            </asp:Repeater>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </asp:Panel>

        <asp:Panel ID="pnlNoStaff" runat="server" Visible="false" CssClass="card border-0 shadow-sm rounded-4 p-5 text-center text-muted">
            <i class="bi bi-people fs-1 d-block mb-2 opacity-50"></i>
            <h5 class="fw-bold text-primary mb-1">No Subject-wise Staff List Published</h5>
            <p class="small mb-0">Staff assignments for the selected academic year will be updated shortly.</p>
        </asp:Panel>
    </div>
</asp:Content>
