import { readFileSync } from 'node:fs';
import { Locale } from 'dframework';
import DocPage from '../models/DocPage.js';

const LLMS_TEMPLATE = readFileSync(new URL('./llms.md', import.meta.url), 'utf8');

function getBaseUrl() {
  return Config.get('app.url', 'https://framework.dstrn.xyz').replace(/\/+$/, '');
}

function buildLocaleUrls(path, locale) {
  const baseUrl = getBaseUrl();
  const normalizedPath = path === '/' ? '/' : path;
  const canonicalEn = `${baseUrl}${normalizedPath}`;
  const canonicalJa = `${canonicalEn}?lang=ja`;
  const canonical = locale === 'ja' ? canonicalJa : canonicalEn;
  return { canonical, canonicalEn, canonicalJa };
}

function buildPublisher(baseUrl, imageUrl) {
  return {
    '@type': 'Organization',
    name: Config.get('app.name', 'dframework'),
    url: baseUrl,
    logo: {
      '@type': 'ImageObject',
      url: imageUrl
    }
  };
}

function buildPageJsonLd({ isHome, title, description, canonical, locale, baseUrl, imageUrl }) {
  if (isHome) {
    const sw = Config.get('seo.software');
    return {
      '@context': 'https://schema.org',
      '@graph': [
        {
          '@type': 'WebSite',
          '@id': `${baseUrl}/#website`,
          url: `${baseUrl}/`,
          name: Config.get('app.name', 'dframework'),
          description,
          inLanguage: locale,
          potentialAction: {
            '@type': 'SearchAction',
            target: `${baseUrl}/docs/search?q={search_term_string}`,
            'query-input': 'required name=search_term_string'
          }
        },
        {
          '@type': 'SoftwareApplication',
          '@id': `${baseUrl}/#software`,
          name: sw.name,
          applicationCategory: sw.category,
          operatingSystem: sw.operatingSystem,
          license: sw.license
        }
      ]
    };
  }

  return {
    '@context': 'https://schema.org',
    '@type': 'WebPage',
    name: title,
    description,
    url: canonical,
    inLanguage: locale,
    publisher: buildPublisher(baseUrl, imageUrl)
  };
}

function buildDocBreadcrumbs(page, title, canonical, baseUrl) {
  const items = [
    { '@type': 'ListItem', position: 1, name: 'home', item: baseUrl },
    { '@type': 'ListItem', position: 2, name: 'docs', item: `${baseUrl}/docs` }
  ];

  if (page.section) {
    items.push({
      '@type': 'ListItem',
      position: 3,
      name: page.section.replaceAll('-', ' '),
      item: `${baseUrl}/docs/${page.section}/${page.title}`
    });
  }

  items.push({
    '@type': 'ListItem',
    position: items.length + 1,
    name: title,
    item: canonical
  });

  return items;
}

function buildDocJsonLd(page, title, description, canonical, baseUrl, imageUrl) {
  return {
    '@context': 'https://schema.org',
    '@graph': [
      {
        '@type': 'TechArticle',
        headline: title,
        description,
        url: canonical,
        inLanguage: page.locale || 'en',
        publisher: buildPublisher(baseUrl, imageUrl)
      },
      {
        '@type': 'BreadcrumbList',
        itemListElement: buildDocBreadcrumbs(page, title, canonical, baseUrl)
      }
    ]
  };
}

function buildPageSeo({ path, title, description, locale, isHome = false }) {
  const baseUrl = getBaseUrl();
  const imageUrl = `${baseUrl}${Config.get('seo.imagePath', '/img/logo.svg')}`;
  const urls = buildLocaleUrls(path, locale);

  return {
    title,
    description,
    author: Config.get('seo.author', 'dframework team'),
    ogType: 'website',
    locale,
    ogLocale: locale === 'ja' ? 'ja_JP' : 'en_US',
    ogLocaleAlt: locale === 'ja' ? 'en_US' : 'ja_JP',
    imageUrl,
    llmsUrl: `${baseUrl}/llms.txt`,
    markdownUrl: null,
    ...urls,
    jsonLd: buildPageJsonLd({ isHome, title, description, canonical: urls.canonical, locale, baseUrl, imageUrl })
  };
}

