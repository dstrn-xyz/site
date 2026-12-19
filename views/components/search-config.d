<script>
  window.__SEARCH_I18N__ = {
    placeholder: "@t('search.placeholder', 'search documentation')",
    loading: "@t('search.loading', 'searching documentation')",
    emptyTitle: "@t('search.empty_title', 'no documentation found')",
    emptySubtitle: "@t('search.empty_subtitle', 'try searching for models, routing, components, or database')",
    navigate: "@t('search.navigate', 'navigate')",
    select: "@t('search.select', 'select')",
    close: "@t('search.close', 'close')"
  };
</script>
@include('components.spa')
<script src="{{ asset('js/nav.js') }}"></script>
<script src="{{ asset('js/search.js') }}"></script>
