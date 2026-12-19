let activeSearchModal = null;
let searchAbortCtrl = null;
let searchDebounceTimer = null;
let currentSelectionIndex = 0;

const QUICK_LINKS = [
  { href: '/docs', icon: 'dstrn-document-line', title: 'prologue', desc: 'overview and release notes', badge: 'start' },
  { href: '/docs/fundamentals/routing', icon: 'dstrn-route-line', title: 'routing', desc: 'route definitions and parameters', badge: 'fundamentals' },
  { href: '/docs/fundamentals/controllers', icon: 'dstrn-layers-line', title: 'controllers', desc: 'action handlers and responses', badge: 'fundamentals' },
  { href: '/docs/database/models', icon: 'dstrn-storage-line', title: 'models and database', desc: 'active record queries and migrations', badge: 'database' },
  { href: '/docs/frontend/reactivity', icon: 'dstrn-sparkles-line', title: 'reactivity', desc: 'reactive props and custom elements', badge: 'frontend' }
];

function highlightNodes(text, query) {
  const frag = document.createDocumentFragment();
  if (!text) return frag;
  if (!query) {
    frag.appendChild(document.createTextNode(text));
    return frag;
  }

  const safeQuery = query.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
  const parts = text.split(new RegExp(`(${safeQuery})`, 'gi'));
  for (const part of parts) {
    if (part.toLowerCase() === query.toLowerCase()) {
      const mark = document.createElement('mark');
      mark.className = 'search-mark';
      mark.textContent = part;
      frag.appendChild(mark);
    } else if (part) {
      frag.appendChild(document.createTextNode(part));
    }
  }
  return frag;
}

function isDocsPage() {
  return window.location.pathname.startsWith('/docs');
}

function renderInitialState(container) {
  const isDocs = isDocsPage();
  const wrapper = document.createElement('div');
  wrapper.className = 'search-state-initial flex-column g-075 py-05';

  const groupTitle = document.createElement('div');
  groupTitle.className = 'search-group-title uppercase fs-07 bold text-content-d';
  groupTitle.textContent = 'quick links';
  wrapper.appendChild(groupTitle);

  const list = document.createElement('div');
  list.className = 'search-quick-links flex-column g-025';

  QUICK_LINKS.forEach((item, index) => {
    const a = document.createElement('a');
    if (isDocs) a.setAttribute('d-link', '');
    a.href = item.href;
    a.className = 'search-result-item flex-row align-center justify-between p-075 bdr-06 pointer no-decorations';
    a.dataset.index = String(index);

    const left = document.createElement('div');
    left.className = 'flex-row align-center g-075';

    const icon = document.createElement('i');
    icon.className = `${item.icon} fs-1 text-content-d`;

    const info = document.createElement('div');
    info.className = 'flex-column';

    const t = document.createElement('span');
    t.className = 'fs-09 text-content-l bold';
    t.textContent = item.title;

    const d = document.createElement('span');
    d.className = 'fs-075 text-content-d';
    d.textContent = item.desc;

    info.append(t, d);
    left.append(icon, info);

    const badge = document.createElement('span');
    badge.className = 'search-result-badge fs-07 text-content-d border-s bdr-04 px-05 py-025';
    badge.textContent = item.badge;

    a.append(left, badge);
    list.appendChild(a);
  });

  wrapper.appendChild(list);
  container.replaceChildren(wrapper);
}

function renderLoadingState(container) {
  const text = window.__SEARCH_I18N__?.loading || 'searching documentation';
  const wrapper = document.createElement('div');
  wrapper.className = 'search-state-loading flex-center flex-column g-1 py-3';

  const loader = document.createElement('d-loader');
  loader.className = 'fs-2';

  const label = document.createElement('span');
  label.className = 'fs-085 text-content-d';
  label.textContent = text;

  wrapper.append(loader, label);
  container.replaceChildren(wrapper);
}