function buildDocSeo(page, description) {
  const baseUrl = getBaseUrl();
  const imageUrl = `${baseUrl}${Config.get('seo.imagePath', '/img/logo.svg')}`;
  const locale = page.locale || Locale.get() || 'en';
  const path = DocPage.pathFor(page);
  const title = page.title.replaceAll('-', ' ');
  const urls = buildLocaleUrls(path, locale);

  return {
    title: `${title} | dframework`,
    description,
    author: Config.get('seo.author', 'dframework team'),
    ogType: 'article',
    locale,
    ogLocale: locale === 'ja' ? 'ja_JP' : 'en_US',
    ogLocaleAlt: locale === 'ja' ? 'en_US' : 'ja_JP',
    imageUrl,
    llmsUrl: `${baseUrl}/llms.txt`,
    markdownUrl: path === '/docs' ? `${baseUrl}/docs/readme.md` : `${baseUrl}${path}.md`,
    ...urls,
    jsonLd: buildDocJsonLd(page, title, description, urls.canonical, baseUrl, imageUrl)
  };
}

function renderSitemapEntry(loc, enUrl, jaUrl, changefreq, priority, includeJa = true) {
  const alternates = [
    `    <xhtml:link rel="alternate" hreflang="en" href="${enUrl}"/>`,
    ...(includeJa ? [`    <xhtml:link rel="alternate" hreflang="ja" href="${jaUrl}"/>`] : []),
    `    <xhtml:link rel="alternate" hreflang="x-default" href="${enUrl}"/>`
  ].join('\n');

  return `  <url>
    <loc>${loc}</loc>
${alternates}
    <changefreq>${changefreq}</changefreq>
    <priority>${priority}</priority>
  </url>`;
}

function buildSitemapXml(pages) {
  const baseUrl = getBaseUrl();
  const staticRoutes = Config.get('seo.staticRoutes', []);
  const entries = staticRoutes.map((route) => {
    const enUrl = `${baseUrl}${route.path}`;
    const jaUrl = route.path ? `${enUrl}?lang=ja` : `${baseUrl}/?lang=ja`;
    return renderSitemapEntry(enUrl, enUrl, jaUrl, route.changefreq, route.priority);
  });

  const docMap = new Map();
  for (const page of pages) {
    if (!page.title || page.title === 'readme') continue;
    const key = `${page.section || ''}/${page.title}`;
    if (!docMap.has(key)) {
      docMap.set(key, { section: page.section, title: page.title, locales: new Set() });
    }
    docMap.get(key).locales.add(page.locale || 'en');
  }

  for (const doc of docMap.values()) {
    const enUrl = `${baseUrl}${DocPage.pathFor(doc)}`;
    const jaUrl = `${enUrl}?lang=ja`;
    const hasJa = doc.locales.has('ja');
    entries.push(renderSitemapEntry(enUrl, enUrl, jaUrl, 'weekly', '0.8', hasJa));
    if (hasJa) {
      entries.push(renderSitemapEntry(jaUrl, enUrl, jaUrl, 'weekly', '0.8', true));
    }
  }

  return `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9" xmlns:xhtml="http://www.w3.org/1999/xhtml">
${entries.join('\n')}
</urlset>`;
}

function buildLlmsIndex() {
  return LLMS_TEMPLATE.replaceAll('{{BASE_URL}}', getBaseUrl());
}

function buildLlmsFull(pages) {
  if (!pages || !pages.length) {
    return buildLlmsIndex();
  }

  const sortedPages = [...pages].sort((a, b) => {
    const secComp = (a.section || '').localeCompare(b.section || '');
    if (secComp !== 0) return secComp;
    return (a.title || '').localeCompare(b.title || '');
  });

  const header = '# dframework documentation context\n\nconsolidated documentation for ai agent consumption and code synthesis.\n';
  const sections = sortedPages.map((page) => {
    const heading = page.section ? `${page.section} / ${page.title}` : page.title;
    return `\n---\n\n## ${heading}\n\n${page.markdown}\n`;
  });

  return [header, ...sections].join('\n');
}

export default {
  getBaseUrl,
  buildPageSeo,
  buildDocSeo,
  buildSitemapXml,
  buildLlmsIndex,
  buildLlmsFull
};