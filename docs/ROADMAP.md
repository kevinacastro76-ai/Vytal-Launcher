# Roadmap

This roadmap is a development plan, not a claim that these features already work.

## Phase 0 — repository and engine baseline
- [x] Create repository scaffold and architecture.
- [x] Add official MojoLauncher as a Git submodule.
- [ ] Pin and record a tested upstream commit.
- [ ] Build upstream debug APK in CI.
- [ ] Record supported Android SDK/JDK/NDK versions from the pinned upstream revision.

## Phase 1 — Vytal identity and shell
- [ ] Replace app name, icons, colors and strings without removing upstream notices.
- [ ] Add Vytal navigation shell.
- [ ] Add About, licenses, privacy and diagnostics screens.
- [ ] Verify application ID, signing and update strategy.

## Phase 2 — profile and version foundation
- [ ] Isolated game directories.
- [ ] Version catalog and installer state.
- [ ] Java runtime compatibility checks.
- [ ] Vanilla launch regression tests.
- [ ] Fabric / Forge / NeoForge compatibility tests where supported upstream.

## Phase 3 — accounts and skins
- [ ] Official Microsoft sign-in flow.
- [ ] Secure token persistence and logout.
- [ ] Explicit local/offline profile mode.
- [ ] Skin preview and PNG validation.
- [ ] Official account skin management where permitted by current APIs.
- [ ] Document limitations of in-game live skin switching.

## Phase 4 — mods and modpacks
- [ ] Per-profile mod list.
- [ ] Enable/disable/remove with confirmation.
- [ ] Dependency and loader checks.
- [ ] Modrinth API integration.
- [ ] `.mrpack` import/export.
- [ ] Safe ZIP extraction and integrity validation.
- [ ] CurseForge export handling only through permitted flows.

## Phase 5 — assets and graphics
- [ ] Resource pack manager.
- [ ] Shader pack manager.
- [ ] Renderer compatibility matrix.
- [ ] Low/medium/high graphics presets.
- [ ] Device-specific stability testing.

## Phase 6 — release quality
- [ ] ARM64 device matrix.
- [ ] Crash-free launch/exit tests.
- [ ] Upgrade and rollback tests.
- [ ] SBOM and license audit.
- [ ] Privacy/security review.
- [ ] Signed release APK/AAB and source archive.
