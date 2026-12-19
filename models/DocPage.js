import { Model } from 'dframework';

export default class DocPage extends Model {
  static table = 'doc_pages';

  static pageKey(page) {
    return `${page.section || ''}:${page.title}`;
  }

  static displayTitle(page) {
    if (!page) return '';
    if (page.section === 'components') {
      return (page.title || '').replace(/^d-/, '').replaceAll('-', ' ');
    }
    if (!page.section && page.title === 'readme') {
      return 'prologue';
    }
    const match = page.markdown ? page.markdown.match(/^#\s+(.+)$/m) : null;
    if (match) {
      return match[1].replace(/`([^`]+)`/g, '$1').trim();
    }
    return (page.title || '').replaceAll('-', ' ');
  }

  static async forLocale(locale) {
    if (!locale || locale === 'en') {
      return DocPage.where('locale', 'en').get();
    }

    const [enPages, localPages] = await Promise.all([
      DocPage.where('locale', 'en').get(),
      DocPage.where('locale', locale).get()
    ]);

    if (!localPages.length) return enPages;

    const merged = new Map();
    for (const page of enPages) {
      merged.set(DocPage.pageKey(page), page);
    }
    for (const page of localPages) {
      merged.set(DocPage.pageKey(page), page);
    }
    return Array.from(merged.values());
  }

  static async findPage(slug, pageName, locale) {
    const { page } = await DocPage.resolvePage(slug, pageName, locale);
    return page;
  }

  static async resolvePage(slug, pageName, locale) {
    const pages = await DocPage.forLocale(locale);
    const page = pages.find((p) => p.title === pageName && (!slug || p.section === slug)) || null;
    return { pages, page };
  }

  static pathFor(page) {
    if (page.section) return `/docs/${page.section}/${page.title}`;
    if (page.title && page.title !== 'readme') return `/docs/${page.title}`;
    return '/docs';
  }
}