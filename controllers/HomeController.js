import { Locale } from 'dframework';
import seo from '../lib/seo.js';
import CODE_EXAMPLES from '../lib/examples.js';

export default class HomeController {
  async index() {
    const locale = Locale.get() || 'en';
    const title = await t('home.meta_title', 'dframework | elegant by default');
    const description = await t(
      'home.meta_description',
      'dframework is a closed world full stack javascript framework built for performance, consistency, and clean developer experience.'
    );

    return render('index', {
      code: CODE_EXAMPLES,
      seo: seo.buildPageSeo({ path: '/', title, description, locale, isHome: true }),
      locale
    });
  }
}