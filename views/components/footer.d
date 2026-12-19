<footer class="relative py-4" style="border-top: 1px solid var(--border-muted);z-index:0;">
  @js
    const footerIsDocs = routeIs('docs.*');
    const mainDlink = footerIsDocs ? '' : 'd-link';
    const docsDlink = footerIsDocs ? 'd-link' : '';
  @endjs

  <div class="container flex-row flex-wrap justify-between g-3">
    <div class="flex-column g-05" style="max-width:20em">
      <div class="flex-row align-center g-05">
        <span class="text-logo logo-mark"></span>
      </div>
      <p class="text-content-d fs-09">elegant by default.</p>

      <div class="mt-1 flex-row fs-08 text-content g-1">
        <span>© 2026 dstrn</span>
        <a {{ mainDlink }} href="{{ route('legal') }}" class="text-content hover:text-content-l tr-02 no-decorations">@t('common.footer.legal', 'legal')</a>
        <a href="mailto:off@dstrn.xyz" class="text-content hover:text-content-l tr-02 no-decorations">@t('common.footer.contact', 'contact')</a>
      </div>
    </div>

    <div class="flex-row flex-wrap g-4">
      <div class="flex-column g-075">
        <span class="eyebrow text-content-d">frequently viewed</span>
        <a {{ docsDlink }} href="{{ route('docs.render', { slug: 'getting-started', page: 'getting-started' }) }}" class="nav-link fs-09">getting started</a>
        <a {{ docsDlink }} href="{{ route('docs.render', { slug: 'fundamentals', page: 'routing' }) }}" class="nav-link fs-09">routing</a>
        <a {{ docsDlink }} href="{{ route('docs.render', { slug: 'fundamentals', page: 'controllers' }) }}" class="nav-link fs-09">controllers</a>
        <a {{ docsDlink }} href="{{ route('docs.render', { slug: 'database', page: 'models' }) }}" class="nav-link fs-09">models</a>
        <a {{ docsDlink }} href="{{ route('docs.render', { slug: 'frontend', page: 'reactivity' }) }}" class="nav-link fs-09">reactivity</a>
      </div>
      <div class="flex-column g-075">
        <span class="eyebrow text-content-d">projects</span>
        <a href="https://github.com/dstrn-xyz/framework" class="nav-link fs-09">framework</a>
        <a href="https://github.com/dstrn-xyz/benchmarks" class="nav-link fs-09">benchmarks</a>
        <a href="https://github.com/dstrn-xyz/binaries" class="nav-link fs-09">binaries</a>
        <a href="https://github.com/dstrn-xyz/base-project" class="nav-link fs-09">template</a>
        <a href="https://raw.githubusercontent.com/dstrn-xyz/docs/refs/heads/main/LICENSE" class="nav-link fs-09">license</a>
      </div>
    </div>
  </div>
</footer>