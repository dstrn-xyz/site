<!doctype html>
<html lang="{{ locale }}">
<head>
  <title>@yield('title')</title>
  @include('components.head-meta')
  <link rel="stylesheet" href="{{ asset('css/phone.css') }}">
  <link rel="stylesheet" href="{{ asset('css/query.css') }}">
  <link rel="stylesheet" href="{{ asset('css/spa.css') }}">
  <link rel="stylesheet" href="{{ asset('css/reactivity.css') }}">
  <link rel="stylesheet" href="{{ asset('css/dx.css') }}">
  <link rel="stylesheet" href="{{ asset('css/agent.css') }}">
</head>

<body class="d-dark bg-container text-content">
  @include('components.loader')
  @include('components.navbar')

  <main class="relative h-auto">
    @yield('content')
  </main>

  @include('components.footer')
  @include('components.search-config')
</body>
</html>
