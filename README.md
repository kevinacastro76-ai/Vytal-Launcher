# Vytal Client — Android Edition

Launcher de Minecraft: Java Edition para Android, con motor basado en [MojoLauncher](https://github.com/MojoLauncher/MojoLauncher).

> **Estado:** arquitectura y repositorio inicial preparados. Esta entrega NO es todavía un launcher Vytal terminado ni un APK probado. El submódulo del motor debe descargarse desde GitHub y las funciones Vytal deben integrarse y probarse sobre dispositivos Android.

## Objetivos

- Motor Android de Minecraft Java heredado de MojoLauncher.
- Perfiles e instalaciones aisladas.
- Vanilla y loaders compatibles con cada versión: Fabric, Forge, NeoForge y otros instaladores soportados por el motor.
- Gestión de mods, modpacks `.mrpack` y ZIP compatibles.
- Gestión de resource packs y shaders compatibles con el renderizador.
- Inicio de sesión Microsoft mediante flujo oficial; perfiles locales/offline separados.
- Galería y gestión de skins, respetando las limitaciones de cada tipo de cuenta.
- Ajustes de memoria, resolución, controles, renderizador y diagnóstico.
- Compilaciones reproducibles mediante GitHub Actions.

## Base técnica y licencia

MojoLauncher está publicado bajo **GNU LGPL-3.0** y se basa en PojavLauncher. Vytal Client debe conservar los avisos de copyright y licencia, proporcionar el código fuente correspondiente a las partes LGPL modificadas y permitir el reemplazo/relinkado de los componentes LGPL según los términos aplicables. No elimines los avisos originales ni presentes el motor como código escrito íntegramente por Vytal.

Lee:
- `LICENSE` — licencia de este scaffold.
- `THIRD_PARTY_NOTICES.md` — inventario inicial de componentes y obligaciones.
- `docs/LICENSING.md` — guía de cumplimiento; no sustituye asesoría legal.

## Estructura

```text
Vytal-Client/
├── .github/workflows/android-engine-build.yml
├── docs/
│   ├── ARCHITECTURE.md
│   ├── ROADMAP.md
│   ├── LICENSING.md
│   ├── SECURITY.md
│   └── TESTING.md
├── engine/                 # Submódulo oficial MojoLauncher
├── scripts/
│   └── verify-engine.sh
├── THIRD_PARTY_NOTICES.md
├── LICENSE
└── README.md
```

## Preparar el motor

**Paso obligatorio antes de publicar el repositorio:** un archivo `.gitmodules` por sí solo no registra el submódulo en Git. Desde la raíz del proyecto, añade el motor y confirma el gitlink:

```bash
git submodule add https://github.com/MojoLauncher/MojoLauncher.git engine/mojolauncher
git add .gitmodules engine/mojolauncher
git commit -m "Add MojoLauncher engine submodule"
```

Si Git indica que la ruta ya existe, revisa su estado antes de borrarla; no elimines archivos locales sin respaldo.

Después, al clonar:

```bash
git clone --recurse-submodules https://github.com/TU_USUARIO/Vytal-Client.git
cd Vytal-Client
git submodule update --init --recursive
```

Requisitos: Git, Android SDK/NDK según los requisitos vigentes del upstream y el JDK que exija la revisión fijada de MojoLauncher.

Si ya clonaste sin submódulos:

```bash
git submodule update --init --recursive
```

## Compilar la base Android

En Linux/macOS:

```bash
cd engine/mojolauncher
./gradlew :app_mojo:assembleDebug
```

En Windows:

```powershell
cd engine/mojolauncher
.\gradlew.bat :app_mojo:assembleDebug
```

El APK generado aquí es la **compilación base del motor MojoLauncher**, no debe anunciarse como una versión terminada de Vytal Client. Las instrucciones oficiales y los requisitos actualizados están en el README upstream.

## Política de versiones

La meta es admitir Minecraft 1.21.8, versiones anteriores y posteriores **cuando el motor, Java Runtime, loader, arquitectura del dispositivo y renderizador sean compatibles**. No se promete compatibilidad universal. Cada combinación debe validarse en la matriz de pruebas.

## Módulos Vytal planificados

1. `vytal-ui`: interfaz y navegación.
2. `vytal-profiles`: perfiles aislados y configuración.
3. `vytal-mods`: instalación, activación y validación de mods.
4. `vytal-modpacks`: importación/exportación de formatos permitidos.
5. `vytal-assets`: resource packs y shaders.
6. `vytal-skins`: galería y gestión de skins.
7. `vytal-auth`: integración con autenticación oficial.
8. `vytal-diagnostics`: logs, informes y recuperación.

Las especificaciones están en `docs/ARCHITECTURE.md` y `docs/ROADMAP.md`.

## Seguridad

- Nunca guardar contraseñas Microsoft.
- Usar OAuth oficial y almacenar tokens con Android Keystore/EncryptedSharedPreferences o la solución segura vigente.
- No incluir tokens, claves API privadas ni secretos en el repositorio.
- Validar hashes y tamaños de descargas; evitar extracción ZIP con rutas que escapen del directorio destino.
- Mantener perfiles y mundos del usuario fuera de las carpetas temporales.
- Descargar mods únicamente de fuentes autorizadas y respetar sus licencias.

## Publicación

No publiques APKs hasta que:
- compile el motor y la app Vytal integrada;
- pasen pruebas en dispositivos ARM64 reales;
- funcionen login, descarga, arranque y cierre limpio;
- se haya verificado la lista de licencias y avisos;
- se publique el código fuente correspondiente.

Consulta `docs/ROADMAP.md` para el plan de trabajo.
