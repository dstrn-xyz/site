@extends('layouts.main')

@section('title') @t('colors.meta_title', 'colors | dframework') @endsection

@section('content')

<div class="flex-column mt-4" style="min-height: calc(100svh - 4em);">
  <section class="relative border-bottom-s flex-column flex-center p-3">
    <div class="bg-dots"></div>
  
    <div class="z-1 text-center px-2">
      <h1 class="flex-center fs-3 text-content-l">@t('colors.title', 'colors')</h1>
      <p class="text-content fs-1 mb-15">@t('colors.subtitle', 'adjust the settings to generate a custom color palette')</p>
      <div class="absolute column-padding py-2 flex-row justify-end top-0 translateX">
        <d-combobox id="modeSelect" class="fs-075" style="width: 8em;">
          <option value="dark"><i class="dstrn-moon-line"></i> @t('colors.mode_dark', 'dark')</option>
          <option value="light"><i class="dstrn-sun-line"></i> @t('colors.mode_light', 'light')</option>
        </d-combobox>
      </div>
    </div>
  </section>

  <div class="column-padding bg-container">
    <section class="section-frame separator-top border-top-0 py-2 px-1 lg:px-2">
      <div class="flex-column g-1">
        <div class="flex-row align-center flex-wrap g-05">
          <span class="eyebrow text-accent">@t('colors.presets_eyebrow', 'presets')</span>
          <span class="text-content-d fs-08">@t('colors.presets_sub', '(select brand archetype)')</span>
        </div>
        <div class="flex-row g-05 flex-wrap align-center" id="presetList"></div>
      </div>
      <div class="absolute-fill separator-bottom no-events"></div>
    </section>

    <section class="section-frame py-4 px-1 lg:px-2">
      <div class="flex-column lg:flex-row g-3 align-start">

        <div class="editor flex-column g-2 w-100">
          <div class="flex-column g-075">
            <span class="eyebrow text-accent">@t('colors.base_container', 'base container')</span>
            <p class="fs-08 text-content-d">
              @t('colors.base_container_desc', 'root container shade used to derive all 17 raw gray scale tokens.')
            </p>
            <d-color-picker id="containerColor" label="" value="#131313"></d-color-picker>
          </div>

          <div class="flex-column g-075 pt-1">
            <span class="eyebrow text-accent">@t('colors.brand_accent', 'brand accent')</span>
            <p class="fs-08 text-content-d">
              @t('colors.brand_accent_desc', 'defines primary brand accent and calculates dark and light hover shades.')
            </p>
            <d-color-picker id="accentColor" label="" value="#d3ac5f"></d-color-picker>
          </div>

          <div class="flex-column g-075 pt-1">
            <div class="flex-row justify-between align-center">
              <span class="eyebrow text-accent">@t('colors.border_radius', 'border radius')</span>
              <span id="radiusBadge" class="fs-08 bold text-accent">0.80em</span>
            </div>
            <p class="fs-08 text-content-d">
              @t('colors.border_radius_desc', 'sets base corner rounding across all buttons, inputs, dialogs, and components.')
            </p>
            <d-slider id="radiusSlider" min="0" max="2.4" step="0.05" value="0.8"></d-slider>
          </div>

          <div class="flex-column g-075">
            <span class="eyebrow text-accent">@t('colors.semantic_palette', 'semantic palette')</span>
            <div class="flex-column g-05" id="semanticControls">
              <div class="flex-row g-05 w-100">
                <d-color-picker data-key="red" label="@t('colors.color_red', 'red')" value="#d46a6a" class="w-50"></d-color-picker>
                <d-color-picker data-key="orange" label="@t('colors.color_orange', 'orange')" value="#d49a6a" class="w-50"></d-color-picker>
              </div>
              <div class="flex-row g-05 w-100">
                <d-color-picker data-key="yellow" label="@t('colors.color_yellow', 'yellow')" value="#d4bf6a" class="w-50"></d-color-picker>
                <d-color-picker data-key="green" label="@t('colors.color_green', 'green')" value="#7fbf8c" class="w-50"></d-color-picker>
              </div>
              <div class="flex-row g-05 w-100">
                <d-color-picker data-key="blue" label="@t('colors.color_blue', 'blue')" value="#7f9ed4" class="w-50"></d-color-picker>
                <d-color-picker data-key="purple" label="@t('colors.color_purple', 'purple')" value="#c974c0" class="w-50"></d-color-picker>
              </div>
              <d-color-picker data-key="pink" label="@t('colors.color_pink', 'pink')" value="#d47fa8" class="w-100"></d-color-picker>
            </div>
          </div>

          <div class="flex-row align-center g-1 pt-1">
            <button class="btn btn-accent flex-1" id="exportBtn">
              <i class="dstrn-code-line"></i> @t('colors.export_btn', 'export css tokens')
            </button>
            <button class="btn btn-gray ghost" id="resetBtn">
              <i class="dstrn-refresh-line"></i> @t('colors.reset_btn', 'reset')
            </button>
          </div>
        </div>

        <div class="flex-column g-15 flex-1 min-w-0 w-100">

          <div class="bg-container w-100 bdr border-s overflow-hidden">
            <div class="bg-container-l flex-row g-05 align-center px-1 py-075 border-bottom-s">
              @include('components.window-dots')
              <div class="window-title ml-05 flex-row align-center g-05">
                <i class="dstrn-dframework text-accent"></i> @t('colors.console_title', 'dframework console')
              </div>
            </div>

            <div class="flex-column g-1 p-125">
              <div class="flex-column md:flex-row g-075 align-stretch md:align-center">
                <d-text-input placeholder="@t('colors.search_placeholder', 'filter requests, jobs or traces')" icon="dstrn-search-line" shortcut="cmd+k" class="flex-1 min-w-0 fs-08"></d-text-input>
                <div class="flex-row g-05 align-center flex-none">
                  <d-toggle class="fs-075" style="flex-shrink: 0;">
                    <div class="px-075" default>1h</div>
                    <div class="px-075">24h</div>
                    <div class="px-075">7d</div>
                    <div class="px-075">14d</div>
                    <div class="px-075">30d</div>
                  </d-toggle>
                </div>
              </div>

              <div class="d-grid md:grid-2 g-1">
                <div class="lift bg-container-l border-s p-1 flex-column g-075 bdr">
                  <div class="flex-row justify-between align-start">
                    <div class="flex-column g-01">
                      <span class="fs-06 text-content-d bold uppercase">@t('colors.requests', 'requests')</span>
                      <div class="fs-125 text-content-l bold">124.2k</div>
                    </div>
                    <div class="flex-row g-075 align-center">
                      <div class="flex-column align-end">
                        <span class="fs-06 text-content-d flex-row align-center g-025">
                          <span class="bdr-circle" style="width: 5px; height: 5px; background: var(--content-d);"></span> 1/2/3xx
                        </span>
                        <span class="fs-075 text-content-l bold">123k</span>
                      </div>
                      <div class="flex-column align-end">
                        <span class="fs-06 text-content-d flex-row align-center g-025">
                          <span class="bdr-circle" style="width: 5px; height: 5px; background: var(--orange);"></span> 4xx
                        </span>
                        <span class="fs-075 text-orange bold">124</span>
                      </div>
                      <div class="flex-column align-end">
                        <span class="fs-06 text-content-d flex-row align-center g-025">
                          <span class="bdr-circle" style="width: 5px; height: 5px; background: var(--red);"></span> 5xx
                        </span>
                        <span class="fs-075 text-red bold">324</span>
                      </div>
                    </div>
                  </div>

                  <svg viewBox="0 0 320 80" class="w-100" style="height: 5.5em; overflow: visible;">
                    <rect x="0" y="52" width="6" height="28" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="10" y="44" width="6" height="36" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="20" y="48" width="6" height="32" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="30" y="58" width="6" height="22" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="40" y="40" width="6" height="40" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="50" y="34" width="6" height="46" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="60" y="42" width="6" height="38" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="70" y="36" width="6" height="44" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="80" y="50" width="6" height="30" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="90" y="24" width="6" height="56" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="100" y="28" width="6" height="52" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="110" y="38" width="6" height="42" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="120" y="16" width="6" height="64" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="130" y="22" width="6" height="58" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="140" y="44" width="6" height="36" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="150" y="46" width="6" height="34" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="160" y="50" width="6" height="30" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="170" y="38" width="6" height="42" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="180" y="42" width="6" height="38" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="190" y="32" width="6" height="48" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="200" y="36" width="6" height="44" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="210" y="48" width="6" height="32" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="220" y="54" width="6" height="26" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="230" y="40" width="6" height="40" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="240" y="36" width="6" height="44" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="250" y="42" width="6" height="38" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="260" y="48" width="6" height="32" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="270" y="38" width="6" height="42" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="280" y="44" width="6" height="36" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="290" y="40" width="6" height="40" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="300" y="48" width="6" height="32" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>
                    <rect x="310" y="56" width="6" height="24" rx="1" fill="color-mix(in srgb, var(--content-l) 14%, transparent)"/>

                    <rect x="30" y="46" width="6" height="12" rx="1" fill="var(--orange)"/>
                    <rect x="40" y="28" width="6" height="12" rx="1" fill="var(--orange)"/>
                    <rect x="50" y="22" width="6" height="12" rx="1" fill="var(--orange)"/>
                    <rect x="60" y="32" width="6" height="10" rx="1" fill="var(--orange)"/>
                    <rect x="170" y="22" width="6" height="16" rx="1" fill="var(--orange)"/>
                    <rect x="180" y="24" width="6" height="18" rx="1" fill="var(--orange)"/>
                    <rect x="190" y="14" width="6" height="18" rx="1" fill="var(--orange)"/>
                    <rect x="200" y="18" width="6" height="18" rx="1" fill="var(--orange)"/>
                    <rect x="250" y="30" width="6" height="12" rx="1" fill="var(--orange)"/>
                    <rect x="260" y="34" width="6" height="14" rx="1" fill="var(--orange)"/>
                    <rect x="270" y="26" width="6" height="12" rx="1" fill="var(--orange)"/>

                    <rect x="40" y="16" width="6" height="12" rx="1" fill="var(--red)"/>
                    <rect x="50" y="10" width="6" height="12" rx="1" fill="var(--red)"/>
                    <rect x="60" y="20" width="6" height="12" rx="1" fill="var(--red)"/>
                    <rect x="220" y="30" width="6" height="24" rx="1" fill="var(--red)"/>
                    <rect x="230" y="22" width="6" height="18" rx="1" fill="var(--red)"/>
                    <rect x="240" y="20" width="6" height="16" rx="1" fill="var(--red)"/>
                    <rect x="280" y="28" width="6" height="16" rx="1" fill="var(--red)"/>
                    <rect x="290" y="24" width="6" height="16" rx="1" fill="var(--red)"/>
                  </svg>

                  <div class="flex-row justify-between fs-06 text-content-d">
                    <span>02 nov 18:00:00 utc</span>
                    <span>03 nov 18:00:00 utc</span>
                  </div>
                </div>

                <div class="lift bg-container-l border-s p-1 flex-column g-075 bdr">
                  <div class="flex-row justify-between align-start">
                    <div class="flex-column g-01">
                      <span class="fs-06 text-content-d bold uppercase">@t('colors.duration', 'duration')</span>
                      <div class="fs-125 text-content-l bold">125ms</div>
                    </div>
                    <div class="flex-row g-075 align-center">
                      <div class="flex-column align-end">
                        <span class="fs-06 text-content-d flex-row align-center g-025">
                          <span class="bdr-circle" style="width: 5px; height: 5px; background: var(--content-d);"></span> @t('colors.avg', 'avg')
                        </span>
                        <span class="fs-075 text-content-l bold">242ms</span>
                      </div>
                      <div class="flex-column align-end">
                        <span class="fs-06 text-content-d flex-row align-center g-025">
                          <span class="bdr-circle" style="width: 5px; height: 5px; background: var(--accent);"></span> @t('colors.max', 'max')
                        </span>
                        <span class="fs-075 text-accent bold">4,442ms</span>
                      </div>
                    </div>
                  </div>

                  <svg viewBox="0 0 320 80" class="w-100" style="height: 5.5em; overflow: visible;">
                    <line x1="0" y1="40" x2="320" y2="40" stroke="var(--border-muted)" stroke-dasharray="2 2"/>
                    <line x1="0" y1="70" x2="320" y2="70" stroke="var(--border-muted)" stroke-dasharray="2 2"/>

                    <path d="M 0,58 C 25,56 50,60 75,57 C 100,54 125,58 150,56 C 175,54 200,58 225,55 C 250,53 275,57 300,55 L 320,54" fill="none" stroke="var(--content-d)" stroke-width="1.5" stroke-linecap="round"/>
                    <path d="M 0,32 C 25,28 40,38 65,34 C 90,30 115,36 140,32 C 165,28 185,38 210,32 C 235,26 260,36 285,26 C 300,20 310,26 320,24" fill="none" stroke="var(--accent)" stroke-width="1.75" stroke-linecap="round"/>
                  </svg>

                  <div class="flex-row justify-between fs-06 text-content-d">
                    <span>02 nov 18:00:00 utc</span>
                    <span>03 nov 18:00:00 utc</span>
                  </div>
                </div>
              </div>

              <div class="flex-column g-075 pt-1">
                <div class="flex-row justify-between align-center flex-wrap g-05">
                  <span class="fs-07 text-content-l bold">@t('colors.recent_activity', 'recent activity')</span>
                  <d-combobox class="fs-075" style="width: 9.5em;" value="24h" options='[{"value":"1h","text":"@t('colors.last_1h', 'last 1 hour')"},{"value":"24h","text":"@t('colors.last_24h', 'last 24 hours')"},{"value":"7d","text":"@t('colors.last_7d', 'last 7 days')"}]'></d-combobox>
                </div>

                @js
                  const activities = [
                    { color: 'green', status: '200 ok', route: 'get /api/v1/projects', time: '8ms', ago: '2s ago' },
                    { color: 'blue', status: '201 created', route: 'post /auth/session', time: '24ms', ago: '14s ago' },
                    { color: 'purple', status: '304 cached', route: 'get /assets/app.css', time: '1ms', ago: '42s ago' },
                    { color: 'orange', status: '429 limited', route: 'post /deployments', time: '3ms', ago: '1m ago' },
                    { color: 'red', status: '500 error', route: 'post /jobs/retry', time: '86ms', ago: '3m ago' }
                  ];
                @endjs

                <div class="flex-column g-05">
                  @foreach(item of activities)
                    <div class="flex-row justify-between align-center py-05 px-075 bg-container-l border-s bdr">
                      <div class="flex-row align-center g-075 min-w-0">
                        <span class="px-05 py-01 fs-06 bold border flex-center bdr text-{{ item.color }}" style="width:8em;background: color-mix(in srgb, var(--{{ item.color }}) 14%, transparent); border-color: color-mix(in srgb, var(--{{ item.color }}) 28%, transparent);">{{ item.status }}</span>
                        <span class="fs-075 text-content-l" style="font-family: monospace;">{{ item.route }}</span>
                      </div>
                      <div class="flex-row align-center g-1 flex-none">
                        <span class="fs-07 text-content-d">{{ item.time }}</span>
                        <span class="fs-06 text-content-d">{{ item.ago }}</span>
                      </div>
                    </div>
                  @endforeach
                </div>
              </div>

              <div class="flex-row justify-between align-center flex-wrap g-075 pt-1">
                <div class="flex-row g-05 flex-wrap">
                  <button class="btn btn-accent">
                    <i class="dstrn-flash-line"></i> @t('colors.trigger_deploy', 'trigger deploy')
                  </button>
                  <button class="btn btn-outline">
                    <i class="dstrn-refresh-line"></i> @t('colors.refresh', 'refresh')
                  </button>
                  <button class="btn btn-transparent">
                    <i class="dstrn-copy-line"></i> @t('colors.copy_data', 'copy data')
                  </button>
                </div>
                <d-hold-button delay="1200" class="btn btn-red">
                  <i class="dstrn-delete-2-line"></i> @t('colors.clear_cache', 'clear cache')
                </d-hold-button>
              </div>

              @js
                const statusBadges = [
                  { color: 'red', label: await t('colors.status_error', 'error') },
                  { color: 'orange', label: await t('colors.status_warning', 'warning') },
                  { color: 'yellow', label: await t('colors.status_pending', 'pending') },
                  { color: 'green', label: await t('colors.status_healthy', 'healthy') },
                  { color: 'blue', label: await t('colors.status_synced', 'synced') },
                  { color: 'purple', label: await t('colors.status_automated', 'automated') },
                  { color: 'pink', label: await t('colors.status_preview', 'preview') }
                ];
              @endjs

              <div class="flex-column g-05 pt-1">
                <span class="fs-07 text-content-l bold">@t('colors.semantic_status_palette', 'semantic status palette')</span>
                <div class="flex-row g-05 flex-wrap">
                  @foreach(badge of statusBadges)
                    <span class="px-075 py-025 fs-07 bold border bdr text-{{ badge.color }}" style="background: color-mix(in srgb, var(--{{ badge.color }}) 14%, transparent); border-color: color-mix(in srgb, var(--{{ badge.color }}) 28%, transparent);">{{ badge.label }}</span>
                  @endforeach
                </div>
              </div>
            </div>
          </div>
        </div>

      </div>
      <div class="absolute-fill separator-bottom no-events"></div>
    </section>

    <section class="section-frame py-4 px-1 lg:px-2" id="exportSection">
      <div class="flex-column g-125">
        <div class="flex-column g-05">
          <span class="eyebrow text-accent">@t('colors.export_eyebrow', 'export')</span>
          <h2 class="fs-175 text-content-l">@t('colors.export_title', 'generated tokens')</h2>
          <div class="flex-row flex-wrap align-center g-05 fs-08 text-content-d">
            <span>paste these tokens into</span>
            <code class="text-accent fs-085 bg-container-d px-05 py-01 bdr-025 border-s">public/css/style.css</code>
            <span>at the top of the file to override the default system palette.</span>
          </div>
        </div>

        <d-codeblock id="exportBlock" title="public/css/style.css" lang="css" copyable max-height="32em"></d-codeblock>
      </div>
      <div class="absolute-fill separator-bottom border-bottom-0 no-events"></div>
    </section>
  </div>
</div>

<script src="{{ asset('js/colors.js') }}"></script>

@endsection