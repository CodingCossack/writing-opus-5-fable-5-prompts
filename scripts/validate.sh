#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"

required=(
  SKILL.md
  references/model-deltas.md
  references/snippets.md
  references/context-engineering.md
  references/discovering-unknowns.md
  references/source-map.md
  README.md
  LICENSE
)

for path in "${required[@]}"; do
  [[ -f "$path" ]] || { printf 'missing required file: %s\n' "$path" >&2; exit 1; }
done

[[ "$(sed -n '2p' SKILL.md)" == 'name: writing-opus-5-fable-5-prompts' ]] || {
  printf 'invalid or unexpected skill name\n' >&2
  exit 1
}

description="$(sed -n '3p' SKILL.md)"
[[ "$description" == description:\ Use\ when* ]] || {
  printf 'description must begin with "Use when"\n' >&2
  exit 1
}

[[ "$(sed -n '1p' SKILL.md)" == '---' ]] || { printf 'missing opening frontmatter delimiter\n' >&2; exit 1; }
[[ "$(sed -n '4p' SKILL.md)" == '---' ]] || { printf 'missing closing frontmatter delimiter\n' >&2; exit 1; }

for ref in model-deltas snippets context-engineering discovering-unknowns source-map; do
  grep -Fq "references/${ref}.md" SKILL.md || {
    printf 'SKILL.md does not route to %s reference\n' "$ref" >&2
    exit 1
  }
done

if find . -path ./.git -prune -o -type l -print | grep -q .; then
  printf 'repository payload must not contain symlinks\n' >&2
  exit 1
fi

internal_namespace='super''powers'
if git ls-files | rg -i "(^|/)${internal_namespace}(/|$)"; then
  printf 'internal workflow namespace found in tracked paths\n' >&2
  exit 1
fi

if git grep -Iin "$internal_namespace" -- ':!scripts/validate.sh'; then
  printf 'internal workflow reference found in tracked content\n' >&2
  exit 1
fi

if rg -n 'TBD|TODO|FILL[ _-]?ME|example\.com' \
  --glob '!scripts/validate.sh' \
  .; then
  printf 'placeholder text found\n' >&2
  exit 1
fi

printf 'Skill validation passed.\n'
