<!doctype html>
<html lang="{{ locale }}">
<head>
  <title>{{ pageContents.title }} | dframework</title>
  @include('components.head-meta')
  <link rel="stylesheet" href="{{ asset('css/docs.css') }}">
</head>

<body class="bg-container text-content" style="user-select: text;">
  @include('components.loader')
  @include('components.navbar')

  <main class="flex-column md:flex-row align-start px-1" style="max-width: 1500px; margin-inline: auto; padding-top: 4em;">
    @yield('content')

    <script src="{{ asset('js/docs.js') }}"></script>
    <script>window.RAW_MARKDOWN = @json(pageContents.markdown);</script>
  </main>

  @include('components.footer')
  @include('components.search-config')
</body>
</html>
