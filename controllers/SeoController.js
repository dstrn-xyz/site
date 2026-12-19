import DocPage from '../models/DocPage.js';
import seo from '../lib/seo.js';

export default class SeoController {
  async sitemap() {
    const pages = await DocPage.all();
    return status(200).type('application/xml').send(seo.buildSitemapXml(pages));
  }

  llms() {
    return status(200).type('text/markdown; charset=utf-8').send(seo.buildLlmsIndex());
  }

  async llmsFull() {
    const pages = await DocPage.where('locale', 'en').get();
    return status(200).type('text/markdown; charset=utf-8').send(seo.buildLlmsFull(pages));
  }
}