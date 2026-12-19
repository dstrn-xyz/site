@js
  const navIsDocs = routeIs('docs.*');

  const frameworkGroups = navIsDocs ? [] : [
    {
      heading: 'core',
      items: [
        { href: route('docs.index'), title: await t('common.nav.overview', 'overview'), desc: await t('common.nav.overview_desc', 'architecture and conventions') },
        { href: route('docs.index') + '#philosophy', title: await t('common.nav.philosophy', 'philosophy'), desc: await t('common.nav.philosophy_desc', 'closed world design principles') },
        { href: route('docs.render', { slug: 'getting-started', page: 'changelog' }), title: await t('common.nav.changelog', 'changelog'), desc: await t('common.nav.changelog_desc', 'version history and releases') }
      ]
    },
    {
      heading: 'design',
      items: [
        { href: route('colors'), title: await t('common.nav.colors', 'colors'), desc: await t('common.nav.colors_desc', 'surface elevation and palettes'), spa: true },
        { href: route('icons'), title: await t('common.nav.icons', 'icons'), desc: await t('common.nav.icons_desc', 'integrated icon library'), spa: true }
      ]
    },
    {
      heading: 'extra',
      items: [
        { href: route('home') + '#dx', title: await t('common.nav.dx', 'developer experience'), desc: await t('common.nav.dx_desc', 'browser traces and metrics'), spa: true },
        { href: 'https://github.com/dstrn-xyz/extension', title: await t('common.nav.extension', 'ide extension'), desc: await t('common.nav.extension_desc', 'vscode tooling and diagnostics'), external: true },
        { href: 'https://github.com/dstrn-xyz/skill', title: await t('common.nav.skill', 'agentic skill'), desc: await t('common.nav.skill_desc', 'autonomous agent instructions'), external: true }
      ]
    }
  ];

  const componentGroups = navIsDocs ? [] : [
    {
      heading: await t('common.nav.cat_layout', 'layout'),
      items: [
        { slug: 'd-sidebar', desc: await t('common.nav.sidebar_desc', 'collapsible workspace panel') },
        { slug: 'd-navmenu', desc: await t('common.nav.navmenu_desc', 'floating interactive menu') },
        { slug: 'd-breadcrumb', desc: await t('common.nav.breadcrumb_desc', 'hierarchical page trail') }
      ]
    },
    {
      heading: await t('common.nav.cat_forms', 'forms'),
      items: [
        { slug: 'd-text-input', desc: await t('common.nav.text_input_desc', 'text field with clear button') },
        { slug: 'd-combobox', desc: await t('common.nav.combobox_desc', 'searchable select filter') },
        { slug: 'd-toggle', desc: await t('common.nav.toggle_desc', 'segmented option switcher') }
      ]
    },
    {
      heading: await t('common.nav.cat_overlays', 'overlays'),
      items: [
        { slug: 'd-modal', desc: await t('common.nav.modal_desc', 'animated dialog box') },
        { slug: 'd-popover', desc: await t('common.nav.popover_desc', 'anchored floating trigger') },
        { slug: 'd-notification', desc: await t('common.nav.notification_desc', 'timed toast alert') }
      ]
    }
  ];
@endjs

<nav class="{{ navIsDocs ? 'fixed top-0 w-100 bg-container-l flex-row justify-center border-bottom-s' : 'nav' }}" style="{{ navIsDocs ? 'height: 4em; z-index:99999' : '' }}">
  <div class="container flex-row align-center justify-between {{ navIsDocs ? 'relative h-100 w-100 px-1' : 'py-1' }}" style="{{ navIsDocs ? 'max-width: 1500px; gap: 2em;' : '' }}">
    @if(navIsDocs)
      <a href="{{ route('home') }}" class="no-decorations flex-center" style="min-width: 8em; width: 8em;">
        <span class="text-logo w-100"></span>
      </a>

      @include('components.search-button')
    @else
      <a d-link href="{{ route('home') }}" class="flex-row align-center" style="width:14em;">
        <span class="text-logo logo-mark"></span>
      </a>

      <d-navmenu id="main-nav" class="fs-09">
        <div d-submenu="framework">
          <span slot="trigger">@t('common.nav.framework', 'framework')</span>
          <div slot="content" class="d-grid grid-3 g-2" style="width: 620px;">
            @foreach(group of frameworkGroups)
              <div class="flex-column g-05">
                <span class="fs-075 uppercase bold text-content-d">{{ group.heading }}</span>
                @foreach(item of group.items)
                  <a {{ item.spa ? 'd-link' : '' }} href="{{ item.href }}" {{ item.external ? 'target="_blank" rel="noopener"' : '' }} class="d-navmenu-sublink">
                    <span class="d-navmenu-sublink-title">{{ item.title }}</span>
                    <span class="d-navmenu-sublink-desc">{{ item.desc }}</span>
                  </a>
                @endforeach
              </div>
            @endforeach
          </div>
        </div>

        <a d-link href="{{ route('home') }}#benchmarks">@t('common.nav.benchmarks', 'benchmarks')</a>
        <a d-link href="{{ route('home') }}#native">@t('common.nav.native', 'native')</a>

        <div d-submenu="components">
          <span slot="trigger">@t('common.nav.components', 'components')</span>
          <div slot="content" class="flex-column g-1" style="width: 620px;">
            <div class="d-grid grid-3 g-2 w-100">
              @foreach(group of componentGroups)
                <div class="flex-column g-05">
                  <span class="fs-075 uppercase bold text-content-d">{{ group.heading }}</span>
                  @foreach(item of group.items)
                    <a href="{{ route('docs.render', { slug: 'components', page: item.slug }) }}" class="d-navmenu-sublink">
                      <span class="d-navmenu-sublink-title">{{ item.slug }}</span>
                      <span class="d-navmenu-sublink-desc">{{ item.desc }}</span>
                    </a>
                  @endforeach
                </div>
              @endforeach
            </div>
            <a href="{{ route('docs.render', { slug: 'frontend', page: 'frontend-components' }) }}" class="d-navmenu-sublink flex-row text-content g-025 hover:text-accent">@t('common.nav.all_components', 'view all other components') <i class="d-none lg:d-block dstrn-arrow-right-up"></i></a>
          </div>
        </div>
      </d-navmenu>
    @endif

    <div class="flex-row align-center g-1 flex-none">
      <a href="https://github.com/dstrn-xyz/framework" target="_blank" rel="noopener" class="nav-link flex-row align-center g-025" style="white-space: nowrap;">
        <i class="dstrn-github fs-12"></i>
        <span id="github-star-count" class="text-content-d">1k</span>
      </a>

      <d-combobox id="locale" style="width:7.2em;" class="d-none md:d-flex fs-09" value="{{ locale }}" options='[{"value":"en","text":"english"},{"value":"ja","text":"日本語"}]'></d-combobox>

      @if(!navIsDocs)
        @include('components.search-button')
      @endif

      <d-hamburger target="{{ navIsDocs ? '#sidebar-links' : '#main-nav' }}" breakpoint="{{ navIsDocs ? 'md' : 'lg' }}">
        <div slot="header" class="flex-row align-center">
          <span class="text-logo logo-mark" style="height:1.2em;"></span>
        </div>
      </d-hamburger>
    </div>
  </div>
</nav>