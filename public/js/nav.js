const localeSelect = select('#locale');
listen(localeSelect, 'change', ({ detail }) => {
  window.location.href = `/locale/${detail}`;
});

async function initGithubStars() {
  const el = select('#github-star-count');
  if (!el) return;

  try {
    const res = await fetch('https://api.github.com/repos/dstrn-xyz/framework');
    if (!res.ok) return;
    const data = await res.json();
    if (!data || typeof data.stargazers_count !== 'number') return;
    const count = data.stargazers_count;
    el.textContent = count >= 1000 ? `${(count / 1000).toFixed(1)}k` : String(count);
  } catch (err) {
    if (err.name !== 'TypeError' && err.name !== 'AbortError') throw err;
  }
}
initGithubStars();