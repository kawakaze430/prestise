# Dependency audit

The source pins are recorded in [VERSIONS.lock](VERSIONS.lock). Cargo, Pub, pnpm and Go use their ordinary public registries for registry dependencies. GitHub-form Go module names in `vendor/auth/go.mod` are module identifiers resolved through the standard Go proxy. Package metadata links do not participate in dependency resolution.

The root `docker-compose.local.yml` is the local-source deployment. Vendored upstream Compose files and relocated vendor workflows retain upstream reference settings.

The desktop uses the AppFlowy-Cloud client at `592f644` for `client-api/collab-sync`. The server stays on Cloud `0.9.64`. Each uses its own Collab snapshot. The desktop-client snapshot also uses the desktop Collab paths when opened as a Cargo workspace.

The two application Cargo lockfiles and the Flutter lockfile use local sources for these imports. The `url_protocol` snapshot follows the previously resolved lockfile commit because GitHub could not resolve the manifest’s `737681d` pin. The RocksDB wrapper includes RocksDB and Snappy at the upstream gitlink commits as ordinary source files. The desktop-client invalid OAuth test uses synthetic tokens in place of the upstream captured credentials.

## Local dependencies

| File | Dependency or use | Source |
| --- | --- | --- |
| `frontend/appflowy_flutter/pubspec.yaml` | `appflowy_board` | `../../vendor/appflowy-board` |
| `frontend/appflowy_flutter/pubspec.yaml` | `appflowy_editor` | `../../vendor/appflowy-editor` |
| `vendor/AppFlowy-Chat/package.json` | `@appflowyinc/editor` | `file:../AppFlowy-Web-Editor` |
| `vendor/AppFlowy-Web/package.json` | `@appflowyinc/ai-chat` | `file:../AppFlowy-Chat` |
| `vendor/AppFlowy-Web/package.json` | `@appflowyinc/editor` | `file:../AppFlowy-Web-Editor` |
| `frontend/rust-lib/Cargo.toml` | `client-api` | `../../vendor/AppFlowy-Cloud-desktop-client/libs/client-api` |
| `frontend/rust-lib/Cargo.toml` | `client-api-entity` | `../../vendor/AppFlowy-Cloud-desktop-client/libs/client-api-entity` |
| `frontend/rust-lib/Cargo.toml` | `workspace-template` | `../../vendor/AppFlowy-Cloud-desktop-client/libs/workspace-template` |
| `frontend/rust-lib/Cargo.toml` | Eight `collab*` crates | `../../vendor/AppFlowy-Collab-desktop/<crate>` |
| `frontend/rust-lib/Cargo.toml` | `rocksdb` | `../../vendor/rust-rocksdb` |
| `frontend/rust-lib/Cargo.toml` | `langchain-rust` | `../../vendor/langchain-rust` |
| `vendor/AppFlowy-Cloud/Cargo.toml` | Eight `collab*` crates | `../AppFlowy-Collab-cloud/<crate>` |
| `vendor/AppFlowy-Cloud-desktop-client/Cargo.toml` | Seven `collab*` patches for standalone workspace use | `../AppFlowy-Collab-desktop/<crate>` |
| `vendor/AppFlowy-Collab-{desktop,cloud}/Cargo.toml` | `rocksdb` patch for standalone workspace use | `../rust-rocksdb` |
| `vendor/rust-rocksdb/librocksdb-sys/build.rs` | RocksDB native sources | `rocksdb/` |
| `vendor/rust-rocksdb/librocksdb-sys/build.rs` | Snappy native sources | `snappy/` |
| `frontend/appflowy_flutter/pubspec.yaml` | `appflowy_editor_plugins` | `../../vendor/flutter/AppFlowy-plugins/packages/appflowy_editor_plugins` |
| `frontend/appflowy_flutter/pubspec.yaml` | `auto_updater` | `../../vendor/flutter/auto_updater/packages/auto_updater` |
| `frontend/appflowy_flutter/pubspec.yaml` | `auto_updater_macos` | `../../vendor/flutter/auto_updater/packages/auto_updater_macos` |
| `frontend/appflowy_flutter/pubspec.yaml` | `auto_updater_platform_interface` | `../../vendor/flutter/auto_updater/packages/auto_updater_platform_interface` |
| `frontend/appflowy_flutter/pubspec.yaml` | `calendar_view` | `../../vendor/flutter/flutter_calendar_view` |
| `frontend/appflowy_flutter/pubspec.yaml` | `flutter_cache_manager` | `../../vendor/flutter/flutter_cache_manager/flutter_cache_manager` |
| `frontend/appflowy_flutter/pubspec.yaml` | `flutter_emoji_mart` | `../../vendor/flutter/emoji_mart` |
| `frontend/appflowy_flutter/pubspec.yaml` | `reorderable_tabbar` | `../../vendor/flutter/reorderable_tabbar` |
| `frontend/appflowy_flutter/pubspec.yaml` | `sheet` | `../../vendor/flutter/modal_bottom_sheet/sheet` |
| `frontend/appflowy_flutter/pubspec.yaml` | `unsplash_client` | `../../vendor/flutter/unsplash_client` |
| `frontend/appflowy_flutter/pubspec.yaml` | `url_protocol` | `../../vendor/flutter/flutter_url_protocol` |
| `frontend/appflowy_flutter/pubspec.yaml` | `window_manager` | `../../vendor/flutter/window_manager/packages/window_manager` |

