# CLAUDE.md

Guidance for AI assistants working on `brianlamb.github.io`.

## Overview

Personal landing page and blog, hosted on GitHub Pages. GitHub builds it with Jekyll on every push to
`main`; there is no custom workflow. Posts are written in a browser editor at `/admin/`
([Sveltia CMS](https://github.com/sveltia/sveltia-cms), which uses Decap-style config) that commits
straight to `main`.

## Structure

```
_config.yml           Jekyll settings; also lists files to keep off the site
_layouts/default.html Shared page shell for the blog
_layouts/post.html    Single post
_posts/               Posts, named YYYY-MM-DD-slug.md
blog/index.html       Post list, served at /blog/
index.html            Landing page: standalone, does not use a layout
styles.css            All styles; dark only, with colors as variables on :root
admin/index.html      Loads the CMS
admin/config.yml      CMS fields and repo settings
staging/              Build script for the staging copy; not used by the live site
wrangler.jsonc        Cloudflare Workers settings for the staging copy
fonts/                IBM Plex Mono and Sans, self-hosted
images/uploads/       Images uploaded through the CMS
```

## Conventions

- Post front matter: `title`, `date` (YYYY-MM-DD), `published`, and optional `description`, `tags`.
  If you change these, update `admin/config.yml` and the layouts together.
- `published: false` hides a post from the site. Jekyll also skips posts dated in the future.
- Only use plugins GitHub Pages supports; others are ignored by its build.
- Add new non-site Markdown files to `exclude` in `_config.yml`, or GitHub Pages publishes them.
- Escape front matter values in templates with `| escape`.
- Look: monospace headings, thin rules, compact dated lists, square corners. No cards or shadows.
- Landing page copy describes qualities and capabilities, not counts or statistics.
  Keep it understated, and only state experience the owner has confirmed.
- Use vanilla CSS and the existing variables. No JavaScript framework or npm.
- The CMS version in `admin/index.html` is pinned with an integrity hash, because that page handles a
  token with write access. Change the version and hash together, and never commit a token.

## Previewing

`index.html` contains Liquid, so opening it directly will not render properly. Build it instead, with the
Gemfile kept outside the repo:

```bash
mkdir -p /tmp/pages && cd /tmp/pages
printf "source 'https://rubygems.org'\ngem 'github-pages'\ngem 'webrick'\n" > Gemfile
bundle install
BUNDLE_GEMFILE=/tmp/pages/Gemfile bundle exec jekyll serve -s /path/to/repo -d /tmp/pages/site
```

`staging/build.sh` is the build command for the Cloudflare Worker `brianlamb-github-io-staging`. It also
renders unpublished and future-dated posts, marks unpublished ones "Draft", and leaves out `/admin/`.

There are no automated tests or linters.

## Git

- `main` is live. Do not push to it without explicit permission; work on a `claude/` branch.
- The CMS commits to `main`, so fetch and merge it before starting work.
- Short, imperative commit messages.
