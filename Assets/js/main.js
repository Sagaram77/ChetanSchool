/**
 * Chetan Public School, Hubballi - Main Client-side Script
 */

document.addEventListener('DOMContentLoaded', function () {
    // 1. Highlight Active Nav Link based on Exact Current Page Path
    try {
        const currentPath = window.location.pathname.toLowerCase().replace(/\/+$/, '') || '/';
        const navLinks = document.querySelectorAll('.main-navbar .nav-link, .main-navbar .dropdown-item');

        navLinks.forEach(link => link.classList.remove('active'));

        navLinks.forEach(link => {
            const rawHref = link.getAttribute('href');
            if (!rawHref || rawHref === '#' || rawHref.startsWith('javascript:')) return;

            const resolvedUrl = new URL(link.href, window.location.origin);
            if (resolvedUrl.origin !== window.location.origin) return;

            const linkPath = resolvedUrl.pathname.toLowerCase().replace(/\/+$/, '') || '/';
            const isHomeMatch = (currentPath === '/' && linkPath === '/default.aspx') ||
                                (currentPath === '/default.aspx' && linkPath === '/');

            if (linkPath === currentPath || isHomeMatch) {
                link.classList.add('active');
                const parentDropdown = link.closest('.dropdown');
                if (parentDropdown) {
                    const toggle = parentDropdown.querySelector('.dropdown-toggle');
                    if (toggle) toggle.classList.add('active');
                }
            }
        });
    } catch (e) {
        console.warn('Nav highlight error:', e);
    }

    // 2. Auto-dismiss Alert messages after 5 seconds
    setTimeout(function () {
        const alertElements = document.querySelectorAll('.alert-dismissible');
        alertElements.forEach(alert => {
            if (window.bootstrap && bootstrap.Alert) {
                const bsAlert = new bootstrap.Alert(alert);
                bsAlert.close();
            } else {
                alert.style.display = 'none';
            }
        });
    }, 5000);

    // 3. Back to Top Smooth Button
    const backToTopBtn = document.getElementById('backToTopBtn');
    if (backToTopBtn) {
        window.addEventListener('scroll', function () {
            if (window.scrollY > 300) {
                backToTopBtn.style.display = 'block';
            } else {
                backToTopBtn.style.display = 'none';
            }
        });

        backToTopBtn.addEventListener('click', function () {
            window.scrollTo({ top: 0, behavior: 'smooth' });
        });
    }

    // 4. Mobile & Tablet Offcanvas Navigation Drawer Helpers
    const offcanvasEl = document.getElementById('cpsNavbar');
    if (offcanvasEl && window.bootstrap && bootstrap.Offcanvas) {
        const navActionLinks = offcanvasEl.querySelectorAll('.nav-link:not(.dropdown-toggle), .dropdown-item');
        navActionLinks.forEach(function (link) {
            link.addEventListener('click', function () {
                if (window.innerWidth < 992) {
                    const instance = bootstrap.Offcanvas.getInstance(offcanvasEl);
                    if (instance) {
                        instance.hide();
                    }
                }
            });
        });

        window.addEventListener('resize', function () {
            if (window.innerWidth >= 992) {
                const instance = bootstrap.Offcanvas.getInstance(offcanvasEl);
                if (instance) {
                    instance.hide();
                }
            }
        });
    }
});
