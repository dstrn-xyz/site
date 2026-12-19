import { Locale } from 'dframework';
import seo from '../lib/seo.js';

export default class PageController {
  async colors() {
    return this._renderPage(
      'colors',
      '/colors',
      await t('colors.meta_title', 'colors | dframework'),
      await t('colors.meta_description', 'interactive color palette generator and surface elevation tokens for dframework design system')
    );
  }

  async icons() {
    return this._renderPage(
      'icons',
      '/icons',
      await t('icons.meta_title', 'icons | dframework'),
      await t('icons.meta_description', 'integrated icon library with copyable html snippets and vector symbols for dframework applications')
    );
  }

  async legal() {
    return this._renderPage(
      'legal',
      '/legal',
      await t('legal.meta_title', 'legal | dframework'),
      await t('legal.meta_description', 'privacy policy, cookie policy, trademark guidelines, and compliance notices for dframework')
    );
  }

  _renderPage(view, path, title, description, extra = {}) {
    const locale = Locale.get() || 'en';
    return render(view, {
      seo: seo.buildPageSeo({ path, title, description, locale }),
      locale,
      ...extra
    });
  }
}