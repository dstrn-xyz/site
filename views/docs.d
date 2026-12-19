@extends('layouts.docs')

@section('content')

<aside id="sidebar-left" class="sticky top-0 d-none md:d-flex flex-column flex-none bg-container overflow-x-hidden overflow-y-auto border-left-s pt-15 pb-3 top-4em" style="width: 237px; height: calc(100svh - 4em);">
  <div class="flex-column flex-1">
    <div id="sidebar-links">
      @if(isComponentsView)
        <a d-link href="{{ backUrl }}" class="nav-section-label flex-row align-center g-05 fs-085 text-content hover:text-content-l mb-15 no-decorations">
          <i class="dstrn-arrow-left fs-09"></i>
          <span>@t('common.nav.back_to_docs', 'back to documentation')</span>
        </a>
        <div class="nav-section">
          <p class="nav-section-label uppercase bold fs-08 text-content-l">@t('common.nav.components', 'components')</p>
          <ul class="nav-group">
            @foreach(item of componentItems)
              <li>
                <a d-link href="{{ route('docs.render', { slug: item.section, page: item.title }) }}" class="docs-link {{ item.isActive ? 'docs-link--active' : '' }}">{{ item.label }}</a>
              </li>
            @endforeach
          </ul>
        </div>
      @else
        @if(prologue)
          <a d-link href="{{ route('docs.index') }}" class="docs-link {{ prologue.isActive ? 'docs-link--active' : '' }}">{{ prologue.label }}</a>
        @endif
        @foreach(section of sections)
          <details class="nav-section" data-section="{{ section.slug }}" {{ section.isActive ? 'open' : '' }}>
            <summary class="nav-section-label flex-row align-center justify-between pointer uppercase bold fs-08 text-content-l">
              <span>{{ section.label }}</span>
              <i class="dstrn-down-small-line nav-chevron text-content-d"></i>
            </summary>
            <ul class="nav-group">
              @foreach(item of section.items)
                <li>
                  <a d-link href="{{ route('docs.render', { slug: item.section, page: item.title }) }}" class="docs-link {{ item.isActive ? 'docs-link--active' : '' }}">{{ item.label }}</a>
                </li>
              @endforeach
            </ul>
          </details>
        @endforeach
      @endif
    </div>
  </div>
</aside>

<div class="flex-1 min-w-0 max-w-100 pt-15 px-0 md:px-2 pb-4">
  <article class="prose w-100">
    <div id="toc-inline" class="d-block xl:d-none">
      <h2>@t('common.docs.on_this_page', 'on this page')</h2>
      <div>
        @include('components.docs-toc')
      </div>
    </div>

    {!! pageContents.html !!}
  </article>
</div>

<aside id="sidebar-right" class="sticky top-0 d-none xl:d-flex flex-column flex-none overflow-x-hidden overflow-y-auto top-4em pt-15 pb-3" style="width: 268px; max-height: calc(100svh - 4em);">
  <div class="flex-column flex-1">
    <button id="btn-copy-md" class="copy-md-btn flex-row align-center pointer g-05 fs-08 mb-2" data-label="@t('common.docs.copy_as_markdown', 'copy as markdown')" data-copied="@t('common.docs.copied', 'copied')">
      <i class="dstrn-copy-line"></i>
      <span>@t('common.docs.copy_as_markdown', 'copy as markdown')</span>
    </button>
    <p class="uppercase bold fs-08 text-content-l mb-05" style="letter-spacing: .07em;">@t('common.docs.on_this_page', 'on this page')</p>
    <div style="border-left: 1px solid var(--border-muted);">
      @include('components.docs-toc')
    </div>
  </div>
</aside>

@endsection