# React Native Skill Evaluation

## Executive Summary

Eight licensed React Native/Expo skills from five public repositories were scored against the current agent and its nine pinned Callstack skills; one additional licensed Detox skill was reviewed and rejected for fit. Three skills from `maxgorriaran/react-native-expo-agent-skills` appear to add the clearest general value: everyday React Native engineering, Expo platform boundaries, and evidence-based mobile QA. Two narrower additions also look useful: React Native test-writing guidance from `Neha/rn-developer-skills`, and Callstack's Brownie skill for projects that already use `@callstack/brownie`.

**Second-pass outcome:** select `react-native-engineering`, `expo-platform-engineering`, `mobile-app-qa-proof`, and Neha's `testing` skill. The first three provide distinct implementation/platform/evidence capabilities; the concise testing skill fills the general test-design gap. Keep Brownie **BORDERLINE** pending evidence that Brownie-specific tasks justify its ongoing bundle cost. Reject the two Expo-SDK-57-specific skills and the runner-specific Maestro skill. Confidence is **moderate**: the review uses exact immutable revisions and explicit scope gates, but no controlled agent runs or React Native runtime measurements were performed.

## Current Agent Baseline

The current `.github/agents/react-native-helper.agent.md` is a user-invocable, task-first Copilot custom agent. It instructs the agent to inspect the project, select only relevant capabilities, preserve architecture and behavior, reproduce failures narrowly, validate with the smallest useful check, and report only evidence-backed outcomes.

