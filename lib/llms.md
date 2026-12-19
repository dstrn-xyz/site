# dframework

> dframework is a closed world full stack javascript framework built for performance, consistency, and clean developer experience. it provides built in orm, compiled server views, spa navigation, reactivity, websockets, task scheduling, background jobs, and native runtime embedding for desktop, ios, and android.

## core architecture and rules for ai agents

when generating or refactoring dframework code, follow these principles:

- never import global facades or response helpers (`Route`, `DB`, `Auth`, `Session`, `Config`, `Storage`, `Tracker`, `Mail`, `render`, `json`, `redirect`, `back`, `abort`, `status`, `stream`, `validate`, `Locale`, `t`); they exist on global scope
- only import specific components when needed (`Model`, `Env`, `Locale`, `Inflector` from `dframework`)
- controllers must return response helpers (`return render('view.name', data)`, `return json(data)`, `return redirect('/path')`, `return status(201).json(data)`); never use express style `res.send()` or `res.json()`
- use active record `Model` subclasses (`User.find(id)`, `User.with('posts').where('active', 1).get()`) with static fillable or guarded definitions; parameterized bindings are mandatory
- views use compiled `.d` templates with `@extends`, `@section`, `@yield`, `@include`, `@if`, `@foreach`, `@pagination`
- never manually include css or js bundles in `<head>`; the runtime handles bundling automatically
- for client navigation use `<d-link>` or `<a d-link>`; never use browser alert or confirm
- utility classes match `dstrn.css` conventions; do not assume tailwind or bootstrap classes exist
- clean code: no emojis, no useless comments, maximum 3 levels of nesting, early returns

## primary links

- [full documentation context]({{BASE_URL}}/llms-full.txt): consolidated markdown documentation for complete system prompts
- [overview]({{BASE_URL}}/docs): framework architecture and design
- [routing]({{BASE_URL}}/docs/fundamentals/routing.md): route registration, parameters, and middleware
- [controllers]({{BASE_URL}}/docs/fundamentals/controllers.md): controller classes and return based responses
- [requests and validation]({{BASE_URL}}/docs/fundamentals/requests.md): request handling, inputs, and validation rules
- [responses]({{BASE_URL}}/docs/fundamentals/responses.md): response helpers, headers, redirects, and streaming
- [views and templating]({{BASE_URL}}/docs/fundamentals/views.md): template directives, layouts, and compilation
- [database and orm]({{BASE_URL}}/docs/database/models.md): active record models, relationships, and queries
- [migrations]({{BASE_URL}}/docs/database/migrations.md): schema migrations and table definitions
- [spa router]({{BASE_URL}}/docs/frontend/spa-router.md): client navigation, dom morphing, and lifecycle
- [reactivity]({{BASE_URL}}/docs/frontend/reactivity.md): d-wire and d-live state synchronization
- [frontend components]({{BASE_URL}}/docs/frontend/frontend-components.md): built-in custom elements catalog
- [websockets]({{BASE_URL}}/docs/asynchronous/websockets.md): realtime channels and connection events
- [jobs and queues]({{BASE_URL}}/docs/asynchronous/jobs-and-queues.md): background worker dispatch and processing
- [scheduling]({{BASE_URL}}/docs/asynchronous/scheduling-and-commands.md): recurring task scheduling
- [going native]({{BASE_URL}}/docs/going-native/getting-started.md): native application embedding
