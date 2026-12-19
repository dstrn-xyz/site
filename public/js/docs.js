const SIDEBAR_STATE_KEY = 'docs_sidebar_open';
const SIDEBAR_SCROLL_KEY = 'docs_sidebar_scroll';

function readSession(key) {
  try {
    return sessionStorage.getItem(key);
  } catch (err) {
    if (err.name === 'SecurityError') return null;
    throw err;
  }
}

function writeSession(key, value) {
  try {
    sessionStorage.setItem(key, value);
  } catch (err) {
    if (err.name !== 'SecurityError') throw err;
  }
}

function readSidebarState() {
  const raw = readSession(SIDEBAR_STATE_KEY);
  if (!raw) return {};
  try {
    return JSON.parse(raw);
  } catch (err) {
    if (err instanceof SyntaxError) return {};
    throw err;
  }
}

function writeSidebarState(sectionKey, isOpen) {
  if (!sectionKey) return;
  const state = readSidebarState();
  state[sectionKey] = isOpen;
  writeSession(SIDEBAR_STATE_KEY, JSON.stringify(state));
}

function syncSidebarScroll(sidebar) {
  if (!sidebar) return;

  const saved = readSession(SIDEBAR_SCROLL_KEY);
  if (saved !== null) sidebar.scrollTop = Number(saved) || 0;

  listen(sidebar, 'scroll', () => {
    writeSession(SIDEBAR_SCROLL_KEY, String(sidebar.scrollTop));
  }, { passive: true });

  const activeLink = select('.docs-link--active', sidebar);
  if (!activeLink) return;

  const sideRect = sidebar.getBoundingClientRect();
  const linkRect = activeLink.getBoundingClientRect();
  if (linkRect.top < sideRect.top || linkRect.bottom > sideRect.bottom) {
    activeLink.scrollIntoView({ block: 'nearest' });
  }
}

function initSidebar() {
  const sections = selectAll('#sidebar-links details.nav-section');
  const state = readSidebarState();

  for (const sectionEl of sections) {
    const key = sectionEl.dataset.section;
    const hasActive = Boolean(select('.docs-link--active', sectionEl));

    if (hasActive) {
      sectionEl.open = true;
    } else if (key && Object.hasOwn(state, key)) {
      sectionEl.open = Boolean(state[key]);
    }

    listen(sectionEl, 'toggle', () => writeSidebarState(key, sectionEl.open));
  }

  syncSidebarScroll(select('#sidebar-left'));
}

initSidebar();

const tocInline = select('#toc-inline');
const firstH1 = select('.prose h1');
if (tocInline && firstH1) {
  firstH1.after(tocInline);
}

const tocLinks = Array.from(selectAll('.toc-link'));
const targets = tocLinks.map((l) => {
  const h = l.getAttribute('href');
  if (!h || !h.startsWith('#') || h.length < 2) return null;
  return select(`#${CSS.escape(h.slice(1))}`);
});

function spy() {
  const y = window.scrollY + 100;
  let active = -1;
  targets.forEach((el, i) => {
    if (el && el.getBoundingClientRect().top + window.scrollY <= y) {
      active = i;
    }
  });
  tocLinks.forEach((l, i) => toggleClass('is-active', l, i === active));
}
spy();

const btnCopy = select('#btn-copy-md');
listen(btnCopy, 'click', () => {
  navigator.clipboard.writeText(window.RAW_MARKDOWN).then(() => {
    addClass('copied', btnCopy);
    const label = select('span', btnCopy);
    const copiedText = btnCopy.dataset.copied || 'copied';
    const defaultText = btnCopy.dataset.label || 'copy as markdown';
    if (label) label.textContent = copiedText;
    setTimeout(() => {
      removeClass('copied', btnCopy);
      if (label) label.textContent = defaultText;
    }, 2000);
  });
});

listen(window, 'scroll', spy, { passive: true });
