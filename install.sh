#!/bin/sh
set -eu
if [ "$#" -ne 1 ] || [ ! -d "$1" ]; then
  echo 'Usage: sh install.sh /path/to/existing-project' >&2
  exit 2
fi
src=$(CDPATH='' cd -P "$(dirname "$0")" && pwd)/skills/rf-gpt-anti-ai
project=$(CDPATH='' cd -P "$1" && pwd)
dest="$project/.agents/skills/rf-gpt-anti-ai"
for file in SKILL.md references/cases.md; do
  test -r "$src/$file" || { echo "Missing $file" >&2; exit 1; }
done
for path in "$project/.agents" "$project/.agents/skills"; do
  if [ -L "$path" ]; then
    echo "Parent is a symbolic link. Install manually: $path" >&2
    exit 1
  fi
done
mkdir -p "$project/.agents/skills"
if ! mkdir "$dest"; then
  echo "Cannot create $dest. Existing files were left intact." >&2
  exit 1
fi
mkdir "$dest/references"
cp "$src/SKILL.md" "$dest/"
cp "$src/references/cases.md" "$dest/references/"
printf 'Installed %s\n' "$dest"
