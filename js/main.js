/* We Clean We Repair — main.js */
(function () {
  'use strict';

  /* ── Mobile nav toggle ─────────────────────────────── */
  const toggle  = document.querySelector('.nav-toggle');
  const navList = document.querySelector('.nav-list');

  if (toggle && navList) {
    toggle.addEventListener('click', () => {
      const open = navList.classList.toggle('open');
      toggle.classList.toggle('open', open);
      toggle.setAttribute('aria-expanded', open);
    });

    /* Close nav when a page link is clicked (the Services
       toggle link has href="#" and must keep the menu open) */
    navList.querySelectorAll('a').forEach(a => {
      if (a.getAttribute('href') === '#') return;
      a.addEventListener('click', () => {
        navList.classList.remove('open');
        toggle.classList.remove('open');
        toggle.setAttribute('aria-expanded', false);
      });
    });
  }

  /* ── Services dropdown (hover on desktop, tap on mobile) ──
     Listener sits on the parent link only, so taps on the
     dropdown's child links still navigate normally. */
  document.querySelectorAll('.has-dropdown > a').forEach(link => {
    link.addEventListener('click', e => {
      e.preventDefault();
      if (window.innerWidth <= 900) {
        link.parentElement.classList.toggle('open');
      }
    });
  });

  /* ── Active nav link ────────────────────────────────── */
  const currentPage = window.location.pathname.split('/').pop() || 'index.html';
  document.querySelectorAll('.nav-list a').forEach(a => {
    const href = a.getAttribute('href');
    if (href === currentPage || (currentPage === '' && href === 'index.html')) {
      a.closest('li').classList.add('active');
    }
  });

  /* ── Header shadow on scroll ────────────────────────── */
  const header = document.querySelector('.site-header');
  if (header) {
    window.addEventListener('scroll', () => {
      header.style.boxShadow = window.scrollY > 10
        ? '0 4px 24px rgba(0,0,0,0.13)'
        : '0 2px 16px rgba(0,0,0,0.09)';
    }, { passive: true });
  }

  /* ── Lead form ──────────────────────────────────────── */
  const form      = document.getElementById('lead-form');
  const success   = document.getElementById('form-success');
  const errorNote = document.getElementById('form-error');

  if (form && success) {
    form.addEventListener('submit', e => {
      e.preventDefault();
      if (!form.checkValidity()) { form.reportValidity(); return; }

      const btn = form.querySelector('.form-submit-btn');
      btn.disabled = true;
      btn.textContent = 'SENDING...';

      /* FormSubmit relays the submission to the business inbox with no
         account or backend. First real submission triggers a one-time
         activation email to that inbox. Swap this endpoint to move to a
         custom API or CRM later. */
      fetch('https://formsubmit.co/ajax/contact@wecleanwerepair.com', {
        method: 'POST',
        headers: { 'Accept': 'application/json' },
        body: new FormData(form)
      })
        .then(res => { if (!res.ok) throw new Error(res.status); return res.json(); })
        .then(() => {
          form.style.display = 'none';
          success.classList.add('show');
          success.scrollIntoView({ behavior: 'smooth', block: 'center' });
        })
        .catch(() => {
          btn.disabled = false;
          btn.textContent = 'SEND MY ESTIMATE REQUEST';
          if (errorNote) {
            errorNote.hidden = false;
            errorNote.scrollIntoView({ behavior: 'smooth', block: 'center' });
          }
        });
    });
  }

  /* ── Smooth scroll for anchor links ────────────────── */
  document.querySelectorAll('a[href^="#"]').forEach(a => {
    const href = a.getAttribute('href');
    if (href === '#') return;
    a.addEventListener('click', e => {
      const target = document.querySelector(href);
      if (target) {
        e.preventDefault();
        target.scrollIntoView({ behavior: 'smooth', block: 'start' });
      }
    });
  });

})();
