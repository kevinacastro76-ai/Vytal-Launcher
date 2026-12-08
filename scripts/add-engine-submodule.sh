#!/usr/bin/env sh
set -eu
if [ -e engine/mojolauncher/.git ] || git submodule status engine/mojolauncher >/dev/null 2>&1; then
  echo "El submódulo ya parece estar configurado. Revisa git submodule status."
  exit 0
fi
mkdir -p engine
git submodule add https://github.com/MojoLauncher/MojoLauncher.git engine/mojolauncher
git add .gitmodules engine/mojolauncher
echo "Ahora revisa los cambios y confirma: git commit -m 'Add MojoLauncher engine submodule'"
