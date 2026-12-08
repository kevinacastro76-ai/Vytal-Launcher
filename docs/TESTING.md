# Test plan

## Device coverage
- ARM64 low-memory Android device.
- ARM64 mid-range device.
- ARM64 high-end device.
- Different Android API levels supported by the pinned engine revision.
- GPU/driver variants where available.

## Required smoke tests
1. Fresh install and first launch.
2. Download and launch a clean Vanilla profile.
3. Close game and relaunch.
4. Download and launch a supported Fabric profile.
5. Test supported Forge and NeoForge combinations independently.
6. Import a known-good `.mrpack`.
7. Install, disable and remove a test mod.
8. Import and enable a resource pack.
9. Test a shader only on a renderer/device combination known to support it.
10. Sign in and out using the official Microsoft flow.
11. Verify offline/local profile labeling and behavior.
12. Verify skin preview and account skin update separately.
13. Interrupt downloads and resume.
14. Upgrade app without losing worlds or profiles.
15. Export logs and verify secrets are redacted.

A feature is not marked supported until the relevant test passes on a real device.