## External Git dependencies in standalone upstream examples

These examples sit outside the desktop and Cloud dependency graphs.

| File | Dependency | Source |
| --- | --- | --- |
| `vendor/appflowy-editor/example/pubspec.yaml` | `appflowy_editor_sync_plugin` | `https://github.com/Musta-Pollo/appflowy_editor_sync_plugin.git ref=main` |
| `vendor/appflowy-editor/example/pubspec.yaml` | `appflowy_editor_plugins` | `https://github.com/AppFlowy-IO/AppFlowy-plugins.git path=packages/appflowy_editor_plugins ref=ca82890` |
| `vendor/flutter/AppFlowy-plugins/packages/appflowy_editor_plugins/example/pubspec.yaml` | `appflowy_editor` | `https://github.com/AppFlowy-IO/appflowy-editor.git ref=6ae9159` |

## Docker Git fetches and prebuilt AppFlowy references

| File | Dependency or use | Source |
| --- | --- | --- |
| `vendor/AppFlowy-Cloud/docker/gotrue/Dockerfile:4` | `Git or tool download` | `RUN git clone https://github.com/AppFlowy-IO/auth.git --depth 1 --branch 0.8.0` |
| `vendor/AppFlowy-Cloud/docker/web/Dockerfile:9` | `Git or tool download` | `RUN git clone --depth 1 --branch ${VERSION} https://github.com/AppFlowy-IO/AppFlowy-Web.git .` |
| `vendor/AppFlowy-Cloud/docker-compose-ci.yml:64` | `prebuilt AppFlowy image` | `image: appflowyinc/gotrue:${GOTRUE_VERSION:-latest}` |
| `vendor/AppFlowy-Cloud/docker-compose-ci.yml:158` | `prebuilt AppFlowy image` | `image: appflowyinc/appflowy_cloud:${APPFLOWY_CLOUD_VERSION:-latest}` |
| `vendor/AppFlowy-Cloud/docker-compose-ci.yml:168` | `prebuilt AppFlowy image` | `image: appflowyinc/admin_frontend:${APPFLOWY_ADMIN_FRONTEND_VERSION:-latest}` |
| `vendor/AppFlowy-Cloud/docker-compose-ci.yml:187` | `prebuilt AppFlowy image` | `image: appflowyinc/appflowy_ai_premium:${APPFLOWY_AI_VERSION:-latest}` |
| `vendor/AppFlowy-Cloud/docker-compose-ci.yml:208` | `prebuilt AppFlowy image` | `image: appflowyinc/appflowy_worker:${APPFLOWY_WORKER_VERSION:-latest}` |
| `vendor/AppFlowy-Cloud/docker-compose-dev.yml:37` | `prebuilt AppFlowy image` | `image: appflowyinc/gotrue:${GOTRUE_VERSION:-latest}` |
| `vendor/AppFlowy-Cloud/docker-compose.yml:60` | `prebuilt AppFlowy image` | `image: appflowyinc/gotrue:${GOTRUE_VERSION:-latest}` |
| `vendor/AppFlowy-Cloud/docker-compose.yml:148` | `prebuilt AppFlowy image` | `image: appflowyinc/appflowy_cloud:${APPFLOWY_CLOUD_VERSION:-latest}` |
| `vendor/AppFlowy-Cloud/docker-compose.yml:158` | `prebuilt AppFlowy image` | `image: appflowyinc/admin_frontend:${APPFLOWY_ADMIN_FRONTEND_VERSION:-latest}` |
| `vendor/AppFlowy-Cloud/docker-compose.yml:173` | `prebuilt AppFlowy image` | `image: appflowyinc/appflowy_ai:${APPFLOWY_AI_VERSION:-latest}` |
| `vendor/AppFlowy-Cloud/docker-compose.yml:185` | `prebuilt AppFlowy image` | `image: appflowyinc/appflowy_worker:${APPFLOWY_WORKER_VERSION:-latest}` |
| `vendor/AppFlowy-Cloud/docker-compose.yml:215` | `prebuilt AppFlowy image` | `image: appflowyinc/appflowy_web:${APPFLOWY_WEB_VERSION:-latest}` |

