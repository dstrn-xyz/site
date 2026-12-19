const container = select('#icons-container');
const paginationContainer = select('#pagination');
const searchInput = select('#searchIcons');
const iconsPerPage = 119;

let currentPage = 1;
let cachedIcons = null;

function getIconClasses() {
  if (cachedIcons) return cachedIcons;

  const classes = [];
  for (const sheet of document.styleSheets) {
    let rules;
    try {
      rules = sheet.cssRules;
    } catch (err) {
      if (err.name === 'SecurityError') continue;
      throw err;
    }

    for (const rule of rules) {
      if (!rule.selectorText) continue;
      if (rule.selectorText.startsWith('.dstrn-') && rule.selectorText.endsWith(':before')) {
        classes.push(rule.selectorText.replace(/::?before$/, '').substring(1));
      }
    }
  }

  cachedIcons = classes;
  return cachedIcons;
}

function copyIcon(className) {
  const html = `<i class="${className}"></i>`;
  clipboard(html);

  const label = container.dataset.copiedLabel || 'copied to clipboard';
  const toast = document.createElement('div');
  toast.className = 'flex-row align-center g-075 p-075 min-w-max';

  const preview = document.createElement('div');
  preview.className = 'bg-container-l border bdr-06 flex-center';
  preview.style.width = '2.2em';
  preview.style.height = '2.2em';
  preview.style.flexShrink = '0';

  const icon = document.createElement('i');
  icon.className = `${className} text-accent fs-125`;
  preview.appendChild(icon);

  const info = document.createElement('div');
  info.className = 'flex-column g-025';

  const title = document.createElement('span');
  title.className = 'text-content-l bold fs-08';
  title.textContent = label;

  const name = document.createElement('span');
  name.className = 'text-content-d fs-07';
  name.style.fontFamily = 'monospace';
  name.textContent = className;

  info.append(title, name);
  toast.append(preview, info);
  notify(toast.outerHTML, 4000);
}

function createPageButton(content, page, active = false, disabled = false) {
  const btn = document.createElement('button');
  if (typeof content === 'string' && content.startsWith('dstrn-')) {
    const icon = document.createElement('i');
    icon.className = content;
    btn.appendChild(icon);
  } else {
    btn.textContent = String(content);
  }

  addClass('btn', btn);
  addClass(active ? 'btn-accent' : 'btn-gray', btn);
  btn.style.width = '3em';
  if (disabled) btn.disabled = true;

  listen(btn, 'click', () => {
    currentPage = page;
    renderIcons(searchInput ? searchInput.value : '');
  });

  return btn;
}

function renderPagination(totalIcons) {
  if (!paginationContainer) return;
  paginationContainer.replaceChildren();

  const totalPages = Math.max(1, Math.ceil(totalIcons / iconsPerPage));
  const maxVisible = 5;
  let startPage = Math.max(1, currentPage - Math.floor(maxVisible / 2));
  const endPage = Math.min(totalPages, startPage + maxVisible - 1);
  if (endPage - startPage + 1 < maxVisible) {
    startPage = Math.max(1, endPage - maxVisible + 1);
  }

  const frag = document.createDocumentFragment();
  frag.appendChild(createPageButton('dstrn-arrows-left-line', 1, false, currentPage === 1));
  frag.appendChild(createPageButton('dstrn-left-line', Math.max(1, currentPage - 1), false, currentPage === 1));
  for (let i = startPage; i <= endPage; i++) {
    frag.appendChild(createPageButton(i, i, i === currentPage));
  }
  frag.appendChild(createPageButton('dstrn-right-line', Math.min(totalPages, currentPage + 1), false, currentPage === totalPages));
  frag.appendChild(createPageButton('dstrn-arrows-right-line', totalPages, false, currentPage === totalPages));
  paginationContainer.appendChild(frag);
}

function renderIcons(filter = '') {
  if (!container) return;
  container.replaceChildren();

  const icons = getIconClasses().filter((c) => c.includes(filter));
  const start = (currentPage - 1) * iconsPerPage;
  const pageIcons = icons.slice(start, start + iconsPerPage);
  const frag = document.createDocumentFragment();

  for (const iconClass of pageIcons) {
    const tile = document.createElement('div');
    tile.className = 'p-075 flex-center flex-column g-05 pointer hover:bg-container-l bg-container btn-transparent border-s tr-03 bdr';
    const icon = document.createElement('i');
    icon.className = `${iconClass} text-content-l fs-15`;
    tile.appendChild(icon);
    listen(tile, 'click', () => copyIcon(iconClass));
    frag.appendChild(tile);
  }

  container.appendChild(frag);
  renderPagination(icons.length);
}

listen(searchInput, 'input', (e) => {
  currentPage = 1;
  renderIcons(e.target.value);
});

renderIcons();
