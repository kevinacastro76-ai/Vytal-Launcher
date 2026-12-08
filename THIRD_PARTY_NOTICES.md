# Third-party notices — initial inventory

This is an initial inventory based on the MojoLauncher project's published
README and repository metadata. It is not a complete SBOM. Re-check the exact
revision and every bundled artifact before each release.

| Component | Reported license | Notes |
|---|---|---|
| MojoLauncher | LGPL-3.0 | Main Android launcher engine; retain notices and comply with LGPL |
| PojavLauncher | LGPL-3.0 | Upstream lineage; preserve relevant notices |
| Android support libraries | Apache-2.0 | Verify exact dependencies |
| Holy GL4ES | MIT | Renderer component; verify version and notices |
| OpenJDK builds | GPLv2 (with applicable Classpath Exception where provided) | Include exact runtime notices/source obligations |
| GLFW | zlib | Verify bundled version |
| SDL | zlib | Verify bundled version |
| LWJGL 2/3 | BSD-3-Clause | Verify exact artifacts |
| mojoexec | MIT | Native process helper |
| Mesa | MIT (component-specific licensing may vary) | Generate a component-level inventory |
| pro-grade | Apache-2.0 | Verify exact version |
| Authlib-Injector | AGPL-3.0 | Do not bundle or enable without reviewing obligations and intended use |
| OpenAL Soft | LGPL | Verify exact version and notices |
| Oboe | Apache-2.0 | Verify exact version |

## Release gate

Before distributing a binary:
1. Pin the exact upstream commit and submodule revisions.
2. Generate an SBOM (CycloneDX or SPDX) from the resolved dependencies.
3. Include all license texts and copyright notices required by each dependency.
4. Provide corresponding source for modified LGPL components as required.
5. Ensure users can replace/relink LGPL components where the license requires it.
6. Review GPL/AGPL components individually; do not assume every dependency can be bundled under the scaffold's MIT license.
7. Do not bundle Minecraft game assets or proprietary game files. Users obtain game files through legitimate channels.
