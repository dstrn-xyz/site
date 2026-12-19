/*
 * copyright 2019-2026 dstrn
 * licensed under the apache license, version 2.0
 * https://www.apache.org/licenses/LICENSE-2.0
 */

import { Env } from 'dframework';
import { RateLimiter } from 'dframework';

const limiter = new RateLimiter({ windowMs: 60000, max: 15, message: 'too many auth attempts' });
const webhookLimiter = new RateLimiter({ windowMs: 60000, max: 1, message: 'too many auth attempts' });

Route.group({ middleware: [limiter] }, (limited) => {
  limited.get('/locale/:locale', 'LocaleController@set').name('locale.set');

  limited.get('/sitemap.xml', 'SeoController@sitemap').name('seo.sitemap');
  limited.get('/llms.txt', 'SeoController@llms').name('seo.llms');
  limited.get('/.well-known/llms.txt', 'SeoController@llms');
  limited.get('/llms-full.txt', 'SeoController@llmsFull').name('seo.llms_full');

  limited.group({ middleware: ['LocaleMiddleware@resolve'] }, (web) => {
    web.get('/', 'HomeController@index').name('home');
    web.get('/colors', 'PageController@colors').name('colors');
    web.get('/icons', 'PageController@icons').name('icons');
    web.get('/legal', 'PageController@legal').name('legal');

    web.group({ prefix: '/docs' }, (docs) => {
      docs.get('/', 'DocsController@render').name('docs.index');
      docs.get('/search', 'DocsController@search').name('docs.search');
      docs.get('/:page', 'DocsController@render').name('docs.page');
      docs.get('/:slug/:page', 'DocsController@render').name('docs.render');
    });
  });
});

const webhookUrl = Env.value('WEBHOOK_URL');
if (webhookUrl) {
  Route.group({ middleware: [webhookLimiter] }, (webhook) => {
    webhook.get(webhookUrl, () => {
      Job.dispatch('SyncDocs');
      return status(200);
    });
  });
}