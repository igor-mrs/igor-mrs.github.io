(function () {
  'use strict';

  var prefersReduced = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;

  // ── 1. Theme Toggle ──
  var themeToggle = document.getElementById('theme-toggle');
  var themeLabel = themeToggle ? themeToggle.querySelector('[data-theme-label]') : null;

  function syncThemeLabel() {
    if (!themeLabel) return;
    var isDark = document.documentElement.classList.contains('dark');
    var darkText = themeLabel.getAttribute('data-label-dark') || 'Dark';
    var lightText = themeLabel.getAttribute('data-label-light') || 'Light';
    themeLabel.textContent = isDark ? lightText : darkText;
  }

  syncThemeLabel();

  if (themeToggle) {
    themeToggle.addEventListener('click', function () {
      var isDark = document.documentElement.classList.toggle('dark');
      localStorage.setItem('portfolio-theme', isDark ? 'dark' : 'light');
      syncThemeLabel();
    });
  }

  // ── 2. Fallback Scroll Progress Bar ──
  var progressBar = document.getElementById('scroll-progress');
  function updateScrollProgress() {
    if (!progressBar) return;
    var docHeight = document.documentElement.scrollHeight - window.innerHeight;
    if (docHeight <= 0) {
      progressBar.style.transform = 'scaleX(0)';
      return;
    }
    var ratio = Math.min(1, Math.max(0, window.scrollY / docHeight));
    progressBar.style.transform = 'scaleX(' + ratio.toFixed(4) + ')';
  }

  window.addEventListener('scroll', updateScrollProgress, { passive: true });
  window.addEventListener('resize', updateScrollProgress, { passive: true });
  updateScrollProgress();

  // ── 3. GSAP + ScrollTrigger Motion Choreography ──
  function initGSAPMotion() {
    if (prefersReduced || typeof window.gsap === 'undefined') return;

    var gsap = window.gsap;
    var hasScrollTrigger = typeof window.ScrollTrigger !== 'undefined';
    if (hasScrollTrigger) {
      gsap.registerPlugin(window.ScrollTrigger);
    }
    if (typeof window.Flip !== 'undefined') {
      gsap.registerPlugin(window.Flip);
    }

    // Crisp above-the-fold opening timeline (~0.55s settle, full contrast kept)
    var tl = gsap.timeline({ defaults: { ease: 'power4.out' } });

    var titleInners = document.querySelectorAll('[data-gsap-title] .title-inner');
    if (titleInners.length) {
      tl.fromTo(
        titleInners,
        { yPercent: 105 },
        { yPercent: 0, duration: 0.52, stagger: 0.06, clearProps: 'transform' }
      );
    }

    var heroEls = document.querySelectorAll('[data-gsap-hero]');
    if (heroEls.length) {
      tl.fromTo(
        heroEls,
        { y: 18 },
        { y: 0, duration: 0.45, stagger: 0.05, ease: 'power3.out', clearProps: 'transform' },
        titleInners.length ? '-=0.38' : 0
      );
    }

    var pageHeadRules = document.querySelectorAll('.page-head [data-gsap-rule] .rule-line');
    var firstCross = document.querySelectorAll('.page-head [data-gsap-rule] .rule-cross, .site-main > .section-block:nth-child(2) [data-gsap-rule] .rule-cross');
    if (pageHeadRules.length) {
      tl.fromTo(
        pageHeadRules,
        { scaleX: 0.85 },
        { scaleX: 1, duration: 0.35, stagger: 0.03, ease: 'power3.out', clearProps: 'transform' },
        '-=0.3'
      );
    }
    if (firstCross.length) {
      tl.fromTo(
        firstCross,
        { rotation: -90 },
        { rotation: 0, duration: 0.38, ease: 'back.out(1.5)', clearProps: 'transform' },
        '<'
      );
    }

    var nowCellsInitial = document.querySelectorAll('.now-grid [data-gsap-now]');
    if (nowCellsInitial.length) {
      tl.fromTo(
        nowCellsInitial,
        { y: 18 },
        { y: 0, duration: 0.45, stagger: 0.06, ease: 'power3.out', clearProps: 'transform' },
        '-=0.3'
      );
    }

    var portrait = document.querySelector('.hero-portrait-frame');
    if (portrait) {
      var moveX = gsap.quickTo(portrait, 'x', { duration: 0.38, ease: 'power2.out' });
      var moveY = gsap.quickTo(portrait, 'y', { duration: 0.38, ease: 'power2.out' });
      portrait.addEventListener('mousemove', function (e) {
        var rect = portrait.getBoundingClientRect();
        moveX(((e.clientX - rect.left) / rect.width - 0.5) * 10);
        moveY(((e.clientY - rect.top) / rect.height - 0.5) * 10);
      });
      portrait.addEventListener('mouseleave', function () {
        moveX(0);
        moveY(0);
      });
    }

    if (!hasScrollTrigger) return;

    // 1. Live ScrollTrigger scrub telemetry (zero offset at y = 0)
    if (progressBar) {
      gsap.to(progressBar, {
        scaleX: 1,
        ease: 'none',
        scrollTrigger: {
          trigger: document.documentElement,
          start: 'top top',
          end: 'bottom bottom',
          scrub: 0.15
        }
      });
    }

    var cornerCrops = document.querySelectorAll('.crop-mark.is-ml, .crop-mark.is-mr');
    if (cornerCrops.length) {
      gsap.to(cornerCrops, {
        y: 68,
        rotation: 180,
        ease: 'none',
        scrollTrigger: {
          trigger: document.documentElement,
          start: 'top top',
          end: 'bottom bottom',
          scrub: 0.3
        }
      });
    }

    var homeHeroTitle = document.querySelector('.hero-specimen .hero-title');
    if (homeHeroTitle) {
      gsap.to(homeHeroTitle, {
        yPercent: -16,
        ease: 'none',
        scrollTrigger: {
          trigger: '.hero-specimen',
          start: 'top top',
          end: 'bottom top',
          scrub: 0.25
        }
      });
    }

    // 2. Arm rich GSAP ScrollTrigger reveals as soon as the visitor begins scrolling
    // (keeps rest state at y=0 100% visible with zero shifted boxes or empty voids)
    var scrollRevealsArmed = false;
    function armScrollReveals() {
      if (scrollRevealsArmed) return;
      scrollRevealsArmed = true;
      var vh = window.innerHeight || document.documentElement.clientHeight;

      function isAhead(el) {
        return el.getBoundingClientRect().top > vh * 0.92;
      }

      gsap.utils.toArray('.section-block [data-gsap-rule]').forEach(function (ruleWrap) {
        if (!isAhead(ruleWrap)) return;
        var lines = ruleWrap.querySelectorAll('.rule-line');
        var cross = ruleWrap.querySelector('.rule-cross');
        var st = { trigger: ruleWrap, start: 'top 92%', once: true };
        if (lines.length) {
          gsap.fromTo(
            lines,
            { scaleX: 0 },
            { scaleX: 1, duration: 0.65, stagger: 0.04, ease: 'power3.inOut', clearProps: 'transform', scrollTrigger: st }
          );
        }
        if (cross) {
          gsap.fromTo(
            cross,
            { rotation: -90, scale: 0.5 },
            { rotation: 0, scale: 1, duration: 0.5, ease: 'back.out(1.6)', clearProps: 'transform', scrollTrigger: st }
          );
        }
      });

      gsap.utils.toArray('[data-gsap-section]').forEach(function (head) {
        if (!isAhead(head)) return;
        gsap.fromTo(
          head,
          { y: 28, opacity: 0 },
          {
            y: 0,
            opacity: 1,
            duration: 0.55,
            ease: 'power3.out',
            clearProps: 'transform,opacity',
            scrollTrigger: { trigger: head, start: 'top 92%', once: true }
          }
        );
      });

      var nowCells = gsap.utils.toArray('[data-gsap-now]').filter(isAhead);
      if (nowCells.length) {
        gsap.fromTo(
          nowCells,
          { y: 32, opacity: 0 },
          {
            y: 0,
            opacity: 1,
            duration: 0.58,
            stagger: 0.1,
            ease: 'power3.out',
            clearProps: 'transform,opacity',
            scrollTrigger: { trigger: '.now-grid', start: 'top 90%', once: true }
          }
        );
      }

      var wipCards = gsap.utils.toArray('[data-gsap-wip]').filter(isAhead);
      if (wipCards.length) {
        gsap.fromTo(
          wipCards,
          { y: 36, opacity: 0, scale: 0.97 },
          {
            y: 0,
            opacity: 1,
            scale: 1,
            duration: 0.62,
            stagger: 0.12,
            ease: 'power3.out',
            clearProps: 'transform,opacity',
            scrollTrigger: { trigger: '.wip-grid', start: 'top 90%', once: true }
          }
        );
      }

      gsap.utils.toArray('[data-gsap-card]').forEach(function (card, idx) {
        if (!isAhead(card)) return;
        gsap.fromTo(
          card,
          { y: 32, opacity: 0, scale: 0.98 },
          {
            y: 0,
            opacity: 1,
            scale: 1,
            duration: 0.56,
            delay: (idx % 2) * 0.08,
            ease: 'power3.out',
            clearProps: 'transform,opacity',
            scrollTrigger: { trigger: card, start: 'top 92%', once: true }
          }
        );
      });

      gsap.utils.toArray('[data-gsap-entry]').forEach(function (entry) {
        if (!isAhead(entry)) return;
        gsap.fromTo(
          entry,
          { y: 32, opacity: 0 },
          {
            y: 0,
            opacity: 1,
            duration: 0.54,
            ease: 'power3.out',
            clearProps: 'transform,opacity',
            scrollTrigger: { trigger: entry, start: 'top 92%', once: true }
          }
        );
      });

      gsap.utils.toArray('[data-gsap-row]').forEach(function (row, idx) {
        if (!isAhead(row)) return;
        gsap.fromTo(
          row,
          { x: -18, opacity: 0 },
          {
            x: 0,
            opacity: 1,
            duration: 0.45,
            delay: (idx % 4) * 0.04,
            ease: 'power2.out',
            clearProps: 'transform,opacity',
            scrollTrigger: { trigger: row, start: 'top 94%', once: true }
          }
        );
      });

      window.ScrollTrigger.refresh();
    }

    window.addEventListener('scroll', armScrollReveals, { once: true, passive: true });
    window.addEventListener('wheel', armScrollReveals, { once: true, passive: true });
    window.addEventListener('touchmove', armScrollReveals, { once: true, passive: true });
  }

  initGSAPMotion();

  // ── 4. Projects Page GSAP Flip Filter Choreography ──
  var filterButtons = Array.prototype.slice.call(document.querySelectorAll('.filter-btn'));
  var projectEntries = Array.prototype.slice.call(document.querySelectorAll('.project-entry'));

  if (filterButtons.length > 0 && projectEntries.length > 0) {
    filterButtons.forEach(function (btn) {
      btn.addEventListener('click', function () {
        var targetFilter = btn.getAttribute('data-filter') || 'all';

        filterButtons.forEach(function (item) {
          item.classList.toggle('is-active', item === btn);
        });

        var useFlip = !prefersReduced && typeof window.gsap !== 'undefined' && typeof window.Flip !== 'undefined';
        var flipState = useFlip ? window.Flip.getState(projectEntries) : null;

        projectEntries.forEach(function (entry) {
          var status = entry.getAttribute('data-status');
          var visible = targetFilter === 'all' || status === targetFilter;
          entry.classList.toggle('is-filtered-out', !visible);
        });

        if (useFlip && flipState) {
          window.Flip.from(flipState, {
            duration: 0.42,
            ease: 'power2.inOut',
            absoluteOnLeave: true,
            simple: true,
            onEnter: function (elements) {
              return window.gsap.fromTo(
                elements,
                { opacity: 0, y: 18 },
                { opacity: 1, y: 0, duration: 0.35, stagger: 0.04, ease: 'power3.out', clearProps: 'transform,opacity' }
              );
            },
            onLeave: function (elements) {
              return window.gsap.to(elements, {
                opacity: 0,
                duration: 0.18,
                ease: 'power2.in'
              });
            }
          });
        }

        if (typeof window.ScrollTrigger !== 'undefined') {
          window.ScrollTrigger.refresh();
        }
        updateScrollProgress();
      });
    });
  }
})();