## GitHub-hosted tool and source downloads in root CI and build scripts

| File | Dependency or use | Source |
| --- | --- | --- |
| `.github/workflows/release.yml:528` | `script fetch` | `curl -H "Content-Type: application/json" -d '{"username": "release@appflowy", "content": "🎉 AppFlowy ${{ github.ref_name }} is available. https://github.com/AppFlowy-IO/AppFlowy/releases/tag/'${{ github.ref_name }}'"}' "https://discord.com/api/webhooks/${{ secrets.DISCORD }}"` |
| `frontend/scripts/install_dev_env/install_ios.sh:79` | `script fetch` | `curl -L https://github.com/llorllale/go-gitlint/releases/download/1.1.0/${GOLINT_FILENAME} --output ${GOLINT_FILENAME}` |
| `frontend/scripts/install_dev_env/install_linux.sh:101` | `script fetch` | `wget https://github.com/llorllale/go-gitlint/releases/download/1.1.0/${GOLINT_FILENAME}` |
| `frontend/scripts/install_dev_env/install_macos.sh:76` | `script fetch` | `curl -L https://github.com/llorllale/go-gitlint/releases/download/1.1.0/${GOLINT_FILENAME} --output ${GOLINT_FILENAME}` |
| `frontend/scripts/install_dev_env/install_windows.sh:87` | `script fetch` | `if curl --proto '=https' --tlsv1.2 -sSfL https://github.com/llorllale/go-gitlint/releases/download/1.1.0/${GOLINT_FILENAME} -o ${GOLINT_FILENAME}; then` |
| `frontend/scripts/linux_distribution/appimage/build_appimage.sh:7` | `script fetch` | `wget -O appimage-builder-x86_64.AppImage https://github.com/AppImageCrafters/appimage-builder/releases/download/v1.1.0/appimage-builder-1.1.0-x86_64.AppImage` |
| `frontend/scripts/makefile/env.toml:126` | `script fetch` | `curl -fsSL https://github.com/rbenv/rbenv-installer/raw/main/bin/rbenv-doctor &#124; bash` |
| `frontend/scripts/makefile/env.toml:151` | `script fetch` | `curl -L https://github.com/llorllale/go-gitlint/releases/download/1.1.0/${GOLINT_FILENAME} --output ${GOLINT_FILENAME}` |
| `frontend/scripts/makefile/env.toml:159` | `script fetch` | `wget https://github.com/llorllale/go-gitlint/releases/download/1.1.0/${GOLINT_FILENAME}` |
| `frontend/scripts/makefile/env.toml:168` | `script fetch` | `if curl --proto '=https' --tlsv1.2 -sSfL https://github.com/llorllale/go-gitlint/releases/download/1.1.0/${GOLINT_FILENAME} -o ${GOLINT_FILENAME}; then` |
| `frontend/scripts/tool/update_collab_source.sh:33` | `script fetch` | `git clone https://github.com/AppFlowy-IO/AppFlowy-Collab.git "$REPO_PATH"` |
