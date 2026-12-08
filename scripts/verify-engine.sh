#!/usr/bin/env sh
set -eu
ENGINE_DIR="engine/mojolauncher"
if [ ! -f "$ENGINE_DIR/gradlew" ] || [ ! -d "$ENGINE_DIR/app_mojo" ]; then
  echo "MojoLauncher submodule missing. Run: git submodule update --init --recursive" >&2
  exit 1
fi
echo "MojoLauncher engine checkout detected."
git -C "$ENGINE_DIR" rev-parse HEAD
