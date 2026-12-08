# Vytal Client architecture

## Design principle

Keep the upstream Minecraft execution engine as an independently updateable submodule. Vytal-owned features should be implemented as separate Android modules/adapters and call documented engine APIs. Avoid invasive engine changes until a concrete requirement cannot be met through an adapter.

## Layers

```text
┌─────────────────────────────────────────────┐
│ Vytal UI (Android / Compose or upstream UI) │
├─────────────────────────────────────────────┤
│ Feature modules                             │
│ Profiles · Mods · Modpacks · Skins · Auth   │
│ Assets · Settings · Diagnostics             │
├─────────────────────────────────────────────┤
│ Vytal domain layer                          │
│ Use cases · validation · repositories       │
├─────────────────────────────────────────────┤
│ Engine adapter                              │
│ version install · launch · logs · runtime   │
├─────────────────────────────────────────────┤
│ MojoLauncher engine (LGPL-3.0 submodule)    │
├─────────────────────────────────────────────┤
│ Android · Java runtime · graphics backend   │
└─────────────────────────────────────────────┘
```

## Suggested package namespace

Use `com.vytal.client` for new Vytal-owned Android code. Do not rename upstream packages in bulk; that creates unnecessary merge conflicts and can break native/JNI integration.

## Feature boundaries

### Profiles
- One profile maps to one game directory/instance.
- Store version ID, loader, Java requirement, memory settings, renderer preference and enabled content.
- Use atomic writes and schema migrations.
- Never silently move or delete worlds, screenshots, options or saves.

### Version and loader installation
- Resolve version metadata from official metadata and loader-specific installers.
- Validate required Java major version and architecture before launch.
- Treat Forge, NeoForge, Fabric, Quilt and OptiFine as separate compatibility paths.
- Never assume all loaders support every Minecraft version or can coexist.
- Do not advertise a loader as installed until its libraries and launch metadata pass validation.

### Mods
- A mod is scoped to one profile.
- Check Minecraft version, loader, dependencies, file integrity and duplicate IDs.
- Provide enable/disable by moving files into a managed disabled area, not by modifying JAR contents.
- Preserve user-added files and show conflicts before replacing anything.

### Modpacks
- Prioritize Modrinth `.mrpack` support.
- Parse manifests, dependencies and overrides safely.
- ZIP extraction must block path traversal, symlinks escaping the destination, oversized entries and decompression bombs.
- CurseForge exports may have licensing and download restrictions; do not bypass them or scrape restricted endpoints.

### Resource packs and shaders
- Keep resource packs separate from shader packs.
- Detect supported renderer and game version.
- Explain that shader support depends on GPU, driver, renderer, loader and shader implementation.
- Do not promise all shaders work on Android.

### Authentication
- Microsoft sign-in must use the supported official OAuth/device authorization flow and current platform requirements.
- Never ask for or store a Microsoft password.
- Store refresh/access tokens using Android secure storage; support logout and token revocation where available.
- Offline/local profiles are for local testing and must be clearly labeled. They do not grant premium entitlements or bypass online-mode server authentication.

### Skins
- Premium account skin changes must use official account services and their current authorization requirements.
- Local/offline skin previews are local-only unless a compatible client-side mod/server supports them.
- Distinguish “preview in launcher”, “account skin change” and “in-game live change”; these are different capabilities.

### Diagnostics
- Collect logs with user consent.
- Redact access tokens, UUID-linked sensitive data where appropriate, file paths and other secrets before sharing.
- Provide copy/export logs and crash summary.

## Stability strategy

- Keep a known-good upstream commit pinned.
- Upgrade engine in a separate branch and run the device matrix before merging.
- Use WorkManager for resumable downloads and checksum verification.
- Use a single install lock per profile.
- Never modify a profile while its game process is running.
- Keep backups before migrations.
- Avoid aggressive memory defaults; expose conservative presets and detect available memory.
