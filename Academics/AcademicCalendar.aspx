<%@ Page Title="Academic Calendar" Language="C#" MasterPageFile="~/MasterPages/Site.Master" AutoEventWireup="true" CodeBehind="AcademicCalendar.aspx.cs" Inherits="Chetancbsewebsite.Academics.AcademicCalendar" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .cal-event-list {
            list-style: none;
            padding: 0;
            margin: 0;
            display: flex;
            flex-direction: column;
            gap: 4px;
        }
        .cal-event-date {
            display: inline-block;
            background: #EEF3F9;
            color: #1D3557;
            font-weight: 700;
            font-size: 0.74rem;
            padding: 1px 7px;
            border-radius: 4px;
            margin-right: 5px;
            white-space: nowrap;
        }
        .cal-holiday-date {
            display: inline-block;
            background: #FFF4ED;
            color: #c2410c;
            border: 1px solid #fed7aa;
            font-weight: 700;
            font-size: 0.74rem;
            padding: 1px 7px;
            border-radius: 4px;
            margin-right: 5px;
            white-space: nowrap;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Breadcrumb Banner -->
    <section class="bg-primary text-white py-4 mb-4">
        <div class="container">
            <h1 class="fw-bold mb-1">Annual Academic Calendar</h1>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb m-0 text-white-50 small">
                    <li class="breadcrumb-item"><a href="~/Default.aspx" runat="server" class="text-white text-decoration-none">Home</a></li>
                    <li class="breadcrumb-item text-white-50">Academics</li>
                    <li class="breadcrumb-item active text-warning" aria-current="page">Academic Calendar</li>
                </ol>
            </nav>
        </div>
    </section>

    <div class="container pb-5">
        <div class="row g-5">
            <div class="col-lg-8">
                <span class="section-tag">Schedule of Events</span>

                <asp:Panel ID="pnlCalendarContent" runat="server">
                    <h2 class="fw-bold text-primary mb-3">
                        Academic Session <asp:Literal ID="litCalendarYear" runat="server" />
                    </h2>

                    <p class="text-secondary">
                        The academic calendar of Chetan Public School provides an organized schedule of academic terms, examination cycles, holidays, parent-teacher interactions, and co-curricular milestones.
                    </p>

                    <!-- Term Overview -->
                    <div class="row g-3 mb-4">
                        <div class="col-md-6">
                            <div class="card border-0 bg-primary text-white p-3 rounded-4 h-100">
                                <span class="badge bg-warning text-dark w-auto d-inline-block mb-1 align-self-start">
                                    <asp:Literal ID="litTerm1Title" runat="server" Text="TERM I" />
                                </span>
                                <h5 class="fw-bold mb-1"><asp:Literal ID="litTerm1Period" runat="server" /></h5>
                                <small class="text-white-50"><asp:Literal ID="litTerm1Summary" runat="server" /></small>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="card border-0 bg-secondary text-white p-3 rounded-4 h-100">
                                <span class="badge bg-warning text-dark w-auto d-inline-block mb-1 align-self-start">
                                    <asp:Literal ID="litTerm2Title" runat="server" Text="TERM II" />
                                </span>
                                <h5 class="fw-bold mb-1"><asp:Literal ID="litTerm2Period" runat="server" /></h5>
                                <small class="text-white-50"><asp:Literal ID="litTerm2Summary" runat="server" /></small>
                            </div>
                        </div>
                    </div>

                    <!-- Monthly Schedule Table -->
                    <div class="card border-0 shadow-sm rounded-4 overflow-hidden mb-4">
                        <div class="table-responsive">
                            <table class="table table-hover align-middle mb-0">
                                <thead class="bg-primary text-white">
                                    <tr>
                                        <th class="py-3 px-3">Month</th>
                                        <th class="py-3 px-3">Key Academic Engagements &amp; Events</th>
                                        <th class="py-3 px-3">Holidays &amp; Observances</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <asp:Repeater ID="rptMonths" runat="server" OnItemDataBound="rptMonths_ItemDataBound">
                                        <ItemTemplate>
                                            <tr>
                                                <td class="px-3 fw-bold text-primary text-nowrap"><%# Server.HtmlEncode(Eval("MonthName").ToString()) %></td>
                                                <td class="px-3 text-secondary small">
                                                    <asp:Literal ID="litAcademicEvents" runat="server" />
                                                </td>
                                                <td class="px-3 text-secondary small">
                                                    <asp:Literal ID="litHolidayEvents" runat="server" />
                                                </td>
                                            </tr>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </tbody>
                            </table>
                        </div>
                    </div>

                    <div class="card border-0 bg-light rounded-4 p-4">
                        <div class="d-flex align-items-center justify-content-between flex-wrap gap-2">
                            <div>
                                <h6 class="fw-bold text-primary mb-1"><i class="bi bi-file-earmark-pdf-fill text-danger me-2"></i> Official Calendar Document</h6>
                                <p class="small text-muted mb-0">Download the complete academic calendar with detailed daily schedules.</p>
                            </div>
                            <a id="lnkCalendarDocument" runat="server" href="~/Disclosures/MandatoryDisclosure.aspx" class="btn btn-primary btn-sm px-3">
                                <i class="bi bi-download me-1"></i> View Disclosure Documents
                            </a>
                        </div>
                    </div>
                </asp:Panel>

                <asp:Panel ID="pnlNoCalendar" runat="server" Visible="false" CssClass="card border-0 shadow-sm rounded-4 p-5 text-center text-muted mt-3">
                    <i class="bi bi-calendar-x fs-1 d-block mb-2 opacity-50"></i>
                    <h5 class="fw-bold text-primary mb-1">Academic Calendar Coming Soon</h5>
                    <p class="small mb-0">The annual academic calendar for the current session is being updated and will be published shortly.</p>
                </asp:Panel>
            </div>

            <!-- Sidebar Column -->
            <div class="col-lg-4">
                <div class="card border-0 shadow-sm rounded-4 mb-4">
                    <div class="card-header bg-white py-3 border-bottom">
                        <h6 class="fw-bold text-primary m-0"><i class="bi bi-journal-bookmark me-2"></i> In Academics</h6>
                    </div>
                    <div class="card-body p-3">
                        <div class="list-group list-group-flush">
                            <a href="~/Academics/Curriculum.aspx" runat="server" class="list-group-item list-group-item-action">CBSE Curriculum</a>
                            <a href="~/Academics/CompetitiveCoaching.aspx" runat="server" class="list-group-item list-group-item-action">IIT-JEE &amp; NTSE Coaching</a>
                            <a href="~/Academics/Faculty.aspx" runat="server" class="list-group-item list-group-item-action">Faculty Directory</a>
                            <a href="~/Academics/SubjectStaffList.aspx" runat="server" class="list-group-item list-group-item-action">Subject-wise Staff List</a>
                            <a href="~/Academics/AcademicCalendar.aspx" runat="server" class="list-group-item list-group-item-action active fw-bold">Academic Calendar</a>
                            <a href="~/Academics/BooksList.aspx" runat="server" class="list-group-item list-group-item-action">Prescribed Books List</a>
                        </div>
                    </div>
                </div>

                <div class="card border-0 shadow-sm rounded-4 bg-primary text-white p-4">
                    <h5 class="fw-bold text-warning mb-2">School Timings</h5>
                    <p class="small text-white-50 mb-2"><i class="bi bi-clock me-1 text-warning"></i> Monday to Friday: 8:30 AM &ndash; 3:30 PM</p>
                    <p class="small text-white-50 mb-3"><i class="bi bi-clock me-1 text-warning"></i> Saturday: 8:30 AM &ndash; 1:00 PM</p>
                    <span class="badge bg-warning text-dark p-2 w-100">Co-curricular activities on Saturdays</span>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
