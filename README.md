[![Build Status](https://github.com/maglevhq/maglev-core/actions/workflows/verify.yml/badge.svg)](https://github.com/maglevhq/maglev-core/actions/workflows/verify.yml)

# MaglevCMS

## About this fork

This is [Education Advantage](https://www.eduadv.com.au)'s fork of [maglevhq/maglev-core](https://github.com/maglevhq/maglev-core). Its `next` branch is upstream's `main` (the unreleased version 4) with fixes and features that are waiting on a pull request upstream, so that you can use them before they are merged. To use it, point your Gemfile at the branch:

```ruby
gem "maglevcms", github: "Education-Advantage/maglev-core", branch: "next"
```

`next` follows upstream: upstream's `main` is merged into it, never rebased, so a revision you pin stays reachable. A change leaves the list below once upstream has it, and one upstream declined stays, with why beneath the list. The fork's `main` is an unchanged copy of upstream's, and `ea` is `next` with the few changes only Education Advantage's site needs.

| Change | Upstream |
|---|---|
| Nested blocks drawn only once in the editor's blocks tree | [#260](https://github.com/maglevhq/maglev-core/pull/260) |
| Sorting a block's children leaves the other blocks in place | [#262](https://github.com/maglevhq/maglev-core/pull/262) |
| Asset metadata read after the upload, on Rails 8.1.4 and later | [#266](https://github.com/maglevhq/maglev-core/pull/266) |
| The boot check for a page's layout waits until the column exists | [#269](https://github.com/maglevhq/maglev-core/pull/269) |
| Unpublishing a page from the editor | [#270](https://github.com/maglevhq/maglev-core/pull/270) |
| The sitemap lists only published pages | [#271](https://github.com/maglevhq/maglev-core/pull/271) |
| A published page can't be deleted | [#272](https://github.com/maglevhq/maglev-core/pull/272) |
| An SVG asset served from its address is sandboxed | [#273](https://github.com/maglevhq/maglev-core/pull/273) |
| Uploads limited by size and content type, in the configuration | [#274](https://github.com/maglevhq/maglev-core/pull/274) |
| An image setting's focal point, chosen in the editor | [#275](https://github.com/maglevhq/maglev-core/pull/275) |
| Deleting a block deletes its children with it | [#276](https://github.com/maglevhq/maglev-core/pull/276) |
| Tables in a rich text setting, with `tables: true` | [#277](https://github.com/maglevhq/maglev-core/pull/277) |
| An old path's redirect to its page keeps the query string | [#278](https://github.com/maglevhq/maglev-core/pull/278) |
| A missing page is answered through `content_not_found!`, which an app can override | [#279](https://github.com/maglevhq/maglev-core/pull/279) |
| An app's own links in the editor's sidebar, with `config.sidebar_links` | [#280](https://github.com/maglevhq/maglev-core/pull/280) |
| A page's `og:type`, website or article, chosen in its SEO tab | [#282](https://github.com/maglevhq/maglev-core/pull/282) |
| A rich text setting's `formats:` choose what its editor offers | [#287](https://github.com/maglevhq/maglev-core/pull/287) |
| The theme read from `config.maglev.theme_path` | [#283](https://github.com/maglevhq/maglev-core/pull/283) |
| The draft preview answers only those `config.is_authenticated` admits | [#284](https://github.com/maglevhq/maglev-core/pull/284) |
| Published pages carry none of the editor's data attributes | [#285](https://github.com/maglevhq/maglev-core/pull/285) |
| A publish or unpublish service can refuse with `Maglev::Errors::InvalidContent`, and the editor lists each problem, linked to its section | [#288](https://github.com/maglevhq/maglev-core/pull/288) |
| A block's other keys in the theme kept in `Maglev::Section::Block#options`, as a setting's are | [#286](https://github.com/maglevhq/maglev-core/pull/286) |
| A published page answers a request that accepts any format (`Accept: */*`), as uptime monitors and most crawlers send | [#281](https://github.com/maglevhq/maglev-core/pull/281), declined for [#293](https://github.com/maglevhq/maglev-core/pull/293) |

Upstream fixed the 404 that a request sending only `Accept: */*` gets in its own way ([#293](https://github.com/maglevhq/maglev-core/pull/293)): it names more crawlers and uptime monitors in `Maglev::PreviewConstraint::CRAWLER_USER_AGENTS`, and a request like that still reaches a published page only when its user agent is on that list. Better Stack's uptime monitor and any crawler the list leaves out still get the 404 upstream, so `next` keeps this change, which answers such a request whatever its user agent and still finds no page for a request that asks only for another format, such as `application/json`. Leave it in place when merging upstream's `main`, even though upstream's fix touches the same file.

Visual page builder for Ruby on Rails (7.2+ and 8.x). Marketing and content people edit pages in the browser. Everything stays in your app—no separate CMS host or headless stack to run.

![MaglevCMS editor](https://github.com/user-attachments/assets/b3a1ad34-bbae-47d7-9661-7cec5342d027)

The editor is built on **Hotwire**, **Stimulus**, and **ViewComponent**. Assets ship with the engine (importmap + vendored JS). You do not need Node, Webpack, or Vite to use Maglev in production.

Sections, themes, and layouts are ordinary Rails: ERB, Haml, or Slim for templates; Tailwind, Bootstrap, or your own CSS; Stimulus or plain JavaScript for behavior. Maglev does not dictate your front-end beyond what the editor needs.

## Demo

[Live demo (SaaS edition)](https://demo-pro.maglev.dev) — includes features that exist only in the commercial SaaS product, but it shows how the editor feels in a real app.

## Documentation

- [Quickstart / installation](https://docs.maglev.dev/quickstart)
- [Full docs](https://docs.maglev.dev/)

## SaaS edition

Multi-tenant setups (several sites or customers in one Rails app), deeper white-labeling, and supported deployments are covered by [Maglev SaaS](https://www.maglev.dev/saas-edition). The OSS gem is the same core; SaaS adds hosting-oriented features and support.

## Tests

If you need a Maglev site inside the test suite, call `Maglev::GenerateSite.call` from your setup (see the docs for context).

## License

MIT — see [MIT-LICENSE](MIT-LICENSE) and [opensource.org/licenses/MIT](https://opensource.org/licenses/MIT).
