@extends('layouts.main')

@section('title') @t('home.meta_title', 'dframework | elegant by default') @endsection

@section('content')

<header class="relative grain hero flex-column justify-end">
  <div class="bg-dots"></div>
  
  <div class="flex-column md:flex-row md:justify-between md:align-end column-padding my-0 py-6 w-100 reveal" style="gap:10%;">
    <div class="flex-1 w-100 max-w-100">
      <span class="text-logo w-100"></span>
    </div>
    <div class="relative flex-column justify-end g-1" style="min-width:20em;width:20em;">
      <h1 class="fs-1 text-content-l">elegant by default</h1>
      <p class="fs-08 text-content">
        @t('home.hero.desc', 'dframework is a fully integrated javascript application framework built around developer experience, consistency and performance.')
      </p>
    </div>
  </div>
</header>

<div class="column-padding bg-container">
  <section class="section-frame separator-top border-top-0">
    <div class="marquee">
      <div class="marquee-track flex-row px-1 g-125">
        <div class="flex-row g-125" id="marquee-a"></div>
        <div class="flex-row g-125" id="marquee-b"></div>
      </div>
    </div>

    <div class="absolute-fill separator-bottom no-events"></div>
  </section>

  <section id="layers" class="section-frame py-6 overflow-hidden">
    <div class="absolute-fill gradient1 grain"></div>
    <div class="container px-1 lg:px-3 d-grid lg:grid-2 g-3 align-center">

      <div class="reveal flex-column g-125">
        <span class="eyebrow text-accent">@t('home.layers.eyebrow', 'architecture')</span>
        <h2 class="fs-3 text-content-l">@t('home.layers.title', 'one framework, all layers')</h2>
        <p class="text-content-d">
          @t('home.layers.desc', 'dframework enforces opinionated, dx driven conventions on everything, ensuring you only focus on what truly matters, resulting in clean maintainable code.')
        </p>
        <ul class="flex-column g-075 mt-05 pl-0">
          <li class="flex-row align-start g-075">
            <i class="dstrn-check-line text-accent mt-025 flex-none"></i>
            <span class="fs-1">@t('home.layers.item1', 'database orm, routing, templating, and more')</span>
          </li>
          <li class="flex-row align-start g-075">
            <i class="dstrn-check-line text-accent mt-025 flex-none"></i>
            <span class="fs-1">@t('home.layers.item2', 'ergonomic integrated tooling')</span>
          </li>
          <li class="flex-row align-start g-075">
            <i class="dstrn-check-line text-accent mt-025 flex-none"></i>
            <span class="fs-1">@t('home.layers.item3', 'permissively licensed under apache 2.0')</span>
          </li>
          <li class="flex-row align-start g-075">
            <i class="dstrn-check-line text-accent mt-025 flex-none"></i>
            <span class="fs-1">@t('home.layers.item4', 'documentation files covering every layer')</span>
          </li>
        </ul>
        <a href="{{ route('docs.index') }}" class="btn btn-gray mt-1 w-fit thin">@t('home.layers.cta', 'discover all features') <i class="fs-06 text-accent dstrn-arrow-right-up"></i></a>
      </div>

      @js
        const layerPanels = [code.route, code.controller, code.orm, code.storage, code.view, code.reactivity];
      @endjs

      <div class="reveal flex-column align-center lg:align-end g-1 h-100">
        <d-toggle id="layersToggle" class="w-auto lg:mt-3 fs-09">
          <div class="px-1">@t('home.layers.toggle_route', 'route')</div>
          <div class="px-1">@t('home.layers.toggle_controller', 'controller')</div>
          <div class="px-1">@t('home.layers.toggle_orm', 'orm')</div>
          <div class="px-1">@t('home.layers.toggle_storage', 'storage')</div>
          <div class="px-1">@t('home.layers.toggle_view', 'view')</div>
          <div class="px-1">@t('home.layers.toggle_reactivity', 'reactivity')</div>
        </d-toggle>

        <div class="window window-1 bdr-1">
          <div class="window-bar flex-row align-center g-05 px-1 py-075">
            @include('components.window-dots')
            <div class="window-title ml-1 flex-row g-05 mt-025" id="layer-filename">
              <i class="dstrn-dframework text-accent"></i> @t('home.layers.window_title', 'dframework project')
            </div>
          </div>
          @foreach(panel of layerPanels)
            <pre data-layer-panel class="code-pre pl-125 py-15 m-0 lg:w-50 {{ $index > 0 ? 'd-none' : '' }}">{!! panel !!}</pre>
          @endforeach
        </div>
        
      </div>

    </div>
  </section>

  <section class="section-frame separator-top">
    <div class="flex-column lg:flex-row">
      <div class="reveal overflow-hidden flex-column g-125 w-100 lg:flex-1 p-2 lg:p-3 border-bottom-s lg:border-bottom-0 lg:border-right-s">

        <div class="flex-column w-100">
          <span class="eyebrow text-accent">@t('home.spa.eyebrow', 'spa router')</span>
          <h2 class="fs-175 text-content-l">@t('home.spa.title', 'surgical updates, automatic cleanup')</h2>
          <p class="text-content-d">
            @t('home.spa.desc', 'the destination is fetched as html, changed dom regions are morphed, and timers, listeners, and pending requests are torn down the instant a scope leaves the page.')
          </p>
        </div>

        <div class="spa" data-state="off">
          <div class="card">
            <div class="card-clip">

              <div class="sidebar">
                <div class="flex-row align-center g-05">
                  <img class="logo-box" src="{{ asset('img/logo.svg') }}"/>
                  <span class="name-skel"></span>
                </div>

                <div class="sb-divider"></div>

                <div class="nav-item nav-dashboard">
                  <span class="nav-icon"></span>
                  <span class="nav-label nl-1"></span>
                </div>

                <div class="nav-item nav-profile">
                  <span class="nav-icon"></span>
                  <span class="nav-label nl-2"></span>
                </div>

                <div class="nav-item nav-settings">
                  <span class="nav-icon"></span>
                  <span class="nav-label nl-3"></span>
                </div>
              </div>

              <div class="main">
                <div class="topbar">
                  <span class="topbar-icon"></span>
                  <span class="title-skel"></span>
                </div>

                <div class="content-pad">
                  <div class="content-card">
                    <svg class="hatch absolute-fill" width="100%" height="100%" preserveAspectRatio="none" style="pointer-events: none;">
                      <defs>
                        <pattern id="hatch" width="6" height="6" patternTransform="rotate(45)" patternUnits="userSpaceOnUse">
                          <line x1="0" y1="0" x2="0" y2="6" stroke="#222222" stroke-width="1.2"/>
                        </pattern>
                      </defs>
                      <rect width="100%" height="100%" fill="url(#hatch)"/>
                    </svg>

                    <div class="flash"></div>
                    <div class="spinner-wrap">
                      <svg class="spinner" viewBox="0 0 16 16" fill="none" stroke="#8a8a8a" stroke-width="1.8">
                        <path d="M14 8 A6 6 0 1 1 8 2" stroke-linecap="round"/>
                      </svg>
                    </div>
                  </div>

                  <div class="bubble-wrap bw-a">
                    <div class="bubble">
                      <svg width="60%" height="60%" viewBox="0 0 16 16" fill="none" stroke="var(--accent)" stroke-width="1.6">
                        <circle cx="8" cy="8" r="6"/>
                        <line class="hand" x1="8" y1="8" x2="8" y2="4.3"/>
                      </svg>
                    </div>
                  </div>
                  <div class="bubble-wrap bw-b">
                    <div class="bubble">
                      <svg width="60%" height="60%" viewBox="0 0 16 16" fill="none" stroke="var(--accent)" stroke-width="1.6">
                        <circle cx="8" cy="8" r="6"/>
                        <line class="hand" x1="8" y1="8" x2="8" y2="4.3"/>
                      </svg>
                    </div>
                  </div>
                  <div class="bubble-wrap bw-c">
                    <div class="bubble">
                      <svg width="60%" height="60%" viewBox="0 0 16 16" fill="none" stroke="var(--accent)" stroke-width="1.6">
                        <circle cx="8" cy="8" r="6"/>
                        <line class="hand" x1="8" y1="8" x2="8" y2="4.3"/>
                      </svg>
                    </div>
                  </div>
                </div>
              </div>

            </div>
          </div>
        </div>

      </div>

      <div class="flex-column g-125 reveal w-100 lg:flex-1 p-2 lg:p-3 border-bottom-s lg:border-bottom-0 lg:border-right-s">
        <span class="eyebrow text-accent">@t('home.batcher.eyebrow', 'transparent query batcher')</span>
        <h2 class="fs-175 text-content-l">@t('home.batcher.title', 'say goodbye to n+1 query issues')</h2>
        <p class="text-content-d">
          @t('home.batcher.desc1', "dframework's transparent optimization layer captures and batches automatically all your queries on a per request context.")
        </p>
        <p class="text-content-d">
          @t('home.batcher.desc2', 'helping you save time, effort and compute without any developer input.')
        </p>

        <div class="query relative w-100" data-state="off">
          <div class="tile tile-controller">
            <span class="corner-dot cd-tl"></span><span class="corner-dot cd-tr"></span>
            <span class="corner-dot cd-bl"></span><span class="corner-dot cd-br"></span>
            <div class="tile-bar">
              <div class="tile-dots">
                <span class="tile-dot tile-dot-r"></span>
                <span class="tile-dot tile-dot-y"></span>
                <span class="tile-dot tile-dot-g"></span>
              </div>
              <span class="tile-label">batcher.js</span>
            </div>
            <div class="tile-code-body">
              <div class="linebar"></div>
              <pre class="code-pre m-0"><div class="code">{!! code.batcher !!}</div></pre>
            </div>
          </div>
          <div class="badge">
            <span class="badge-text-wrap">
              <span class="badge-text txt-off">@t('home.batcher.badge_off', 'sequential')</span>
              <span class="badge-text txt-on">@t('home.batcher.badge_on', 'batched')</span>
            </span>
          </div>
          <div class="tile tile-batcher">
            <span class="corner-dot cd-tl"></span><span class="corner-dot cd-tr"></span>
            <span class="corner-dot cd-bl"></span><span class="corner-dot cd-br"></span>
            <div class="logo-mark">
              <img src="{{ asset('img/logo.svg') }}">
            </div>
          </div>
          <div class="tile tile-database">
            <span class="corner-dot cd-tl"></span><span class="corner-dot cd-tr"></span>
            <span class="corner-dot cd-bl"></span><span class="corner-dot cd-br"></span>
            <svg class="db-icon" viewBox="0 0 52 43" fill="none" stroke="#d49a6a" stroke-width="2">
              <ellipse cx="26" cy="8" rx="21" ry="6"/>
              <path d="M 5 8 L 5 34 A 21 6 0 0 0 47 34 L 47 8"/>
              <path d="M 5 21 A 21 6 0 0 0 47 21"/>
            </svg>
          </div>
          <svg class="connector-fg" viewBox="0 0 800 340">
            <defs>
              <filter id="q-glow" x="-30%" y="-30%" width="160%" height="160%">
                <feGaussianBlur stdDeviation="1.8" result="blur" />
                <feMerge>
                  <feMergeNode in="blur" />
                  <feMergeNode in="SourceGraphic" />
                </feMerge>
              </filter>
            </defs>
            <g>
              <path id="in0" fill="none" stroke="#7f9ed4" stroke-width="1.8" stroke-dasharray="3 3" opacity="0.6" d="M 332 130 C 350 130, 364 142, 384 146"/>
              <path id="in1" fill="none" stroke="#7f9ed4" stroke-width="1.8" stroke-dasharray="3 3" opacity="0.6" d="M 332 147 C 346 147, 358 150, 384 153"/>
              <path id="in2" fill="none" stroke="#7f9ed4" stroke-width="1.8" stroke-dasharray="3 3" opacity="0.6" d="M 332 165 C 346 165, 358 162, 384 159"/>
              <path id="in3" fill="none" stroke="#7f9ed4" stroke-width="1.8" stroke-dasharray="3 3" opacity="0.6" d="M 332 182 C 350 182, 364 170, 384 166"/>

              <rect x="329" y="127" width="6" height="6" fill="var(--container-d)" stroke="#7f9ed4" stroke-width="1.5" rx="1.5"/>
              <rect x="329" y="144" width="6" height="6" fill="var(--container-d)" stroke="#7f9ed4" stroke-width="1.5" rx="1.5"/>
              <rect x="329" y="162" width="6" height="6" fill="var(--container-d)" stroke="#7f9ed4" stroke-width="1.5" rx="1.5"/>
              <rect x="329" y="179" width="6" height="6" fill="var(--container-d)" stroke="#7f9ed4" stroke-width="1.5" rx="1.5"/>

              <circle r="3.2" fill="#7f9ed4" filter="url(#q-glow)"><animateMotion dur="1.6s" repeatCount="indefinite" begin="0s"><mpath href="#in0"/></animateMotion></circle>
              <circle r="3.2" fill="#7f9ed4" filter="url(#q-glow)"><animateMotion dur="1.6s" repeatCount="indefinite" begin="0.4s"><mpath href="#in1"/></animateMotion></circle>
              <circle r="3.2" fill="#7f9ed4" filter="url(#q-glow)"><animateMotion dur="1.6s" repeatCount="indefinite" begin="0.8s"><mpath href="#in2"/></animateMotion></circle>
              <circle r="3.2" fill="#7f9ed4" filter="url(#q-glow)"><animateMotion dur="1.6s" repeatCount="indefinite" begin="1.2s"><mpath href="#in3"/></animateMotion></circle>
            </g>

            <g class="grp-multi">
              <path id="out0" fill="none" stroke="#d49a6a" stroke-width="1.8" stroke-dasharray="3 3" opacity="0.6" d="M 564 146 C 580 140, 598 134, 616 130"/>
              <path id="out1" fill="none" stroke="#d49a6a" stroke-width="1.8" stroke-dasharray="3 3" opacity="0.6" d="M 564 153 C 578 150, 594 146, 616 144"/>
              <path id="out2" fill="none" stroke="#d49a6a" stroke-width="1.8" stroke-dasharray="3 3" opacity="0.6" d="M 564 159 C 578 162, 594 166, 616 168"/>
              <path id="out3" fill="none" stroke="#d49a6a" stroke-width="1.8" stroke-dasharray="3 3" opacity="0.6" d="M 564 166 C 580 172, 594 178, 616 182"/>

              <rect x="613" y="127" width="6" height="6" fill="var(--container-d)" stroke="#d49a6a" stroke-width="1.5" rx="1.5"/>
              <rect x="613" y="141" width="6" height="6" fill="var(--container-d)" stroke="#d49a6a" stroke-width="1.5" rx="1.5"/>
              <rect x="613" y="165" width="6" height="6" fill="var(--container-d)" stroke="#d49a6a" stroke-width="1.5" rx="1.5"/>
              <rect x="613" y="179" width="6" height="6" fill="var(--container-d)" stroke="#d49a6a" stroke-width="1.5" rx="1.5"/>

              <circle r="3.2" fill="#d49a6a" filter="url(#q-glow)"><animateMotion dur="1.6s" repeatCount="indefinite" begin="0.2s"><mpath href="#out0"/></animateMotion></circle>
              <circle r="3.2" fill="#d49a6a" filter="url(#q-glow)"><animateMotion dur="1.6s" repeatCount="indefinite" begin="0.6s"><mpath href="#out1"/></animateMotion></circle>
              <circle r="3.2" fill="#d49a6a" filter="url(#q-glow)"><animateMotion dur="1.6s" repeatCount="indefinite" begin="1.0s"><mpath href="#out2"/></animateMotion></circle>
              <circle r="3.2" fill="#d49a6a" filter="url(#q-glow)"><animateMotion dur="1.6s" repeatCount="indefinite" begin="1.4s"><mpath href="#out3"/></animateMotion></circle>
            </g>

            <g class="grp-single">
              <path id="outb" fill="none" stroke="var(--accent)" stroke-width="2.6" d="M 564 156 C 580 156, 598 156, 616 156"/>
              <rect x="613" y="153" width="6" height="6" fill="var(--container-d)" stroke="var(--accent)" stroke-width="1.5" rx="1.5"/>

              <circle r="4.2" fill="var(--accent)" opacity="0.95" filter="url(#q-glow)"><animateMotion dur="0.45s" repeatCount="indefinite" begin="0s"><mpath href="#outb"/></animateMotion></circle>
              <circle r="3.2" fill="var(--accent)" opacity="0.5"><animateMotion dur="0.45s" repeatCount="indefinite" begin="-0.06s"><mpath href="#outb"/></animateMotion></circle>
              <circle r="2.2" fill="var(--accent)" opacity="0.25"><animateMotion dur="0.45s" repeatCount="indefinite" begin="-0.12s"><mpath href="#outb"/></animateMotion></circle>
            </g>
          </svg>

        </div>

        <div class="bg-grid grid-vignette"></div>
      </div>

      <div class="flex-column g-125 reveal w-100 lg:flex-1 p-2 lg:p-3">
        <span class="eyebrow text-accent">@t('home.reactivity.eyebrow', 'reactivity')</span>
        <h3 class="fs-175 text-content-l">@t('home.reactivity.title', 'state sync in two attributes')</h3>
        <ul class="flex-column g-075 mt-05 pl-0">
          <li class="flex-row align-start g-075">
            <i class="dstrn-check-line text-accent mt-025 flex-none"></i>
            <p><span class="text-accent">d-live </span>@t('home.reactivity.dlive_desc', 'when a region must stay in sync with data regardless of what caused it to change.')</p>
          </li>
          <li class="flex-row align-start g-075">
            <i class="dstrn-check-line text-accent mt-025 flex-none"></i>
            <p><span class="text-accent">d-wire </span>@t('home.reactivity.dwire_desc', 'when the user expects a specific result from a deliberate action.')</p>
          </li>
        </ul>

        <div class="flex-center w-100 mb-1">
          <div class="reactivity">
            <div class="win side-win left-win">
              <div class="win-bar">
                <span class="badge-wire text-blue bold">d-wire</span>
              </div>
              <div class="left-body">
                <div class="counter"><span class="n">0</span></div>
                <div class="btn-wire pulse"><i class="dstrn-add fs-07 mr-025"></i>@t('home.reactivity.increment', 'increment')</div>
              </div>
            </div>

            <div class="win side-win right-win">
              <div class="win-bar justify-end">
                <span class="badge-live text-accent bold">d-live</span>
              </div>
              <div class="right-body">
                <div class="stat-row">
                  <div class="stat-card">
                    <div class="stat-label"></div>
                    <div class="stat-value"></div>
                  </div>
                  <div class="stat-card live">
                    <div class="stat-label"></div>
                    <div class="stat-value"></div>
                  </div>
                </div>
                <div class="bars">
                  <div class="bar b1"></div>
                  <div class="bar b2"></div>
                  <div class="bar b3"></div>
                  <div class="bar b4"></div>
                  <div class="bar b5"></div>
                </div>
              </div>
            </div>

            <div class="win db-win">
              <div class="win-bar db-bar">
                <div class="db-bar-left">
                  <div class="db-badge"><span class="grid-ic"></span>@t('home.reactivity.database', 'database')</div>
                </div>
                <div class="db-menu"><span></span><span></span><span></span></div>
              </div>
              <div class="db-cols">
                <span class="grid-ic"></span>
                <span class="c-id">id</span>
                <span class="col-email">email</span>
                <span class="col-score">score</span>
              </div>
              <div class="db-table">
                <div class="db-row hl-wire">
                  <span class="grid-ic"></span>
                  <span class="c-id">0</span>
                  <span class="cell c-email"></span>
                  <span class="cell c-score"></span>
                </div>
                <div class="db-row">
                  <span class="grid-ic"></span>
                  <span class="c-id">1</span>
                  <span class="cell c-email"></span>
                  <span class="cell c-score"></span>
                </div>
                <div class="db-row hl-live">
                  <span class="grid-ic"></span>
                  <span class="c-id">2</span>
                  <span class="cell c-email"></span>
                  <span class="cell c-score"></span>
                </div>
                <div class="db-row">
                  <span class="grid-ic"></span>
                  <span class="c-id">3</span>
                  <span class="cell c-email"></span>
                  <span class="cell c-score"></span>
                </div>
              </div>
            </div>
          </div>
        </div>

      </div>
    </div>

  </section>

  <section id="benchmarks" class="section-frame py-6 relative separator-top">
    <div class="bg-grid"></div>
    <div class="grain absolute-fill"></div>
    <div class="container relative z-1 px-1 lg:px-3 flex-column g-3">

      <div class="flex-column align-center text-center g-1">
        <span class="eyebrow text-accent">@t('home.benchmarks.eyebrow', 'performance')</span>
        <h2 class="fs-3 text-content-l">@t('home.benchmarks.title', 'the numbers, overall')</h2>
        <d-toggle id="benchmarksToggle" class="w-auto">
          <div class="px-1">@t('home.benchmarks.toggle_json', 'json (pipelined)')</div>
          <div class="px-1">@t('home.benchmarks.toggle_ssr', 'ssr (non pipelined)')</div>
        </d-toggle>
      </div>

      <div class="flex-column lg:flex-row g-3 align-center">
        <div class="flex-column g-125 flex-1 w-100 lg-w-auto">
          <div class="bar-row py-05 flex-column">
            <div class="flex-row justify-between fs-09">
              <span class="text-content-l bold mb-05">dframework</span>
              <span class="text-content-l" id="benchDframeworkVal">1.32m req/s</span>
            </div>
            <div class="bar-track"><div class="bar-fill bar-fill-accent" id="benchDframeworkFill" style="width:100%;transition:width .4s ease;"></div></div>
          </div>

          <div class="bar-row py-05 flex-column g-05">
            <div class="flex-row justify-between fs-09">
              <span class="text-content mb-05">uwebsockets</span>
              <span class="text-content-d" id="benchUwsVal">1.07m req/s</span>
            </div>
            <div class="bar-track"><div class="bar-fill bar-fill-muted" id="benchUwsFill" style="width:81%;transition:width .4s ease;"></div></div>
          </div>

          <div class="bar-row py-05 flex-column g-05">
            <div class="flex-row justify-between fs-09">
              <span class="text-content mb-05">fastify</span>
              <span class="text-content-d" id="benchFastifyVal">206.4k req/s</span>
            </div>
            <div class="bar-track"><div class="bar-fill bar-fill-muted" id="benchFastifyFill" style="width:16%;transition:width .4s ease;"></div></div>
          </div>

          <div class="bar-row py-05 flex-column g-05">
            <div class="flex-row justify-between fs-09">
              <span class="text-content mb-05">express</span>
              <span class="text-content-d" id="benchExpressVal">35.1k req/s</span>
            </div>
            <div class="bar-track"><div class="bar-fill bar-fill-muted" id="benchExpressFill" style="width:3%;transition:width .4s ease;"></div></div>
          </div>
        </div>

        <div class="flex-row xs:flex-column flex-1 lg:max-w-30 lg:flex-column justify-center g-2 lg:border-left-s lg:pl-3">
          <div>
            <span class="fs-5 bold gradient-text" id="benchFastifyMult" data-count="6.4" data-suffix="x">0x</span>
            <p class="text-content-d fs-09">@t('home.benchmarks.faster_fastify', 'faster than fastify')</p>
          </div>
          <div>
            <span class="fs-5 bold gradient-text" id="benchExpressMult" data-count="37.6" data-suffix="x">0x</span>
            <p class="text-content-d fs-09">@t('home.benchmarks.faster_express', 'faster than express')</p>
          </div>
        </div>
      </div>

      <div class="d-grid md:grid-3 g-1">
        <div class="lift bg-container-l border bdr-1 p-125 flex-column g-025">
          <div class="fs-15 text-content-l bold">88.6<span class="fs-06 text-content thin">MB</span></div>
          <span class="fs-08 text-content-d">@t('home.benchmarks.metric1_label', 'resident memory under load')</span>
        </div>
        <div class="lift bg-container-l border bdr-1 p-125 flex-column g-025">
          <div class="fs-15 text-content-l bold">40<span class="fs-06 text-content thin">%</span></div>
          <span class="fs-08 text-content-d">@t('home.benchmarks.metric2_label', "of express's baseline memory footprint")</span>
        </div>
        <div class="lift bg-container-l border bdr-1 p-125 flex-column g-025">
          <div class="fs-15 text-content-l bold">8.8<span class="fs-06 text-content thin">%</span></div>
          <span class="fs-08 text-content-d">@t('home.benchmarks.metric3_label', 'throughput cost for template middleware chain')</span>
        </div>
      </div>

      <p class="fs-08 text-content-d text-center">
        @t('home.benchmarks.footer_text', 'results and microbenchmarks are reproducible from our')
        <a href="https://github.com/dstrn-xyz/benchmarks" class="text-accent">@t('home.benchmarks.suite_link', 'benchmark suite')</a>
        @t('home.benchmarks.footer_suffix', '.')
      </p>
    </div>
  </section>

  <section id="dx" class="section-frame py-6 separator-top relative overflow-hidden">

    <div class="container relative z-1 px-1 lg:px-3 flex-column align-center text-center g-1">
      <span class="eyebrow text-accent">@t('home.dx.eyebrow', 'developer experience')</span>
      <h2 class="fs-3 text-content-l">@t('home.dx.title', 'from exception to fix in seconds')</h2>
      <p class="text-content-d" style="max-width: 44em;">
        @t('home.dx.desc', 'pragmatic stack traces in the browser, real time metrics in the debug bar, and architecture aware quick fixes in your editor.')
      </p>
    </div>

    <div class="container relative z-1 px-1 lg:px-3 flex-column align-center mt-3">
      <div class="dx-stage" id="dxStage" data-stage="1">

        <div class="dx-window dx-window-browser">
          <div class="dx-browser-chrome">
            <div class="dx-traffic-lights">
              <span class="dx-dot dx-dot-red"></span>
              <span class="dx-dot dx-dot-yellow"></span>
              <span class="dx-dot dx-dot-green"></span>
            </div>
            <div class="dx-browser-nav">
              <i class="dstrn-arrow-left fs-07"></i>
              <i class="dstrn-arrow-right fs-07 opacity-03"></i>
              <i class="dstrn-refresh fs-07"></i>
            </div>
            <div class="dx-browser-url-bar">
              <i class="dstrn-lock fs-06 text-content-d"></i>
              <span>localhost:3000/users/825</span>
            </div>
            <div class="dx-browser-actions">
              <i class="dstrn-upload-line fs-07 text-content-d"></i>
              <i class="dstrn-add fs-07 text-content-d"></i>
            </div>
          </div>

          <div class="dx-browser-body">
            <div class="dx-500-bg">
              <div class="dx-500-mesh"></div>
              <div class="dx-500-dots"></div>
            </div>

            <div class="dx-500-card">
              <div class="dx-500-status">500</div>
              <h3 class="dx-500-title">server error</h3>
              <p class="dx-500-msg">table 'users' has no column named 'is_verified'</p>
              <div class="dx-500-tip">
                <span class="dx-500-tip-tag">tip</span>
                <span>column does not exist in table (check schema or run migration)</span>
              </div>
            </div>

            <div class="dx-real-debugbar">
              <div class="dx-rbar-min">
                <div class="dx-rbar-brand">
                  <i class="dstrn-dframework text-accent"></i> debug
                </div>
                <div class="dx-rbar-sep"></div>
                <div class="dx-rbar-metrics">
                  <span class="dx-rbar-metric"><span class="dx-rbar-lbl">server</span><span class="text-green bold">1.2ms</span></span>
                  <span class="dx-rbar-metric"><span class="dx-rbar-lbl">queries</span><span class="text-accent bold">2</span></span>
                  <span class="dx-rbar-metric"><span class="dx-rbar-lbl">page</span><span class="text-purple bold">14.2MB</span></span>
                  <span class="dx-rbar-metric"><span class="dx-rbar-lbl">dom</span><span class="text-blue bold">48</span></span>
                </div>
                <div class="dx-rbar-sep"></div>
                <div class="dx-rbar-err-pill" id="dxRbarErrPill">
                  <span>errors</span>
                  <span class="dx-rbar-err-count">1</span>
                </div>
                <div class="dx-rbar-right">
                  <span class="dx-rbar-inspect">inspect</span>
                </div>
              </div>

              <div class="dx-rbar-drawer">
                <div class="dx-rbar-tabs">
                  <span class="dx-rbar-tab">scope</span>
                  <span class="dx-rbar-tab">dom</span>
                  <span class="dx-rbar-tab">view data</span>
                  <span class="dx-rbar-tab">queries <span class="opacity-07">(2)</span></span>
                  <span class="dx-rbar-tab active">console logs <span class="opacity-07">(1)</span><span class="dx-rbar-tab-dot"></span></span>
                  <span class="dx-rbar-tab">network</span>
                  <span class="dx-rbar-dock">dock: bottom</span>
                </div>
                <div class="dx-rbar-panel-content">
                  <div class="dx-rbar-log-entry" id="dxLogEntry">
                    <span class="dx-rbar-log-badge">ERROR</span>
                    <span class="dx-rbar-log-msg">table 'users' has no column named 'is_verified'</span>
                    <span class="dx-rbar-log-file">UsersController.js:4:15</span>
                    <i class="dstrn-arrow-right-up fs-07 text-accent"></i>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <div class="dx-window dx-window-vscode">
          <div class="dx-vscode-titlebar">
            <div class="dx-traffic-lights">
              <span class="dx-dot dx-dot-red"></span>
              <span class="dx-dot dx-dot-yellow"></span>
              <span class="dx-dot dx-dot-green"></span>
            </div>
            <div class="dx-vscode-title">
              <span>dframework - UsersController.js</span>
            </div>
            <div class="dx-vscode-title-right">
              <i class="dstrn-layout-3-line text-content-d"></i>
              <i class="dstrn-layout-left-line text-content-d"></i>
              <i class="dstrn-search-line text-content-d"></i>
              <i class="dstrn-settings-5-line text-content-d"></i>
            </div>
          </div>

          <div class="dx-vscode-body">
            <div class="dx-activity-bar">
              <div class="dx-act-icon active"><i class="dstrn-file-line fs-09"></i></div>
              <div class="dx-act-icon"><i class="dstrn-search fs-09"></i></div>
              <div class="dx-act-icon relative"><i class="dstrn-dframework fs-09"></i><span class="dx-act-badge">1</span></div>
              <div class="dx-act-icon"><i class="dstrn-package-2-line fs-09"></i></div>
            </div>

            <div class="dx-sidebar-explorer">
              <div class="dx-explorer-head">EXPLORER</div>
              <div>
                <div class="dx-tree-item"><i class="dstrn-folder fs-06"></i> config</div>
                <div class="dx-tree-item"><i class="dstrn-folder fs-06"></i> console</div>
                <div class="dx-tree-item open"><i class="dstrn-folder-open-2 fs-06"></i> controllers</div>
                <div class="dx-tree-subitem active"><i class="dstrn-dframework fs-07 text-accent"></i> UsersController.js <span class="dx-tree-m">M</span></div>
                <div class="dx-tree-subitem"><i class="dstrn-dframework fs-07 text-content-d"></i> HomeController.js</div>
                <div class="dx-tree-item open"><i class="dstrn-folder fs-06"></i> database</div>
                <div class="dx-tree-item open"><i class="dstrn-folder fs-06"></i> lang</div>
                <div class="dx-tree-item open"><i class="dstrn-folder fs-06"></i> logs</div>
                <div class="dx-tree-item open"><i class="dstrn-folder fs-06"></i> middlewares</div>
                <div class="dx-tree-item open"><i class="dstrn-folder fs-06"></i> models</div>
                <div class="dx-tree-item open"><i class="dstrn-folder fs-06"></i> native</div>
                <div class="dx-tree-item open"><i class="dstrn-folder fs-06"></i> public</div>
                <div class="dx-tree-item open"><i class="dstrn-folder fs-06"></i> routes</div>
                <div class="dx-tree-item open"><i class="dstrn-folder fs-06"></i> storage</div>
                <div class="dx-tree-item"><i class="dstrn-folder fs-06"></i> views</div>
                <div class="dx-tree-item"><i class="dstrn-file fs-06"></i> .dframework_history</div>
                <div class="dx-tree-item"><i class="dstrn-settings-4 fs-06"></i> .env</div>
                <div class="dx-tree-item"><i class="dstrn-settings-4 fs-06"></i> .env_example</div>
              </div>
            </div>

            <div class="dx-editor-col">
              <div class="dx-tab-bar">
                <div class="dx-editor-tab active">
                  <i class="dstrn-dframework fs-07 text-accent"></i>
                  <span>UsersController.js</span>
                  <span class="dx-tab-dirty">●</span>
                </div>
                <div class="dx-tab-bar-empty"></div>
              </div>

              <div class="dx-breadcrumbs">
                <span>controllers</span> <i class="dstrn-arrow-right fs-05"></i>
                <span>UsersController.js</span> <i class="dstrn-arrow-right fs-05"></i>
                <span>UsersController</span> <i class="dstrn-arrow-right fs-05"></i>
                <span class="text-content-l">show</span>
              </div>

              <div class="dx-code-area">
                <div class="dx-line-numbers">
                  <span>1</span>
                  <span>2</span>
                  <span>3</span>
                  <span class="dx-ln-err">4</span>
                  <span>5</span>
                  <span>6</span>
                </div>
                <div class="dx-code-text">
                  <div class="dx-code-l">{!! code.dx_line1 !!}</div>
                  <div class="dx-code-l">{!! code.dx_line2 !!}</div>
                  <div class="dx-code-l">{!! code.dx_line3 !!}</div>
                  <div class="dx-code-l dx-line-target">
                    <span class="dx-bulb-icon"><i class="dstrn-ai fs-07 text-accent"></i></span>
                    <span class="dx-code-bad">{!! code.dx_line4_bad !!}</span>
                    <span class="dx-code-good">{!! code.dx_line4_good !!}</span>

                    <div class="dx-vscode-quickfix-menu" id="dxQuickFixMenu">
                      <div class="dx-qf-title"><i class="dstrn-ai text-accent fs-07"></i> quick fix</div>
                      <div class="dx-qf-item active">
                        <i class="dstrn-check text-green fs-07"></i>
                        <span>replace with User.email_verified_at</span>
                        <span class="dx-qf-shortcut">cmd+.</span>
                      </div>
                      <div class="dx-qf-item">
                        <i class="dstrn-add text-content-d fs-07"></i>
                        <span>add column 'is_verified' via migration</span>
                      </div>
                    </div>
                  </div>
                  <div class="dx-code-l">{!! code.dx_line5 !!}</div>
                  <div class="dx-code-l">{!! code.dx_line6 !!}</div>
                  <div class="dx-code-l">{!! code.dx_line7 !!}</div>
                  <div class="dx-code-l">{!! code.dx_line8 !!}</div>
                  <div class="dx-code-l">{!! code.dx_line9 !!}</div>
                  <div class="dx-code-l">{!! code.dx_line10 !!}</div>
                </div>
              </div>

              <div class="dx-terminal-panel">
                <div class="dx-term-bar">
                  <div class="dx-term-tabs">
                    <span class="dx-ttab flex-row align-center g-025 active">PROBLEMS <span class="dx-badge-count">1</span></span>
                    <span class="dx-ttab">OUTPUT</span>
                    <span class="dx-ttab">DEBUG CONSOLE</span>
                    <span class="dx-ttab">TERMINAL</span>
                  </div>
                  <div class="dx-term-tools">
                    <span class="fs-06 text-content-d">zsh (dstrn)</span>
                    <i class="dstrn-add fs-07 text-content-d"></i>
                  </div>
                </div>
                <div class="dx-term-body">
                  <div class="dx-term-output-bad">
                    <div class="dx-cli-line mt-025">
                      <span class="dx-cli-pill-err">ERROR</span>
                      <span class="text-content-l">table 'users' has no column named 'is_verified'</span>
                    </div>
                    <div class="dx-cli-trace text-content-d">
                      at UsersController.show (controllers/UsersController.js:4:15)
                    </div>
                  </div>
                  <div class="dx-term-output-good">
                    <div class="dx-cli-line mt-025">
                      <span class="dx-cli-pill-ok">OK</span>
                      <span class="text-content-l">all checks passed (0 errors, 0 warnings)</span>
                    </div>
                  </div>
                </div>
              </div>

              <div class="dx-vscode-sb">
                <span class="flex-row g-025 align-center"><i class="dstrn-vector-bezier"></i> main*</span>
                <span class="ml-auto">UTF-8</span>
                <span>javascript</span>
              </div>
            </div>
          </div>
        </div>

        <div class="dx-cursor">
          <svg viewBox="0 0 24 24" fill="none">
            <path d="M5 3L5 19L9.2 15.2L12.1 21L14.3 19.9L11.4 14.1L16.8 14.1L5 3Z" fill="#000000" stroke="#ffffff" stroke-width="1.4" stroke-linejoin="round"/>
          </svg>
          <div class="dx-click-radar"></div>
        </div>
      </div>

    </div>
  </section>

  <section id="closed-world" class="section-frame py-6 separator-top">
    <div class="bg-dots"></div>
    <div class="grain absolute-fill"></div>
    <div class="relative container px-1 lg:px-3 flex-column align-center text-center g-15 z-1">
      <span class="eyebrow text-accent">@t('home.closed_world.eyebrow', 'closed world')</span>
      <h2 class="fs-3 text-content-l" style="max-width:32em">@t('home.closed_world.title', 'a closed world means saying no')</h2>
      <p class="text-content thin" style="max-width:38em">
        @t('home.closed_world.desc', 'adapter layers and competing architectural patterns are rejected by design, not because they are bad tools, but because they are incompatible with a runtime that optimizes across subsystem boundaries.')
      </p>
      <div class="flex-row flex-wrap justify-center g-075 mt-1" style="max-width: 38em;">
        <span class="pill-crossed px-125 py-05 bdr-1 fs-09">react</span>
        <span class="pill-crossed px-125 py-05 bdr-1 fs-09">vue</span>
        <span class="pill-crossed px-125 py-05 bdr-1 fs-09">angular</span>
        <span class="pill-crossed px-125 py-05 bdr-1 fs-09">jquery</span>
        <span class="pill-crossed px-125 py-05 bdr-1 fs-09">@t('home.closed_world.pill_bundlers', 'vite and external bundlers')</span>
        <span class="pill-crossed px-125 py-05 bdr-1 fs-09">@t('home.closed_world.pill_engines', 'alternate rendering engines')</span>
        <span class="pill-crossed px-125 py-05 bdr-1 fs-09">@t('home.closed_world.pill_dirs', 'configurable directories')</span>
        <span class="pill-crossed px-125 py-05 bdr-1 fs-09">@t('home.closed_world.pill_partial', 'partial adoption')</span>
      </div>
    </div>
  </section>

  <section id="native" class="section-frame pt-6 separator-top">
    <div class="bg-grid"></div>
    <div class="grain absolute-fill"></div>
    <div class="container px-1 lg:px-3 d-grid lg:grid-2 g-3 overflow-hidden pb-6">


      <div class="relative flex-column g-125 overflow-hidden">
        <span class="eyebrow text-accent">@t('home.skill.eyebrow', 'agentic engineering')</span>
        <h2 class="fs-175 text-content-l">@t('home.skill.title', 'first class intelligence for coding agents')</h2>
        <p class="text-content-d">
          @t('home.skill.desc', 'architectural rules, and topic references that guide autonomous ai agents to write clean dframework code on the first try.')
        </p>

        <a href="https://github.com/dstrn-xyz/skill" target="_blank" class="btn btn-gray thin w-fit mt-05">
          @t('home.skill.cta', 'view agent skill') <i class="fs-06 text-accent dstrn-arrow-right-up"></i>
        </a>

        <div class="agent-flow mt-1 w-100" id="agentFlow">
          <div class="agent-feed">
            <div class="agent-msg-user">
              @t('home.skill.prompt', 'create profile page with route, eager loaded relation, and view')
            </div>

            <div class="agent-msg-assistant">
              <div class="agent-think is-thinking">
                <div class="agent-think-head">
                  <i class="dstrn-ai"></i>
                  <span class="agent-think-label" data-thinking="@t('home.skill.thinking', 'thinking')" data-done="@t('home.skill.thought', 'thought')">@t('home.skill.thinking', 'thinking')</span>
                </div>
                <div class="agent-thoughts">
                  <div class="agent-thought">@t('home.skill.thought1', 'reading dframework skill instructions')</div>
                  <div class="agent-thought">@t('home.skill.thought2', 'register route with global Route facade, no imports needed')</div>
                  <div class="agent-thought">@t('home.skill.thought3', "eager load for performance with User.with('profile')")</div>
                  <div class="agent-thought">@t('home.skill.thought4', 'directly return render() instead of mutating res')</div>
                </div>
              </div>

              <div class="agent-files">
                <div class="agent-file">
                  <div class="agent-file-head">
                    <span class="agent-file-path"><i class="dstrn-file-line"></i> routes/web.js</span>
                    <span class="agent-file-state" data-writing="@t('home.skill.writing', 'writing')"></span>
                  </div>
                  <div class="agent-file-code"><code>{!! code.agent_route !!}</code></div>
                </div>

                <div class="agent-file">
                  <div class="agent-file-head">
                    <span class="agent-file-path"><i class="dstrn-file-line"></i> controllers/ProfileController.js</span>
                    <span class="agent-file-state" data-writing="@t('home.skill.writing', 'writing')"></span>
                  </div>
                  <div class="agent-file-code"><code>{!! code.agent_controller !!}</code></div>
                </div>

                <div class="agent-file">
                  <div class="agent-file-head">
                    <span class="agent-file-path"><i class="dstrn-file-line"></i> views/profile.d</span>
                    <span class="agent-file-state" data-writing="@t('home.skill.writing', 'writing')"></span>
                  </div>
                  <div class="agent-file-code"><code>{!! code.agent_view !!}</code></div>
                </div>
              </div>

              <div class="agent-reply">
                @t('home.skill.reply', 'created route, controller, and profile view')
              </div>
            </div>
          </div>

          <div class="agent-composer">
            <div class="agent-input-box">
              <span class="agent-input-text" data-placeholder="@t('home.skill.placeholder', 'ask anything, @ to mention, / for actions')" data-prompt="@t('home.skill.prompt', 'create profile page with route, eager loaded relation, and view')">@t('home.skill.placeholder', 'ask anything, @ to mention, / for actions')</span>
              <span class="agent-send"><i class="dstrn-send"></i></span>
            </div>
          </div>
        </div>

        <div class="bg-grid grid-vignette"></div>
      </div>

      <div class="reveal flex-column g-125">
        <span class="eyebrow text-accent text-center">@t('home.native.beyond_browser', 'beyond the browser')</span>
        <div class="phone-wrapper">
          <div class="iphone">
            <div class="frame"></div>

            <div class="antenas">
              <div class="tt"></div>
              <div class="tr"></div>
              <div class="tl"></div>
              <div class="bb"></div>
              <div class="br"></div>
              <div class="bl"></div>
            </div>

            <div class="keys">
              <div class="silent"></div>
              <div class="volt"></div>
              <div class="volb"></div>
              <div class="lock"></div>
            </div>

            <div class="screen relative bg-container">
              <div class="ios-status-bar flex-row align-center justify-between px-1">
                <span class="fs-07 pl-05 bold" style="width:4em;">{{ new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit', hour12: false }) }}</span>
                <div class="island relative">
                  <div class="camera"></div>
                </div>

                <span class="flex-center flex-row g-025" style="width:4em;">
                  <i class="dstrn-signal-line fs-09"></i>
                  <i class="dstrn-wifi-line fs-09"></i>
                  <i class="dstrn-battery-charging-line fs-09"></i>
                </span>
              </div>

              @js
                const iosApps = [
                  { icon: 'mail.svg', label: 'Mail' },
                  { icon: 'files.svg', label: 'Files' },
                  { icon: 'photos.svg', label: 'Photos' },
                  { icon: 'camera.svg', label: 'Camera' },
                  { isDframework: true },
                  { icon: 'maps.svg', label: 'Maps' },
                  { icon: 'clock.svg', label: 'Clock' },
                  { icon: 'weather.svg', label: 'Weather' },
                  { icon: 'calculator.svg', label: 'Calculator' },
                  { icon: 'notes.svg', label: 'Notes' },
                  { icon: 'appstore.svg', label: 'App Store' },
                  { icon: 'settings.svg', label: 'Settings' }
                ];
              @endjs

              <div class="ios-home-screen">
                <div class="ios-app-grid">
                  @foreach(appItem of iosApps)
                    @if(appItem.isDframework)
                      <div class="ios-app-item">
                        <div class="ios-app-icon ios-dframework-icon relative">
                          <i class="dstrn-dframework fs-125"></i>
                          <div class="ios-download-overlay">
                            <svg class="ios-download-svg" width="28" height="28" viewBox="0 0 28 28">
                              <circle class="ios-download-track" cx="14" cy="14" r="10" fill="none" stroke="rgba(255,255,255,0.25)" stroke-width="2" />
                              <circle class="ios-download-bar" cx="14" cy="14" r="10" fill="none" stroke="#ffffff" stroke-width="2" stroke-dasharray="62.83" stroke-dashoffset="62.83" stroke-linecap="round" transform="rotate(-90 14 14)" />
                              <rect x="11.5" y="11.5" width="5" height="5" rx="1" fill="#ffffff" />
                            </svg>
                          </div>
                        </div>
                        <div class="ios-label-wrap relative">
                          <span class="ios-app-label ios-label-downloading">downloading</span>
                          <span class="ios-app-label ios-label-appname">dframework</span>
                        </div>
                      </div>
                    @else
                      <div class="ios-app-item">
                        <div class="ios-app-icon" style="background-image: url('{{ asset('img/icons/' + appItem.icon) }}')"></div>
                        <span class="ios-app-label">{{ appItem.label }}</span>
                      </div>
                    @endif
                  @endforeach
                </div>
              </div>

              <div class="ios-app-window bg-container">
                <div class="w-100 px-1 flex-column g-1" style="margin-top: 50%;">
                  <div class="flex-center w-100 mb-1">
                    <span class="text-logo w-50"></span>
                  </div>

                  <h2 class="fs-08 text-content-l">@t('home.native.phone_title', 'your web app is already a native app')</h2>
                  <p class="text-content thin fs-06">
                    @t('home.native.phone_desc', 'dframework exposes native integrations for desktop, ios, and android. this gets a running application on every platform in less than two commands.')
                  </p>

                  <a href="{{ route('docs.index') }}" class="btn btn-gray fs-06 mt-1">
                    @t('home.layers.cta', 'discover all features')
                    <i class="fs-06 text-accent dstrn-arrow-right-up"></i>
                  </a>
                </div>

              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>

  <section id="faq" class="section-frame py-6 separator-top">
    <div class="absolute-fill gradient1 grain"></div>
    <div class="relative container px-1 lg:px-3 flex-column align-center g-2 z-1">
      <div class="reveal flex-column align-center text-center g-1" style="max-width:40em">
        <span class="eyebrow text-accent">@t('home.faq.eyebrow', 'faq')</span>
        <h2 class="fs-3 text-content-l">@t('home.faq.title', 'frequently asked questions')</h2>
        <p class="text-content-d">
          @t('home.faq.desc', 'answers to common questions about getting started, deploying, and reaching the team.')
        </p>
      </div>

      <div class="reveal flex-column g-075 w-100" style="max-width:48em">
        <d-dropdown header="@t('home.faq.q1', 'what is dframework?')" opened>
          <div class="p-125">
            <p class="text-content-d fs-09 mb-0">
              @t('home.faq.a1', 'dframework is a full stack javascript application framework that includes routing, database models, views, reactivity, websockets, background jobs, and native app packaging in one unified setup.')
            </p>
          </div>
        </d-dropdown>

        <d-dropdown header="@t('home.faq.q2', 'is dframework free?')">
          <div class="p-125">
            <p class="text-content-d fs-09 mb-0">
              @t('home.faq.a2', 'yes. dframework is completely free and open source under the apache 2.0 license, with no paid tiers, trials, or telemetry.')
            </p>
          </div>
        </d-dropdown>

        <d-dropdown header="@t('home.faq.q3', 'is dframework good for beginners?')">
          <div class="p-125">
            <p class="text-content-d fs-09 mb-0">
              @t('home.faq.a3', 'yes. every project shares the same structure and clear conventions, so you can start building features right away without wiring together separate libraries or build tools.')
            </p>
          </div>
        </d-dropdown>

        <d-dropdown header="@t('home.faq.q4', 'how is dframework different from other node frameworks?')">
          <div class="p-125">
            <p class="text-content-d fs-09 mb-0">
              @t('home.faq.a4', 'most node frameworks only handle routing and leave you to assemble an orm, bundler, css setup, and job queue yourself. dframework integrates the whole stack into one cohesive runtime with a fast native transport layer.')
            </p>
          </div>
        </d-dropdown>

        <d-dropdown header="@t('home.faq.q5', 'which node version and databases does it need?')">
          <div class="p-125">
            <p class="text-content-d fs-09 mb-0">
              @t('home.faq.a5', 'dframework runs on modern node.js and supports mysql, postgresql, and sqlite out of the box (with zero dependency sqlite support on node 22+).')
            </p>
          </div>
        </d-dropdown>

        <d-dropdown header="@t('home.faq.q6', 'can i use dframework to build only an api?')">
          <div class="p-125">
            <p class="text-content-d fs-09 mb-0">
              @t('home.faq.a6', 'yes. controllers can return json responses directly, paired with built in validation, authentication, and rate limiting middleware without rendering any html views.')
            </p>
          </div>
        </d-dropdown>

        <d-dropdown header="@t('home.faq.q7', 'where can i deploy a dframework app?')">
          <div class="p-125">
            <p class="text-content-d fs-09 mb-0">
              @t('home.faq.a7', 'anywhere you run node.js, such as a vps or cloud server. the built in deploy command can configure a bare metal linux server with automatic https, or set up deployment behind caddy or cloudflare.')
            </p>
          </div>
        </d-dropdown>

        <d-dropdown header="@t('home.faq.q8', 'can i build mobile and desktop apps with it too?')">
          <div class="p-125">
            <p class="text-content-d fs-09 mb-0">
              @t('home.faq.a8', 'yes. you can package your existing dframework application as native ios, android, and desktop apps using the included native runtimes and device bridge.')
            </p>
          </div>
        </d-dropdown>

        <d-dropdown header="@t('home.faq.q9', 'does dframework work with ai coding agents?')">
          <div class="p-125">
            <p class="text-content-d fs-09 mb-0">
              @t('home.faq.a9', 'yes. its strict conventions and official dframework skill allow ai coding agents to generate idiomatic routes, models, views, and tests on the first try.')
            </p>
          </div>
        </d-dropdown>

        <d-dropdown header="@t('home.faq.q10', 'how do i get started or contact the core team?')">
          <div class="p-125 flex-column g-1">
            <p class="text-content-d fs-09 mb-0">
              @t('home.faq.a10', 'install the cli globally with npm and run dstrn init myapp to create your first project. to ask questions, report bugs, or contribute, join our discord community or browse the repository on github.')
            </p>
            <div class="flex-row flex-wrap g-075">
              <a href="https://discord.gg/dframework" target="_blank" rel="noopener" class="btn btn-accent fs-08">
                <i class="dstrn-discord"></i>
                <span>@t('home.faq.cta_discord', 'join discord')</span>
              </a>
              <a href="https://github.com/dstrn-xyz/framework" target="_blank" rel="noopener" class="btn btn-gray thin fs-08">
                <i class="dstrn-github"></i>
                <span>@t('home.faq.cta_github', 'browse github')</span>
                <i class="fs-06 text-accent dstrn-arrow-right-up"></i>
              </a>
            </div>
          </div>
        </d-dropdown>
      </div>
    </div>
  </section>

  <section id="install" class="section-frame py-6 separator-top">
    <div class="absolute-fill hero grain"></div>
    <div class="relative container px-1 lg:px-3 flex-column align-center text-center g-15 z-1">
      <span class="eyebrow text-accent">@t('home.install.eyebrow', 'no strings attached')</span>
      <h2 class="fs-3 text-content-l" style="max-width:34em">@t('home.install.title', 'install it, read the source, decide for yourself')</h2>
      <p class="text-content thin" style="max-width:34em">
        @t('home.install.desc', 'no trial, no signup, no telemetry to opt out of. it is apache 2.0 and gives you a running app in one command.')
      </p>
      <div class="window bdr-1 mt-05" style="width:min(100%,32em)">
        <div class="window-bar flex-row align-center g-05 px-1 py-075">
          @include('components.window-dots')
          <span class="window-title ml-05">@t('home.install.terminal', 'terminal')</span>
        </div>
        <pre class="code p-125 text-left"><span class="text-accent">$</span> npm install -g @dstrn/framework && dstrn init myapp<span class="terminal-cursor"></span></pre>
      </div>
      <div class="flex-row flex-wrap justify-center g-1 mt-05">
        <a href="{{ route('docs.index') }}" class="btn btn-accent" style="width:14em;">@t('home.install.docs_btn', 'view framework docs')</a>
        <a href="https://github.com/dstrn-xyz/framework" class="btn btn-gray thin" style="width:14em;">@t('home.install.source_btn', 'read the source') <i class="fs-06 text-accent dstrn-arrow-right-up"></i></a>
      </div>
    </div>

    <div class="absolute-fill separator-bottom border-0 no-events"></div>
  </section>

</div>

<script>
  window.__MARQUEE_FEATURES__ = [
    "@t('home.marquee.ssr', 'integrated server side rendering')",
    "@t('home.marquee.spa', 'surgical spa navigation')",
    "@t('home.marquee.reactivity', 'frontend reactivity systems')",
    "@t('home.marquee.websockets', 'native websocket support')",
    "@t('home.marquee.orm', 'orm and query builder')",
    "@t('home.marquee.templating', 'view compilation and templating')",
    "@t('home.marquee.assets', 'asset compilation and minification')",
    "@t('home.marquee.styling', 'utility styling system')",
    "@t('home.marquee.ui_components', 'high performance ui components')",
    "@t('home.marquee.jobs', 'background jobs and scheduling')",
    "@t('home.marquee.i18n', 'localization and translations')",
    "@t('home.marquee.security', 'sessions, csrf, and security tooling')",
    "@t('home.marquee.native', 'native runtime integration')"
  ];
</script>
<script src="{{ asset('js/landing.js') }}"></script>

@endsection