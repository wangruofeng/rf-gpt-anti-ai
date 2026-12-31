#!/bin/sh
set -eu
if [ "$#" -ne 1 ] || [ ! -d "$1" ]; then
  echo 'Usage: sh install.sh /path/to/existing-project' >&2
  exit 2
fi
license=$(CDPATH='' cd -P "$(dirname "$0")" && pwd)/LICENSE
test -f "$license" && test -r "$license" || { echo 'Missing LICENSE' >&2; exit 1; }
src=$(CDPATH='' cd -P "$(dirname "$0")" && pwd)/skills/rf-gpt-anti-ai
project=$(CDPATH='' cd -P "$1" && pwd)
dest="$project/.agents/skills/rf-gpt-anti-ai"
set -- SKILL.md references/cases.md references/cases.en.md
for id in 01 02 03 04 05 06 07 08 09 10 11 12 13 14 15; do
  set -- "$@" "references/images/$id.svg"
done
for file do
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
mkdir -p "$dest/references/images"
for file do
  cp "$src/$file" "$dest/$file"
done
cp "$license" "$dest/LICENSE"
printf 'Installed %s\n' "$dest"
