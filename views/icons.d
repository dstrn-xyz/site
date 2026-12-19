@extends('layouts.main')

@section('title') @t('icons.meta_title', 'icons | dframework') @endsection

@section('content')

<div class="flex-column mt-4" style="min-height: calc(100svh - 4em);">
  <section class="relative border-bottom-s flex-column flex-center p-3">
    <div class="bg-dots"></div>

    <div class="z-1 text-center px-2">
      <h1 class="flex-center fs-3 text-content-l">@t('icons.title', 'icons')</h1>
      <p class="text-content fs-1 mb-15">@t('icons.subtitle', 'click an icon to copy the html code to clipboard')</p>
      <d-text-input placeholder="@t('icons.search_placeholder', 'search icons')" icon="dstrn-search-line" id="searchIcons" type="text" class="z-1 pb-05"></d-text-input>
    </div>
  </section>

  <div class="flex-column column-padding px-1 md:px-4 pt-4 pb-2 g-2 border-left-s border-right-s separator-top border-top-0 border-bottom-0 my-0 flex-1">
    <div id="icons-container" data-copied-label="@t('icons.copied', 'copied to clipboard')" class="flex-row g-1 flex-wrap h-auto justify-center lg:justify-start"></div>
    <div id="pagination" class="flex-row flex-center mb-2 g-05"></div>

    <div class="absolute-fill separator-bottom border-0 no-events"></div>
  </div>
</div>

<script src="{{ asset('js/icons.js') }}"></script>

@endsection
