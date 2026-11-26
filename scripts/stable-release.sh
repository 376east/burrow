#!/usr/bin/env bash

highest_stable_tag() {
  local exclude=${1:-}
  awk -F '\t' -v exclude="$exclude" '
    $1 != exclude && $2 == "false" && $3 == "false" &&
    $1 ~ /^v(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)$/ { print $1 }
  ' | LC_ALL=C sort -V | tail -n 1
}

require_newer_tag() {
  local candidate=$1 previous=$2
  if [[ -n "$previous" && ( "$candidate" == "$previous" ||
    "$(printf '%s\n' "$candidate" "$previous" | LC_ALL=C sort -V | tail -n 1)" != "$candidate" ) ]]; then
    printf 'Release %s must be newer than %s.\n' "$candidate" "$previous" >&2
    return 1
  fi
}

require_on_master() {
  git fetch --no-tags --no-recurse-submodules origin '+refs/heads/master:refs/remotes/origin/master' || return
  git merge-base --is-ancestor "$1" refs/remotes/origin/master
}
