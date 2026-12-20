#!/usr/bin/env bash
# Install the content-repurposer skills for Claude Code or Codex.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS=(linkedin-write twitter-write newsletter-write github-page-write medium-write substack-write repurpose-all)

case "${1:-}" in
  ""|--claude) TARGET="${HOME}/.claude/skills" ;;
  --codex) TARGET="${HOME}/.agents/skills" ;;
  -h|--help)
    echo "Usage: $0 [--claude | --codex | /path/to/skills]"
    exit 0
    ;;
  -*)
    echo "Unknown option: $1" >&2
    exit 2
    ;;
  *) TARGET="$1" ;;
esac

for skill in "${SKILLS[@]}"; do
  src="${REPO_ROOT}/skills/${skill}"
  dst="${TARGET}/${skill}"
  if [[ ! -f "${src}/SKILL.md" ]]; then
    echo "Missing skill: ${src}/SKILL.md" >&2
    exit 1
  fi
  if [[ -e "${dst}" || -L "${dst}" ]]; then
    if [[ -L "${dst}" && "${dst}" -ef "${src}" ]]; then
      continue
    fi
    echo "Skill location already in use: ${dst}" >&2
    exit 1
  fi
done

echo "Repo:    ${REPO_ROOT}"
echo "Target:  ${TARGET}"
echo

mkdir -p "${TARGET}"

for skill in "${SKILLS[@]}"; do
  src="${REPO_ROOT}/skills/${skill}"
  dst="${TARGET}/${skill}"
  if [[ -L "${dst}" && "${dst}" -ef "${src}" ]]; then
    echo "already linked: ${dst}"
    continue
  fi
  cp -R "${src}" "${dst}"
  echo "linked  ${dst} -> ${src}"
done

echo
echo "Done. The skills are installed as editable copies. Run this again after pulling updates."
echo "Then invoke any of: ${SKILLS[*]}"
