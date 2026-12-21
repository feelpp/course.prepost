#!/bin/bash
set -euo pipefail

module=${1:?Pass a course module directory}
output=jupyter/${module##*/}
mkdir -p "$output"
while IFS= read -r -d '' page; do
    if grep -q '^:page-jupyter:' "$page"; then
        relative=${page#"$module/pages/"}
        notebook="$output/${relative%.adoc}.ipynb"
        mkdir -p "$(dirname "$notebook")"
        asciidoctor -r asciidoctor-jupyter -b jupyter "$page" -o "$notebook"
    fi
done < <(find "$module/pages" -name '*.adoc' -type f -print0)
