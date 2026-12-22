<%@ Page Title="Home - Chetan Public School | CBSE Affiliated | Moulding Minds to Excel" Language="C#" MasterPageFile="~/MasterPages/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Chetancbsewebsite.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        /* ---------------- Concept 3: The Vibrant Playground of Curiosity ---------------- */
        :root {
            --c3-teal: #00b4d8;
            --c3-mint: #06d6a0;
            --c3-coral: #ff6b6b;
            --c3-yellow: #ffd166;
            --c3-purple: #8338ec;
            --c3-dark: #0f172a;
            --c3-bg: #f8fafc;
        }

        /* ---------------- Playful Creative Hero ---------------- */
        .c3-hero {
            background: radial-gradient(circle at 90% 10%, rgba(255, 209, 102, 0.2) 0%, transparent 40%), radial-gradient(circle at 10% 80%, rgba(6, 214, 160, 0.15) 0%, transparent 40%), linear-gradient(135deg, #0f172a 0%, #1e293b 50%, #0d9488 100%);
            color: #ffffff;
            padding: 85px 0 115px;
            position: relative;
            overflow: hidden;
        }

        .c3-sticker {
            display: inline-flex;
            align-items: center;
            gap: clamp(4px, 1.2vw, 8px);
            padding: clamp(5px, 1.3vw, 8px) clamp(10px, 2.4vw, 18px);
            border-radius: 50px;
            font-size: clamp(0.66rem, 2.2vw, 0.86rem);
            font-weight: 700;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.15);
            transition: transform 0.3s ease;
        }

        .c3-sticker-coral {
            background: var(--c3-coral);
            color: #ffffff;
        }

        .c3-sticker-mint {
            background: var(--c3-mint);
            color: #0f172a;
        }

        .c3-sticker-yellow {
            background: var(--c3-yellow);
            color: #0f172a;
        }

        .c3-sticker-purple {
            background: var(--c3-purple);
            color: #ffffff;
        }

        .c3-hero-stickers {
            display: flex;
            flex-wrap: nowrap;
            align-items: center;
            gap: clamp(4px, 0.6vw, 8px);
            width: 100%;
            max-width: 100%;
        }

        .c3-hero-stickers .c3-sticker {
            flex: 0 0 auto;
            white-space: nowrap;
            gap: clamp(3px, 0.45vw, 6px);
            padding: clamp(4px, 0.55vw, 7px) clamp(7px, 0.85vw, 13px);
            font-size: clamp(0.58rem, 0.76vw, 0.78rem);
            line-height: 1.2;
        }

        .c3-hero-stickers .c3-sticker .bi {
            flex-shrink: 0;
        }

        @media (min-width: 992px) and (max-width: 1199.98px) {
            .c3-hero-stickers .c3-sticker {
                padding: 4px 8px;
                font-size: 0.62rem;
                gap: 4px;
            }
        }

        @media (max-width: 991.98px) {
            .c3-hero-stickers .c3-sticker {
                padding: clamp(4px, 1vw, 7px) clamp(6px, 1.7vw, 13px);
                font-size: clamp(0.52rem, 2.05vw, 0.78rem);
            }
        }

        .c3-notices-header {
            min-width: 0;
        }

        .c3-notices-title-wrap {
            min-width: 0;
            flex: 1 1 auto;
        }

        .c3-notices-title-wrap h2 {
            font-size: clamp(1.15rem, 3.8vw, 2.2rem);
            line-height: 1.2;
        }

        .c3-notices-viewall {
            white-space: nowrap !important;
            flex-shrink: 0 !important;
            font-size: clamp(0.72rem, 2.4vw, 0.92rem) !important;
            padding: clamp(6px, 1.4vw, 8px) clamp(10px, 2.4vw, 18px) !important;
        }

        /* ---------------- Hero Right-Side Responsive Carousel ---------------- */
        .c3-hero {
            padding: clamp(16px, 1.8vw, 28px) 0 clamp(20px, 2.2vw, 34px);
            overflow-x: hidden;
            overflow-x: clip;
        }

        @media (min-width: 1200px) {
            .c3-hero .container {
                max-width: min(95vw, 1520px);
            }
        }

        @media (min-width: 1680px) {
            .c3-hero .container {
                max-width: min(94vw, 1780px);
            }
        }

        .c3-hero-title {
            font-size: clamp(1.42rem, 3vw, 3.25rem);
            font-weight: 700;
            line-height: 1.18;
            letter-spacing: -0.01em;
            color: #ffffff !important;
            text-shadow: 0 2px 14px rgba(0, 0, 0, 0.25);
            margin-bottom: clamp(10px, 1.8vw, 16px);
        }

        .c3-cta-primary,
        .c3-cta-secondary {
            display: inline-flex;
            align-items: center;
            gap: clamp(5px, 1.4vw, 8px);
            padding: clamp(8px, 1.9vw, 11px) clamp(14px, 3vw, 24px);
            border-radius: 50px;
            font-size: clamp(0.76rem, 2.4vw, 0.94rem);
            font-weight: 700;
            letter-spacing: 0.01em;
            text-decoration: none !important;
            box-shadow: 0 8px 22px rgba(0, 0, 0, 0.22);
            transition: transform 0.25s ease, box-shadow 0.25s ease, background 0.25s ease, border-color 0.25s ease, color 0.25s ease;
        }

        .c3-cta-primary {
            background: linear-gradient(135deg, #E76F51 0%, #F4845F 100%);
            color: #ffffff !important;
            border: 1.5px solid rgba(255, 255, 255, 0.25);
            box-shadow: 0 8px 24px rgba(231, 111, 81, 0.42);
        }

        .c3-cta-primary:hover,
        .c3-cta-primary:focus-visible {
            background: linear-gradient(135deg, #D95E40 0%, #E76F51 100%);
            transform: translateY(-2px);
            box-shadow: 0 12px 30px rgba(231, 111, 81, 0.55);
            color: #ffffff !important;
        }

        .c3-cta-secondary {
            background: rgba(255, 255, 255, 0.14);
            color: #ffffff !important;
            border: 1.5px solid rgba(255, 255, 255, 0.42);
            backdrop-filter: blur(8px);
            -webkit-backdrop-filter: blur(8px);
        }

        .c3-cta-secondary:hover,
        .c3-cta-secondary:focus-visible {
            background: var(--c3-yellow);
            border-color: var(--c3-yellow);
            color: #0f172a !important;
            transform: translateY(-2px);
            box-shadow: 0 12px 28px rgba(255, 209, 102, 0.35);
        }

        .cps-hero-carousel {
            position: relative;
            width: 100%;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 24px 55px rgba(0, 0, 0, 0.38);
            border: 1px solid rgba(255, 255, 255, 0.16);
            background: #0f172a;
        }

        .cps-hero-carousel .carousel-inner {
            touch-action: pan-y;
        }

        .cps-hero-carousel .carousel-item {
            transition: transform 0.65s cubic-bezier(0.22, 1, 0.36, 1);
        }

        .cps-hero-slide {
            position: relative;
            width: 100%;
            height: clamp(300px, 51vh, 540px);
            overflow: hidden;
            background: #0f172a;
        }

        .cps-hero-slide img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            object-position: center;
            display: block;
            transition: transform 0.8s cubic-bezier(0.22, 1, 0.36, 1);
        }

        .cps-hero-carousel .carousel-item.active .cps-hero-slide img {
            transform: scale(1.015);
        }

        .cps-hero-slide-scrim {
            position: absolute;
            inset: 0;
            background: linear-gradient(180deg, rgba(15, 23, 42, 0.05) 0%, rgba(15, 23, 42, 0.05) 62%, rgba(15, 23, 42, 0.55) 100%);
            pointer-events: none;
        }

        /* Clean Chevron Arrows matching Reference 2 */
        .cps-hero-nav {
            position: absolute;
            top: 50%;
            transform: translateY(-50%);
            z-index: 5;
            width: 44px;
            height: 44px;
            border-radius: 50%;
            border: 1px solid rgba(255, 255, 255, 0.35);
            background: rgba(29, 53, 87, 0.56);
            backdrop-filter: blur(6px);
            -webkit-backdrop-filter: blur(6px);
            color: #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            cursor: pointer;
            transition: background-color 0.25s ease, border-color 0.25s ease, color 0.25s ease, transform 0.25s ease;
        }

        .cps-hero-nav:hover,
        .cps-hero-nav:focus-visible {
            background: #E76F51;
            border-color: #E76F51;
            color: #ffffff;
            transform: translateY(-50%) scale(1.08);
            outline: 2px solid #ffd166;
            outline-offset: 2px;
        }

        .cps-hero-prev {
            left: 14px;
        }

        .cps-hero-next {
            right: 14px;
        }

        /* Horizontal Dash Pagination Indicators matching Reference 2 */
        .cps-hero-indicators {
            position: absolute;
            bottom: 16px;
            left: 50%;
            transform: translateX(-50%);
            z-index: 5;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            margin: 0;
            padding: 0;
            list-style: none;
        }

        .cps-hero-indicators button {
            width: 26px;
            height: 3.5px;
            padding: 0;
            border: none;
            border-radius: 2px;
            background: rgba(255, 255, 255, 0.45);
            cursor: pointer;
            transition: background-color 0.3s ease, width 0.3s ease;
        }

        .cps-hero-indicators button.active {
            width: 32px;
            background: #ffffff;
        }

        .cps-hero-indicators button:focus-visible {
            outline: 2px solid #ffd166;
            outline-offset: 3px;
        }

        /* Tablet (768px - 991.98px) */
        @media (max-width: 991.98px) {
            .cps-hero-slide {
                height: auto;
                aspect-ratio: 16 / 9;
            }
        }

        /* Mobile (< 768px) */
        @media (max-width: 767.98px) {
            .cps-hero-carousel {
                border-radius: 14px;
            }

            .cps-hero-slide {
                height: auto;
                aspect-ratio: 16 / 10;
            }

            .cps-hero-nav {
                width: 36px;
                height: 36px;
                font-size: 1.2rem;
            }

            .cps-hero-prev {
                left: 8px;
            }

            .cps-hero-next {
                right: 8px;
            }

            .cps-hero-indicators {
                bottom: 12px;
                gap: 6px;
            }

            .cps-hero-indicators button {
                width: 20px;
                height: 3px;
            }

            .cps-hero-indicators button.active {
                width: 26px;
            }
        }

        @media (prefers-reduced-motion: reduce) {
            .cps-hero-carousel .carousel-item,
            .cps-hero-slide img,
            .cps-hero-nav,
            .cps-hero-indicators button {
                transition: none !important;
            }
        }

        /* Circular Hero Image Showcase */
        .c3-circle-frame {
            width: 390px;
            height: 390px;
            border-radius: 50%;
            border: 8px solid rgba(255, 255, 255, 0.2);
            overflow: hidden;
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.4);
            margin: auto;
            position: relative;
        }

            .c3-circle-frame img {
                width: 100%;
                height: 100%;
                object-fit: cover;
                transition: transform 0.6s ease;
            }

            .c3-circle-frame:hover img {
                transform: scale(1.08);
            }

        .c3-float-tag {
            position: absolute;
            z-index: 10;
            padding: 10px 18px;
            border-radius: 50px;
            font-weight: 700;
            font-size: 0.85rem;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.25);
            display: flex;
            align-items: center;
            gap: 8px;
            animation: c3Float 4s ease-in-out infinite;
        }

        @keyframes c3Float {
            0%, 100% {
                transform: translateY(0);
            }

            50% {
                transform: translateY(-10px);
            }
        }

        .c3-tag-top {
            top: 15px;
            left: -10px;
        }

        .c3-tag-bottom {
            bottom: 20px;
            right: -15px;
            animation-delay: 2s;
        }

        /* ---------------- Day in the Life Step Cards ---------------- */
        .c3-step-card {
            background: #ffffff;
            border-radius: 20px;
            padding: 28px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
            border: 1px solid #e2e8f0;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
            height: 100%;
        }

            .c3-step-card:hover {
                transform: translateY(-8px);
                box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            }

        .c3-time-badge {
            font-weight: 800;
            font-size: 0.85rem;
            padding: 4px 12px;
            border-radius: 30px;
            display: inline-block;
            margin-bottom: 14px;
        }

        /* ---------------- Testimonial Wall ---------------- */
        .c3-love-bubble {
            background: #ffffff;
            border-radius: 24px;
            padding: 32px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.06);
            border: 1px solid #f1f5f9;
            height: 100%;
            transition: transform 0.3s ease;
        }

            .c3-love-bubble:hover {
                transform: translateY(-6px);
                box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            }

        /* ---------------- Parent Feedback Horizontal Carousel ---------------- */
        .c3-testimonial-shell {
            display: flex;
            align-items: center;
            gap: clamp(8px, 1.5vw, 18px);
            position: relative;
            max-width: 100%;
        }

        .c3-testimonial-viewport {
            flex: 1 1 auto;
            min-width: 0;
            overflow: hidden;
            padding: 12px 4px 18px;
        }

        .c3-testimonial-track {
            --t-cols: 3;
            --t-gap: 20px;
            display: flex;
            align-items: stretch;
            gap: var(--t-gap);
            transition: transform 0.6s cubic-bezier(0.22, 1, 0.36, 1);
            will-change: transform;
            touch-action: pan-y;
        }

        .c3-testimonial-slide {
            flex: 0 0 calc((100% - (var(--t-cols) - 1) * var(--t-gap)) / var(--t-cols));
            min-width: 0;
            display: flex;
        }

        .c3-testimonial-slide .c3-love-bubble {
            width: 100%;
            padding: clamp(20px, 2.4vw, 30px);
        }

        .c3-testimonial-nav {
            flex: 0 0 auto;
            width: clamp(34px, 4vw, 44px);
            height: clamp(34px, 4vw, 44px);
            border-radius: 50%;
            border: 1px solid #e2e8f0;
            background: #ffffff;
            color: #0f172a;
            box-shadow: 0 6px 18px rgba(15, 23, 42, 0.08);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: clamp(0.95rem, 1.4vw, 1.15rem);
            cursor: pointer;
            transition: background-color 0.25s ease, border-color 0.25s ease, color 0.25s ease, transform 0.25s ease;
        }

        .c3-testimonial-nav:hover,
        .c3-testimonial-nav:focus-visible {
            background: #E76F51;
            border-color: #E76F51;
            color: #ffffff;
            transform: scale(1.06);
            outline: 2px solid #ffd166;
            outline-offset: 2px;
        }

        .c3-testimonial-dots {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 8px;
            margin-top: 8px;
        }

        .c3-testimonial-dots button {
            width: 9px;
            height: 9px;
            padding: 0;
            border: none;
            border-radius: 50px;
            background: #cbd5e1;
            cursor: pointer;
            transition: width 0.3s ease, background-color 0.3s ease;
        }

        .c3-testimonial-dots button.active {
            width: 26px;
            background: #E76F51;
        }

        @media (max-width: 991.98px) {
            .c3-testimonial-track {
                --t-cols: 3;
                --t-gap: 14px;
            }
        }

        @media (max-width: 767.98px) {
            .c3-testimonial-track {
                --t-cols: 1;
                --t-gap: 12px;
            }
        }

        @media (prefers-reduced-motion: reduce) {
            .c3-testimonial-track,
            .c3-testimonial-nav,
            .c3-testimonial-dots button {
                transition: none !important;
            }
        }
        /* ---------------- Pinboard Circulars ---------------- */
        .c3-pin-card {
            background: #ffffff;
            border-radius: 18px;
            padding: 24px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.05);
            transition: all 0.3s ease;
            height: 100%;
        }

            .c3-pin-card:hover {
                transform: translateY(-6px);
                box-shadow: 0 18px 35px rgba(0, 0, 0, 0.1);
            }
        /* ---------------- Bottom Admissions Ribbon Single-Line CTAs ---------------- */
        .c3-bottom-cta-row {
            display: flex;
            flex-wrap: nowrap;
            justify-content: center;
            align-items: center;
            gap: clamp(6px, 1.8vw, 16px);
            max-width: 100%;
        }

        .c3-bottom-cta-pill {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: clamp(4px, 1vw, 8px);
            padding: clamp(8px, 1.8vw, 12px) clamp(10px, 2.5vw, 24px);
            border-radius: 50px;
            font-size: clamp(0.68rem, 2.4vw, 0.95rem);
            font-weight: 700;
            white-space: nowrap;
            text-decoration: none !important;
            box-shadow: 0 8px 22px rgba(0, 0, 0, 0.22);
            transition: transform 0.25s ease, box-shadow 0.25s ease;
            flex-shrink: 1;
            min-width: 0;
        }

        .c3-bottom-cta-pill:hover,
        .c3-bottom-cta-pill:focus-visible {
            transform: translateY(-2px);
            box-shadow: 0 12px 28px rgba(0, 0, 0, 0.32);
        }

        /* ---------------- Popup Notice Modal Single-Line Footer ---------------- */
        .cps-modal-footer-row {
            display: flex;
            flex-wrap: nowrap;
            justify-content: space-between;
            align-items: center;
            gap: clamp(6px, 1.5vw, 12px);
            padding-top: clamp(10px, 2vw, 14px);
            border-top: 1px solid #e2e8f0;
            width: 100%;
            min-width: 0;
        }

        .cps-modal-bulletin {
            display: inline-flex;
            align-items: center;
            gap: clamp(4px, 0.8vw, 6px);
            font-size: clamp(0.56rem, 2.3vw, 0.82rem);
            font-weight: 600;
            padding: clamp(4px, 1vw, 7px) clamp(7px, 1.6vw, 14px);
            border-radius: 50px;
            background: #f8fafc;
            color: #475569;
            border: 1px solid #e2e8f0;
            white-space: nowrap;
            flex: 0 1 auto;
            min-width: 0;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .cps-modal-bulletin .bi {
            font-size: clamp(0.62rem, 2.3vw, 0.85rem);
            flex-shrink: 0;
        }

        .cps-modal-cta {
            display: inline-flex;
            align-items: center;
            gap: clamp(4px, 0.9vw, 7px);
            font-size: clamp(0.62rem, 2.45vw, 0.9rem);
            font-weight: 700;
            padding: clamp(5px, 1.2vw, 8px) clamp(9px, 2vw, 16px);
            border-radius: 50px;
            background: linear-gradient(135deg, #E76F51 0%, #F4845F 100%);
            color: #ffffff !important;
            text-decoration: none !important;
            white-space: nowrap;
            flex-shrink: 0;
            box-shadow: 0 6px 16px rgba(231, 111, 81, 0.35);
            transition: transform 0.25s ease, box-shadow 0.25s ease;
        }

        .cps-modal-cta:hover,
        .cps-modal-cta:focus-visible {
            transform: translateY(-1px);
            box-shadow: 0 8px 20px rgba(231, 111, 81, 0.48);
            color: #ffffff !important;
        }

        .cps-modal-cta .bi {
            font-size: clamp(0.68rem, 2.5vw, 0.95rem);
            flex-shrink: 0;
        }

        /* ---------------- Popup Notice Modal Header (Theme 6) ---------------- */
        .cps-modal-header {
            background: linear-gradient(135deg, var(--theme-heading) 0%, var(--theme-subheading-bg) 100%);
            border-bottom: 3px solid var(--theme-accent);
            padding: clamp(10px, 2vw, 16px) clamp(14px, 2.5vw, 22px);
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
        }

        .cps-modal-title {
            color: var(--theme-subheading-text);
            font-size: clamp(0.95rem, 2.5vw, 1.28rem);
            font-weight: 700;
            line-height: 1.25;
            margin: 0;
            display: flex;
            align-items: center;
            gap: clamp(6px, 1.4vw, 10px);
            min-width: 0;
        }

        .cps-modal-title .bi-megaphone-fill {
            color: var(--theme-accent);
            font-size: clamp(1rem, 2.6vw, 1.35rem);
            flex-shrink: 0;
        }

        .cps-modal-header .btn-close {
            flex-shrink: 0;
        }
    </style>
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
                                                 loading='<%# Container.ItemIndex == 0 ? "eager" : "lazy" %>'
                                                 decoding="async"
                                                 onerror="this.onerror=null;this.src='https://images.unsplash.com/photo-1577896851231-70ef18881754?auto=format&fit=crop&w=1200&q=80';" />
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
                                                "<img src='" + ResolveUrl(Eval("PhotoUrl").ToString()) + "' alt='" + Eval("ParentName") + "' class='rounded-circle shadow-sm flex-shrink-0' style='width: 44px; height: 44px; object-fit: cover;' />" :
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
                        <asp:Image ID="imgModalPhoto" runat="server" CssClass="img-fluid w-100" Style="max-height: 480px; object-fit: contain; background-color: #1D3557;" />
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
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            var carouselEl = document.getElementById('cpsCampusCarousel');
            if (!carouselEl || !window.bootstrap || !bootstrap.Carousel) return;

            var prefersReducedMotion = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
            var carouselInstance = bootstrap.Carousel.getOrCreateInstance(carouselEl, {
                interval: prefersReducedMotion ? false : 5500,
                ride: prefersReducedMotion ? false : 'carousel',
                touch: true,
                pause: 'hover',
                wrap: true
            });

            var indicatorButtons = document.querySelectorAll('.cps-hero-indicators button');
            carouselEl.addEventListener('slide.bs.carousel', function (event) {
                indicatorButtons.forEach(function (btn, idx) {
                    var isActive = idx === event.to;
                    btn.classList.toggle('active', isActive);
                    btn.setAttribute('aria-current', isActive ? 'true' : 'false');
                });
            });

            carouselEl.addEventListener('keydown', function (event) {
                if (event.key === 'ArrowLeft') {
                    event.preventDefault();
                    carouselInstance.prev();
                } else if (event.key === 'ArrowRight') {
                    event.preventDefault();
                    carouselInstance.next();
                }
            });
        });
    </script>
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            var shell = document.getElementById('cpsTestimonialCarousel');
            var viewport = document.getElementById('cpsTestimonialViewport');
            var track = document.getElementById('cpsTestimonialTrack');
            var prevBtn = document.getElementById('btnTestimonialPrev');
            var nextBtn = document.getElementById('btnTestimonialNext');
            var dotsWrap = document.getElementById('cpsTestimonialDots');
            if (!shell || !viewport || !track) return;

            var slides = Array.prototype.slice.call(track.querySelectorAll('.c3-testimonial-slide'));
            var total = slides.length;
            if (total === 0) {
                if (prevBtn) prevBtn.style.display = 'none';
                if (nextBtn) nextBtn.style.display = 'none';
                return;
            }

            var prefersReducedMotion = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
            var currentIndex = 0;
            var autoplayTimer = null;
            var AUTOPLAY_MS = 4500;
            var dotButtons = [];

            function getVisibleCols() {
                return window.innerWidth < 768 ? 1 : 3;
            }

            function getMaxIndex() {
                return Math.max(0, total - getVisibleCols());
            }

            function getStepWidth() {
                var firstSlide = slides[0];
                if (!firstSlide) return 0;
                var style = window.getComputedStyle(track);
                var gap = parseFloat(style.columnGap || style.gap) || 0;
                return firstSlide.getBoundingClientRect().width + gap;
            }

            function rebuildDots() {
                if (!dotsWrap) return;
                dotsWrap.innerHTML = '';
                dotButtons = [];
                var maxIdx = getMaxIndex();
                if (maxIdx <= 0) return;

                for (var d = 0; d <= maxIdx; d++) {
                    (function (idx) {
                        var btn = document.createElement('button');
                        btn.type = 'button';
                        btn.setAttribute('aria-label', 'Go to testimonial position ' + (idx + 1));
                        btn.addEventListener('click', function () {
                            goTo(idx, true);
                            resetAutoplay();
                        });
                        dotsWrap.appendChild(btn);
                        dotButtons.push(btn);
                    })(d);
                }
            }

            function updateControlsVisibility() {
                var canScroll = getMaxIndex() > 0;
                if (prevBtn) prevBtn.style.display = canScroll ? 'inline-flex' : 'none';
                if (nextBtn) nextBtn.style.display = canScroll ? 'inline-flex' : 'none';
                if (dotsWrap) dotsWrap.style.display = canScroll ? 'flex' : 'none';
            }

            function updateDots() {
                dotButtons.forEach(function (btn, idx) {
                    var active = idx === currentIndex;
                    btn.classList.toggle('active', active);
                    btn.setAttribute('aria-current', active ? 'true' : 'false');
                });
            }

            function applyTransform(animate) {
                var maxIdx = getMaxIndex();
                if (currentIndex > maxIdx) currentIndex = maxIdx;
                if (currentIndex < 0) currentIndex = 0;

                var step = getStepWidth();
                if (!animate || prefersReducedMotion) {
                    track.style.transition = 'none';
                } else {
                    track.style.transition = 'transform 0.6s cubic-bezier(0.22, 1, 0.36, 1)';
                }
                track.style.transform = 'translate3d(' + (-currentIndex * step) + 'px, 0, 0)';
                if (!animate || prefersReducedMotion) {
                    track.offsetHeight;
                }
                updateDots();
            }

            function goTo(targetIndex, animate) {
                var maxIdx = getMaxIndex();
                if (maxIdx <= 0) {
                    currentIndex = 0;
                    applyTransform(false);
                    return;
                }
                if (targetIndex > maxIdx) {
                    currentIndex = 0;
                } else if (targetIndex < 0) {
                    currentIndex = maxIdx;
                } else {
                    currentIndex = targetIndex;
                }
                applyTransform(animate);
            }

            function nextSlide() {
                goTo(currentIndex + 1, true);
            }

            function prevSlide() {
                goTo(currentIndex - 1, true);
            }

            function startAutoplay() {
                if (prefersReducedMotion || getMaxIndex() <= 0) return;
                stopAutoplay();
                autoplayTimer = window.setInterval(nextSlide, AUTOPLAY_MS);
            }

            function stopAutoplay() {
                if (autoplayTimer) {
                    window.clearInterval(autoplayTimer);
                    autoplayTimer = null;
                }
            }

            function resetAutoplay() {
                stopAutoplay();
                startAutoplay();
            }

            if (prevBtn) {
                prevBtn.addEventListener('click', function () {
                    prevSlide();
                    resetAutoplay();
                });
            }
            if (nextBtn) {
                nextBtn.addEventListener('click', function () {
                    nextSlide();
                    resetAutoplay();
                });
            }

            shell.addEventListener('mouseenter', stopAutoplay);
            shell.addEventListener('mouseleave', startAutoplay);
            shell.addEventListener('focusin', stopAutoplay);
            shell.addEventListener('focusout', startAutoplay);

            var touchStartX = 0;
            var touchStartY = 0;
            var touchDeltaX = 0;
            var touchActive = false;

            viewport.addEventListener('touchstart', function (e) {
                if (e.touches.length !== 1 || getMaxIndex() <= 0) return;
                touchStartX = e.touches[0].clientX;
                touchStartY = e.touches[0].clientY;
                touchDeltaX = 0;
                touchActive = true;
                stopAutoplay();
            }, { passive: true });

            viewport.addEventListener('touchmove', function (e) {
                if (!touchActive || e.touches.length !== 1) return;
                touchDeltaX = e.touches[0].clientX - touchStartX;
            }, { passive: true });

            viewport.addEventListener('touchend', function (e) {
                if (!touchActive) return;
                touchActive = false;
                var endY = (e.changedTouches && e.changedTouches[0]) ? e.changedTouches[0].clientY : touchStartY;
                var deltaY = Math.abs(endY - touchStartY);
                if (Math.abs(touchDeltaX) > 40 && Math.abs(touchDeltaX) > deltaY) {
                    if (touchDeltaX < 0) {
                        nextSlide();
                    } else {
                        prevSlide();
                    }
                }
                resetAutoplay();
            }, { passive: true });

            var lastMaxIdx = getMaxIndex();
            var resizeTimer = null;
            window.addEventListener('resize', function () {
                window.clearTimeout(resizeTimer);
                resizeTimer = window.setTimeout(function () {
                    var newMaxIdx = getMaxIndex();
                    if (newMaxIdx !== lastMaxIdx) {
                        lastMaxIdx = newMaxIdx;
                        rebuildDots();
                        updateControlsVisibility();
                        resetAutoplay();
                    }
                    applyTransform(false);
                }, 120);
            });

            rebuildDots();
            updateControlsVisibility();
            applyTransform(false);
            startAutoplay();
        });
    </script>
</asp:Content>