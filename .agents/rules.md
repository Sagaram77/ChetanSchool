# Chetan Public School Website - Workspace Rules & Instructions

You are working on the Chetan Public School (CBSE), Hubballi official web portal for the Dyavappanavar - Valasang Educational & Academic Trust.

## Key Principles & Conventions
1. **Tech Stack:** ASP.NET Web Forms (.NET Framework 4.7.2, C#) with ADO.NET (`DbHelper.cs`) connected to SQL Server on `SAGAR-M-DELL` (Database: `Chetancbsehubli`).
2. **Design System:** Concept 3 ("Vibrant Playground of Curiosity") utilizing Google Fonts Fredoka (headings) & Urbanist (body), soft pill badges, rounded cards (20px), and AOS scroll animations.
3. **Master Page:** `MasterPages/Site.Master` features a sticky brand header row (`.header-brand-section`) with a strictly constrained 75x75px school logo emblem and single-line motto.
4. **Admissions & Messages Policy:**
   - Online admissions are routed to the official external ERP/Google Drive link managed in `Admin/ManageAdmissionLink.aspx`.
   - The "Send Us a Message" inquiry form was discontinued on the contact page and replaced by direct phone, email, and campus visiting details.
5. **Parent Testimonials:** Managed dynamically via `Admin/ManageTestimonials.aspx` and rendered dynamically on `Default.aspx` via `TestimonialService.cs`.
6. **Detailed Architecture & Changelog:** Consult `PROJECT_CONTEXT.md` in the project root for comprehensive history and technical reference.
