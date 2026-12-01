#!/bin/sh
set -eu

usage() {
  printf 'Usage: %s [--global] [--force]\n' "$0" >&2
}

force=0
global_install=0
while [ "$#" -gt 0 ]; do
  case "$1" in
    --force) force=1 ;;
    --global) global_install=1 ;;
    *)
      usage
      exit 2
      ;;
  esac
  shift
done

source_dir=$(CDPATH= cd "$(dirname "$0")" && pwd)
agent_source="$source_dir/.github/agents/react-native-helper.agent.md"
skills_source="$source_dir/.github/skills"
if [ "$global_install" -eq 1 ]; then
  destination=${HOME:?HOME must be set for a global installation}
  skills_target="$destination/.copilot/skills"
else
  destination=$(pwd -P)
  agent_target="$destination/.github/agents/react-native-helper.agent.md"
  skills_target="$destination/.github/skills"
fi

if [ "$force" -eq 0 ]; then
  conflict=0
  if [ "$global_install" -eq 0 ] && { [ -e "$agent_target" ] || [ -L "$agent_target" ]; }; then
    printf 'Conflict: %s already exists (use --force to overwrite).\n' "$agent_target" >&2
    conflict=1
  fi
  for skill_source in "$skills_source"/*; do
    [ -e "$skill_source" ] || continue
    skill_target="$skills_target/$(basename "$skill_source")"
    if [ -e "$skill_target" ] || [ -L "$skill_target" ]; then
      printf 'Conflict: %s already exists (use --force to overwrite).\n' "$skill_target" >&2
      conflict=1
    fi
  done
  if [ "$conflict" -ne 0 ]; then
    printf 'Nothing was installed.\n' >&2
    exit 1
  fi
fi

if [ "$global_install" -eq 1 ]; then
  mkdir -p "$skills_target"
else
  mkdir -p "$destination/.github/agents" "$skills_target"
  cp "$agent_source" "$agent_target"
fi
for skill_source in "$skills_source"/*; do
  [ -e "$skill_source" ] || continue
  cp -R "$skill_source" "$skills_target/"
done

if [ "$global_install" -eq 1 ]; then
  printf 'Installed vendored skills into %s\n' "$skills_target"
else
  printf 'Installed React Native Helper and vendored skills into %s\n' "$destination"
fi
