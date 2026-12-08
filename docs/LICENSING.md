# Licensing and redistribution

This repository combines original Vytal documentation/scaffold files with an upstream engine distributed under LGPL-3.0 and additional third-party components.

## Required approach

- Keep MojoLauncher as a clearly identified upstream component.
- Keep its copyright headers, license text, notices and source history.
- Do not apply the MIT license in this repository to upstream files.
- For modifications to LGPL-covered files, publish the corresponding source and preserve users' rights under LGPL-3.0.
- Provide a written offer or equivalent source access as required by the applicable LGPL version and distribution method.
- Keep relinkability/replacement requirements in mind for distributed binaries.
- Preserve notices for all third-party libraries and native components.
- Audit GPL/AGPL dependencies separately; their obligations may affect how components are distributed.
- Do not redistribute Minecraft's proprietary game files, assets or account credentials.

## Practical repository layout

When upstream files are present, keep their original license headers. Store Vytal-owned modules in a separate namespace and keep a `THIRD_PARTY_NOTICES.md` plus a machine-readable SBOM.

This document is a project checklist, not legal advice. Have the final distribution model reviewed before public release.
