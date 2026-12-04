# React Native Helper

React Native Helper is a user-invocable GitHub Copilot custom agent for general React Native development. It inspects the project and task, then uses the relevant vendored guidance; it is an agent, **not a skill**. The pinned Callstack Agent Skills and selected complementary Agent Skills are capabilities available to it.

The pinned Callstack snapshot includes `react-native-best-practices`, `react-navigation`, `react-native-tv-best-practices`, `create-react-native-library`, `upgrading-react-native`, `github-actions`, `assess-react-native-migration`, `react-native-brownfield-migration`, and `writing-user-docs`. Selected complementary snapshots add `react-native-engineering` for everyday UI work, `expo-platform-engineering` for Expo/native boundaries, `react-native-testing` for test design, and `mobile-app-qa-proof` for validation evidence. Test runners and device-automation tools are not bundled; use the target project's existing setup.

## Install

### Install React Native Helper in one repository

From the root of the repository where you want to use the helper, run:

```sh
installer=$(curl -fsSL https://raw.githubusercontent.com/HtSpChakradharCholleti/react-native-copilot-agent/main/install.sh) &&
  printf '%s\n' "$installer" | sh -s -- --fetch
```

The installer copies the custom agent and vendored skills into `.github/agents/` and `.github/skills/` in the current repository. It does not download upstream skills. The temporary clone is removed when the command exits. Existing target files cause a clear failure without making changes; to intentionally replace matching files, add `--force` to the installer command.

### Install React Native Helper globally for personal use

To use React Native Helper across your local workspaces in Copilot Chat, run:

```sh
installer=$(curl -fsSL https://raw.githubusercontent.com/HtSpChakradharCholleti/react-native-copilot-agent/main/install.sh) &&
  printf '%s\n' "$installer" | sh -s -- --fetch --global
```

This installs the custom agent in `~/.copilot/agents/` and its vendored skills in `~/.copilot/skills/`. The temporary clone is removed when the command exits. Add `--force` to the installer command to replace existing files.

To install it only in one repository, use the project-specific method above. The agent can read skills from either installation location.

### Remove the global installation

This removes React Native Helper and its vendored skills from `~/.copilot`, including any changes you made to those files. If you installed with `--force` and replaced files that were already there, restore those files from your backup after running this command.

```sh
installer=$(curl -fsSL https://raw.githubusercontent.com/HtSpChakradharCholleti/react-native-copilot-agent/main/install.sh) &&
  printf '%s\n' "$installer" | sh -s -- --fetch --uninstall --global
```

## Use

In GitHub Copilot Chat, select **React Native Helper** from the custom agent picker and describe the task. It inspects the repository, selects the relevant installed skill or skills, and follows the project's conventions.

## Repository structure

```text
.github/
  agents/react-native-helper.agent.md  # Copilot custom agent
  skills/                              # Pinned Callstack and selected skill snapshots, provenance, and licenses
install.sh                             # Conflict-safe local installer
```

Callstack Agent Skills source: https://github.com/callstackincubator/agent-skills

Pinned commit: `59e9d17446a248b21d86f078fcd0bd2d36db1ca4` (vendored 2026-11-27; upstream skill contents unmodified).

## Intentionally update the snapshot

Choose and record a specific Callstack commit, replace the selected skill directories in `.github/skills/` with their contents from that commit, and update `.github/skills/UPSTREAM.md` with the commit and vendoring date. Keep the upstream files unchanged, preserve its license and supporting resources, and update the agent's capability list if skills change. Installation always uses this repository's committed snapshot; it never fetches the latest Callstack skills.