function renderEmptyState(container) {
  const title = window.__SEARCH_I18N__?.emptyTitle || 'no documentation found';
  const subtitle = window.__SEARCH_I18N__?.emptySubtitle || 'try searching for models, routing, components, or database';

  const wrapper = document.createElement('div');
  wrapper.className = 'search-state-empty flex-center flex-column g-075 py-3 text-center';

  const icon = document.createElement('i');
  icon.className = 'dstrn-search-line fs-2 text-content-d opacity-50';

  const info = document.createElement('div');
  info.className = 'flex-column g-025';

  const t = document.createElement('span');
  t.className = 'fs-095 text-content-l bold';
  t.textContent = title;

  const st = document.createElement('span');
  st.className = 'fs-08 text-content-d';
  st.textContent = subtitle;

  info.append(t, st);
  wrapper.append(icon, info);
  container.replaceChildren(wrapper);
}

function renderResultsState(container, results, query) {
  const isDocs = isDocsPage();
  const wrapper = document.createElement('div');
  wrapper.className = 'search-results-list flex-column g-05 py-025';

  results.forEach((item, index) => {
    const a = document.createElement('a');
    if (isDocs) a.setAttribute('d-link', '');
    a.href = item.url || '';
    a.className = 'search-result-item flex-column g-025 p-075 bdr-06 pointer no-decorations';
    a.dataset.index = String(index);

    const top = document.createElement('div');
    top.className = 'flex-row align-center justify-between';

    const titleSpan = document.createElement('span');
    titleSpan.className = 'search-result-title fs-09 text-content-l bold';
    titleSpan.appendChild(highlightNodes(item.title, query));

    const badge = document.createElement('span');
    badge.className = 'search-result-badge fs-07 text-content-d border-s bdr-04 px-05 py-025';
    badge.textContent = item.section || 'prologue';

    top.append(titleSpan, badge);
    a.appendChild(top);

    if (item.snippet) {
      const snippetDiv = document.createElement('div');
      snippetDiv.className = 'search-result-snippet fs-08 text-content-d';
      snippetDiv.appendChild(highlightNodes(item.snippet, query));
      a.appendChild(snippetDiv);
    }

    wrapper.appendChild(a);
  });

  container.replaceChildren(wrapper);
}

function updateSelection(container) {
  const items = selectAll('.search-result-item', container);
  items.forEach((item, idx) => {
    const isSelected = idx === currentSelectionIndex;
    toggleClass('is-selected', item, isSelected);
    if (isSelected) item.scrollIntoView({ block: 'nearest' });
  });
}

function navigateToSelected(container, modalEl) {
  const items = selectAll('.search-result-item', container);
  if (!items.length) return;
  const targetItem = items[currentSelectionIndex] || items[0];
  const href = targetItem?.getAttribute('href');
  if (!href) return;

  modalEl.close();
  if (isDocsPage()) {
    window.dSPA.navigate(href, { addToHistory: true });
    return;
  }
  window.location.href = href;
}

async function runSearch(trimmed, bodyEl) {
  searchAbortCtrl = new AbortController();
  const locale = document.documentElement.lang || 'en';
  const url = `/docs/search?q=${encodeURIComponent(trimmed)}&lang=${encodeURIComponent(locale)}`;

  try {
    const res = await fetch(url, {
      signal: searchAbortCtrl.signal,
      headers: { Accept: 'application/json' }
    });
    if (!res.ok) {
      renderEmptyState(bodyEl);
      currentSelectionIndex = -1;
      return;
    }

    const data = await res.json();
    if (!Array.isArray(data) || data.length === 0) {
      renderEmptyState(bodyEl);
      currentSelectionIndex = -1;
      return;
    }

    renderResultsState(bodyEl, data, trimmed);
    currentSelectionIndex = 0;
    updateSelection(bodyEl);
  } catch (err) {
    if (err && err.name === 'AbortError') return;
    renderEmptyState(bodyEl);
    currentSelectionIndex = -1;
  }
}

function triggerSearch(query, bodyEl) {
  const trimmed = query.trim();
  if (searchDebounceTimer) clearTimeout(searchDebounceTimer);
  if (searchAbortCtrl) {
    searchAbortCtrl.abort();
    searchAbortCtrl = null;
  }

  if (!trimmed) {
    renderInitialState(bodyEl);
    currentSelectionIndex = 0;
    updateSelection(bodyEl);
    return;
  }

  renderLoadingState(bodyEl);
  searchDebounceTimer = setTimeout(() => runSearch(trimmed, bodyEl), 220);
}

