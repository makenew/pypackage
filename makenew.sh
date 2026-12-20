#!/usr/bin/env bash

set -eu
set -o pipefail

fail () {
  echo "$1" >&2
  exit 1
}

check_env () {
  for cmd in git sed uv; do
    command -v "$cmd" >/dev/null || fail "Could not find '$cmd'."
  done
  [[ -d .git ]] || fail 'Run this script from the root of a fresh clone.'
  [[ -z $(git status --porcelain) ]] || fail 'Commit or stash your changes first.'
  git remote get-url origin >/dev/null || fail 'Expected an origin remote.'
  if [[ $(sed -En 's/^<!-- makenew:(start|end) -->.*/\1/p' README.md) != $'start\nend' ]]; then
    fail 'Expected one pair of makenew markers in README.md.'
  fi
  uv lock --check
  echo
  echo 'Ready to bootstrap your new project!'
  echo
}

stage_env () {
  uv lock
  echo
  echo 'Removing origin and tags.'
  git for-each-ref --format='delete %(refname)' refs/tags | git update-ref --stdin
  git remote rm origin
  echo
  git rm makenew.sh .gitattributes
  echo
  echo 'Staging changes.'
  git add --update
  echo
  echo 'Done!'
  echo
}

replace () {
  local file=$1
  shift
  [[ ! -e $file.sedbak ]] || fail "Backup already exists: $file.sedbak"
  sed -i.sedbak "$@" "./$file"
  rm "./$file.sedbak"
}

escape () {
  printf '%s\n' "$1" | sed 's/[\\&|]/\\&/g'
}

escape_string () {
  printf '%s\n' "$1" | sed 's/[\\"]/\\&/g; s/[\\&|]/\\&/g'
}

makenew () {
  echo 'Answer all prompts.'
  echo 'There are no defaults.'
  echo 'Example values are shown in parentheses.'
  read -r -p '> Package title (My Package): ' mk_title
  read -r -p '> Package name (my-package): ' mk_slug
  read -r -p '> Module name (my_package): ' mk_module
  read -r -p '> Package description: ' mk_description
  read -r -p '> Author name (Linus Torvalds): ' mk_author
  read -r -p '> Author email (linus@example.com): ' mk_email
  read -r -p '> GitHub user or organization name (my-user): ' mk_user
  read -r -p '> GitHub repository name (my-repo): ' mk_repo

  [[ -n $mk_title && -n $mk_description && -n $mk_author ]] || fail 'Title, description, and author are required.'
  [[ $mk_slug =~ ^[a-zA-Z0-9]([a-zA-Z0-9._-]*[a-zA-Z0-9])?$ ]] || fail 'Invalid package name.'
  [[ $mk_module =~ ^[a-zA-Z_][a-zA-Z0-9_]*$ ]] || fail 'Invalid module name.'
  [[ ! -e $mk_module ]] || fail "A file or directory named '$mk_module' already exists."
  [[ $mk_email =~ ^[^[:space:]@]+@[^[:space:]@]+$ ]] || fail 'Invalid author email.'
  [[ $mk_user =~ ^[a-zA-Z0-9_-]+$ ]] || fail 'Invalid GitHub owner.'
  [[ $mk_repo =~ ^[a-zA-Z0-9_.-]+$ && $mk_repo != . && $mk_repo != .. ]] || fail 'Invalid repository name.'

  echo
  echo 'Replacing boilerplate.'
  local file
  git grep --cached -Ilz 'makenew' -- . ':!makenew.sh' ':!uv.lock' |
    while IFS= read -r -d '' file; do
      replace "$file" \
        -e "s|makenew/pypackage|$mk_user/$mk_repo|g" \
        -e "s|makenew-pypackage|$mk_slug|g" \
        -e "s|makenew_pypackage|$mk_module|g"
    done

  replace README.md \
    -e '/^<!-- makenew:start -->/,/^<!-- makenew:end -->/c\
TODO
' \
    -e "s|^[$] cd pypackage|$ cd $mk_repo|" \
    -e "s|Package skeleton for a Python module\.|$(escape "$mk_description")|" \
    -e "s|^# Python Package Skeleton|# $(escape "$mk_title")|"
  replace LICENSE.txt -e "s|Evan Sosenko|$(escape "$mk_author")|"
  replace pyproject.toml \
    -e 's/^version = ".*/version = "0.0.0"/' \
    -e "s|^description = .*|description = \"$(escape_string "$mk_description")\"|" \
    -e "s|^authors = .*|authors = [{ name = \"$(escape_string "$mk_author")\", email = \"$(escape_string "$mk_email")\" }]|"
  replace makenew_pypackage/__init__.py \
    -e "s|Package skeleton for a Python module\.|$(escape_string "$mk_description")|"

  git mv makenew_pypackage "$mk_module"
}

check_env
makenew
stage_env
exit
