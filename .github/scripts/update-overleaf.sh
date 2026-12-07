#!/usr/bin/env bash
set -euo pipefail
source_file=$1
project=$2
target="$project/approved-segregation-metrics.tex"
state="$project/github-manuscript.sha256"

checksum() {
  shasum -a 256 < "$1" | cut -d ' ' -f 1
}

if [[ -L "$target" || -L "$state" || ( -e "$target" && ! -f "$target" ) || ( -e "$state" && ! -f "$state" ) ]]; then
  echo "Unexpected manuscript or sync-record file type." >&2
  exit 1
fi

if [[ -f "$target" ]]; then
  if ! cmp -s "$source_file" "$target"; then
    if [[ ! -f "$state" ]] || [[ "$(checksum "$target")" != "$(cat "$state")" ]]; then
      echo "Overleaf has an unrecognized manuscript revision. Reconcile it with GitHub before syncing." >&2
      exit 1
    fi
  fi
elif [[ -f "$state" ]]; then
  echo "The synced manuscript was removed from Overleaf. Check its location before syncing." >&2
  exit 1
fi

cp "$source_file" "$target"
checksum "$target" > "$state"
