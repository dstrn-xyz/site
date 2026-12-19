import DocPage from '../models/DocPage.js';

function partitionPages(allPages) {
  let prologuePage = null;
  const sectionMap = new Map();
  const componentMap = new Map();

  for (const item of allPages) {
    if (item.section === 'components') {
      componentMap.set(item.title, item);
      continue;
    }
    if (!item.section && item.title === 'readme') {
      prologuePage = item;
      continue;
    }
    if (!item.section) continue;

    if (!sectionMap.has(item.section)) {
      sectionMap.set(item.section, []);
    }
    sectionMap.get(item.section).push(item);
  }

  return { prologuePage, sectionMap, componentMap };
}

function orderItems(items, orderList) {
  const byTitle = new Map(items.map((item) => [item.title, item]));
  const ordered = [];

  for (const slug of orderList) {
    const match = byTitle.get(slug);
    if (!match) continue;
    byTitle.delete(slug);
    ordered.push(match);
  }

  const remaining = Array.from(byTitle.values()).sort((a, b) => a.title.localeCompare(b.title));
  return ordered.concat(remaining);
}

function navItem(page, activePage) {
  return {
    section: page.section,
    title: page.title,
    label: DocPage.displayTitle(page),
    isActive: activePage.section === page.section && activePage.title === page.title
  };
}

function collectSectionEntries(sectionMap) {
  const configured = Config.get('docs.sections', []);
  const entries = [];

  for (const entry of configured) {
    const items = sectionMap.get(entry.slug);
    if (!items || !items.length) continue;
    sectionMap.delete(entry.slug);
    entries.push({ slug: entry.slug, pages: entry.pages || [], items });
  }

  const remainingSlugs = Array.from(sectionMap.keys()).sort((a, b) => a.localeCompare(b));
  for (const slug of remainingSlugs) {
    entries.push({ slug, pages: [], items: sectionMap.get(slug) });
  }

  return entries;
}

async function sectionLabel(slug) {
  const fallback = slug.replaceAll('-', ' ');
  const key = `common.nav.sec_${slug.replaceAll('-', '_')}`;
  return t(key, fallback);
}

async function formatTitle(page) {
  if (!page.section && page.title === 'readme') {
    return t('common.nav.prologue', 'prologue');
  }
  return DocPage.displayTitle(page);
}

async function buildSections(sectionMap, activePage) {
  const entries = collectSectionEntries(sectionMap);
  return Promise.all(entries.map(async ({ slug, pages, items }) => {
    const ordered = orderItems(items, pages);
    const isDefaultOpen = !activePage.section && slug === 'getting-started';
    return {
      slug,
      label: await sectionLabel(slug),
      isActive: activePage.section === slug || isDefaultOpen,
      items: ordered.map((item) => navItem(item, activePage))
    };
  }));
}

async function buildNavigation(allPages, activePage) {
  const { prologuePage, sectionMap, componentMap } = partitionPages(allPages);
  const [prologueLabel, sections] = await Promise.all([
    prologuePage ? t('common.nav.prologue', 'prologue') : null,
    buildSections(sectionMap, activePage)
  ]);

  const prologue = prologuePage ? {
    label: prologueLabel,
    isActive: !activePage.section && activePage.title === 'readme'
  } : null;

  const componentItems = Array.from(componentMap.values())
    .map((item) => navItem(item, activePage))
    .sort((a, b) => a.label.localeCompare(b.label));

  return { prologue, sections, componentItems };
}

export default {
  buildNavigation,
  sectionLabel,
  formatTitle
};