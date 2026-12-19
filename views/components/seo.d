@if (typeof seo !== 'undefined' && seo)
  <meta name="description" content="{{ seo.description }}">
  <meta name="robots" content="index, follow, max-snippet:-1, max-image-preview:large, max-video-preview:-1">
  <meta name="author" content="{{ seo.author }}">
  <link rel="canonical" href="{{ seo.canonical }}">
  <link rel="alternate" hreflang="en" href="{{ seo.canonicalEn }}">
  <link rel="alternate" hreflang="ja" href="{{ seo.canonicalJa }}">
  <link rel="alternate" hreflang="x-default" href="{{ seo.canonicalEn }}">
  <link rel="alternate" type="text/markdown" title="AI Documentation Index" href="{{ seo.llmsUrl }}">
  @if (seo.markdownUrl)
    <link rel="alternate" type="text/markdown" title="Raw Markdown" href="{{ seo.markdownUrl }}">
  @endif

  <meta property="og:site_name" content="dframework">
  <meta property="og:type" content="{{ seo.ogType }}">
  <meta property="og:title" content="{{ seo.title }}">
  <meta property="og:description" content="{{ seo.description }}">
  <meta property="og:url" content="{{ seo.canonical }}">
  <meta property="og:image" content="{{ seo.imageUrl }}">
  <meta property="og:locale" content="{{ seo.ogLocale }}">
  <meta property="og:locale:alternate" content="{{ seo.ogLocaleAlt }}">

  <meta name="twitter:card" content="summary_large_image">
  <meta name="twitter:title" content="{{ seo.title }}">
  <meta name="twitter:description" content="{{ seo.description }}">
  <meta name="twitter:image" content="{{ seo.imageUrl }}">

  <script type="application/ld+json">@json(seo.jsonLd)</script>
@endif
