<%@ Page Title="Prescribed Book List" Language="C#" MasterPageFile="~/MasterPages/Site.Master" AutoEventWireup="true" CodeBehind="BooksList.aspx.cs" Inherits="Chetancbsewebsite.Academics.BooksList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        /* Concept 6 (Two-Up Executive Sheets) + Concept 10 (Simple & Classy) */
        .books-toolbar {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: clamp(14px, 2vw, 22px);
            box-shadow: 0 6px 20px rgba(29, 53, 87, 0.05);
        }

        .books-year-pills {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 8px;
        }

        .books-year-pill {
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

        .books-year-pill:hover {
            background: #FFF4ED;
            border-color: #E76F51;
            color: #1D3557;
        }

        .books-year-pill.active {
            background: #E76F51;
            border-color: #E76F51;
            color: #ffffff;
            box-shadow: 0 4px 12px rgba(231, 111, 81, 0.3);
        }

        .books-jump-pills {
            display: flex;
            flex-wrap: wrap;
            gap: 6px;
            margin-top: 12px;
            padding-top: 12px;
            border-top: 1px solid #f1f5f9;
        }

        .books-jump-pill {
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

        .books-jump-pill:hover {
            background: #E76F51;
            color: #ffffff;
        }

        /* Two-Up Class Sheet Card */
        .class-sheet-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            box-shadow: 0 6px 22px rgba(29, 53, 87, 0.05);
            overflow: hidden;
            height: 100%;
            display: flex;
            flex-direction: column;
        }

        .class-sheet-header {
            background: #EEF3F9;
            border-left: 4px solid #E76F51;
            border-bottom: 1px solid #e2e8f0;
            padding: clamp(11px, 1.8vw, 16px) clamp(14px, 2.2vw, 20px);
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
        }

        .class-sheet-title {
            color: #1D3557;
            font-family: 'Fredoka', cursive, sans-serif;
            font-size: clamp(1rem, 1.6vw, 1.25rem);
            font-weight: 700;
            margin: 0;
            letter-spacing: 0.01em;
        }

        .class-sheet-count {
            background: #ffffff;
            color: #2B4C7E;
            border: 1px solid #cbd5e1;
            border-radius: 50px;
            padding: 3px 11px;
            font-size: clamp(0.7rem, 1vw, 0.78rem);
            font-weight: 700;
            white-space: nowrap;
        }

        .class-sheet-table-wrap {
            flex: 1 1 auto;
            overflow-x: auto;
        }

        .class-sheet-table {
            width: 100%;
            margin-bottom: 0;
            border-collapse: collapse;
        }

        .class-sheet-table thead th {
            background: #f8fafc;
            color: #2B4C7E;
            font-size: clamp(0.7rem, 1vw, 0.78rem);
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.04em;
            padding: clamp(8px, 1.3vw, 11px) clamp(10px, 1.5vw, 14px);
            border-bottom: 1px solid #e2e8f0;
            white-space: nowrap;
        }

        .class-sheet-table tbody td {
            padding: clamp(8px, 1.3vw, 11px) clamp(10px, 1.5vw, 14px);
            font-size: clamp(0.78rem, 1.1vw, 0.88rem);
            color: #334155;
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
        }

        .class-sheet-table tbody tr:last-child td {
            border-bottom: none;
        }

        .class-sheet-table tbody tr:hover {
            background-color: #FFF4ED;
        }

        .book-subject-tag {
            display: inline-block;
            background: #EEF3F9;
            color: #1D3557;
            font-weight: 700;
            font-size: clamp(0.7rem, 1vw, 0.78rem);
            padding: 3px 9px;
            border-radius: 6px;
            white-space: nowrap;
        }

        @media (max-width: 575.98px) {
            .class-sheet-table thead th,
            .class-sheet-table tbody td {
                padding: 8px 8px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Breadcrumb Banner -->
    <section class="bg-primary text-white py-4 mb-4">
        <div class="container">
            <h1 class="fw-bold mb-1">Prescribed Textbooks List</h1>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb m-0 text-white-50 small">
                    <li class="breadcrumb-item"><a href="~/Default.aspx" runat="server" class="text-white text-decoration-none">Home</a></li>
                    <li class="breadcrumb-item text-white-50">Academics</li>
                    <li class="breadcrumb-item active text-warning" aria-current="page">Book List</li>
                </ol>
            </nav>
        </div>
    </section>

    <div class="container pb-5">
        <!-- Top Intro + Statutory Declaration + Academics Sidebar -->
        <div class="row g-4 mb-4">
            <div class="col-lg-8">
                <span class="section-tag">Curriculum Resources</span>
                <h2 class="fw-bold text-primary mb-3">Prescribed Books &amp; Curriculum Declaration</h2>

                <p class="text-secondary">
                    Chetan Public School strictly adheres to the textbooks published by the <strong>National Council of Educational Research and Training (NCERT)</strong> and the <strong>Central Board of Secondary Education (CBSE)</strong>, supplemented by standardized workbook materials for foundational grades.
                </p>

                <!-- Mandatory Declaration Box (Rule 2.4.7) -->
                <div class="card border-0 bg-light rounded-4 p-4 mb-0 border-start border-4 border-success shadow-sm">
                    <h6 class="fw-bold text-success mb-2"><i class="bi bi-shield-check me-2"></i> Statutory Declaration (CBSE Bye-Laws Rule 2.4.7)</h6>
                    <p class="small text-secondary mb-0">
                        "The Principal and the Manager of Chetan Public School, Hubballi hereby solemnly declare that we have scrutinized all prescribed textbooks published by NCERT / private publishers across all classes. None of the books contain any objectionable, prejudicial, or politically/religiously sensitive material. The school strictly abides by CBSE regulations."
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
                            <a href="~/Academics/Faculty.aspx" runat="server" class="list-group-item list-group-item-action">Faculty Directory</a>
                            <a href="~/Academics/AcademicCalendar.aspx" runat="server" class="list-group-item list-group-item-action">Academic Calendar</a>
                            <a href="~/Academics/BooksList.aspx" runat="server" class="list-group-item list-group-item-action active fw-bold">Prescribed Books List</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Dynamic Academic Year Selector & Quick Class Jump Bar -->
        <div class="books-toolbar mb-4">
            <div class="d-flex flex-wrap justify-content-between align-items-center gap-3">
                <div>
                    <h4 class="fw-bold text-primary mb-0">
                        <i class="bi bi-book-half text-warning me-2"></i>
                        Book List &ndash; <asp:Literal ID="litSelectedYear" runat="server" />
                    </h4>
                </div>
                <div class="books-year-pills">
                    <span class="small fw-bold text-muted me-1">Academic Year:</span>
                    <asp:Repeater ID="rptAcademicYears" runat="server">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnSelectYear" runat="server"
                                CommandName="SelectYear"
                                CommandArgument='<%# Eval("AcademicYear") %>'
                                OnCommand="btnSelectYear_Command"
                                CssClass='<%# Convert.ToBoolean(Eval("IsSelected")) ? "books-year-pill active" : "books-year-pill" %>'>
                                <%# Eval("AcademicYear") %>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>

            <asp:Panel ID="pnlClassJump" runat="server" CssClass="books-jump-pills" Visible="false">
                <span class="small fw-semibold text-muted align-self-center me-1">Jump to Class:</span>
                <asp:Repeater ID="rptClassJump" runat="server">
                    <ItemTemplate>
                        <a href='<%# "#class-section-" + Eval("ClassOrder") %>' class="books-jump-pill">
                            <%# Eval("ClassName") %>
                        </a>
                    </ItemTemplate>
                </asp:Repeater>
            </asp:Panel>
        </div>

        <!-- Two-Up Class-Wise Book Sheets -->
        <asp:Panel ID="pnlBooksGrid" runat="server">
            <div class="row row-cols-1 row-cols-lg-2 g-4">
                <asp:Repeater ID="rptClassGroups" runat="server" OnItemDataBound="rptClassGroups_ItemDataBound">
                    <ItemTemplate>
                        <div class="col" id='<%# "class-section-" + Eval("ClassOrder") %>'>
                            <div class="class-sheet-card">
                                <div class="class-sheet-header">
                                    <h3 class="class-sheet-title"><%# Eval("ClassName").ToString().ToUpper() %></h3>
                                    <span class="class-sheet-count">
                                        <%# Eval("BookCount") %> <%# Convert.ToInt32(Eval("BookCount")) == 1 ? "Book" : "Books" %>
                                    </span>
                                </div>
                                <div class="class-sheet-table-wrap">
                                    <table class="class-sheet-table">
                                        <thead>
                                            <tr>
                                                <th style="width: 52px;">Sl.No</th>
                                                <th>Subject</th>
                                                <th>Book Name</th>
                                                <th>Publisher</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <asp:Repeater ID="rptClassBooks" runat="server">
                                                <ItemTemplate>
                                                    <tr>
                                                        <td class="fw-semibold text-muted"><%# Container.ItemIndex + 1 %></td>
                                                        <td><span class="book-subject-tag"><%# Server.HtmlEncode(Eval("SubjectName").ToString()) %></span></td>
                                                        <td class="fw-semibold text-dark"><%# Server.HtmlEncode(Eval("BookName").ToString()) %></td>
                                                        <td class="text-secondary"><%# Server.HtmlEncode(Eval("PublisherName").ToString()) %></td>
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

        <asp:Panel ID="pnlNoBooks" runat="server" Visible="false" CssClass="card border-0 shadow-sm rounded-4 p-5 text-center text-muted">
            <i class="bi bi-journal-x fs-1 d-block mb-2 opacity-50"></i>
            <h5 class="fw-bold text-primary mb-1">No Prescribed Books Published</h5>
            <p class="small mb-0">Book list details for the selected academic year will be updated shortly.</p>
        </asp:Panel>
    </div>
</asp:Content>
