#!/usr/bin/env bash
# Builds the staging copy on Cloudflare Workers. The live site does not use this.
set -euo pipefail
cd "$(dirname "$0")/.."

export BUNDLE_GEMFILE="$PWD/staging/Gemfile"
export PAGES_REPO_NWO=brianlamb/brianlamb.github.io
export LANG=C.UTF-8

bundle install
# Unlike the live site, include unpublished and future-dated posts.
bundle exec jekyll build --unpublished --future --destination _site

# Editing happens on the live site only, so the token stays in one place.
rm -rf _site/admin

# Keep staging out of search results.
printf '/*\n  X-Robots-Tag: noindex\n' > _site/_headers
