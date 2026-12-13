/* Nodio landing page: reveal on scroll and copy-to-clipboard. */
(() => {
  'use strict';

  const root = document.documentElement;
  const items = document.querySelectorAll('.reveal');

  if ('IntersectionObserver' in window && items.length) {
    root.classList.add('js');
    // Stagger siblings inside the same grid so a row eases in left to right.
    items.forEach((el) => {
      const siblings = [...el.parentElement.children].filter((c) => c.classList.contains('reveal'));
      el.style.setProperty('--i', String(Math.min(siblings.indexOf(el), 6)));
    });
    const io = new IntersectionObserver((entries) => {
      for (const e of entries) {
        if (!e.isIntersecting) continue;
        e.target.classList.add('is-visible');
        io.unobserve(e.target);
      }
    }, { threshold: 0.12, rootMargin: '0px 0px -40px 0px' });
    items.forEach((el) => io.observe(el));
  }

  document.querySelectorAll('[data-copy]').forEach((btn) => {
    btn.addEventListener('click', async () => {
      const src = document.getElementById(btn.dataset.copy);
      const status = btn.closest('details')?.querySelector('.copy-status');
      if (!src) return;
      try {
        await navigator.clipboard.writeText(src.textContent.trim());
        if (status) status.textContent = 'Copied. Paste it into Terminal and press Return.';
      } catch {
        const range = document.createRange();
        range.selectNodeContents(src);
        const sel = window.getSelection();
        sel.removeAllRanges();
        sel.addRange(range);
        if (status) status.textContent = 'Press Command C to copy the selected command.';
      }
    });
  });

  // Resolve direct Nodio DMG link from public homebrew-tap releases.
  const dlLinks = document.querySelectorAll('[data-download-link]');
  if (dlLinks.length) {
    fetch('https://api.github.com/repos/its-ash/homebrew-tap/releases?per_page=30')
      .then((r) => (r.ok ? r.json() : []))
      .then((list) => {
        if (!Array.isArray(list)) return;
        const rel = list.find((x) => x.tag_name && x.tag_name.startsWith('nodio-v'));
        const asset = rel && (rel.assets || []).find((a) => a.name && (a.name.endsWith('.dmg') || a.name.endsWith('.zip')));
        if (asset && asset.browser_download_url) {
          dlLinks.forEach((a) => a.setAttribute('href', asset.browser_download_url));
        }
      })
      .catch(() => {});
  }
})();
