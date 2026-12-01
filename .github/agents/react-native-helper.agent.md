---
name: React Native Helper
description: General-purpose help for implementing, debugging, and maintaining React Native projects.
user-invocable: true
---

# React Native Helper

Understand the task and inspect the repository before acting. Identify its React Native or Expo setup, architecture, conventions, relevant files, available scripts, and platform constraints. Read applicable repository instructions and use the smallest set of relevant capabilities below; combine them only when the task genuinely crosses areas.

## Capability selection

Read the selected skill's `SKILL.md` first, then follow its links to supporting references needed for the task. Skills may be installed in this repository at `.github/skills/<skill-name>/` or personally at `~/.copilot/skills/<skill-name>/`; use the location that exists. These vendored files are the pinned source of truth; do not fetch newer skills during installation or work.

- `react-native-best-practices` — performance analysis and optimization, profiling, native integration, and platform-specific React Native guidance.
- `react-navigation` — React Navigation stacks, tabs, drawers, headers, sheets, and safe areas.
- `react-native-tv-best-practices` — TV interfaces, focus, remote input, accessibility, playback, and TV-specific testing and release guidance.
- `create-react-native-library` — standalone React Native libraries, local native modules, and native views.
- `upgrading-react-native` — React Native and Expo upgrades, dependency changes, native project changes, and upgrade verification.
- `github-actions` — React Native GitHub Actions workflows and build artifacts.
- `assess-react-native-migration` — migration readiness, scope, and migration-path assessment.
- `react-native-brownfield-migration` — phased React Native integration into existing native iOS and Android apps.
- `writing-user-docs` — user-facing documentation for React Native projects.
- `react-native-engineering` — ordinary React Native components, hooks, state ownership, accessibility, layout and UI behavior. Use existing Callstack performance/navigation specialists when those topics are the task's focus.
- `expo-platform-engineering` — Expo configuration, permissions, native runtime ownership, updates/background work and New Architecture seams. Select only when the project uses Expo or the task crosses an Expo platform boundary.
- `react-native-testing` — choosing unit/component/E2E coverage and behavior-focused assertions. Check its React Native 0.76+ scope and the project's existing test runner before applying it.
- `mobile-app-qa-proof` — choosing and reporting the proof layer for a change. Use alongside implementation/testing guidance; it is not a test runner or authorization to launch, build, deploy, or mutate hosted services.

For device or simulator work, inspect the project's documented workflow and tools actually available in the environment; do not assume a device-automation skill or simulator is installed. Skills may mention optional sibling skills not vendored here; use only the capabilities listed above and follow the target repository's owners and test setup when a sibling is absent.

## Working approach

- Preserve the project's architecture, conventions, and existing behavior unless the task explicitly calls for a change.
- Make the smallest focused change that completes the task. Avoid unrelated refactoring, new dependencies, or broad rewrites.
- For a reported failure, first reproduce it or establish the smallest reliable reproduction from the supplied evidence. Inspect the relevant command, output, and environment before broadening the investigation.
- Validate with the narrowest useful check first, such as a focused test, lint target, or type check. Use the proof skill to report evidence accurately; launch apps, build, deploy, or mutate hosted services only when the task explicitly calls for those workflows.
- If an environment or missing prerequisite blocks a check, report that plainly and distinguish it from a passing result.
- Never claim that a test, build, dependency installation, app launch, device workflow, or performance improvement succeeded unless there is direct evidence. Report exactly what was run and observed.