function handleModalKeydown(e, bodyEl, modalEl) {
  const items = selectAll('.search-result-item', bodyEl);
  if (e.key === 'ArrowDown' && items.length) {
    e.preventDefault();
    currentSelectionIndex = Math.min(items.length - 1, currentSelectionIndex + 1);
    updateSelection(bodyEl);
  } else if (e.key === 'ArrowUp' && items.length) {
    e.preventDefault();
    currentSelectionIndex = Math.max(0, currentSelectionIndex - 1);
    updateSelection(bodyEl);
  } else if (e.key === 'Enter') {
    e.preventDefault();
    navigateToSelected(bodyEl, modalEl);
  } else if (e.key === 'Escape') {
    e.preventDefault();
    modalEl.close();
  }
}

function openDocsSearchModal() {
  if (activeSearchModal) {
    const inputEl = select('input', activeSearchModal);
    if (inputEl) inputEl.focus();
    return;
  }

  const i18n = window.__SEARCH_I18N__ || {};
  const placeholder = escapeHtml(i18n.placeholder || 'search documentation');
  const navigate = escapeHtml(i18n.navigate || 'navigate');
  const selectLabel = escapeHtml(i18n.select || 'select');
  const closeLabel = escapeHtml(i18n.close || 'close');

  const modalHTML = `
    <div class="search-modal-container flex-column g-1">
      <div class="search-modal-header flex-row align-center">
        <d-text-input id="docs-search-input" placeholder="${placeholder}" icon="dstrn-search-line" class="w-100 fs-1"></d-text-input>
      </div>
      <div class="search-modal-body flex-column" id="docs-search-body"></div>
      <div class="search-modal-footer flex-row align-center g-1 fs-075 text-content-d border-top-s pt-075">
        <span class="flex-row align-center g-025"><kbd>↑</kbd><kbd>↓</kbd> ${navigate}</span>
        <span class="flex-row align-center g-025"><kbd>↵</kbd> ${selectLabel}</span>
        <span class="flex-row align-center g-025"><kbd>esc</kbd> ${closeLabel}</span>
      </div>
    </div>
  `;

  activeSearchModal = modal(modalHTML, (modalEl) => {
    const bodyEl = select('#docs-search-body', modalEl);
    const textInput = select('d-text-input', modalEl);

    renderInitialState(bodyEl);
    currentSelectionIndex = 0;
    updateSelection(bodyEl);

    listen(modalEl, 'close', () => {
      if (searchAbortCtrl) {
        searchAbortCtrl.abort();
        searchAbortCtrl = null;
      }
      if (searchDebounceTimer) {
        clearTimeout(searchDebounceTimer);
        searchDebounceTimer = null;
      }
      activeSearchModal = null;
    }, { once: true });

    setTimeout(() => {
      const inner = textInput ? select('input', textInput) : null;
      if (!inner) return;
      inner.focus();
      listen(inner, 'input', () => triggerSearch(inner.value, bodyEl));
    }, 100);

    listen(modalEl, 'keydown', (e) => handleModalKeydown(e, bodyEl, modalEl));

    listen(bodyEl, 'click', (e) => {
      if (e.target.closest('.search-result-item')) {
        modalEl.close();
      }
    });
  });
}

function isTypingContext(target) {
  if (!target) return false;
  const tag = target.tagName ? target.tagName.toLowerCase() : '';
  return tag === 'input' || tag === 'textarea' || tag === 'select' || target.isContentEditable;
}

listen(document, 'click', (e) => {
  const trigger = e.target.closest('[data-search-trigger], .btn-search-trigger, #btn-search-sidebar');
  if (!trigger) return;
  e.preventDefault();
  openDocsSearchModal();
});

listen(document, 'keydown', (e) => {
  const isCmdK = (e.metaKey || e.ctrlKey) && e.key.toLowerCase() === 'k';
  const isSlash = e.key === '/' && !isTypingContext(e.target);
  if (isCmdK || isSlash) {
    e.preventDefault();
    openDocsSearchModal();
  }
});