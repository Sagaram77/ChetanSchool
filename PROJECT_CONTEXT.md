# Chetan Public School (CBSE) - Project Context & Conversation History

This document preserves the complete knowledge base, technical decisions, database architecture, and development trajectory of the Chetan Public School website developed for **Dyavappanavar - Valasang Educational & Academic Trust**, Hubballi.

---

## 1. Project Overview & Environment
- **Project Name:** Chetan Public School Website & Admin Portal
- **Framework:** ASP.NET Web Forms (.NET Framework 4.7.2, C#)
- **Solution File:** `D:\Working Projects\Chetancbsewebsite\Chetancbsewebsite.sln`
- **Project File:** `D:\Working Projects\Chetancbsewebsite\Chetancbsewebsite.csproj`
- **Database Engine:** Microsoft SQL Server
- **Server Name:** `SAGAR-M-DELL`
- **Database Name:** `Chetancbsehubli`
- **Authentication:** Windows Integrated Security (`Trusted_Connection=True;`)

---

## 2. Design System & Frontend Evolution
The school principal requested a modern, vibrant, and child-centric website taking inspiration from modern educational platforms (such as Chetan Smart Campus):
- **Selected Design Concept:** **Concept 3 ("The Vibrant Playground of Curiosity")** – Promoted to `Default.aspx`.
- **Typography:**
  - Headings: Google Font **Fredoka** (`c3-font-heading`)
  - Body Copy: Google Font **Urbanist** (`var(--font-sans)`)
- **Color Palette:**
  - Deep Academic Navy (`#0b2545`)
  - Vibrant Coral (`#ff6b6b`)
  - Sunshine Yellow (`#ffd166`)
  - Mint Emerald (`#06d6a0`)
  - Warm Amber (`#f59e0b`)
- **UI Components:**
  - Pill badges and stickers (`.c3-sticker`, `.badge`)
  - Soft elevated cards with rounded corners (`border-radius: 20px`)
  - AOS (Animate On Scroll) library integration for smooth reveal animations
  - Modern hero slider with Quick Action cards
  - Dynamic Right-to-Left scrolling Notices Ticker with pause-on-hover

---

## 3. Database Architecture (SQL Server `Chetancbsehubli`)
The database contains 11 core production tables:
1. `AdminUsers`: Administrator credentials with salt-hashed password security.
2. `SiteSettings`: Key-value configuration for global parameters, admission ERP form URLs, and contact info.
3. `PopupNotice`: Home popup modal notices (title, description, image, action button).
4. `NewsEvents`: Circulars, event notifications, categories, and ticker flags.
5. `PhotoAlbums`: Photo album categories and metadata.
6. `AlbumPhotos`: Individual photos belonging to albums.
7. `StaffDirectory`: Complete faculty and administrative staff directory with designations, qualifications, and photos.
8. `MandatoryDisclosures`: CBSE mandated disclosure categories and PDF attachments.
9. `Facilities`: Campus amenities and infrastructure modules.
10. `ContactMessages`: Historical contact messages repository.
11. `ParentTestimonials`: **(Newly Added)** Parent reviews and testimonials:
    - `TestimonialId` (INT IDENTITY PRIMARY KEY)
    - `ParentName` (NVARCHAR(150))
    - `ChildClass` (NVARCHAR(100))
    - `Rating` (INT, 1 to 5 stars)
    - `TestimonialText` (NVARCHAR(MAX))
    - `PhotoUrl` (NVARCHAR(300), nullable)
    - `DisplayOrder` (INT)
    - `IsActive` (BIT)
    - `CreatedDate` (DATETIME)

---

## 4. Master Pages & Site Hierarchy
- **Public Master Page:** `MasterPages/Site.Master`
  - Sticky School Brand Header Row (`.header-brand-section`) pinned to `top: 0`
  - Strictly constrained official emblem (`75x75px` on desktop, `52x52px` on mobile)
  - Single-line motto: `"OUR MOTTO – Moulding Minds to Excel"`
  - Admissions CTA button
  - Non-sticky dark blue Navigation Bar (`.main-navbar`)
  - Dynamic News & Notices ticker with single-line `View All` button
  - Footer with quick links, CBSE affiliation information, and copyright
- **Admin Master Page:** `Admin/Admin.Master`
  - Secured backend layout with sidebar navigation to all management modules
- **Inner Pages (28 Total):**
  - About Us: `AboutUs.aspx`, `VisionMission.aspx`, `PrincipalsDesk.aspx`, `VicePrincipalsDesk.aspx`, `Management.aspx`, `ManagingCommittee.aspx`
  - Academics: `Curriculum.aspx`, `CompetitiveCoaching.aspx`, `Faculty.aspx`, `AcademicCalendar.aspx`, `BooksList.aspx`
  - Campus: `Facilities.aspx`, `Laboratories.aspx`, `Library.aspx`, `Transport.aspx`
  - Student Life: `HouseSystem.aspx`, `Activities.aspx`, `Sports.aspx`, `Achievements.aspx`
  - Media & CBSE: `PhotoGallery.aspx`, `VideoGallery.aspx`, `MandatoryDisclosure.aspx`
  - Admissions: `AdmissionProcedure.aspx`, `FeeStructure.aspx`
  - News: `NewsEvents.aspx`, `NewsDetail.aspx`
  - Contact: `ContactUs.aspx`

---

## 5. Recent Key Enhancements & Fixes
1. **Header Motto Single Line:** Formatted as `white-space: nowrap` inside an inline-flex pill in `Site.Master`.
2. **Notices View All Button Single Line:** Added `text-nowrap` and `white-space: nowrap !important` preventing vertical breaking.
3. **School Logo Constrain:** Standardized inline attributes and CSS so the 1024px official logo stays at exactly 75×75px without covering the screen.
4. **Removal of "Send Us a Message":** Discontinued the online contact inquiry form from `Contact/ContactUs.aspx` and `Admin/ManageContact.aspx`. Contact page now showcases detailed visiting hours, helpline numbers, and an interactive campus location map.
5. **Admin Login Logo Path:** Fixed relative path on `Admin/Login.aspx` to `<%= ResolveUrl("~/Assets/images/logo.png") %>`.
6. **Sticky School Brand Row:** `.header-brand-section` is set to `position: sticky; top: 0; z-index: 1040;` while the navbar is relative.
7. **Dynamic Parent Testimonials:**
   - Full CRUD admin module at `Admin/ManageTestimonials.aspx` with image preview and fallback initials.
   - Dynamic binding on `Default.aspx` in the "Voices of Our School Family" section.
   - Built service methods in `BLL/TestimonialService.cs`.
8. **Principal & Vice Principal Desk Dynamic Photos:**
   - `About/PrincipalsDesk.aspx` and `About/VicePrincipalsDesk.aspx` dynamically fetch leadership photos and credentials from `StaffDirectory` via `StaffService.cs`.

---

## 6. How to Build & Run
- **Build Solution:**
  `msbuild Chetancbsewebsite.sln /p:Configuration=Debug /t:Rebuild`
- **IIS Express Port:** Port `44345` (or configured via Visual Studio / IIS Express `applicationhost.config`).
