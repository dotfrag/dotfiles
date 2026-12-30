#!/bin/bash

set -euo pipefail

cd "$(git rev-parse --show-toplevel)" || exit

remote=$(git remote get-url origin)
echo "Current remote: ${remote}"
echo

# filter-repo skips its own dirty check on repeat runs, then resets the working tree
git diff --quiet HEAD || {
  echo "Commit your changes first."; exit 1
}

tmp_dir=$(mktemp -d)
git ls-files fonts/*.ttf | xargs cp -t "${tmp_dir}"

if ! git-filter-repo --invert-paths --path-glob 'fonts/*.ttf'; then
  echo
  echo "Something went wrong."
  exit 1
fi

cp "${tmp_dir}"/* ./fonts/

echo
echo "Looking good. Double check and push:"
echo "git remote add origin ${remote}"
echo "git push -fu origin main"
