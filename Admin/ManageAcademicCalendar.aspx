<%@ Page Title="Manage Academic Calendar" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageAcademicCalendar.aspx.cs" Inherits="Chetancbsewebsite.Admin.ManageAcademicCalendar" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
    <style>
        .cal-admin-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            box-shadow: 0 6px 20px rgba(29, 53, 87, 0.05);
            overflow: hidden;
        }
        .cal-admin-card-header {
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
        .cal-admin-card-header h5 {
            color: #1D3557;
            font-size: clamp(1rem, 1.5vw, 1.2rem);
            font-weight: 700;
            margin: 0;
        }
        .cal-table thead th {
            background: #f8fafc;
            color: #2B4C7E;
            font-size: 0.78rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.04em;
            border-bottom: 2px solid #e2e8f0;
            white-space: nowrap;
        }
        .cal-table tbody tr:hover {
            background-color: #FFF4ED;
        }
        .cal-status-badge {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            border-radius: 50px;
            font-size: 0.76rem;
            font-weight: 700;
            padding: 4px 12px;
        }
        .cal-active {
            background: #dcfce7;
            color: #166534;
        }
        .cal-inactive {
            background: #f1f5f9;
            color: #64748b;
        }
        .type-pill-academic {
            background: #EEF3F9;
            color: #1D3557;
            font-weight: 700;
            font-size: 0.75rem;
            padding: 3px 10px;
            border-radius: 6px;
            white-space: nowrap;
        }
        .type-pill-holiday {
            background: #FFF4ED;
            color: #c2410c;
            border: 1px solid #fed7aa;
            font-weight: 700;
            font-size: 0.75rem;
            padding: 3px 10px;
            border-radius: 6px;
            white-space: nowrap;
        }
        .clone-bar {
            background: #f8fafc;
            border-bottom: 1px solid #e2e8f0;
            padding: 12px clamp(16px, 2.5vw, 24px);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-4">
        <div>
            <h4 class="fw-bold text-primary mb-1"><i class="bi bi-calendar-event me-2"></i>Academic Year-wise Calendar Management</h4>
            <p class="text-muted small mb-0">Create academic year calendars, manage multiple monthly events &amp; holidays, and control which single calendar is active on the website.</p>
        </div>
        <a href="~/Academics/AcademicCalendar.aspx" target="_blank" runat="server" class="btn btn-outline-primary btn-sm">
            <i class="bi bi-box-arrow-up-right me-1"></i>Preview Public Calendar
        </a>
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" role="alert">
        <asp:Literal ID="litAlert" runat="server" />
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </asp:Panel>

    <!-- =================================================================== -->
    <!-- SECTION A: Academic Year Calendars (Add, Edit, Activate/Deactivate) -->
    <!-- =================================================================== -->
    <div class="cal-admin-card mb-4">
        <div class="cal-admin-card-header">
            <h5>
                <i class="bi bi-calendar-range text-warning me-2"></i>
                <asp:Literal ID="litCalendarFormHeading" runat="server" Text="Create New Academic Year Calendar" />
            </h5>
            <asp:Label ID="lblCalendarEditBadge" runat="server" Visible="false" CssClass="badge bg-warning text-dark">Editing Calendar</asp:Label>
        </div>
        <div class="p-3 p-md-4 border-bottom">
            <asp:HiddenField ID="hfCalendarId" runat="server" Value="0" />
            <div class="row g-3">
                <div class="col-sm-6 col-lg-3">
                    <label for="<%= txtCalAcademicYear.ClientID %>" class="form-label small fw-bold text-dark">
                        Academic Year <span class="text-danger">*</span>
                    </label>
                    <asp:TextBox ID="txtCalAcademicYear" runat="server" CssClass="form-control" MaxLength="20" placeholder="e.g. 2027-28" />
                    <asp:RequiredFieldValidator ID="rfvCalYear" runat="server" ControlToValidate="txtCalAcademicYear"
                        ErrorMessage="Required" CssClass="text-danger small" Display="Dynamic" ValidationGroup="CalForm" />
                </div>

                <div class="col-sm-6 col-lg-4">
                    <label for="<%= txtTerm1Period.ClientID %>" class="form-label small fw-bold text-dark">
                        Term I Period <span class="text-danger">*</span>
                    </label>
                    <asp:TextBox ID="txtTerm1Period" runat="server" CssClass="form-control" MaxLength="100" Text="June - September" />
                </div>

                <div class="col-sm-12 col-lg-5">
                    <label for="<%= txtTerm1Summary.ClientID %>" class="form-label small fw-bold text-dark">
                        Term I Summary
                    </label>
                    <asp:TextBox ID="txtTerm1Summary" runat="server" CssClass="form-control" MaxLength="300" Text="Instructional days, Periodic Assessment 1, Half-Yearly / Mid-Term Exams" />
                </div>

                <div class="col-sm-6 col-lg-3">
                    <label for="<%= txtDocumentUrl.ClientID %>" class="form-label small fw-bold text-dark">
                        Calendar PDF URL <span class="text-muted fw-normal">(Optional)</span>
                    </label>
                    <asp:TextBox ID="txtDocumentUrl" runat="server" CssClass="form-control" MaxLength="500" placeholder="Optional PDF / Drive link" />
                </div>

                <div class="col-sm-6 col-lg-4">
                    <label for="<%= txtTerm2Period.ClientID %>" class="form-label small fw-bold text-dark">
                        Term II Period <span class="text-danger">*</span>
                    </label>
                    <asp:TextBox ID="txtTerm2Period" runat="server" CssClass="form-control" MaxLength="100" Text="October - March" />
                </div>

                <div class="col-sm-12 col-lg-5">
                    <label for="<%= txtTerm2Summary.ClientID %>" class="form-label small fw-bold text-dark">
                        Term II Summary
                    </label>
                    <asp:TextBox ID="txtTerm2Summary" runat="server" CssClass="form-control" MaxLength="300" Text="Periodic Assessment 2, Sports Meet, Pre-Boards & Annual Final Exams" />
                </div>
            </div>

            <div class="d-flex flex-wrap align-items-center justify-content-between gap-2 mt-3 pt-3 border-top">
                <div class="d-flex flex-wrap align-items-center gap-3">
                    <asp:Button ID="btnSaveCalendar" runat="server" Text="Create Calendar" CssClass="btn btn-warning px-4" OnClick="btnSaveCalendar_Click" ValidationGroup="CalForm" />
                    <asp:Button ID="btnCancelCalendarEdit" runat="server" Text="Cancel" CssClass="btn btn-outline-secondary px-4" OnClick="btnCancelCalendarEdit_Click" Visible="false" CausesValidation="false" />
                    <asp:Panel ID="pnlActivateOnCreate" runat="server" CssClass="form-check mb-0">
                        <asp:CheckBox ID="chkActivateImmediately" runat="server" CssClass="form-check-input" />
                        <label for="<%= chkActivateImmediately.ClientID %>" class="form-check-label small fw-semibold text-secondary">
                            Activate immediately (deactivates any currently active calendar)
                        </label>
                    </asp:Panel>
                </div>
            </div>
        </div>

        <div class="table-responsive">
            <asp:GridView ID="gvCalendars" runat="server" AutoGenerateColumns="false" CssClass="table cal-table align-middle mb-0" GridLines="None" OnRowCommand="gvCalendars_RowCommand" DataKeyNames="CalendarId">
                <Columns>
                    <asp:BoundField DataField="AcademicYear" HeaderText="Academic Year" HeaderStyle-CssClass="px-3" ItemStyle-CssClass="px-3 fw-bold text-primary text-nowrap" />

                    <asp:TemplateField HeaderText="Term Overview" HeaderStyle-CssClass="px-3" ItemStyle-CssClass="px-3 small">
                        <ItemTemplate>
                            <div><strong>Term I:</strong> <%# Server.HtmlEncode(Eval("Term1Period").ToString()) %></div>
                            <div class="text-muted"><strong>Term II:</strong> <%# Server.HtmlEncode(Eval("Term2Period").ToString()) %></div>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Events" HeaderStyle-CssClass="px-3 text-center" ItemStyle-CssClass="px-3 text-center">
                        <ItemTemplate>
                            <span class="badge bg-light text-dark border fw-bold"><%# Eval("EventCount") %> Entries</span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Status" HeaderStyle-CssClass="px-3 text-center" ItemStyle-CssClass="px-3 text-center">
                        <ItemTemplate>
                            <span class='<%# Convert.ToBoolean(Eval("IsActive")) ? "cal-status-badge cal-active" : "cal-status-badge cal-inactive" %>'>
                                <i class='<%# Convert.ToBoolean(Eval("IsActive")) ? "bi bi-check-circle-fill" : "bi bi-pause-circle" %>'></i>
                                <%# Convert.ToBoolean(Eval("IsActive")) ? "Active (Live)" : "Inactive" %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Actions" HeaderStyle-CssClass="px-3 text-end" ItemStyle-CssClass="px-3 text-end text-nowrap">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnActivate" runat="server" CommandName="ActivateCalendar" CommandArgument='<%# Eval("CalendarId") %>'
                                Visible='<%# !Convert.ToBoolean(Eval("IsActive")) %>' CausesValidation="false"
                                OnClientClick="return confirm('Activating this calendar will automatically deactivate any currently active calendar. Continue?');"
                                CssClass="btn btn-sm btn-success me-1">
                                <i class="bi bi-check2-circle me-1"></i>Activate
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnDeactivate" runat="server" CommandName="DeactivateCalendar" CommandArgument='<%# Eval("CalendarId") %>'
                                Visible='<%# Convert.ToBoolean(Eval("IsActive")) %>' CausesValidation="false"
                                OnClientClick="return confirm('Deactivate this calendar? No calendar will be displayed on the public page until another is activated.');"
                                CssClass="btn btn-sm btn-outline-secondary me-1">
                                <i class="bi bi-pause-circle me-1"></i>Deactivate
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnEditCal" runat="server" CommandName="EditCalendar" CommandArgument='<%# Eval("CalendarId") %>' CausesValidation="false"
                                CssClass="btn btn-sm btn-outline-primary me-1">
                                <i class="bi bi-pencil-square"></i> Edit
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnManageEvents" runat="server" CommandName="SelectCalendarEvents" CommandArgument='<%# Eval("CalendarId") %>' CausesValidation="false"
                                CssClass="btn btn-sm btn-outline-dark">
                                <i class="bi bi-list-task me-1"></i>Manage Events
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="text-center p-4 text-muted">No academic calendars created yet.</div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>

    <!-- =================================================================== -->
    <!-- SECTION B: Monthly Events & Holidays Manager (Multiple Per Month)   -->
    <!-- =================================================================== -->
    <div class="cal-admin-card" id="eventsSection">
        <div class="cal-admin-card-header">
            <div class="d-flex flex-wrap align-items-center gap-2">
                <h5><i class="bi bi-calendar2-week text-warning me-2"></i>Monthly Events &amp; Holidays</h5>
                <asp:Label ID="lblEventCount" runat="server" CssClass="badge bg-primary text-white">0 Events</asp:Label>
            </div>
            <div class="d-flex flex-wrap align-items-center gap-2">
                <span class="small fw-bold text-dark">Managing Calendar:</span>
                <asp:DropDownList ID="ddlSelectedCalendar" runat="server" CssClass="form-select form-select-sm fw-bold" AutoPostBack="true" OnSelectedIndexChanged="ddlSelectedCalendar_SelectedIndexChanged" Style="width: auto; min-width: 170px;" />
            </div>
        </div>

        <!-- Clone Events Helper -->
        <div class="clone-bar d-flex flex-wrap align-items-center justify-content-between gap-2">
            <div class="small text-secondary fw-semibold">
                <i class="bi bi-copy text-warning me-1"></i>
                Copy schedule template from another academic year into the currently selected calendar
            </div>
            <div class="d-flex flex-wrap align-items-center gap-2">
                <asp:DropDownList ID="ddlCloneSource" runat="server" CssClass="form-select form-select-sm" Style="width: auto; min-width: 150px;" />
                <asp:Button ID="btnCloneEvents" runat="server" Text="Copy Events Here" CssClass="btn btn-sm btn-outline-primary fw-semibold" OnClick="btnCloneEvents_Click" CausesValidation="false"
                    OnClientClick="return confirm('Copy all events from the selected source calendar into the current calendar? Existing events will be kept.');" />
            </div>
        </div>

        <!-- Add / Edit Event Form -->
        <div class="p-3 p-md-4 border-bottom bg-light bg-opacity-50">
            <div class="d-flex justify-content-between align-items-center mb-2">
                <h6 class="fw-bold text-primary mb-0">
                    <asp:Literal ID="litEventFormHeading" runat="server" Text="Add New Event / Holiday" />
                </h6>
                <asp:Label ID="lblEventEditBadge" runat="server" Visible="false" CssClass="badge bg-warning text-dark">Editing Event</asp:Label>
            </div>
            <asp:HiddenField ID="hfEventId" runat="server" Value="0" />
            <div class="row g-3">
                <div class="col-sm-6 col-lg-2">
                    <label for="<%= ddlMonth.ClientID %>" class="form-label small fw-bold text-dark">Month <span class="text-danger">*</span></label>
                    <asp:DropDownList ID="ddlMonth" runat="server" CssClass="form-select" />
                </div>

                <div class="col-sm-6 col-lg-2">
                    <label for="<%= ddlEventType.ClientID %>" class="form-label small fw-bold text-dark">Category <span class="text-danger">*</span></label>
                    <asp:DropDownList ID="ddlEventType" runat="server" CssClass="form-select">
                        <asp:ListItem Text="Academic Event" Value="Academic" />
                        <asp:ListItem Text="Holiday / Observance" Value="Holiday" />
                    </asp:DropDownList>
                </div>

                <div class="col-sm-6 col-lg-2">
                    <label for="<%= txtDateLabel.ClientID %>" class="form-label small fw-bold text-dark">Date <span class="text-muted fw-normal">(Optional)</span></label>
                    <asp:TextBox ID="txtDateLabel" runat="server" CssClass="form-control" MaxLength="50" placeholder="e.g. 05 Sept" />
                </div>

                <div class="col-sm-6 col-lg-4">
                    <label for="<%= txtEventTitle.ClientID %>" class="form-label small fw-bold text-dark">Event / Holiday Title <span class="text-danger">*</span></label>
                    <asp:TextBox ID="txtEventTitle" runat="server" CssClass="form-control" MaxLength="250" placeholder="e.g. Teachers' Day Celebration" />
                    <asp:RequiredFieldValidator ID="rfvEventTitle" runat="server" ControlToValidate="txtEventTitle"
                        ErrorMessage="Required" CssClass="text-danger small" Display="Dynamic" ValidationGroup="EventForm" />
                </div>

                <div class="col-sm-6 col-lg-2">
                    <label for="<%= txtEventOrder.ClientID %>" class="form-label small fw-bold text-dark">Order</label>
                    <asp:TextBox ID="txtEventOrder" runat="server" CssClass="form-control" TextMode="Number" Text="1" />
                </div>

                <div class="col-12">
                    <label for="<%= txtEventDescription.ClientID %>" class="form-label small fw-bold text-dark">Description <span class="text-muted fw-normal">(Optional)</span></label>
                    <asp:TextBox ID="txtEventDescription" runat="server" CssClass="form-control" MaxLength="500" placeholder="Optional additional details for this event" />
                </div>
            </div>

            <div class="d-flex flex-wrap gap-2 mt-3">
                <asp:Button ID="btnSaveEvent" runat="server" Text="Add Event" CssClass="btn btn-warning px-4" OnClick="btnSaveEvent_Click" ValidationGroup="EventForm" />
                <asp:Button ID="btnCancelEventEdit" runat="server" Text="Cancel" CssClass="btn btn-outline-secondary px-4" OnClick="btnCancelEventEdit_Click" Visible="false" CausesValidation="false" />
            </div>
        </div>

        <!-- Event Filters -->
        <div class="p-3 border-bottom d-flex flex-wrap align-items-center justify-content-between gap-2">
            <span class="small fw-bold text-secondary">Filter Events:</span>
            <div class="d-flex flex-wrap gap-2">
                <asp:DropDownList ID="ddlFilterMonth" runat="server" CssClass="form-select form-select-sm" AutoPostBack="true" OnSelectedIndexChanged="ddlEventFilter_SelectedIndexChanged" Style="width: auto; min-width: 140px;" />
                <asp:DropDownList ID="ddlFilterType" runat="server" CssClass="form-select form-select-sm" AutoPostBack="true" OnSelectedIndexChanged="ddlEventFilter_SelectedIndexChanged" Style="width: auto; min-width: 165px;">
                    <asp:ListItem Text="All Categories" Value="" />
                    <asp:ListItem Text="Academic Events" Value="Academic" />
                    <asp:ListItem Text="Holidays & Observances" Value="Holiday" />
                </asp:DropDownList>
            </div>
        </div>

        <!-- Events Grid -->
        <div class="table-responsive">
            <asp:GridView ID="gvEvents" runat="server" AutoGenerateColumns="false" CssClass="table cal-table align-middle mb-0" GridLines="None" OnRowCommand="gvEvents_RowCommand" DataKeyNames="EventId">
                <Columns>
                    <asp:BoundField DataField="MonthName" HeaderText="Month" HeaderStyle-CssClass="px-3" ItemStyle-CssClass="px-3 fw-bold text-primary text-nowrap" />

                    <asp:TemplateField HeaderText="Category" HeaderStyle-CssClass="px-3" ItemStyle-CssClass="px-3">
                        <ItemTemplate>
                            <span class='<%# Eval("EventType").ToString() == "Holiday" ? "type-pill-holiday" : "type-pill-academic" %>'>
                                <%# Eval("EventType").ToString() == "Holiday" ? "Holiday / Observance" : "Academic Event" %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Date" HeaderStyle-CssClass="px-3" ItemStyle-CssClass="px-3 small text-muted text-nowrap">
                        <ItemTemplate>
                            <%# !string.IsNullOrWhiteSpace(Convert.ToString(Eval("EventDateLabel"))) ? Server.HtmlEncode(Eval("EventDateLabel").ToString()) : "&mdash;" %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Event / Activity" HeaderStyle-CssClass="px-3" ItemStyle-CssClass="px-3">
                        <ItemTemplate>
                            <div class="fw-semibold text-dark"><%# Server.HtmlEncode(Eval("EventTitle").ToString()) %></div>
                            <asp:PlaceHolder runat="server" Visible='<%# !string.IsNullOrWhiteSpace(Convert.ToString(Eval("EventDescription"))) %>'>
                                <div class="small text-secondary"><%# Server.HtmlEncode(Convert.ToString(Eval("EventDescription"))) %></div>
                            </asp:PlaceHolder>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="DisplayOrder" HeaderText="Order" HeaderStyle-CssClass="px-2 text-center" ItemStyle-CssClass="px-2 text-center text-muted fw-semibold" />

                    <asp:TemplateField HeaderText="Status" HeaderStyle-CssClass="px-3 text-center" ItemStyle-CssClass="px-3 text-center">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnToggleEvent" runat="server" CommandName="ToggleEvent" CommandArgument='<%# Eval("EventId") %>' CausesValidation="false"
                                CssClass='<%# Convert.ToBoolean(Eval("IsActive")) ? "cal-status-badge cal-active text-decoration-none" : "cal-status-badge cal-inactive text-decoration-none" %>'>
                                <i class='<%# Convert.ToBoolean(Eval("IsActive")) ? "bi bi-check-circle-fill" : "bi bi-slash-circle" %>'></i>
                                <%# Convert.ToBoolean(Eval("IsActive")) ? "Visible" : "Hidden" %>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Actions" HeaderStyle-CssClass="px-3 text-end" ItemStyle-CssClass="px-3 text-end text-nowrap">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEditEvent" runat="server" CommandName="EditEvent" CommandArgument='<%# Eval("EventId") %>' CausesValidation="false"
                                CssClass="btn btn-sm btn-outline-primary me-1">
                                <i class="bi bi-pencil-square"></i> Edit
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnDeleteEvent" runat="server" CommandName="DeleteEvent" CommandArgument='<%# Eval("EventId") %>' CausesValidation="false"
                                OnClientClick="return confirm('Delete this event/holiday entry?');"
                                CssClass="btn btn-sm btn-outline-danger">
                                <i class="bi bi-trash"></i> Delete
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="text-center p-5 text-muted">
                        <i class="bi bi-calendar-x fs-1 d-block mb-2 opacity-50"></i>
                        No events or holidays found for the selected calendar/filter.
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
