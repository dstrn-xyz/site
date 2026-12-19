import { Locale } from 'dframework';
import DocPage from '../models/DocPage.js';
import docsNav from '../lib/docsNav.js';
import parser from '../lib/parser.js';
import seo from '../lib/seo.js';

export default class DocsController {
  async render(req) {
    const pageSlug = req.params?.slug;
    const rawPage = req.params?.page || 'readme';
    const wantsRawMd = rawPage.endsWith('.md');
    const pageName = wantsRawMd ? rawPage.slice(0, -3) : rawPage;
    const locale = Locale.get() || 'en';

    if (wantsRawMd || this._wantsMarkdown(req)) {
      const page = await DocPage.findPage(pageSlug, pageName, locale);
      if (!page) return abort(404);
      return this._markdownResponse(page);
    }

    const { pages, page } = await DocPage.resolvePage(pageSlug, pageName, locale);
    if (!page) return abort(404);

    const { prologue, sections, componentItems } = await docsNav.buildNavigation(pages, page);
    const isComponentsView = (pageSlug === 'frontend' && pageName === 'frontend-components') || pageSlug === 'components';
    const backUrl = pageSlug === 'components' ? '/docs/frontend/frontend-components' : '/docs';
    const pageContents = await this._generatePage(page);

    return render('docs', {
      pageContents,
      seo: seo.buildDocSeo(page, pageContents.description),
      prologue,
      sections,
      componentItems,
      isComponentsView,
      backUrl,
      locale
    });
  }

  async search(req) {
    const query = (req.query?.q || '').trim();
    if (!query) return json([]);

    const locale = Locale.get() || 'en';
    const lowerQuery = query.toLowerCase();
    const allPages = await DocPage.forLocale(locale);

    const matches = allPages.filter((p) => {
      const title = DocPage.displayTitle(p).toLowerCase();
      const slugMatch = p.title && p.title.toLowerCase().includes(lowerQuery);
      const titleMatch = title.includes(lowerQuery);
      const contentMatch = p.markdown && p.markdown.toLowerCase().includes(lowerQuery);
      return slugMatch || titleMatch || contentMatch;
    });

    const sorted = matches
      .sort((a, b) => this._scoreMatch(b, lowerQuery) - this._scoreMatch(a, lowerQuery))
      .slice(0, 10);

    const payload = await Promise.all(sorted.map(async (page) => ({
      title: await docsNav.formatTitle(page),
      section: page.section ? await docsNav.sectionLabel(page.section) : null,
      url: DocPage.pathFor(page),
      snippet: this._extractSnippet(page.markdown, query)
    })));

    return json(payload);
  }

  _wantsMarkdown(req) {
    return req.query?.format === 'md' || Boolean(req.headers?.accept && req.headers.accept.includes('text/markdown'));
  }

  _markdownResponse(page) {
    return status(200).type('text/markdown; charset=utf-8').send(page.markdown);
  }

  _cleanMarkdown(text) {
    if (!text) return '';
    return text
      .replace(/```[\s\S]*?```/g, ' ')
      .replace(/`([^`]+)`/g, '$1')
      .replace(/#{1,6}\s+/g, '')
      .replace(/\[([^\]]+)\]\([^)]+\)/g, '$1')
      .replace(/[*_~`]/g, '')
      .replace(/\s+/g, ' ')
      .trim();
  }

  _extractDescription(markdown) {
    const clean = this._cleanMarkdown(markdown);
    if (!clean) return 'dframework documentation';
    return clean.length <= 160 ? clean : clean.slice(0, 160).trim();
  }

  _extractSnippet(markdown, query) {
    const clean = this._cleanMarkdown(markdown);
    if (!clean) return '';
    const lowerClean = clean.toLowerCase();
    const lowerQuery = query.toLowerCase();
    const idx = lowerClean.indexOf(lowerQuery);
    if (idx === -1) {
      return clean.length > 120 ? clean.slice(0, 120).trim() : clean;
    }
    const start = Math.max(0, idx - 40);
    const end = Math.min(clean.length, idx + lowerQuery.length + 80);
    return clean.slice(start, end).trim();
  }

  _scoreMatch(page, lowerQuery) {
    const displayTitle = DocPage.displayTitle(page).toLowerCase();
    const rawTitle = (page.title || '').toLowerCase();
    if (displayTitle === lowerQuery || rawTitle === lowerQuery) return 100;
    if (displayTitle.startsWith(lowerQuery) || rawTitle.startsWith(lowerQuery)) return 80;
    if (displayTitle.includes(lowerQuery) || rawTitle.includes(lowerQuery)) return 60;
    const lowerSection = (page.section || '').toLowerCase();
    return lowerSection.includes(lowerQuery) ? 40 : 20;
  }

  async _generatePage(page) {
    const { html, tocs } = parser.parseMarkdown(page.markdown);
    return {
      title: await docsNav.formatTitle(page),
      section: page.section,
      description: this._extractDescription(page.markdown),
      tocs,
      html,
      markdown: page.markdown
    };
  }
}