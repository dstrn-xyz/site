import DocPage from '../models/DocPage.js';

export default class SyncDocs {
  async handle() {
    const URL = Config.get('app.docsRepoUrl');
    const { owner, repo } = this._parseRepo(URL);

    const repoRes = await fetch(`https://api.github.com/repos/${owner}/${repo}`);
    const repoInfo = await repoRes.json();
    const branch = repoInfo.default_branch || 'main';
    const treeRes = await fetch(`https://api.github.com/repos/${owner}/${repo}/git/trees/${branch}?recursive=1`);
    const tree = await treeRes.json();
    const markdownFiles = (tree.tree || []).filter(
      file => file.type === 'blob' && file.path.endsWith('.md')
    );

    const pages = [];
    for (const file of markdownFiles) {
      const rawUrl = `https://raw.githubusercontent.com/${owner}/${repo}/${branch}/${file.path}`;
      const markdown = await fetch(rawUrl).then(r => r.text());
      const parts = file.path.split('/');

      let locale = 'en';
      if (parts[0] === 'ja') {
        locale = 'ja';
        parts.shift();
      }

      const filename = parts.pop();
      const title = filename.replace(/\.md$/, '').toLowerCase();
      const section = parts.at(-1) ?? null;

      pages.push({
        title,
        section,
        locale,
        version: branch,
        markdown
      });
    }

    const existing = await DocPage.all();
    const existingMap = new Map(
      existing.map(page => [this._pageKey(page), page])
    );
    const incomingKeys = new Set();

    for (const page of pages) {
      const key = this._pageKey(page);
      incomingKeys.add(key);

      const existingPage = existingMap.get(key);
      if (!existingPage) {
        await DocPage.create(page);
        continue;
      }

      const hasChanged = existingPage.section !== page.section ||
        existingPage.locale !== page.locale ||
        existingPage.markdown !== page.markdown;

      if (hasChanged) {
        await existingPage.update(page);
      }
    }

    for (const page of existing) {
      if (!incomingKeys.has(this._pageKey(page))) {
        await page.delete();
      }
    }
  }

  _pageKey(page) {
    return `${page.title}:${page.section || ''}:${page.locale || 'en'}`;
  }

  _parseRepo(url) {
    const [, owner, repo] = new URL(url).pathname.split('/');
    return { owner, repo };
  }
}