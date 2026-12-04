#!/bin/sh
set -eu

usage() {
  printf 'Usage: %s [--fetch] [--global] [--force] | %s [--fetch] --uninstall --global\n' "$0" "$0" >&2
}

force=0
global_install=0
uninstall=0
fetch=0
while [ "$#" -gt 0 ]; do
  case "$1" in
    --force) force=1 ;;
    --global) global_install=1 ;;
    --uninstall) uninstall=1 ;;
    --fetch) fetch=1 ;;
    *)
      usage
      exit 2
      ;;
  esac
  shift
done

if [ "$uninstall" -eq 1 ] && { [ "$global_install" -ne 1 ] || [ "$force" -eq 1 ]; }; then
  usage
  exit 2
fi

if [ "$fetch" -eq 1 ]; then
  tmp_dir=$(mktemp -d "${TMPDIR:-/tmp}/react-native-copilot-agent.XXXXXXXX")
  trap 'rm -rf "$tmp_dir"' 0
  git clone --depth 1 https://github.com/HtSpChakradharCholleti/react-native-copilot-agent.git "$tmp_dir/repo"
  source_dir="$tmp_dir/repo"
else
  source_dir=$(CDPATH= cd "$(dirname "$0")" && pwd)
fi
agent_source="$source_dir/.github/agents/react-native-helper.agent.md"
skills_source="$source_dir/.github/skills"
if [ "$global_install" -eq 1 ]; then
  destination=${HOME:?HOME must be set for a global installation}
  agent_target="$destination/.copilot/agents/react-native-helper.agent.md"
  skills_target="$destination/.copilot/skills"
else
  destination=$(pwd -P)
  agent_target="$destination/.github/agents/react-native-helper.agent.md"
  skills_target="$destination/.github/skills"
fi

if [ "$uninstall" -eq 1 ]; then
  rm -f "$agent_target"
  for skill_source in "$skills_source"/*; do
    [ -e "$skill_source" ] || continue
    rm -rf "$skills_target/$(basename "$skill_source")"
  done
  printf 'Removed React Native Helper and vendored skills from %s/.copilot\n' "$destination"
  exit 0
fi

if [ "$force" -eq 0 ]; then
  conflict=0
  if [ -e "$agent_target" ] || [ -L "$agent_target" ]; then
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

mkdir -p "$(dirname "$agent_target")" "$skills_target"
cp "$agent_source" "$agent_target"
for skill_source in "$skills_source"/*; do
  [ -e "$skill_source" ] || continue
  cp -R "$skill_source" "$skills_target/"
done

if [ "$global_install" -eq 1 ]; then
  printf 'Installed React Native Helper and vendored skills into %s\n' "$destination/.copilot"
else
  printf 'Installed React Native Helper and vendored skills into %s\n' "$destination"
fi
