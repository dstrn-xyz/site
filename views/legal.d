@extends('layouts.main')

@section('title') @t('legal.meta_title', 'legal | dframework') @endsection

@section('content')

@js
  const legalNav = [
    { href: '#privacy', label: await t('legal.nav_privacy', 'privacy policy'), active: true },
    { href: '#cookies', label: await t('legal.nav_cookies', 'cookie policy'), active: false },
    { href: '#trademark', label: await t('legal.nav_trademark', 'trademark policy'), active: false },
    { href: '#dmca', label: await t('legal.nav_dmca', 'dmca policy'), active: false }
  ];
@endjs

<div class="flex-column mt-4" style="min-height: calc(100svh - 4em);">
  <section class="relative border-bottom-s flex-column flex-center p-3">
    <div class="bg-dots"></div>

    <div class="z-1 text-center px-2">
      <h1 class="flex-center fs-3 text-content-l">@t('legal.title', 'legal')</h1>
      <p class="text-content fs-1 mb-15">@t('legal.subtitle', 'policies and compliance notices for dframework and related web services')</p>
    </div>
  </section>

  <div class="column-padding bg-container">
    <section class="section-frame separator-top border-top-0 py-4 px-2 lg:px-4">
      <div class="flex-column md:flex-row g-3" style="align-items: flex-start;">

        <aside class="legal-aside flex-column w-100 flex-none">
          <span class="eyebrow text-content-d mb-1">@t('legal.hub_title', 'compliance hub')</span>
          <div class="flex-column" style="border-left: 1px solid var(--border-muted);">
            @foreach(item of legalNav)
              <a href="{{ item.href }}" class="legal-nav-link {{ item.active ? 'text-accent' : 'text-content-d' }} fs-09 py-03 px-1 no-decorations tr-02" style="border-left: 2px solid {{ item.active ? 'var(--accent)' : 'transparent' }}; margin-left: -1px;">{{ item.label }}</a>
            @endforeach
          </div>

          <div class="pt-2 mt-2 border-top-s flex-column g-05">
            <span class="fs-08 text-content-d">@t('legal.direct_contact', 'direct contact')</span>
            <a href="mailto:off@dstrn.xyz" class="fs-08 text-accent no-decorations legal-mail" style="width: fit-content;">off@dstrn.xyz</a>
            <span class="fs-075 text-content-d">@t('legal.updated_date', 'updated august 2026')</span>
          </div>
        </aside>

        <div class="flex-column g-4 flex-1" style="min-width: 0;">

          <article id="privacy" class="legal-section flex-column g-15 pb-4 border-bottom-s">
            <div class="flex-column g-05">
              <span class="eyebrow text-accent">@t('legal.privacy_eyebrow', 'data protection')</span>
              <h2 class="fs-2 text-content-l">@t('legal.privacy_title', 'privacy policy')</h2>
              <span class="fs-08 text-content-d">@t('legal.effective_date', 'effective date february 2019')</span>
            </div>

            <div class="legal-body flex-column g-1 text-content fs-09">
              <p>
                @t('legal.privacy_intro', 'this privacy policy outlines how technical data is handled when you browse and interact with the dframework documentation and project websites under the dstrn brand (referred to as we, us, or the project).')
              </p>

              <h3 class="fs-11 text-content-l mt-1">@t('legal.privacy_h1', '1. data collection philosophy')</h3>
              <p>
                @t('legal.privacy_p1', 'dframework is an open source software framework released under the apache 2.0 license. this website is an informational and technical documentation portal. we do not provide user account registration, profile databases, tracking cookies, user profiling, or commercial payment systems.')
              </p>

              <h3 class="fs-11 text-content-l mt-1">@t('legal.privacy_h2', '2. automated server access logs')</h3>
              <p>
                @t('legal.privacy_p2_intro', 'when you visit this website, our web servers automatically generate standard temporary access log entries. these technical log records may include:')
              </p>
              <ul class="flex-column g-05 pl-15">
                <li>@t('legal.privacy_log1', 'internet protocol (ip) address of the requesting device')</li>
                <li>@t('legal.privacy_log2', 'browser user agent string and operating platform identifier')</li>
                <li>@t('legal.privacy_log3', 'requested page path, uniform resource locator (url), and response status code')</li>
                <li>@t('legal.privacy_log4', 'date and time timestamp of the request')</li>
                <li>@t('legal.privacy_log5', 'referring website address if provided by your browser')</li>
              </ul>
              <p>
                @t('legal.privacy_p2_outro', 'these logs are utilized solely to ensure operational stability, mitigate denial of service attacks, prevent abuse, and troubleshoot server performance. access logs are rotated regularly and permanently discarded.')
              </p>

              <h3 class="fs-11 text-content-l mt-1">@t('legal.privacy_h3', '3. direct communications')</h3>
              <p>
                @t('legal.privacy_p3_1', 'if you contact us directly via email at') <a href="mailto:off@dstrn.xyz" class="text-accent no-decorations legal-mail">off@dstrn.xyz</a>@t('legal.privacy_p3_2', ', your email address and message contents are retained only for as long as necessary to answer your inquiry. we never sell, rent, or distribute contact information to third parties for marketing purposes.')
              </p>

              <h3 class="fs-11 text-content-l mt-1">@t('legal.privacy_h4', '4. third party services and repositories')</h3>
              <p>
                @t('legal.privacy_p4', 'source code repositories, issue trackers, and precompiled binaries are distributed through external platforms such as github. your interactions with external platforms are governed by their respective privacy policies and terms of service.')
              </p>

              <h3 class="fs-11 text-content-l mt-1">@t('legal.privacy_h5', '5. your rights under privacy regulations')</h3>
              <p>
                @t('legal.privacy_p5_1', 'under applicable data protection laws, including the general data protection regulation (gdpr) and similar international regulations, you have the right to request access to, rectification of, or erasure of any personal data we hold about you. to exercise any of these rights, please contact us at') <a href="mailto:off@dstrn.xyz" class="text-accent no-decorations legal-mail">off@dstrn.xyz</a>.
              </p>
            </div>
          </article>

          <article id="cookies" class="legal-section flex-column g-15 pb-4 border-bottom-s">
            <div class="flex-column g-05">
              <span class="eyebrow text-accent">@t('legal.cookies_eyebrow', 'storage and preferences')</span>
              <h2 class="fs-2 text-content-l">@t('legal.cookies_title', 'cookie policy')</h2>
              <span class="fs-08 text-content-d">@t('legal.effective_date', 'effective date february 2019')</span>
            </div>

            <div class="legal-body flex-column g-1 text-content fs-09">
              <p>
                @t('legal.cookies_intro', 'this cookie policy explains our stance on cookies, local storage mechanisms, and browser storage on our project websites.')
              </p>

              <h3 class="fs-11 text-content-l mt-1">@t('legal.cookies_h1', '1. zero tracking cookies')</h3>
              <p>
                @t('legal.cookies_p1', 'we do not use tracking cookies, third party analytics beacons, advertising pixels, or cross site tracking scripts. you can browse our documentation and project resources with complete privacy.')
              </p>

              <h3 class="fs-11 text-content-l mt-1">@t('legal.cookies_h2', '2. essential client storage')</h3>
              <p>
                @t('legal.cookies_p2_intro', 'the site may utilize local storage or session storage within your browser strictly for functional user interface preferences, such as:')
              </p>
              <ul class="flex-column g-05 pl-15">
                <li>@t('legal.cookies_item1', 'storing chosen interface themes (dark or light mode)')</li>
                <li>@t('legal.cookies_item2', 'temporary caching of client side color palette generator settings')</li>
                <li>@t('legal.cookies_item3', 'persisting documentation navigation state during active browsing')</li>
              </ul>
              <p>
                @t('legal.cookies_p2_outro', 'these storage items remain entirely inside your local browser environment and are never transmitted to external analytics servers.')
              </p>

              <h3 class="fs-11 text-content-l mt-1">@t('legal.cookies_h3', '3. managing browser storage')</h3>
              <p>
                @t('legal.cookies_p3', 'you have full control over browser storage. you can configure your browser to block cookies, clear stored data, or notify you when storage is used. blocking local storage will not prevent you from reading documentation or accessing framework source code.')
              </p>
            </div>
          </article>

          <article id="trademark" class="legal-section flex-column g-15 pb-4 border-bottom-s">
            <div class="flex-column g-05">
              <span class="eyebrow text-accent">@t('legal.trademark_eyebrow', 'brand assets and usage')</span>
              <h2 class="fs-2 text-content-l">@t('legal.trademark_title', 'trademark policy')</h2>
              <span class="fs-08 text-content-d">@t('legal.effective_date', 'effective date february 2019')</span>
            </div>

            <div class="legal-body flex-column g-1 text-content fs-09">
              <p>
                @t('legal.trademark_intro', 'the purpose of this trademark policy is to protect the integrity of dframework and the dstrn brand while encouraging open source ecosystem growth, community education, and tooling development.')
              </p>

              <h3 class="fs-11 text-content-l mt-1">@t('legal.trademark_h1', '1. ownership of marks')</h3>
              <p>
                @t('legal.trademark_p1', 'the names dframework and dstrn, along with all associated wordmarks, logos, icon sets, emblems, and visual assets, are proprietary trademarks and brand assets of dstrn. dframework software is distributed as open source under the apache 2.0 license.')
              </p>

              <h3 class="fs-11 text-content-l mt-1">@t('legal.trademark_h2', '2. permitted community uses')</h3>
              <p>
                @t('legal.trademark_p2_intro', 'you may use the dframework wordmark without explicit written authorization in the following non commercial and community contexts:')
              </p>
              <ul class="flex-column g-05 pl-15">
                <li>@t('legal.trademark_item1', 'factual statements indicating that your software, package, or tool is built for or compatible with dframework (for example, authentication driver for dframework)')</li>
                <li>@t('legal.trademark_item2', 'educational articles, blog posts, books, tutorials, and conference presentations discussing the framework')</li>
                <li>@t('legal.trademark_item3', 'linking directly to the official dframework website or documentation')</li>
              </ul>

              <h3 class="fs-11 text-content-l mt-1">@t('legal.trademark_h3', '3. prohibited uses')</h3>
              <p>
                @t('legal.trademark_p3_intro', 'to avoid confusion, the following activities are strictly prohibited without prior written permission:')
              </p>
              <ul class="flex-column g-05 pl-15">
                <li>@t('legal.trademark_prohib1', 'using dframework or dstrn as the primary brand name for commercial products, hosted services, or corporate identities')</li>
                <li>@t('legal.trademark_prohib2', 'implying official affiliation, sponsorship, endorsement, or certification by dstrn or dframework maintainers')</li>
                <li>@t('legal.trademark_prohib3', 'registering domain names, social media handles, or business entities that incorporate dframework or dstrn marks in a confusing manner')</li>
                <li>@t('legal.trademark_prohib4', 'altering, stretching, skewing, or modifying the design proportions and official colors of the logo assets')</li>
              </ul>

              <h3 class="fs-11 text-content-l mt-1">@t('legal.trademark_h4', '4. inquiries and trademark permissions')</h3>
              <p>
                @t('legal.trademark_p4_1', 'if you wish to use the brand marks outside the boundaries of this policy, or if you have questions regarding acceptable usage, contact us at') <a href="mailto:off@dstrn.xyz" class="text-accent no-decorations legal-mail">off@dstrn.xyz</a>.
              </p>
            </div>
          </article>

          <article id="dmca" class="legal-section flex-column g-15">
            <div class="flex-column g-05">
              <span class="eyebrow text-accent">@t('legal.dmca_eyebrow', 'intellectual property')</span>
              <h2 class="fs-2 text-content-l">@t('legal.dmca_title', 'dmca copyright policy')</h2>
              <span class="fs-08 text-content-d">@t('legal.effective_date', 'effective date february 2019')</span>
            </div>

            <div class="legal-body flex-column g-1 text-content fs-09">
              <p>
                @t('legal.dmca_intro', 'the dframework project respects the intellectual property rights of authors and developers. this policy outlines how to report alleged copyright infringement under applicable copyright laws and the digital millennium copyright act.')
              </p>

              <h3 class="fs-11 text-content-l mt-1">@t('legal.dmca_h1', '1. submitting a notification of infringement')</h3>
              <p>
                @t('legal.dmca_p1_intro', 'if you believe that material accessible on or through our websites infringes a copyright you own or control, please send an email notice to') <a href="mailto:off@dstrn.xyz" class="text-accent no-decorations legal-mail">off@dstrn.xyz</a> @t('legal.dmca_p1_with_details', 'with the following details:')
              </p>
              <ul class="flex-column g-05 pl-15">
                <li>@t('legal.dmca_item1', 'a physical or electronic signature of a person authorized to act on behalf of the copyright owner')</li>
                <li>@t('legal.dmca_item2', 'clear identification of the copyrighted work claimed to have been infringed')</li>
                <li>@t('legal.dmca_item3', 'identification of the material claimed to be infringing, with exact page urls sufficient to locate the material')</li>
                <li>@t('legal.dmca_item4', 'your contact information, including full name, physical address, telephone number, and email address')</li>
                <li>@t('legal.dmca_item5', 'a statement that you have a good faith belief that use of the material is not authorized by the copyright owner, its agent, or the law')</li>
                <li>@t('legal.dmca_item6', 'a statement that the information in the notification is accurate and, under penalty of perjury, that you are authorized to act on behalf of the copyright owner')</li>
              </ul>

              <h3 class="fs-11 text-content-l mt-1">@t('legal.dmca_h2', '2. contact and takedown process')</h3>
              <p>
                @t('legal.dmca_p2_1', 'send all notices directly to') <a href="mailto:off@dstrn.xyz" class="text-accent no-decorations legal-mail">off@dstrn.xyz</a>@t('legal.dmca_p2_2', '. upon receipt of a complete notice, we will promptly review the inquiry and remove or disable access to any infringing material as appropriate.')
              </p>
            </div>
          </article>

        </div>
      </div>

      <div class="absolute-fill separator-bottom border-bottom-0 no-events"></div>
    </section>
  </div>
</div>

<script>
  const navLinks = selectAll('.legal-nav-link');
  const sections = selectAll('.legal-section');

  function updateActiveLink() {
    let currentId = '';
    const scrollPos = window.scrollY + 160;

    sections.forEach((section) => {
      if (section.offsetTop <= scrollPos) {
        currentId = section.getAttribute('id');
      }
    });

    if (!currentId && sections.length > 0) {
      currentId = sections[0].getAttribute('id');
    }

    navLinks.forEach((link) => {
      const isActive = link.getAttribute('href') === `#${currentId}`;
      toggleClass('text-accent', link, isActive);
      toggleClass('text-content-d', link, !isActive);
      link.style.borderLeftColor = isActive ? 'var(--accent)' : 'transparent';
    });
  }

  listen(window, 'scroll', updateActiveLink, { passive: true });
  updateActiveLink();
</script>

@endsection