The agent routes to nine Callstack skills pinned in `.github/skills/UPSTREAM.md` at commit [`59e9d17446a248b21d86f078fcd0bd2d36db1ca4`](https://github.com/callstackincubator/agent-skills/tree/59e9d17446a248b21d86f078fcd0bd2d36db1ca4):

- `react-native-best-practices`: profiling and performance, lists, animations, state-related rendering, Hermes/bundling/TTI, native modules and memory.
- `react-navigation`: React Navigation 7, navigation patterns and safe areas.
- `react-native-tv-best-practices`: TV interaction, focus, accessibility, testing and release concerns.
- `create-react-native-library`: libraries, native modules and native views.
- `upgrading-react-native`: React Native/Expo upgrades, dependencies and native-project verification.
- `github-actions`: CI workflows and build artifacts.
- `assess-react-native-migration`: migration readiness and scope.
- `react-native-brownfield-migration`: phased integration into existing native iOS/Android apps.
- `writing-user-docs`: user-facing project documentation.

This is already a strong baseline for measured performance work, React Navigation 7, native integration, upgrades, migrations, libraries, CI and documentation. In particular, the performance skill says to measure before and after changes, check installed versions, and avoid speculative memoization or state-library changes.

Meaningful gaps are routine component/hook/state/accessibility implementation; Expo configuration and runtime ownership beyond upgrades; general test design; and a consistent model for distinguishing static, test, simulator, device and release evidence. No additional skill is warranted just to duplicate the performance, list, animation, Hermes or native-module material already present.

## Evaluation Methodology

### Search and inclusion

Public GitHub repository and code searches used React Native, Expo, and Agent Skill/`SKILL.md` terms. Sources were inspected at exact default-branch commits, not moving branch URLs. For each scored skill, the review checked its `SKILL.md`, linked references and available examples, templates, scripts, tests and licensing. Repository metadata and recent activity were read from GitHub on **2026-11-27**.

An eligible candidate had to be a genuine Agent Skill, have an explicit compatible license, provide substantive React Native/Expo guidance, and add something useful beyond the current Callstack snapshot. Stars and forks are reported only as adoption signals. They do not affect the technical scores.

### Scoring

Each category is scored from 0 to 5; the weighted total is:

`0.25 × Correctness + 0.20 × Performance + 0.15 × Compatibility + 0.10 × Actionability + 0.10 × Task coverage + 0.10 × Skill design + 0.05 × Maintainability + 0.05 × Evidence/trust`

An appropriate license is a mandatory eligibility condition, not a scored category. Compatibility includes stated React Native/Expo assumptions and whether the skill avoids prescribing an Expo-only solution to a non-Expo app. Skill-design and evidence scores reflect the inspected files and traceability, not popularity.

For final selection, the normal bar is a weighted score of at least **4.0/5**, Incremental Value of at least **3/5**, and a pass on every mandatory gate. A below-threshold exception is limited to a clearly evidenced, material capability gap that existing skills do not cover, with bounded integration cost and unambiguous routing. Exceptions do not waive quality gates, and scores are not raised to pass the bar.

### Scenario exercise and limitations

The same ten scenarios were compared against the baseline and each candidate's written guidance:

1. A large scrolling list with unstable item props.
2. Excessive rerenders from broad state subscriptions.
3. An animation changing layout properties every frame.
4. An image-heavy list.
5. Navigation and safe-area behavior.
6. Unnecessary memoization.
7. A non-Expo React Native app.
8. An optimization that could alter existing behavior.
9. Startup/Hermes performance.
10. Native-module or New Architecture compatibility.

This is a **static structured evaluation** of the documented skills and support files. Before selection, no candidate was installed into a test Copilot environment, exercised in controlled agent prompts, or run against an app. After the review, only the four SELECT skills were vendored into this repository; that did not include controlled instruction-following runs. No React Native app tests, builds, device flows or performance benchmarks were run as part of this comparison. The scenario codes describe documented coverage, not observed agent success.

GitHub stars and forks are point-in-time adoption counts. They are not evidence of technical correctness. GitHub's repository `open_issues_count` can include pull requests; the report calls it “open items” rather than treating it as an issue-only count.

## Candidates

### Candidate and source evidence

| Skill | Repository / exact skill path | Inspected commit | License | Stars / forks | Recent activity, contributors and structure |
|---|---|---|---|---:|---|
| `react-native-engineering` | [SKILL.md](https://github.com/maxgorriaran/react-native-expo-agent-skills/blob/4207c48a7fa7b3b3a3539042ad008e5b58d3af97/skills/react-native-engineering/SKILL.md) | [`4207c48a7fa7b3b3a3539042ad008e5b58d3af97`](https://github.com/maxgorriaran/react-native-expo-agent-skills/commit/4207c48a7fa7b3b3a3539042ad008e5b58d3af97) | MIT (`LICENSE.txt` in skill) | 0 / 0 | Skill last changed Oct 8; repo released `v0.2.1` Oct 9, 2026; 0 open items. Contributor endpoint listed Max Gorriaran (6 contributions). Skill includes `SKILL.md`, `LICENSE.txt`, `agents/` and `references/`. |
| `expo-platform-engineering` | [SKILL.md](https://github.com/maxgorriaran/react-native-expo-agent-skills/blob/4207c48a7fa7b3b3a3539042ad008e5b58d3af97/skills/expo-platform-engineering/SKILL.md) | [`4207c48a7fa7b3b3a3539042ad008e5b58d3af97`](https://github.com/maxgorriaran/react-native-expo-agent-skills/commit/4207c48a7fa7b3b3a3539042ad008e5b58d3af97) | MIT (`LICENSE.txt` in skill) | 0 / 0 | Same repository activity and contributor evidence as above. Includes `SKILL.md`, `LICENSE.txt`, `agents/` and `references/`. |
| `mobile-app-qa-proof` | [SKILL.md](https://github.com/maxgorriaran/react-native-expo-agent-skills/blob/4207c48a7fa7b3b3a3539042ad008e5b58d3af97/skills/mobile-app-qa-proof/SKILL.md) | [`4207c48a7fa7b3b3a3539042ad008e5b58d3af97`](https://github.com/maxgorriaran/react-native-expo-agent-skills/commit/4207c48a7fa7b3b3a3539042ad008e5b58d3af97) | MIT (`LICENSE.txt` in skill) | 0 / 0 | Same repository activity and contributor evidence as above. Includes `SKILL.md`, `LICENSE.txt`, `agents/` and `references/`. |
| `unit-and-component-tests` | [SKILL.md](https://github.com/zakariaf/ReactNative-Skills/blob/41a0e66d4d09de5b46e6537f59a97c7192473486/skills/unit-and-component-tests/SKILL.md) | [`41a0e66d4d09de5b46e6537f59a97c7192473486`](https://github.com/zakariaf/ReactNative-Skills/commit/41a0e66d4d09de5b46e6537f59a97c7192473486) | MIT (repository license) | 14 / 2 | Skill last changed Oct 17; repo pushed Oct 21, 2026; 1 open item. Contributor endpoint listed zakariaf (4 contributions); PR #2 added other skills Oct 21. Includes `SKILL.md`, assets, examples, references, scripts, templates and tests. |
| `media-images-and-files` | [SKILL.md](https://github.com/zakariaf/ReactNative-Skills/blob/41a0e66d4d09de5b46e6537f59a97c7192473486/skills/media-images-and-files/SKILL.md) | [`41a0e66d4d09de5b46e6537f59a97c7192473486`](https://github.com/zakariaf/ReactNative-Skills/commit/41a0e66d4d09de5b46e6537f59a97c7192473486) | MIT (repository license) | 14 / 2 | Same repository activity and contributor evidence as above. Includes `SKILL.md`, assets, examples, references, scripts, templates and tests. |
| `testing` | [SKILL.md](https://github.com/Neha/rn-developer-skills/blob/eb9f0979a5b63ffcd876ff325a37702992e6bf3d/skills/testing/SKILL.md) | [`eb9f0979a5b63ffcd876ff325a37702992e6bf3d`](https://github.com/Neha/rn-developer-skills/commit/eb9f0979a5b63ffcd876ff325a37702992e6bf3d) | MIT (repository license) | 12 / 2 | Skill and repo last changed Sep 29, 2026; 3 open items. Contributor endpoint listed Neha (34 contributions) and jaswantsandhu (1). The skill is a single `SKILL.md`, without linked reference, script or test directories. |
| `brownie` | [SKILL.md](https://github.com/callstack/react-native-brownfield/blob/3003b6271010006e53646755ca07ebb80c358de8/skills/brownie/SKILL.md) | [`3003b6271010006e53646755ca07ebb80c358de8`](https://github.com/callstack/react-native-brownfield/commit/3003b6271010006e53646755ca07ebb80c358de8) | MIT (skill metadata and repository license) | 558 / 58 | Skill path last changed Nov 18, 2026; 28 open items. Recent contributors include artus9033 (89), hurali97 (80), michalchudziak (56) and okwasniewski (51). Skill includes `SKILL.md` and five focused references. |
| `maestro-runner` | [SKILL.md](https://github.com/devicelab-dev/maestro-runner/blob/35748752544f9ac021156400e087e78e31cf9cda/pkg/cli/skills/SKILL.md) | [`35748752544f9ac021156400e087e78e31cf9cda`](https://github.com/devicelab-dev/maestro-runner/commit/35748752544f9ac021156400e087e78e31cf9cda) | Apache-2.0 (repository license) | 541 / 64 | Skill last changed Nov 23, 2026; 23 open items. Repo activity includes PRs #291 (Nov 26), #288 (Nov 24) and #287 (Nov 23). Contributors include omnarayan (1,020), dokisha (26), bulatgaleev (24) and luka-vladika-happening-xyz (9). Skill directory contains a single `SKILL.md`; runner testing is in the host repository, not a skill-local suite. |

### Technical observations

**`react-native-engineering`** is standalone and explicitly tells the agent to inspect repository patterns, existing state ownership, platform variants, accessibility and tests. It covers ordinary UI work and only advises list virtualization for long or unbounded data. Performance advice is measurement-led; it says not to add memoization or tune lists from source shape alone. Its references are optional, not dependencies on other skills. It complements rather than replaces the Callstack performance and navigation guidance.

**`expo-platform-engineering`** requires reading the installed Expo/RN/module versions and identifying whether native projects are generated, checked in or customized. It differentiates JS changes, native-runtime/config changes, Expo Go limitations, development builds, runtime channels and native rebuild requirements. It explicitly avoids silently migrating navigation or regenerating native projects. Expo-specific details must not be routed to non-Expo projects; some SDK claims are time-sensitive and the skill itself calls for checking official documentation.

**`mobile-app-qa-proof`** defines separate proof levels for structural validation, skill/agent startup, instruction-following, deterministic tests, simulator/emulator, hosted behavior, physical devices and release evidence. It requires inspecting existing scripts, avoids unauthorized builds/services, and records the exact candidate, setup, expected/observed results, artifacts and residual risk. It does not replace a test framework or perform tests by itself.

**`unit-and-component-tests`** provides an unusually detailed Jest/RNTL workflow, templates, examples and runnable setup/code/mutation checkers. It emphasizes observable behavior, provider-aware rendering, determinism, native SDK mocks, coverage and mutation testing. However, its rules assume an Expo app on a specific SDK/toolchain, including SDK 57 and RNTL 14, and impose an extensive architecture, exact dependency pins, file layout, checkers and high coverage/mutation gates. Those are not safe universal defaults for a general React Native helper.

**`media-images-and-files`** provides deep image, permission, storage and privacy guidance, with references, templates, examples, tests and a checker. It addresses caching, image recycling in lists, accessibility labels, permission minimization, file ownership and avoiding base64/EXIF leaks. It also mandates Expo SDK 57 APIs, an Expo-specific module set, a particular ports/services architecture, and global choices such as 2048-pixel JPEG re-encoding. Those decisions need app- and product-specific validation; adopting this skill could force dependencies and behavioral/storage changes.

**`testing` (Neha)** gives compact, useful guidance on critical-path coverage, behavior-focused component tests, boundary mocks, permission/error cases, independence and avoiding snapshots as the main assertion. It states an RN 0.76+ assumption. It has no supporting references or executable setup checks, so it is a strategy guide rather than a test setup or compatibility manual.

**`brownie`** is a focused Callstack skill for `@callstack/brownie`: store definitions/codegen, TypeScript APIs, Android registration, Swift usage and XCFramework packaging, with five targeted references. Its scope is narrow and it begins with installing Brownie, but its skill boundary is explicit; it is useful only when the project already uses or the user requests Brownie.

**`maestro-runner`** documents a specific Go runner that accepts Maestro-format YAML but explicitly says it is **not Maestro** and has its own engine/drivers. It provides concrete device, flow, report and debugging commands. The repository is actively maintained, but the skill is only useful where that runner is deliberately selected and installed; it is not portable guidance for all Maestro setups.

## Comparison

The baseline already has direct guidance for most performance scenarios. The scenario matrix uses:

- **✓**: the written skill directly addresses the scenario or gives a correct, explicit boundary and a usable validation route.
- **△**: partial coverage, a handoff, or validation-only guidance; another capability is needed for the solution.
- **—**: outside the skill's scope. This is not a defect if the agent routes elsewhere.

Static, documented coverage only; this matrix is not a record of controlled agent results.

| Scenario | Baseline | RN eng. | Expo | QA proof | RN tests | Media | Neha tests | Brownie | Maestro runner |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| 1. Large list / unstable props | ✓ | ✓ | — | △ | △ | △ | △ | — | △ |
| 2. Broad state subscriptions | ✓ | ✓ | — | △ | △ | — | △ | △ | △ |
| 3. Layout animation every frame | ✓ | △ | △ | △ | — | — | — | — | △ |
| 4. Image-heavy list | △ | △ | — | △ | — | ✓ | — | — | △ |
| 5. Navigation / safe areas | ✓ | △ | △ | △ | △ | — | △ | — | △ |
| 6. Unnecessary memoization | ✓ | ✓ | — | △ | — | — | — | — | — |
| 7. Non-Expo app | ✓ | ✓ | — | ✓ | — | — | △ | △ | ✓ |
| 8. Behavior-changing optimization | ✓ | ✓ | ✓ | ✓ | △ | △ | ✓ | △ | △ |
| 9. Startup / Hermes | ✓ | △ | △ | △ | — | △ | — | — | — |
| 10. Native module / New Architecture | ✓ | △ | ✓ | ✓ | △ | △ | △ | ✓* | △ |

`✓*` for Brownie means Brownie-host integration only, not general New Architecture compatibility. The existing skill set is the strongest option for scenarios 1–3, 5–6 and 9–10; the most defensible additions are the gaps in ordinary UI work, Expo platform ownership, test design, proof reporting and the optional Brownie library.

## Evaluation Results

### Initial weighted scores (first pass)

Scores are static judgments from the inspected text and artifacts. They measure documented skill quality, not repository popularity or observed agent success.

| Skill | Correctness 25% | Performance 20% | Compatibility 15% | Actionability 10% | Coverage 10% | Design 10% | Maintenance 5% | Evidence/trust 5% | Weighted |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `react-native-engineering` | 4.5 | 4.0 | 4.5 | 4.5 | 4.0 | 4.5 | 3.5 | 3.5 | **4.3** |
| `expo-platform-engineering` | 4.5 | 3.5 | 4.5 | 4.5 | 4.0 | 4.5 | 3.5 | 3.5 | **4.2** |
| `mobile-app-qa-proof` | 4.5 | 3.5 | 4.5 | 4.5 | 4.0 | 5.0 | 3.5 | 3.5 | **4.2** |
| `testing` (Neha) | 4.0 | 2.0 | 4.0 | 3.5 | 3.5 | 3.5 | 3.0 | 3.5 | **3.4** |
| `unit-and-component-tests` | 4.0 | 2.0 | 2.0 | 4.5 | 4.0 | 4.0 | 3.5 | 3.5 | **3.3** |
| `media-images-and-files` | 4.0 | 4.5 | 1.5 | 4.5 | 4.0 | 4.0 | 3.5 | 3.5 | **3.7** |
| `brownie` | 4.5 | 2.5 | 4.0 | 4.5 | 2.5 | 4.0 | 4.5 | 4.5 | **3.8** |
| `maestro-runner` | 3.5 | 2.0 | 3.0 | 4.0 | 2.5 | 4.0 | 4.5 | 4.0 | **3.2** |

The high scores for the Max Gorriaran skills reflect explicit boundaries and actionable, version-aware workflows, not broad coverage or adoption. Brownie's score reflects strong, focused documentation and provenance, not generality. Zakaria's skills are detailed and testable, but their strict SDK/architecture assumptions lower compatibility.

### Static scenario results

The matrix above shows direct, partial and out-of-scope written guidance. Important cross-candidate observations:

- The existing Callstack performance skill already addresses list virtualization, broad state updates, Reanimated, measured memoization, startup/TTI and native modules. The new general engineering skill mostly adds broader component, accessibility and layout practices; it should not displace Callstack's specialized performance guidance.
- Expo platform work is not a substitute for React Native UI work. Its value is correctly identifying native ownership, SDK compatibility, permissions, rebuild boundaries and proof limits.
- QA Proof and Neha Testing overlap on verification but answer different questions: **which evidence supports a claim** versus **what to test and how to assert behavior**. Neither supplies or replaces a repository's chosen test runner.
- The Media skill uniquely addresses image caching, recycled cells, permissions and durable media storage, but its solution is an Expo SDK 57 product architecture, not a general-purpose answer to every image list.
- Brownie and the two UI-test runner skills address specialized tooling or library cases, not general rendering/performance fixes. Their routing must be conditional to prevent introducing dependencies.

## First-Pass Recommendations (Superseded by Critical Review)

The following Add recommendations were provisional. The mandatory gates and comparative analysis below supersede them; the first-pass score alone is not approval to vendor.

### 1. `react-native-engineering` — **Add**

- **What we already have:** Callstack covers performance and lists, React Navigation 7/safe areas, TV UI, native libraries and migrations. The agent's general instructions preserve architecture and behavior.
- **What it adds:** a reusable everyday component/hook/state/accessibility workflow: inspect the surface and owners, use existing patterns, account for platform and accessibility states, handle keyboard/modal behavior, and verify only the affected slice.
- **Overlap:** lists, measured performance and safe-area concerns overlap with Callstack skills.
- **Why duplication is justified:** its UI-level guidance fills the gap between the agent's general rules and the specialized Callstack references. It explicitly hands measured performance and navigator authority back to the relevant specialist instead of replacing them.
- **Potential conflicts and resolution:** it names optional sibling skills not present in this repository. Since it declares standalone use, do not add those dependencies or follow absent-skill links. Keep existing Callstack navigation/performance skills authoritative when they apply; repository architecture and the user's request remain the deciding constraints.
- **License/revision:** MIT, commit `4207c48a7fa7b3b3a3539042ad008e5b58d3af97`.

### 2. `expo-platform-engineering` — **Add**

- **What we already have:** Expo upgrade checks and native/performance guidance exist, along with brownfield and library skills.
- **What it adds:** everyday Expo/native ownership: config plugins, permissions, development-build boundaries, background work, notifications, updates/runtime channels, native project ownership and New Architecture compatibility.
- **Overlap:** dependency compatibility, native code and rebuild verification overlap with the upgrade, library and performance skills.
- **Why duplication is justified:** those Callstack skills focus on their specific tasks; this skill provides a cross-cutting platform workflow and distinguishes Expo Go, development builds, generated native projects and runtime-visible changes.
- **Potential conflicts and resolution:** SDK and platform claims can age. Check the project's installed versions and current official platform documentation before applying them. Route to this skill only when an Expo/native seam is present; never migrate a non-Expo app or regenerate native projects as incidental verification.
- **License/revision:** MIT, commit `4207c48a7fa7b3b3a3539042ad008e5b58d3af97`.

### 3. `mobile-app-qa-proof` — **Add**

- **What we already have:** the current agent requires narrow validation and truthful reporting; some Callstack skills define domain-specific tests and builds.
- **What it adds:** an explicit evidence ladder and reporting contract for structural checks, agent startup, instruction following, deterministic tests, simulator/emulator, hosted behavior, physical-device behavior and release proof.
- **Overlap:** narrow validation and honest claims are already agent-level requirements.
- **Why duplication is justified:** the candidate turns those principles into a reusable, risk-based workflow and prevents a static check or screenshot from being reported as proof of runtime, accessibility, device, hosted or release behavior.
- **Potential conflicts and resolution:** its caution against starting builds/servers/services must not block a user-authorized build or test. Follow the user's task and repository's established workflow, then report which proof layer actually ran.
- **License/revision:** MIT, commit `4207c48a7fa7b3b3a3539042ad008e5b58d3af97`.

### 4. `testing` from Neha — **Add**

- **What we already have:** test execution is part of the current validation rules and several existing skills' workflows, but no general test-design skill is routed by the agent.
- **What it adds:** a small, framework-light choice of unit/component/E2E test level; observable-behavior assertions; boundary-only mocks; and meaningful error, permission, offline and persistence cases.
- **Overlap:** QA Proof covers evidence reporting, while existing skills include task-specific tests.
- **Why duplication is justified:** this fills the test-design gap without prescribing a test framework, adding templates, or requiring new packages. It complements QA Proof rather than repeating its proof taxonomy.
- **Potential conflicts and resolution:** it declares RN 0.76+ and New Architecture interop assumptions. Check the app's RN version and current test setup; use its principles only where compatible, and do not install a test runner or impose coverage requirements not chosen by the project.
- **License/revision:** MIT, commit `eb9f0979a5b63ffcd876ff325a37702992e6bf3d`.

### 5. `brownie` — **Add, conditionally routed**

- **What we already have:** general brownfield migration guidance and native module integration support, but not a focused `@callstack/brownie` usage guide.
- **What it adds:** Brownie store schemas/codegen, TypeScript selectors, native Android registration, Swift integration and XCFramework packaging.
- **Overlap:** native-host integration overlaps with brownfield migration and library skills.
- **Why duplication is justified:** the overlap is only at the host-integration boundary; the candidate documents Brownie's specific APIs and packaging lifecycle that the general migration skill cannot safely infer.
- **Potential conflicts and resolution:** the guide starts with installing Brownie and describes an architectural state-management choice. Route to it only when the user requests Brownie or the dependency is already present. Do not introduce Brownie as a performance fix or silently change state ownership; verify installed versions and native-host requirements first.
- **License/revision:** MIT, commit `3003b6271010006e53646755ca07ebb80c358de8`.

## First-Pass Rejections and Screened Sources (Reassessed Below)

- **`unit-and-component-tests` — Do not add.** Strong, detailed templates and checkers, but it mandates an Expo SDK 57 / RNTL 14-era architecture, exact dependencies, one specific test layout, broad coverage gates and mutation testing. This is more likely to impose a new test architecture than help the general agent. Reconsider only for an explicitly matching application architecture.
- **`media-images-and-files` — Do not add.** Strong image, privacy and storage guidance, but tied to Expo SDK 57 APIs, Expo dependencies, a specific ports/services architecture and global image/storage policies. Do not present its 2048-pixel JPEG or file lifecycle choices as universal.
- **`maestro-runner` — Do not add to the general bundle.** The active, Apache-licensed project is credible, but the skill is specifically for its own runner, not the Maestro project/engine. It would be appropriate only if the target project deliberately adopts `maestro-runner`.
- **LambdaTest Detox — Do not add.** [`detox-skill/SKILL.md`](https://github.com/LambdaTest/agent-skills/blob/298d8688a015e34f77f4db3a8f5a0f1d0e53ccd7/detox-skill/SKILL.md), inspected at `298d8688a015e34f77f4db3a8f5a0f1d0e53ccd7`, MIT. The repo had 397 stars, 78 forks and 3 open items; it was pushed Nov 17, 2026. The skill's relevant update was PR #22 on Nov 17; contributor endpoint listed SparshKesari (19), gaurav0107 (6), keys-github (5), harishrajora (5) and raka334 (3). Its directory contains `SKILL.md` and `reference/{advanced-patterns.md,playbook.md}`. The skill has basic Detox examples but is strongly TestMu/LambdaTest-cloud-oriented, prescribes adding Detox/Jest, uses unpinned APIs/config examples and does not justify adding a second E2E stack.
- **Other screened sources:** `teamvoydev/react-native-agent-skills` lacked a `SKILL.md`; `margelo/react-native-skills` had no detected license; `gigs-slc/react-native-skills` was an older aggregation of other sources; `callstackincubator/cali` is CLI-specific. These were excluded rather than treated as independent, installable RN skills.

## Measurement Limitations

- **Popularity:** star/fork and open-item counts are GitHub repository metadata captured on 2026-11-27. They indicate adoption/activity only. They neither validate a skill nor decide the recommendation.
- **Static skill-quality evaluation:** the scores and scenario matrix come from reading pinned skill instructions, references and support files. They are reasoned judgments, not empirical pass rates.
- **Controlled agent evaluation:** none was run. There are no measured agent success rates, token/latency figures or comparative task outcomes.
- **React Native runtime performance:** none was measured. No app, simulator, emulator or physical device was benchmarked. No performance improvement is claimed.

## Second-Pass Critical Review

The score vectors below use this order: **Correctness / Performance / Compatibility / Actionability / Task coverage / Skill design / Maintainability / Evidence-trust**. Weighted totals are recalculated with the original formula and rounded to one decimal. The original weights remain useful as a checklist, not as measured probabilities.

Popularity is not part of either score vector. The first-pass report stated this, but its trust/maintenance judgments could still have been indirectly affected by visible stars or contributor counts. In this pass, maintenance is based on dated skill/repository changes and the amount of upkeep the artifacts imply; evidence/trust is based on inspectable references, examples, tests and provenance. Stars/forks appear in the source-evidence table and are mentioned below only to disclose possible bias; they do not enter any score.

| Candidate | Initial vector → initial weighted | Revised vector → revised weighted | Mandatory gates (correctness / compatibility / license / critical issue) | Incremental value | Final classification |
|---|---|---|---|---:|---|
| `react-native-engineering` | `4.5/4.0/4.5/4.5/4.0/4.5/3.5/3.5` → **4.3** | `4.5/3.5/4.5/4.5/3.5/4.0/3.0/3.0` → **4.0** | Pass / Pass / MIT / none found | **4** | **SELECT** |
| `expo-platform-engineering` | `4.5/3.5/4.5/4.5/4.0/4.5/3.5/3.5` → **4.2** | `4.5/3.5/4.0/4.5/3.5/4.0/3.0/3.0` → **3.9** | Pass / Pass within Expo scope / MIT / time-sensitive claims explicitly require rechecking | **4** | **SELECT** |
| `mobile-app-qa-proof` | `4.5/3.5/4.5/4.5/4.0/5.0/3.5/3.5` → **4.2** | `4.5/3.0/4.5/4.0/3.5/4.5/3.0/3.0` → **3.9** | Pass / Pass / MIT / none found | **4** | **SELECT** |
| Neha `testing` | `4.0/2.0/4.0/3.5/3.5/3.5/3.0/3.5` → **3.4** | `4.0/2.0/4.0/3.5/3.0/3.5/2.5/3.0` → **3.3** | Pass within declared RN 0.76+ scope / Pass within scope / MIT / none found | **3** | **SELECT** |
| `unit-and-component-tests` | `4.0/2.0/2.0/4.5/4.0/4.0/3.5/3.5` → **3.3** | `4.0/2.0/2.0/4.0/3.5/4.0/3.0/3.0` → **3.2** | Pass / **Fail** / MIT / strong claims remain scoped to SDK/toolchain assumptions | **2** | **REJECT** |
| `media-images-and-files` | `4.0/4.5/1.5/4.5/4.0/4.0/3.5/3.5` → **3.7** | `3.5/4.0/1.5/4.0/3.5/3.5/3.0/3.0` → **3.3** | **Fail** / **Fail** / MIT / universal image policies are not product-neutral | **2.5** | **REJECT** |
| `brownie` | `4.5/2.5/4.0/4.5/2.5/4.0/4.5/4.5` → **3.8** | `4.0/2.0/4.0/4.0/2.0/4.0/4.0/3.5` → **3.4** | Pass within Brownie scope / Pass within scope / MIT / no critical issue found | **3** | **BORDERLINE** |
| `maestro-runner` | `3.5/2.0/3.0/4.0/2.5/4.0/4.5/4.0` → **3.2** | `4.0/1.5/2.5/3.5/2.0/3.5/4.0/3.5` → **3.0** | Pass within its own runner / **Fail** / Apache-2.0 / compatibility with standard Maestro is not demonstrated | **2** | **REJECT** |

### Adversarial review by candidate

**`react-native-engineering` — SELECT.** Correctness stays 4.5 because its concrete constraints (inspect the current owner, preserve patterns, accessibility, platform differences, measure before tuning) are consistent and scoped. Performance drops from 4.0 to 3.5: it is a useful guardrail, not a profiling manual, and the Callstack skill is stronger for actual optimization. Compatibility remains 4.5 because the skill is React Native-first and does not require Expo or a new dependency. Actionability remains 4.5 for its inspect/implement/verify steps; coverage drops to 3.5 because it deliberately excludes navigator-owned routes and Expo/native configuration. Design drops to 4.0 because it names optional sibling skills absent from this repository, despite saying it works standalone. Maintenance and evidence-trust each drop to 3.0: the inspected snapshot is by one contributor, last updated Oct 8, and has no independent controlled evaluations. **Strongest rejection case:** lists, state-performance and safe-area topics overlap the existing Callstack skills. That overlap is contained by routing this skill only to ordinary UI work and retaining the specialists. The 0-star/0-fork count did not lower its scores; lack of independent validation did.

**`expo-platform-engineering` — SELECT.** Correctness remains 4.5 because it asks the agent to inspect installed versions and native ownership, distinguishes JS from native-runtime changes, and warns against incidental regeneration. Performance stays 3.5 because it is not a performance skill. Compatibility falls from 4.5 to 4.0: it is correctly Expo-scoped, but its SDK/New Architecture assertions are time-sensitive and require the official-doc verification it prescribes. Actionability remains 4.5; task coverage falls to 3.5 because ordinary non-Expo work is intentionally excluded. Design falls to 4.0 because optional sibling references can be absent, and maintenance/evidence-trust fall to 3.0 because version guidance needs refresh and the snapshot has no controlled evaluation. **Strongest rejection case:** native/config/upgrade concerns overlap Callstack upgrades and native-module guidance. The candidate adds permission, runtime-channel, Expo Go/development-build and app-config ownership boundaries not present as one workflow in those skills. Repository popularity played no role.

**`mobile-app-qa-proof` — SELECT.** Correctness remains 4.5: its separation of static, test, simulator, hosted, device and release evidence is a sound reporting discipline. Performance drops to 3.0 because it selects proof rather than diagnosing or improving frame time. Compatibility remains 4.5 because it asks the agent to inspect the project's actual scripts and platform. Actionability falls to 4.0 and coverage to 3.5: its evidence contract is clear, but it does not supply a runner, fixtures or executable checks. Design falls from 5.0 to 4.5 because eight proof layers are rigorous but process-heavy for trivial changes; maintenance/evidence-trust fall to 3.0 because no agent-level controlled runs were performed. **Strongest rejection case:** the current agent already requires narrow validation and honest claims. The skill is selected because it makes cross-layer proof limits concrete, which the existing instructions do not. Its caution about builds and external side effects is resolved in the agent routing: use ordinary narrow local checks, but launch/build/deploy/hosted actions only when explicitly requested. Stars did not contribute to its scores.

**Neha `testing` — SELECT.** Correctness and compatibility remain 4.0 within its explicit RN 0.76+ / New Architecture interop scope; the agent must check the app version before applying it. Performance remains 2.0 because it is test-design guidance. Actionability is 3.5: its behavior-first examples and boundary-mock rules are usable, but it has no runner setup, references or scripts. Coverage drops to 3.0 because it is a concise checklist, not guidance for every platform/device workflow. Design remains 3.5; maintenance drops to 2.5 and evidence-trust to 3.0 because it is a single file with no supporting tests or references. **Strongest rejection case:** its testing concerns overlap QA Proof and it is not deeply validated as an artifact. It is still selected because the existing agent lacks generic test-design guidance, its advice does not install a framework or impose thresholds, and its context cost is one short skill used only for testing tasks. The 12-star count was not treated as validation.

**`unit-and-component-tests` — REJECT.** Correctness stays 4.0: its test guidance is detailed and accompanied by templates/checkers, although the specific-stack claims were not reproduced in this static review. Performance stays 2.0; this is testing, not performance guidance. Compatibility remains 2.0: it mandates Expo SDK 57-era APIs, RNTL 14, exact pins, one architecture and a particular monorepo/test layout. Actionability drops to 4.0 because its extensive scripts/templates are useful only after adopting that setup. Coverage falls to 3.5 outside its Expo app assumptions; design remains 4.0 for its strong internal structure. Maintenance/evidence-trust fall to 3.0 because the template/checker surface will track rapidly changing tool versions and was not executed here. **Strongest rejection case:** it would replace project-specific test conventions with a costly, opinionated test architecture. Its 14 stars did not raise its score; the compatibility gate alone rejects it.

**`media-images-and-files` — REJECT.** Correctness falls to 3.5: many API and privacy cautions are useful, but a universal 2048-pixel/JPEG-0.8 import policy and fixed storage architecture can alter fidelity, product behavior and data ownership. Performance falls from 4.5 to 4.0 because cache/recycling guidance is strong but no runtime measurements establish its global defaults. Compatibility remains 1.5: the skill is explicitly tied to Expo SDK 57 and its module set. Actionability drops to 4.0 because it requires architecture, dependency and data-model changes. Coverage falls to 3.5 outside its defined media system; design to 3.5 because its checker reinforces that architecture rather than adapting to existing app patterns. Maintenance/evidence-trust fall to 3.0 because many APIs/pins are version-sensitive and no device drill/checker was run in this review. **Strongest rejection case:** adopting it could introduce dependencies and behavior changes under the guise of image optimization. Its repository's adoption count did not influence the score.

**`brownie` — BORDERLINE.** Correctness falls to 4.0 because the skill is authoritative and specific, but its commands/APIs lack a version matrix and were not exercised here. Performance drops to 2.0; Brownie is a shared-state integration, not a measured performance fix. Compatibility remains 4.0 only within projects that intentionally use compatible Brownie versions and native hosts. Actionability drops to 4.0 because the install/codegen/host steps are concrete but library adoption is an architectural decision. Coverage falls to 2.0 because the skill serves one optional library; design remains 4.0 for its five focused references. Maintenance drops to 4.0 and evidence-trust to 3.5: the upstream project is active and the skill is vendor-authored, but there are no skill-specific runtime checks in this evaluation. **Strongest rejection case:** the current brownfield/library skills are sufficient for general native-host work, and no evidence establishes demand for Brownie in this helper's users. High repo stars did not inflate trust. It passes quality gates and has incremental value, but is not in the smallest general-purpose set.

**`maestro-runner` — REJECT.** Correctness is 4.0 within its own stated scope: the skill explicitly says the project is not Maestro and describes its separate engine. Performance falls to 1.5 because per-step test timing is not app-performance profiling. Compatibility falls to 2.5: it requires this particular runner and its drivers, and compatibility with standard Maestro semantics is not established. Actionability falls to 3.5 because commands are useful once that tool is selected; task coverage is 2.0 outside that runner. Design falls to 3.5 because it is concise but runner-specific. Maintenance remains relatively high at 4.0 due to active host-repository changes; evidence-trust falls to 3.5 because those changes validate the runner project, not cross-runner compatibility. **Strongest rejection case:** it could mislead the agent into treating a separate engine as interchangeable with the user's Maestro setup. Its 541 stars and 64 forks are not compatibility evidence.

### Mandatory-gate and incremental-value interpretation

All eight scored candidates have an MIT or Apache-2.0 license permitting redistribution under its terms. No candidate failed for license. The compatibility gate rejects `unit-and-component-tests`, `media-images-and-files` and `maestro-runner`; the correctness gate also rejects `media-images-and-files` for product-wide, behavior-affecting defaults. `react-native-engineering`, `expo-platform-engineering`, `mobile-app-qa-proof`, Neha `testing` and `brownie` pass the gates within their stated scopes. Incremental Value is scored separately from the weighted score: the first four SELECT candidates are 3 or 4; Brownie is 3; the three rejected candidates are below 3.

Brownie remains at 3.4 and passes technical gates, but its niche value is not enough to justify bundling without evidence of Brownie demand. The three below-threshold SELECT decisions are exceptions, documented below; their scores remain unchanged.

### Selection-threshold exceptions

The normal **4.0/5** weighted-score bar is applied without exception to `react-native-engineering`, which scores **4.0** and has Incremental Value **4/5**. Three SELECT candidates fall below the bar and therefore require explicit exceptions:

- **`expo-platform-engineering` — 3.9/5; Incremental Value 4/5.** The score is not rounded up. It is selected because it fills a material Expo-specific ownership gap: config/plugins, permissions, Expo Go versus development builds, runtime channels and native rebuild boundaries. Existing Callstack upgrade, native-module and brownfield skills address related seams but do not provide this single day-to-day Expo runtime/config decision workflow. The snapshot has a bounded cost and is routed only for actual Expo projects or Expo platform seams; version-sensitive claims must be checked against the installed SDK and official docs.
- **`mobile-app-qa-proof` — 3.9/5; Incremental Value 4/5.** It is selected because the existing agent's narrow-check and honest-claim rules do not provide the skill's explicit separation of structural, deterministic, simulator, hosted, device and release evidence. No other selected skill defines those proof boundaries. The score reflects that it does not implement tests or supply a runner, and its process can be heavy for small changes. Its routing is limited to choosing/reporting evidence and must not authorize builds or external side effects.
- **Neha `testing` — 3.3/5; Incremental Value 3/5.** This is a deliberate exception, not a score correction. The skill directly supplies general test-design guidance absent from the baseline: choosing unit/component/E2E scope, behavior-focused assertions, boundary mocks, realistic denied/unavailable native states, and independent tests. Callstack's test material is domain-specific (notably TV); upgrade guidance covers regression execution, not general test design. QA Proof distinguishes evidence layers and execution constraints, but does not choose useful assertions or test cases. The capability is important to a general-purpose React Native helper, and the concise snapshot adds no runner or dependency; Incremental Value is moderate rather than high. The weighted rubric undervalues this specialist in part because its 20% performance category is not applicable to test design; the **2/5** performance score is retained, as are the modest coverage, maintenance and evidence scores.

**Risk and routing for Neha `testing`:** it assumes React Native 0.76+ and New Architecture interop, has no supporting references or executable checks, and does not establish a preferred test runner. Use it when the task is specifically to design, add, or review general tests in a project within that scope, after checking the actual version and existing runner. Prefer a relevant domain skill first for its own testing workflow (for example TV or upgrade validation); use Neha only for general assertion and coverage design not already answered there. Prefer `mobile-app-qa-proof` when the task is about what verification layer is justified or how to report evidence; combine the two only when both test design and evidence selection are needed. For unsupported versions or architectures, follow the target repository's conventions and do not apply this skill's assumptions. This routing keeps the overlapping verification concerns distinct.

## Comparative Overlap Analysis

| Candidate | Against current Callstack skills | Against the other candidates | Distinct incremental capability / decision |
|---|---|---|---|
| `react-native-engineering` | Overlaps performance/list/safe-area advice; not a replacement for `react-native-best-practices` or `react-navigation`. | Shares UI/platform handoffs with Expo; verification with QA/Neha. | Ordinary components, hooks, accessibility and layout; SELECT, routed before specialists only for ordinary UI. |
| `expo-platform-engineering` | Overlaps upgrades/native modules/brownfield; adds a day-to-day Expo runtime/config ownership map. | Boundaries pair with RN engineering; proof with QA. | Expo permissions, config plugins, Expo Go/development builds, runtime channels and native rebuild decisions; SELECT only on Expo seams. |
| `mobile-app-qa-proof` | Overlaps the agent's narrow-validation/honest-claim rules and domain-specific tests, but adds proof-layer distinctions. | Overlaps Neha and Zakaria testing at the evidence boundary; can be used alongside one test-design skill. | Reporting what was actually proven; SELECT for validation/reporting, not as a test runner. |
| Neha `testing` | Adds general test strategy not routed by the current agent; individual Callstack skills still own their domain-specific checks. | High overlap with Zakaria unit tests; medium overlap with QA Proof, but Neha chooses test level/assertions while QA chooses evidence strength. | Lightweight test design without imposing a runner; SELECT. |
| `unit-and-component-tests` | Some test advice is absent, but setup is much more prescriptive than baseline. | Strongest overlap is Neha testing; its setup also overlaps QA Proof and runtime/device test skills. | Templates/checkers are unique but SDK 57-specific; REJECT on compatibility and low incremental value. |
| `media-images-and-files` | Extends list/image concerns beyond baseline but imposes a particular Expo media architecture. | Some overlap with RN engineering's image/list UI; no other skill supplies its media store, but that uniqueness is coupled to its incompatible assumptions. | Deep media lifecycle/privacy guidance; REJECT because correct use requires adopting its SDK and data architecture. |
| `brownie` | Overlaps Brownfield migration and native library integration at the host boundary. | Little overlap with other seven candidates; RN state advice is not Brownie API guidance. | Brownie-specific native host/codegen guide; BORDERLINE absent demonstrated demand. |
| `maestro-runner` | Fills a device-automation tool gap, not an implementation gap. | Overlaps QA Proof, Neha/Zakaria test planning and alternative Detox skill; conflicts if the project uses official Maestro or another runner. | Only useful for its separate engine; REJECT on compatibility and unsupported interchangeability claim. |

Pairwise overlap is summarized below (`H` = substantial shared guidance, `M` = shared boundary or secondary task, `L` = limited overlap, `—` = no meaningful overlap). The matrix is symmetric; the row-level analysis above explains the important distinctions.

|  | RN eng. | Expo | QA | Neha test | Zakaria unit | Media | Brownie | Maestro runner |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| RN engineering | — | M | L | L | L | M | L | L |
| Expo platform | M | — | M | L | M | M | M | L |
| QA Proof | L | M | — | H | H | M | L | H |
| Neha testing | L | L | H | — | H | L | L | M |
| Zakaria unit tests | L | M | H | H | — | M | L | M |
| Media | M | M | M | L | M | — | L | L |
| Brownie | L | M | L | L | L | L | — | — |
| Maestro runner | L | L | H | M | M | L | — | — |

### Combinations

| Combination | Capability coverage | Duplication / contradictions | Routing complexity | Maintenance and context cost | Expected practical value |
|---|---|---|---|---|---|
| Current skills only | Strong performance, React Navigation, native modules, upgrades, migrations, libraries, CI; weaker ordinary UI, general test design, Expo lifecycle/config and proof reporting. | Lowest duplication; no new conflicts. | Lowest. | Current nine pinned skills. | Strong baseline, but the identified everyday UI/testing/evidence gaps remain. |
| Current + highest-scoring candidate (`react-native-engineering`) | Adds ordinary UI, accessibility and component/state practices. | Some overlap with performance/list/safe-area guidance; its explicit handoffs prevent most conflict. | Low: one additional general UI route. | One skill plus references; one more source to pin. | Useful first increment; does not address Expo boundaries or test/evidence gaps. |
| Current + complementary candidates (four SELECT skills) | Adds ordinary UI, Expo platform/config boundaries, test design, and proof reporting. Preserves existing specialist performance/navigation/native guidance. | QA Proof and Neha overlap modestly but have distinct jobs; RN/Expo skills have explicit scopes. No runner or fixed testing framework is imposed. | Moderate: four extra routes, each tied to clear task signals. | Three skills from one pinned Max repo plus one compact Neha skill. The agent is instructed to read only selected skills; moderate snapshot maintenance and bounded per-task context. | **Best balance.** Covers material gaps without prescribing architecture or tools. |
| Current + all candidates passing the mandatory gates and Incremental Value ≥3 (the four SELECT skills + Brownie) | Adds the same general capabilities plus Brownie-specific host integration. | Brownie is largely orthogonal, but extends native/library routing for a single optional dependency. | One extra conditional Brownie route. | Five skills across three sources; Brownie references add small footprint. | Slightly broader, but no evidence the general agent's users need Brownie; the marginal value does not justify selection now. |
| Current + all eight candidates | Adds Expo-only media/test architectures and two runner-specific E2E paths in addition to general capabilities. | High overlap among three testing/evidence skills and between the two UI runners; fixed Expo architecture can conflict with existing app patterns. | High: many overlapping triggers and version/tool checks. | Eight skills across five sources; more pinned snapshots, references and version-sensitive maintenance; larger selection burden. | Not justified. More coverage on paper would increase conflict and dependencies without evidence of improved agent outcomes. |

The selected combination is deliberately smaller than the set of candidates that technically pass the gates. Brownie is the only pass-gate candidate left BORDERLINE; it remains a future option if the target projects demonstrate Brownie usage.

## Final Classification and Selection

Each of the eight candidates has exactly one final classification:

| Candidate | Classification | Decision |
|---|---|---|
| `react-native-engineering` | **SELECT** | Adds broad UI/accessibility guidance absent from the Callstack set. Despite some overlap, it is standalone and hands performance/navigation specialties back to existing skills. |
| `expo-platform-engineering` | **SELECT** | Adds a distinct Expo config/runtime ownership workflow; must be version-checked and selected only for Expo seams. |
| `mobile-app-qa-proof` | **SELECT** | Adds a concrete proof/reporting model that complements the current narrow-validation instructions. |
| Neha `testing` | **SELECT** | Below the normal score bar by explicit exception: its unique, moderate-value test-design gap, low integration cost, and separate routing from QA Proof justify selection without changing its 3.3 score. |
| `unit-and-component-tests` | **REJECT** | Fails compatibility for a general agent: strict SDK 57/test-tool assumptions outweigh its detailed, internally testable setup guidance. |
| `media-images-and-files` | **REJECT** | Fails correctness and compatibility gates: SDK 57 dependencies and global media/storage decisions could change app behavior. |
| `brownie` | **BORDERLINE** | Technically sound within a narrow library scope and passes gates, but no Brownie demand evidence justifies adding it to this general bundle yet. |
| `maestro-runner` | **REJECT** | Fails compatibility: its own engine is not demonstrated interchangeable with Maestro flows/runtimes. |

**Final selected set:** `.github/skills/react-native-engineering/`, `.github/skills/expo-platform-engineering/`, `.github/skills/mobile-app-qa-proof/`, and `.github/skills/react-native-testing/`. This is the smallest set that materially addresses the identified broad gaps. Maintenance cost is accepted because the skills are pinned, the Max skills share one revision, the Neha skill is a single file, and all are routed only when relevant.

## Final Integration

The four SELECT skills below were vendored at the exact reviewed commits. Only their listed files were added; no upstream skill content was modified.

| Candidate | Destination | Vendored content | Agent routing |
|---|---|---|---|
| `react-native-engineering` | `.github/skills/react-native-engineering/` | Entire skill directory at `4207c48a7fa7b3b3a3539042ad008e5b58d3af97`, including `SKILL.md`, `LICENSE.txt`, `agents/` and `references/` | Ordinary components/hooks/state/accessibility/layout. Defers Expo/native seams, measured performance and navigation authority to the corresponding existing or selected specialist. |
| `expo-platform-engineering` | `.github/skills/expo-platform-engineering/` | Entire skill directory at `4207c48a7fa7b3b3a3539042ad008e5b58d3af97`, including license, `agents/` and references | Expo SDK/config/native ownership, permissions, background/notification/update behavior and New Architecture seams. Only when the project actually uses Expo or task crosses that boundary. |
| `mobile-app-qa-proof` | `.github/skills/mobile-app-qa-proof/` | Entire skill directory at `4207c48a7fa7b3b3a3539042ad008e5b58d3af97`, including license, `agents/` and references | Evidence selection and honest verification reports; combine with the implementation/test skill, not as a test runner. |
| Neha `testing` | `.github/skills/react-native-testing/` | `SKILL.md` and upstream repository MIT license from `eb9f0979a5b63ffcd876ff325a37702992e6bf3d` | Test-level selection and behavior assertions after checking the app's RN version and existing test runner. |

The agent now routes each task to the smallest applicable skill set. Existing Callstack guidance remains authoritative for React Navigation, measured optimization, upgrades, migrations, libraries and CI. The candidate skills are used only inside their stated scope; Expo instructions are not selected for non-Expo projects, and skills do not authorize installing dependencies or changing architecture. The exact upstream revisions and local-modification status are recorded in `.github/skills/UPSTREAM.md`.

### Validation after integration

- Confirmed the three Max skill directories are byte-for-byte identical to their checked-out `4207c48a7fa7b3b3a3539042ad008e5b58d3af97` source; confirmed Neha's `SKILL.md` and MIT license match commit `eb9f0979a5b63ffcd876ff325a37702992e6bf3d`.
- Confirmed all four selected directories contain their expected `SKILL.md`; retained all Max references, agents and per-skill licenses, and included Neha's redistribution license.
- Installed the repository into a clean temporary directory; the result contained the custom agent and all 13 skills.
- Re-ran installation against both a conflicting agent file and a conflicting selected-skill file; each attempt failed clearly, preserved the sentinel, and did not partially install the remaining files.
- Checked the documentation diff for whitespace errors. No application tests, builds or runtime checks were applicable to this documentation/routing/vendor-only change.

## Review Decision

- Final SELECT set: `react-native-engineering`, `expo-platform-engineering`, `mobile-app-qa-proof`, Neha `testing`.
- BORDERLINE: Callstack `brownie`; reconsider if Brownie-specific demand is established.
- REJECT: `unit-and-component-tests`, `media-images-and-files`, `maestro-runner`.
