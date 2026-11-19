# evmckinney9.github.io

Source for [evm9.dev](https://evm9.dev) — my personal homepage. Jekyll site with a
custom layout and stylesheet, served from GitHub Pages.

The page content lives in `_data/`:

- `about.yml` — bio, profile picture, social links
- `publications.yml` — papers, with optional `pdf`, `arxiv`, `slides`, `poster`, `github`, `video`
- `teaching.yml` — courses by role and term

Layout and partials are in `_layouts/` and `_includes/`. Static assets (images, PDFs, CSS) go
under `assets/`.

## Local development

GitHub Pages builds this site with the `github-pages` gem (Jekyll 3.10 on Ruby 3.3; see
<https://pages.github.com/versions/>), and `.ruby-version` pins the same Ruby. That gem does not
install on Ruby 4, which is what Fedora ships, so use a Ruby 3.3 from a version manager such as
[mise](https://mise.jdx.dev/) (`mise use ruby@3.3`).

```bash
make init      # bundle install
make serve     # bundle exec jekyll serve --livereload
```

Open <http://localhost:4000>.

Other targets:

```bash
make build     # production build into _site/
make test      # build, then check internal links with html-proofer (gem install html-proofer)
make update    # bump gems
make clean     # wipe _site and caches
```

## Deployment

GitHub Pages builds and deploys `main` itself (Settings → Pages → Deploy from a branch).
`.github/workflows/jekyll.yml` only checks the site: it builds with the same gems and runs
html-proofer on every push and pull request, so a broken `pdf:` or `slides:` path fails there.
