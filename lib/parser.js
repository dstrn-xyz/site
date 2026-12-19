import { marked } from 'marked';
import hljs from 'highlight.js';

const ALERT_ICONS = {
  NOTE: '<svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>',
  TIP: '<svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><path d="M9.09 9a3 3 0 0 1 5.83 1c0 2-3 3-3 3"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>',
  IMPORTANT: '<svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>',
  WARNING: '<svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>',
  CAUTION: '<svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><line x1="15" y1="9" x2="9" y2="15"/><line x1="9" y1="9" x2="15" y2="15"/></svg>'
};

function escapeCode(str) {
  return String(str || '')
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&#39;');
}

marked.use({
  renderer: {
    code(code, lang) {
      const cleanLang = (lang || '').trim();
      const [ languagePart, titlePart ] = cleanLang.split(':');
      const language = (languagePart || '').trim();
      const title = (titlePart || '').trim();
      const titleAttr = title ? ` title="${escapeCode(title)}"` : '';
      const langAttr = language ? ` lang="${escapeCode(language)}"` : '';
      return `<d-codeblock${langAttr}${titleAttr} copyable><pre><code>${escapeCode(code)}</code></pre></d-codeblock>\n`;
    },

    heading(text, depth) {
      const id = text
        .replace(/<[^>]+>/g, '')
        .toLowerCase()
        .trim()
        .replace(/[^\p{L}\p{N}\s-]/gu, '')
        .replace(/\s+/g, '-')
        .replace(/^-+|-+$/g, '');
      return `<h${depth} id="${id}">${text}</h${depth}>\n`;
    },

    link(href, title, text) {
      const isRelativeOrDocs = Boolean(href) && !href.startsWith('#') && !/^[a-zA-Z][a-zA-Z0-9+.-]*:/.test(href) && !href.startsWith('//');
      const isDocsTarget = isRelativeOrDocs && (!href.startsWith('/') || href.startsWith('/docs'));
      if (!isDocsTarget) {
        return `<a href="${href}">${text}</a>`;
      }
      const cleanHref = href.replace(/\.md([?#]|$)/, '$1');
      return `<a d-link href="${cleanHref}">${text}</a>`;
    }
  }
});

function highlightRaw(code, lang = 'js') {
  const language = lang && hljs.getLanguage(lang) ? lang : null;
  return language ? hljs.highlight(code, { language }).value : hljs.highlightAuto(code).value;
}

function closeOpenTags(tagStack) {
  let out = '';
  for (let i = tagStack.length - 1; i >= 0; i--) {
    out += `</${tagStack[i].name}>`;
  }
  return out;
}

function reopenTags(tagStack) {
  return tagStack.map((tagInfo) => tagInfo.opener).join('');
}

function updateTagStack(tagStack, tag) {
  if (tag.startsWith('</')) {
    const tagName = tag.match(/<\/([^\s>]+)/)?.[1];
    if (!tagName) return;
    const idx = tagStack.findLastIndex((item) => item.name === tagName);
    if (idx !== -1) tagStack.splice(idx, 1);
    return;
  }

  if (tag.endsWith('/>') || tag.startsWith('<!')) return;
  const tagMatch = tag.match(/<([^\s>/]+)/);
  if (tagMatch) {
    tagStack.push({ name: tagMatch[1], opener: tag });
  }
}

function splitHtmlByLines(html) {
  const result = [];
  const tagStack = [];
  let currentLine = '';
  let pos = 0;

  while (pos < html.length) {
    const char = html[pos];
    if (char === '\n') {
      result.push(currentLine + closeOpenTags(tagStack));
      currentLine = reopenTags(tagStack);
      pos++;
      continue;
    }

    if (char !== '<') {
      currentLine += char;
      pos++;
      continue;
    }

    const closePos = html.indexOf('>', pos);
    if (closePos === -1) {
      currentLine += html.substring(pos);
      break;
    }

    const tag = html.substring(pos, closePos + 1);
    currentLine += tag;
    updateTagStack(tagStack, tag);
    pos = closePos + 1;
  }

  if (currentLine) result.push(currentLine);
  return result;
}

function highlight(code, lang) {
  const highlighted = highlightRaw(code, lang);
  const lines = splitHtmlByLines(highlighted);
  return lines
    .map((line, i) => `<div class="code-row"><span class="code-ln">${i + 1}</span><span class="code-line">${line || ' '}</span></div>`)
    .join('');
}

function renderAlertHtml(type, text) {
  const key = type === 'INFO' ? 'NOTE' : type;
  const icon = ALERT_ICONS[key] || ALERT_ICONS.NOTE;
  return `<div class="alert alert-${key.toLowerCase()}"><span class="alert-icon">${icon}</span><div class="alert-body"><span class="alert-label">${key}</span><p>${text}</p></div></div>`;
}

function stripInlineToc(md) {
  return md.replace(
    /^((?:[ \t]*[-*] \[.+?\]\(#[^\)]+\)[ \t]*\n(?:[ \t]*\n)?)+)/m,
    (block) => {
      const lines = block.trim().split('\n').filter((l) => l.trim());
      const allAnchors = lines.every((l) => /^[ \t]*[-*] \[.+?\]\(#[^\)]+\)/.test(l));
      return allAnchors ? '' : block;
    }
  );
}

function transformAlerts(md, alertStore) {
  const pattern = /^> \[!(NOTE|TIP|IMPORTANT|WARNING|CAUTION|INFO)\]\n((?:> .+\n?)+)/gm;
  return md.replace(pattern, (_, type, content) => {
    const text = content
      .split('\n')
      .map((line) => line.replace(/^> /, ''))
      .filter((line) => line.trim())
      .join(' ');
    const idx = alertStore.push(renderAlertHtml(type, text)) - 1;
    return `\n\nALERT_PLACEHOLDER_${idx}\n\n`;
  });
}

function restoreAlerts(html, alertStore) {
  const restored = html.replace(/<p>ALERT_PLACEHOLDER_(\d+)<\/p>/g, (_, i) => alertStore[+i] || '');
  return restored.replace(
    /<blockquote>\s*<p>\[!(NOTE|TIP|IMPORTANT|WARNING|CAUTION|INFO)\]\s*\n([\s\S]*?)<\/p>\s*<\/blockquote>/g,
    (_, type, content) => renderAlertHtml(type, content.trim())
  );
}

function transformNamedAnchors(md) {
  return md.replace(/<a name="([^"]+)"><\/a>/g, (_, name) => `<span class="anchor" id="${name}"></span>`);
}

function stripTags(s) {
  return s.replace(/<[^>]+>/g, '');
}

function extractHeadings(html) {
  const headings = [];
  const re = /<h([23])[^>]*id="([^"]*)"[^>]*>(.*?)<\/h[23]>/gi;
  let match;
  while ((match = re.exec(html)) !== null) {
    headings.push({ depth: parseInt(match[1], 10), id: match[2], text: stripTags(match[3]) });
  }
  return headings;
}

function buildToc(headings) {
  const toc = [];
  for (const h of headings) {
    if (h.depth === 2) {
      toc.push({ ...h, children: [] });
      continue;
    }
    if (h.depth === 3 && toc.length > 0) {
      toc[toc.length - 1].children.push({ ...h });
    }
  }
  return toc;
}

function parseMarkdown(markdown) {
  const alertStore = [];
  let pre = stripInlineToc(markdown);
  pre = transformAlerts(pre, alertStore);
  pre = transformNamedAnchors(pre);
  const raw = marked.parse(pre);
  const html = restoreAlerts(raw, alertStore);
  const tocs = buildToc(extractHeadings(html));
  return { html, tocs };
}

export default { parseMarkdown, highlight, highlightRaw };