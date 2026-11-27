# Vendored skills provenance

- Upstream repository: https://github.com/callstackincubator/agent-skills
- Upstream commit: `59e9d17446a248b21d86f078fcd0bd2d36db1ca4`
- Date vendored: 2026-11-27
- Local modifications to upstream skill contents: none

The original nine Callstack skill directories in this folder are copied from the upstream `skills/` directory at the commit above. `LICENSE` is the upstream repository's MIT license for that snapshot. The separate React Native Helper agent and installer are maintained in this repository; selected complementary skill sources are recorded below.

## Selected complementary skills

These additional skill snapshots were selected after the critical review in `docs/react-native-skill-evaluation.md`. They are independent from the Callstack snapshot above.

| Local directory | Upstream source | Commit | License | Date vendored | Local modifications |
|---|---|---|---|---|---|
| `react-native-engineering/` | https://github.com/maxgorriaran/react-native-expo-agent-skills/tree/4207c48a7fa7b3b3a3539042ad008e5b58d3af97/skills/react-native-engineering | `4207c48a7fa7b3b3a3539042ad008e5b58d3af97` | MIT (`LICENSE.txt` preserved in skill) | 2026-11-27 | None |
| `expo-platform-engineering/` | https://github.com/maxgorriaran/react-native-expo-agent-skills/tree/4207c48a7fa7b3b3a3539042ad008e5b58d3af97/skills/expo-platform-engineering | `4207c48a7fa7b3b3a3539042ad008e5b58d3af97` | MIT (`LICENSE.txt` preserved in skill) | 2026-11-27 | None |
| `mobile-app-qa-proof/` | https://github.com/maxgorriaran/react-native-expo-agent-skills/tree/4207c48a7fa7b3b3a3539042ad008e5b58d3af97/skills/mobile-app-qa-proof | `4207c48a7fa7b3b3a3539042ad008e5b58d3af97` | MIT (`LICENSE.txt` preserved in skill) | 2026-11-27 | None |
| `react-native-testing/` (upstream skill name: `testing`) | https://github.com/Neha/rn-developer-skills/tree/eb9f0979a5b63ffcd876ff325a37702992e6bf3d/skills/testing | `eb9f0979a5b63ffcd876ff325a37702992e6bf3d` | MIT (`LICENSE` copied unchanged from repository root) | 2026-11-27 | None; local directory name distinguishes the general RN test guide |

The Max Gorriaran skill directories were copied in full, including their support files and per-skill licenses. The Neha skill's `SKILL.md` and repository `LICENSE` were copied unchanged. Do not fetch newer upstream versions during installation.
