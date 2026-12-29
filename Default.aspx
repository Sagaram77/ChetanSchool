<%@ Page Title="Home - Chetan Public School | CBSE Affiliated | Moulding Minds to Excel" Language="C#" MasterPageFile="~/MasterPages/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Chetancbsewebsite.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link href='<%= ResolveUrl("~/Assets/css/home.min.css?v=20261223") %>' rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- 1. HERO SECTION: Vibrant, Child-Centric & Engaging -->
    <section class="c3-hero">
        <div class="container position-relative" style="z-index: 2;">
            <div class="row align-items-center g-3 g-lg-4">
                <!-- Left: Headline & Call to Action -->
                <div class="col-lg-5" data-aos="fade-right">
                    <div class="c3-hero-stickers mb-3">
                        <span class="c3-sticker c3-sticker-yellow">
                            <i class="bi bi-mortarboard-fill"></i><span>CBSE AFFILIATED: 831020</span>
                        </span>
                        <span class="c3-sticker c3-sticker-mint">
                            <i class="bi bi-heart-fill"></i><span>HOLISTIC CHILD CARE</span>
                        </span>
                        <span class="c3-sticker c3-sticker-coral">
                            <i class="bi bi-star-fill"></i><span>100% BOARD RESULTS</span>
                        </span>
                    </div>

                    <h1 class="c3-hero-title c3-font-heading">Where Joyful Curiosity Meets CBSE Scholastic Brilliance!</h1>
                    <p class="lead text-light opacity-90 mb-3" style="font-size: 1rem; line-height: 1.65;">
                        At Chetan Public School, Akshay Nagar, Hubballi, we nurture curious thinkers, creative artists, and resilient sports champions.
                        From play-based Kreedo pre-primary to 100% CBSE board distinctions across Nursery to Class XII, every child blossoms with confidence.
                    </p>

                    <!-- Cheerful Action Buttons -->
                    <div class="d-flex flex-wrap gap-2 gap-sm-3 mb-3">
                        <a id="lnkHeroAdmission" runat="server" target="_blank" class="c3-cta-primary">
                            <i class="bi bi-stars"></i>
                            <span>Enroll for <%: Chetancbsewebsite.BLL.SiteSettingsService.GetAcademicSession() %> (ERP)</span>
                        </a>
                        <a href="~/StudentLife/Activities.aspx" runat="server" class="c3-cta-secondary">
                            <i class="bi bi-palette"></i>
                            <span>Life Inside CPS</span>
                        </a>
                    </div>

                    <!-- Micro Feature Tags -->
                    <div class="d-flex flex-wrap gap-3">
                        <div class="d-flex align-items-center gap-2 small text-light opacity-90">
                            <i class="bi bi-check-circle-fill" style="color: var(--c3-yellow);"></i>100% ClassEdge Tech
                        </div>
                        <div class="d-flex align-items-center gap-2 small text-light opacity-90">
                            <i class="bi bi-check-circle-fill" style="color: var(--c3-mint);"></i>Taekwondo & Skating
                        </div>
                        <div class="d-flex align-items-center gap-2 small text-light opacity-90">
                            <i class="bi bi-check-circle-fill" style="color: var(--c3-coral);"></i>Safe GPS Bus Fleet
                        </div>
                    </div>
                </div>

                <!-- Right: Responsive Dynamic Carousel beside Heading -->
                <div class="col-lg-7" data-aos="fade-left">
                    <div id="cpsCampusCarousel"
                         class="carousel slide cps-hero-carousel"
                         data-bs-ride="carousel"
                         data-bs-interval="5500"
                         data-bs-pause="hover"
                         data-bs-touch="true"
                         role="region"
                         aria-roledescription="carousel"
                         aria-label="Chetan Public School Campus Highlights">

                        <div class="carousel-inner">
                            <asp:Repeater ID="rptCarouselSlides" runat="server">
                                <ItemTemplate>
                                    <div class='<%# Container.ItemIndex == 0 ? "carousel-item active" : "carousel-item" %>'>
                                        <div class="cps-hero-slide">
                                            <img src='<%# ResolveUrl(Eval("ImageUrl").ToString()) %>'
                                                 alt='<%# Server.HtmlEncode(Eval("ImageAlt").ToString()) %>'
                                                 width="960" height="540"
                                                 loading='<%# Container.ItemIndex == 0 ? "eager" : "lazy" %>'
                                                 fetchpriority='<%# Container.ItemIndex == 0 ? "high" : "auto" %>'
                                                 decoding="async"
                                                 onerror="this.onerror=null;this.src='https://images.unsplash.com/photo-1577896851231-70ef18881754?auto=format&fit=crop&w=960&q=75&fm=webp';" />
                                            <div class="cps-hero-slide-scrim"></div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>

                        <!-- Navigation Arrows -->
                        <button class="cps-hero-nav cps-hero-prev" type="button" data-bs-target="#cpsCampusCarousel" data-bs-slide="prev" aria-label="Previous slide">
                            <i class="bi bi-chevron-left" aria-hidden="true"></i>
                        </button>
                        <button class="cps-hero-nav cps-hero-next" type="button" data-bs-target="#cpsCampusCarousel" data-bs-slide="next" aria-label="Next slide">
                            <i class="bi bi-chevron-right" aria-hidden="true"></i>
                        </button>

                        <!-- Dash Pagination Indicators -->
                        <div class="cps-hero-indicators" role="tablist" aria-label="Slide pagination">
                            <asp:Repeater ID="rptCarouselIndicators" runat="server">
                                <ItemTemplate>
                                    <button type="button"
                                            data-bs-target="#cpsCampusCarousel"
                                            data-bs-slide-to='<%# Container.ItemIndex %>'
                                            class='<%# Container.ItemIndex == 0 ? "active" : "" %>'
                                            aria-current='<%# Container.ItemIndex == 0 ? "true" : "false" %>'
                                            aria-label='<%# "Go to slide " + (Container.ItemIndex + 1) %>'>
                                    </button>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- 2. A DAY IN THE LIFE AT CPS (Engaging Interactive Timeline) -->
    <section class="py-5 bg-white">
        <div class="container py-4">
            <div class="text-center max-w-700 mx-auto mb-5" data-aos="fade-up">
                <span class="c3-sticker c3-sticker-purple mb-2">Daily Experience</span>
                <h2 class="display-6 fw-bold text-dark c3-font-heading">A Day in the Life of a CPS Student</h2>
                <p class="text-muted">A harmonious schedule balanced between deep intellectual inquiry, joyous play, and character building.</p>
            </div>

            <div class="row g-4">
                <!-- Step 1 -->
                <div class="col-md-6 col-lg" data-aos="fade-up" data-aos-delay="100">
                    <div class="c3-step-card text-center" style="border-top: 4px solid var(--c3-yellow);">
                        <span class="c3-time-badge c3-sticker-yellow">8:30 AM</span>
                        <div class="fs-1 mb-2">🧘</div>
                        <h5 class="fw-bold text-dark c3-font-heading">Assembly & Yoga</h5>
                        <p class="small text-muted mb-0">Mindfulness, national anthem, news recitation, and morning prayer.</p>
                    </div>
                </div>

                <!-- Step 2 -->
                <div class="col-md-6 col-lg" data-aos="fade-up" data-aos-delay="200">
                    <div class="c3-step-card text-center" style="border-top: 4px solid var(--c3-teal);">
                        <span class="c3-time-badge" style="background: var(--c3-teal); color: #fff;">10:00 AM</span>
                        <div class="fs-1 mb-2">💻</div>
                        <h5 class="fw-bold text-dark c3-font-heading">Smart Learning</h5>
                        <p class="small text-muted mb-0">Tata ClassEdge visual modules and interactive concept mastery.</p>
                    </div>
                </div>

                <!-- Step 3 -->
                <div class="col-md-6 col-lg" data-aos="fade-up" data-aos-delay="300">
                    <div class="c3-step-card text-center" style="border-top: 4px solid var(--c3-mint);">
                        <span class="c3-time-badge c3-sticker-mint">1:00 PM</span>
                        <div class="fs-1 mb-2">🍎</div>
                        <h5 class="fw-bold text-dark c3-font-heading">Lunch & Connect</h5>
                        <p class="small text-muted mb-0">Nutritious meals, polite dining etiquette, and green campus play.</p>
                    </div>
                </div>

                <!-- Step 4 -->
                <div class="col-md-6 col-lg" data-aos="fade-up" data-aos-delay="400">
                    <div class="c3-step-card text-center" style="border-top: 4px solid var(--c3-purple);">
                        <span class="c3-time-badge c3-sticker-purple">2:30 PM</span>
                        <div class="fs-1 mb-2">🔬</div>
                        <h5 class="fw-bold text-dark c3-font-heading">STEM & Robotics</h5>
                        <p class="small text-muted mb-0">Hands-on science experiments and computational coding logic.</p>
                    </div>
                </div>

                <!-- Step 5 -->
                <div class="col-md-6 col-lg" data-aos="fade-up" data-aos-delay="500">
                    <div class="c3-step-card text-center" style="border-top: 4px solid var(--c3-coral);">
                        <span class="c3-time-badge c3-sticker-coral">4:00 PM</span>
                        <div class="fs-1 mb-2">🥋</div>
                        <h5 class="fw-bold text-dark c3-font-heading">Sports & Arts</h5>
                        <p class="small text-muted mb-0">Taekwondo, skating, basketball, music, and joyful dismissal.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- 3. THE 4 STAGES OF CHILD GROWTH -->
    <section class="py-5" style="background: #f1f5f9;">
        <div class="container py-4">
            <div class="text-center max-w-700 mx-auto mb-5" data-aos="fade-up">
                <span class="c3-sticker c3-sticker-mint mb-2">Curriculum Stages</span>
                <h2 class="display-6 fw-bold text-dark c3-font-heading">Growing with Chetan Public School</h2>
                <p class="text-muted">A nurturing pathway from early childhood wonder to confident high school accomplishment.</p>
            </div>

            <div class="row g-4">
                <div class="col-md-6 col-lg-3" data-aos="fade-up" data-aos-delay="100">
                    <div class="card h-100 border-0 p-4 rounded-4 shadow-sm" style="border-top: 5px solid var(--c3-yellow) !important;">
                        <span class="badge bg-warning text-dark align-self-start fw-bold mb-3 px-3 py-1">STAGE 1</span>
                        <h4 class="fw-bold text-dark c3-font-heading">Little Explorers</h4>
                        <div class="text-muted small mb-2 fw-semibold">Nursery, LKG & UKG</div>
                        <p class="small text-muted mb-0">Kreedo play-based toys, phonics immersion, and social bonding in a gentle environment.</p>
                    </div>
                </div>

                <div class="col-md-6 col-lg-3" data-aos="fade-up" data-aos-delay="200">
                    <div class="card h-100 border-0 p-4 rounded-4 shadow-sm" style="border-top: 5px solid var(--c3-teal) !important;">
                        <span class="badge bg-info text-white align-self-start fw-bold mb-3 px-3 py-1">STAGE 2</span>
                        <h4 class="fw-bold text-dark c3-font-heading">Creative Thinkers</h4>
                        <div class="text-muted small mb-2 fw-semibold">Classes I to V</div>
                        <p class="small text-muted mb-0">Interactive smart screens, communicative English mastery, mental math, and arts & craft.</p>
                    </div>
                </div>

                <div class="col-md-6 col-lg-3" data-aos="fade-up" data-aos-delay="300">
                    <div class="card h-100 border-0 p-4 rounded-4 shadow-sm" style="border-top: 5px solid var(--c3-mint) !important;">
                        <span class="badge bg-success text-white align-self-start fw-bold mb-3 px-3 py-1">STAGE 3</span>
                        <h4 class="fw-bold text-dark c3-font-heading">Young Innovators</h4>
                        <div class="text-muted small mb-2 fw-semibold">Classes VI to VIII</div>
                        <p class="small text-muted mb-0">Physics and chemistry labs, microcontrollers, 4-house competitions, and sports leagues.</p>
                    </div>
                </div>

                <div class="col-md-6 col-lg-3" data-aos="fade-up" data-aos-delay="400">
                    <div class="card h-100 border-0 p-4 rounded-4 shadow-sm" style="border-top: 5px solid var(--c3-coral) !important;">
                        <span class="badge bg-danger text-white align-self-start fw-bold mb-3 px-3 py-1">STAGE 4</span>
                        <h4 class="fw-bold text-dark c3-font-heading">Future Leaders</h4>
                        <div class="text-muted small mb-2 fw-semibold">Classes IX to XII</div>
                        <p class="small text-muted mb-0">CBSE board excellence, IIT/NEET foundation with Chetan PU Science College, and career mentorship.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- 4. PARENT LOVE WALL (Testimonials) -->
    <section class="py-5 bg-white">
        <div class="container py-4">
            <div class="text-center max-w-700 mx-auto mb-5" data-aos="fade-up">
                <span class="c3-sticker c3-sticker-coral mb-2">Parent Feedback</span>
                <h2 class="display-6 fw-bold text-dark c3-font-heading">Voices of Our School Family</h2>
                <p class="text-muted">Hear from families whose children thrive inside the classrooms and playgrounds of Chetan Public School.</p>
            </div>

            <div class="c3-testimonial-shell" id="cpsTestimonialCarousel" role="region" aria-roledescription="carousel" aria-label="Parent Testimonials">
                <button type="button" id="btnTestimonialPrev" class="c3-testimonial-nav" aria-label="Previous testimonial">
                    <i class="bi bi-chevron-left" aria-hidden="true"></i>
                </button>

                <div class="c3-testimonial-viewport" id="cpsTestimonialViewport">
                    <div class="c3-testimonial-track" id="cpsTestimonialTrack">
                        <asp:Repeater ID="rptParentTestimonials" runat="server">
                            <ItemTemplate>
                                <div class="c3-testimonial-slide">
                                    <div class="c3-love-bubble h-100 d-flex flex-column justify-content-between">
                                        <div>
                                            <div class="text-warning mb-2 fs-5">
                                                <%# GetStarHtml(Convert.ToInt32(Eval("Rating"))) %>
                                            </div>
                                            <p class="text-secondary small fst-italic mb-4">
                                                "<%# Eval("TestimonialText") %>"
                                            </p>
                                        </div>
                                        <div class="d-flex align-items-center gap-3 pt-2">
                                            <%# !string.IsNullOrEmpty(Eval("PhotoUrl") as string) ?
                                                "<img src='" + ResolveUrl(Eval("PhotoUrl").ToString()) + "' alt='" + Eval("ParentName") + "' width='44' height='44' loading='lazy' decoding='async' class='rounded-circle shadow-sm flex-shrink-0' style='width: 44px; height: 44px; object-fit: cover;' />" :
                                                "<div class='rounded-circle text-white d-flex align-items-center justify-content-center fw-bold flex-shrink-0' style='width: 44px; height: 44px; background: " + GetAvatarColor(Container.ItemIndex) + "; font-size: 0.95rem;'>" + 
                                                Chetancbsewebsite.BLL.TestimonialService.GetInitials(Eval("ParentName").ToString()) + "</div>" %>
                                            <div class="min-w-0">
                                                <h6 class="fw-bold text-dark mb-0 c3-font-heading"><%# Eval("ParentName") %></h6>
                                                <small class="text-muted"><%# Eval("ChildClass") %></small>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>

                <button type="button" id="btnTestimonialNext" class="c3-testimonial-nav" aria-label="Next testimonial">
                    <i class="bi bi-chevron-right" aria-hidden="true"></i>
                </button>
            </div>
            <div class="c3-testimonial-dots" id="cpsTestimonialDots" role="tablist" aria-label="Testimonial pagination"></div>
        </div>
    </section>

        <!-- 5. NOTICE BOARD & CIRCULARS (Dynamic Repeater) -->
    <section class="py-5" style="background: #f8fafc;">
        <div class="container py-4">
            <div class="c3-notices-header d-flex flex-nowrap justify-content-between align-items-center gap-2 mb-4">
                <div class="c3-notices-title-wrap">
                    <span class="c3-sticker c3-sticker-yellow mb-2">School Updates</span>
                    <h2 class="display-6 fw-bold text-dark c3-font-heading mb-0">Notices & Circulars</h2>
                </div>
                <a href="~/News/NewsEvents.aspx" runat="server" class="btn btn-outline-dark rounded-pill c3-notices-viewall">View All Circulars <i class="bi bi-arrow-right"></i>
                </a>
            </div>

            <div class="row g-4">
                <asp:Repeater ID="rptFeaturedNews" runat="server">
                    <ItemTemplate>
                        <div class="col-md-6 col-lg-3" data-aos="fade-up">
                            <div class="c3-pin-card">
                                <div class="d-flex justify-content-between align-items-center mb-2">
                                    <span class="badge bg-light text-primary border"><%# Eval("Category") %></span>
                                    <small class="text-muted"><%# Eval("PublishedDate", "{0:dd MMM yyyy}") %></small>
                                </div>
                                <h5 class="fw-bold text-dark mb-2 c3-font-heading" style="min-height: 48px;"><%# Eval("Title") %></h5>
                                <p class="small text-muted mb-3 flex-grow-1"><%# Eval("Summary") != DBNull.Value ? Eval("Summary") : "" %></p>
                                <div class="pt-2 border-top d-flex justify-content-between align-items-center">
                                    <a href='<%# ResolveUrl("~/News/NewsDetail.aspx?id=" + Eval("NewsId")) %>' class="small fw-bold text-decoration-none" style="color: var(--c3-teal);">Read Circular <i class="bi bi-arrow-right"></i>
                                    </a>
                                    <%# !string.IsNullOrEmpty(Eval("AttachmentUrl")?.ToString()) ? "<span class='badge bg-danger'><i class='bi bi-file-earmark-pdf me-1'></i>PDF</span>" : "" %>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

    <!-- 6. HIGH CONVERTING ADMISSIONS RIBBON (Dynamic ERP / Drive Link) -->
    <section class="py-5 text-white text-center" style="background: linear-gradient(135deg, #0f172a 0%, #1e293b 50%, #0d9488 100%);">
        <div class="container py-4">
            <span class="badge bg-warning text-dark px-3 py-2 fw-bold text-uppercase mb-3">Academic Session <%: Chetancbsewebsite.BLL.SiteSettingsService.GetAcademicSession() %></span>

            <h2 class="display-6 text-light fw-bold c3-font-heading mb-3">Give Your Child the Foundation They Deserve</h2>
            <p class="lead text-light opacity-90 max-w-700 mx-auto mb-4">
                Admissions are open from Nursery to Class XII. Download the complete prospectus and apply through our integrated ERP portal.
           
            </p>
       
            <div class="c3-bottom-cta-row">
                <a id="lnkBottomAdmission" runat="server" target="_blank" class="c3-bottom-cta-pill c3-sticker-yellow">
                    <i class="bi bi-mortarboard-fill"></i>
                    <span>Apply via ERP / Google Drive</span>
                </a>
                <a href="~/Contact/ContactUs.aspx" runat="server" class="c3-bottom-cta-pill c3-sticker-coral">
                    <i class="bi bi-star-fill"></i>
                    <span>Campus Visit &amp; Tour</span>
                </a>
            </div>
        </div>
    </section>

    <!-- 7. Dynamic Notice Modal with Photo Upload -->
    <asp:Panel ID="pnlNoticeModal" runat="server" Visible="false">
        <div class="modal fade" id="schoolNoticeModal" tabindex="-1" aria-labelledby="schoolNoticeModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-lg">
                <div class="modal-content border-0 shadow-lg rounded-4 overflow-hidden">
                    <div class="modal-header cps-modal-header">
                        <h5 class="modal-title cps-modal-title c3-font-heading" id="schoolNoticeModalLabel">
                            <i class="bi bi-megaphone-fill" aria-hidden="true"></i>
                            <span><asp:Literal ID="litModalTitle" runat="server" /></span>
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body p-0 text-center">
                        <asp:Image ID="imgModalPhoto" runat="server" AlternateText="Chetan Public School Official Announcement" width="800" height="400" CssClass="img-fluid w-100" Style="max-height: 480px; height: auto; object-fit: contain; background-color: #1D3557;" />
                        <div class="p-2 pb-3 text-start">
                            <p class="lead fs-6 mb-3 text-dark">
                                <asp:Literal ID="litModalDescription" runat="server" />
                            </p>
                            <div class="cps-modal-footer-row">
                                <span class="cps-modal-bulletin">
                                    <i class="bi bi-info-circle"></i>
                                    <span>Chetan Public School Official Bulletin</span>
                                </span>
                                <asp:HyperLink ID="lnkModalAction" runat="server" Target="_blank" CssClass="cps-modal-cta">
                                    <i class="bi bi-arrow-up-right-circle"></i>
                                    <asp:Literal ID="litModalActionText" runat="server" Text="Learn More" />
                                </asp:HyperLink>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </asp:Panel>
    <script src="<%= ResolveUrl("~/Assets/js/home.min.js?v=20261223") %>" defer></script>
</asp:Content>