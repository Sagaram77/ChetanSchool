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

            window.requestAnimationFrame(function () { rebuildDots(); updateControlsVisibility(); applyTransform(false); startAutoplay(); });
        });
