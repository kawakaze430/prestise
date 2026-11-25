# Dependency audit

The source pins are recorded in [VERSIONS.lock](VERSIONS.lock). Cargo, Pub, pnpm and Go use their ordinary public registries for registry dependencies. GitHub-form Go module names in `vendor/auth/go.mod` are module identifiers resolved through the standard Go proxy. Package metadata links do not participate in dependency resolution.

The root `docker-compose.local.yml` is the local-source deployment. Vendored upstream Compose files and relocated vendor workflows retain upstream reference settings. Where a lockfile retains a previous source for a locally overridden Dart package, a regular `flutter pub get` refreshes the resolution.

The desktop requires the AppFlowy-Cloud client at `592f644`, including the `client-api/collab-sync` feature. The local Cloud tag `0.9.64` lacks that feature. The desktop keeps the three coupled Cloud crates at their upstream revision to preserve the required API. AppFlowy-Collab and AppFlowy-plugins fall outside the eight-repository vendor list.

## Local dependencies

| File | Dependency or use | Source |
| --- | --- | --- |
| `frontend/appflowy_flutter/pubspec.yaml` | `appflowy_board` | `../../vendor/appflowy-board` |
| `frontend/appflowy_flutter/pubspec.yaml` | `appflowy_editor` | `../../vendor/appflowy-editor` |
| `vendor/AppFlowy-Chat/package.json` | `@appflowyinc/editor` | `file:../AppFlowy-Web-Editor` |
| `vendor/AppFlowy-Web/package.json` | `@appflowyinc/ai-chat` | `file:../AppFlowy-Chat` |
| `vendor/AppFlowy-Web/package.json` | `@appflowyinc/editor` | `file:../AppFlowy-Web-Editor` |

## External Git dependencies and Git lock entries

| File | Dependency or use | Source |
| --- | --- | --- |
| `frontend/appflowy_flutter/pubspec.lock` | `appflowy_board (lock)` | `path=. ref=e8317c0d1af8d23dc5707b02ea43864536b6de91 resolved-ref=e8317c0d1af8d23dc5707b02ea43864536b6de91 https://github.com/AppFlowy-IO/appflowy-board.git` |
| `frontend/appflowy_flutter/pubspec.lock` | `appflowy_editor (lock)` | `path=. ref=470c4e7 resolved-ref=470c4e77c71b63f693ce0923a927afcd667d6f3b https://github.com/AppFlowy-IO/appflowy-editor.git` |
| `frontend/appflowy_flutter/pubspec.lock` | `appflowy_editor_plugins (lock)` | `path=packages/appflowy_editor_plugins ref=4efcff7 resolved-ref=4efcff720ed01dd4d0f5f88a9f1ff6f79f423caa https://github.com/AppFlowy-IO/AppFlowy-plugins.git` |
| `frontend/appflowy_flutter/pubspec.lock` | `auto_updater (lock)` | `path=packages/auto_updater ref=1d81a824f3633f1d0200ba51b78fe0f9ce429458 resolved-ref=1d81a824f3633f1d0200ba51b78fe0f9ce429458 https://github.com/LucasXu0/auto_updater.git` |
| `frontend/appflowy_flutter/pubspec.lock` | `auto_updater_macos (lock)` | `path=packages/auto_updater_macos ref=1d81a824f3633f1d0200ba51b78fe0f9ce429458 resolved-ref=1d81a824f3633f1d0200ba51b78fe0f9ce429458 https://github.com/LucasXu0/auto_updater.git` |
| `frontend/appflowy_flutter/pubspec.lock` | `auto_updater_platform_interface (lock)` | `path=packages/auto_updater_platform_interface ref=1d81a824f3633f1d0200ba51b78fe0f9ce429458 resolved-ref=1d81a824f3633f1d0200ba51b78fe0f9ce429458 https://github.com/LucasXu0/auto_updater.git` |
| `frontend/appflowy_flutter/pubspec.lock` | `calendar_view (lock)` | `path=. ref=6fe0c98 resolved-ref=6fe0c989289b077569858d5472f3f7ec05b7746f https://github.com/Xazin/flutter_calendar_view` |
| `frontend/appflowy_flutter/pubspec.lock` | `flutter_cache_manager (lock)` | `path=flutter_cache_manager ref=HEAD resolved-ref=fbab857b1b1d209240a146d32f496379b9f62276 https://github.com/LucasXu0/flutter_cache_manager.git` |
| `frontend/appflowy_flutter/pubspec.lock` | `flutter_emoji_mart (lock)` | `path=. ref=355aa56 resolved-ref=355aa56e9c74a91e00370a882739e0bb98c30bd8 https://github.com/LucasXu0/emoji_mart.git` |
| `frontend/appflowy_flutter/pubspec.lock` | `reorderable_tabbar (lock)` | `path=. ref=93c4977 resolved-ref=93c4977ffab68906694cdeaea262be6045543c94 https://github.com/LucasXu0/reorderable_tabbar` |
| `frontend/appflowy_flutter/pubspec.lock` | `sheet (lock)` | `path=sheet ref=e44458d resolved-ref=e44458d2359565324e117bb3d41da04f5e60362e https://github.com/jamesblasco/modal_bottom_sheet` |
| `frontend/appflowy_flutter/pubspec.lock` | `unsplash_client (lock)` | `path=. ref=a8411fc resolved-ref=a8411fcead178834d1f4572f64dc78b059ffa221 https://github.com/LucasXu0/unsplash_client.git` |
| `frontend/appflowy_flutter/pubspec.lock` | `url_protocol (lock)` | `path=. ref=HEAD resolved-ref=77a84201ed8ca50082f4248f3a373d053b1c0462 https://github.com/LucasXu0/flutter_url_protocol.git` |
| `frontend/appflowy_flutter/pubspec.lock` | `window_manager (lock)` | `path=packages/window_manager ref=5a43aed resolved-ref=5a43aed33ffd9f86e1bac2fc9f4931383cc2ee2b https://github.com/leanflutter/window_manager.git` |
| `frontend/appflowy_flutter/pubspec.yaml` | `calendar_view` | `https://github.com/Xazin/flutter_calendar_view ref=6fe0c98` |
| `frontend/appflowy_flutter/pubspec.yaml` | `flutter_emoji_mart` | `https://github.com/LucasXu0/emoji_mart.git ref=355aa56` |
| `frontend/appflowy_flutter/pubspec.yaml` | `url_protocol` | `https://github.com/LucasXu0/flutter_url_protocol.git commit=737681d` |
| `frontend/appflowy_flutter/pubspec.yaml` | `appflowy_editor_plugins` | `https://github.com/AppFlowy-IO/AppFlowy-plugins.git path=packages/appflowy_editor_plugins ref=4efcff7` |
| `frontend/appflowy_flutter/pubspec.yaml` | `sheet` | `https://github.com/jamesblasco/modal_bottom_sheet ref=e44458d path=sheet` |
| `frontend/appflowy_flutter/pubspec.yaml` | `window_manager` | `https://github.com/leanflutter/window_manager.git ref=5a43aed path=packages/window_manager` |
| `frontend/appflowy_flutter/pubspec.yaml` | `flutter_cache_manager` | `https://github.com/LucasXu0/flutter_cache_manager.git commit=fbab857b1b1d209240a146d32f496379b9f62276 path=flutter_cache_manager` |
| `frontend/appflowy_flutter/pubspec.yaml` | `reorderable_tabbar` | `https://github.com/LucasXu0/reorderable_tabbar ref=93c4977` |
| `frontend/appflowy_flutter/pubspec.yaml` | `auto_updater` | `https://github.com/LucasXu0/auto_updater.git path=packages/auto_updater ref=1d81a824f3633f1d0200ba51b78fe0f9ce429458` |
| `frontend/appflowy_flutter/pubspec.yaml` | `auto_updater_macos` | `https://github.com/LucasXu0/auto_updater.git path=packages/auto_updater_macos ref=1d81a824f3633f1d0200ba51b78fe0f9ce429458` |
| `frontend/appflowy_flutter/pubspec.yaml` | `auto_updater_platform_interface` | `https://github.com/LucasXu0/auto_updater.git path=packages/auto_updater_platform_interface ref=1d81a824f3633f1d0200ba51b78fe0f9ce429458` |
| `frontend/appflowy_flutter/pubspec.yaml` | `unsplash_client` | `https://github.com/LucasXu0/unsplash_client.git ref=a8411fc` |
| `frontend/rust-lib/Cargo.lock` | `locked Git source` | `git+https://github.com/AppFlowy-IO/AppFlowy-Cloud?rev=592f644#592f644a24beb159d45f25a4cabc34621ef7382c` |
| `frontend/rust-lib/Cargo.lock` | `locked Git source` | `git+https://github.com/AppFlowy-IO/AppFlowy-Collab?rev=4dfccef#4dfccefb9e4fd35240107b93fb4b5966295b452e` |
| `frontend/rust-lib/Cargo.lock` | `locked Git source` | `git+https://github.com/appflowy/langchain-rust?branch=af#9a319193352331fa4e5ff1dd4de43a0fbc5d0cbd` |
| `frontend/rust-lib/Cargo.lock` | `locked Git source` | `git+https://github.com/rust-rocksdb/rust-rocksdb?rev=1710120e4549e04ba3baa6a1ee5a5a801fa45a72#1710120e4549e04ba3baa6a1ee5a5a801fa45a72` |
| `frontend/rust-lib/Cargo.toml` | `client-api` | `https://github.com/AppFlowy-IO/AppFlowy-Cloud rev=592f644` |
| `frontend/rust-lib/Cargo.toml` | `client-api-entity` | `https://github.com/AppFlowy-IO/AppFlowy-Cloud rev=592f644` |
| `frontend/rust-lib/Cargo.toml` | `workspace-template` | `https://github.com/AppFlowy-IO/AppFlowy-Cloud rev=592f644` |
| `frontend/rust-lib/Cargo.toml` | `rocksdb` | `https://github.com/rust-rocksdb/rust-rocksdb rev=1710120e4549e04ba3baa6a1ee5a5a801fa45a72` |
| `frontend/rust-lib/Cargo.toml` | `collab` | `https://github.com/AppFlowy-IO/AppFlowy-Collab rev=4dfccef` |
| `frontend/rust-lib/Cargo.toml` | `collab-entity` | `https://github.com/AppFlowy-IO/AppFlowy-Collab rev=4dfccef` |
| `frontend/rust-lib/Cargo.toml` | `collab-folder` | `https://github.com/AppFlowy-IO/AppFlowy-Collab rev=4dfccef` |
| `frontend/rust-lib/Cargo.toml` | `collab-document` | `https://github.com/AppFlowy-IO/AppFlowy-Collab rev=4dfccef` |
| `frontend/rust-lib/Cargo.toml` | `collab-database` | `https://github.com/AppFlowy-IO/AppFlowy-Collab rev=4dfccef` |
| `frontend/rust-lib/Cargo.toml` | `collab-plugins` | `https://github.com/AppFlowy-IO/AppFlowy-Collab rev=4dfccef` |
| `frontend/rust-lib/Cargo.toml` | `collab-user` | `https://github.com/AppFlowy-IO/AppFlowy-Collab rev=4dfccef` |
| `frontend/rust-lib/Cargo.toml` | `collab-importer` | `https://github.com/AppFlowy-IO/AppFlowy-Collab rev=4dfccef` |
| `frontend/rust-lib/Cargo.toml` | `langchain-rust` | `https://github.com/appflowy/langchain-rust branch=af` |
| `vendor/AppFlowy-Cloud/Cargo.lock` | `locked Git source` | `git+https://github.com/AppFlowy-IO/AppFlowy-Collab?rev=e59260e524f33104b0ddcd6bb8f6218cad0f7e18#e59260e524f33104b0ddcd6bb8f6218cad0f7e18` |
| `vendor/AppFlowy-Cloud/Cargo.toml` | `collab` | `https://github.com/AppFlowy-IO/AppFlowy-Collab rev=e59260e524f33104b0ddcd6bb8f6218cad0f7e18` |
| `vendor/AppFlowy-Cloud/Cargo.toml` | `collab-entity` | `https://github.com/AppFlowy-IO/AppFlowy-Collab rev=e59260e524f33104b0ddcd6bb8f6218cad0f7e18` |
| `vendor/AppFlowy-Cloud/Cargo.toml` | `collab-folder` | `https://github.com/AppFlowy-IO/AppFlowy-Collab rev=e59260e524f33104b0ddcd6bb8f6218cad0f7e18` |
| `vendor/AppFlowy-Cloud/Cargo.toml` | `collab-document` | `https://github.com/AppFlowy-IO/AppFlowy-Collab rev=e59260e524f33104b0ddcd6bb8f6218cad0f7e18` |
| `vendor/AppFlowy-Cloud/Cargo.toml` | `collab-user` | `https://github.com/AppFlowy-IO/AppFlowy-Collab rev=e59260e524f33104b0ddcd6bb8f6218cad0f7e18` |
| `vendor/AppFlowy-Cloud/Cargo.toml` | `collab-database` | `https://github.com/AppFlowy-IO/AppFlowy-Collab rev=e59260e524f33104b0ddcd6bb8f6218cad0f7e18` |
| `vendor/AppFlowy-Cloud/Cargo.toml` | `collab-importer` | `https://github.com/AppFlowy-IO/AppFlowy-Collab rev=e59260e524f33104b0ddcd6bb8f6218cad0f7e18` |
| `vendor/AppFlowy-Cloud/Cargo.toml` | `collab-plugins` | `https://github.com/AppFlowy-IO/AppFlowy-Collab rev=e59260e524f33104b0ddcd6bb8f6218cad0f7e18` |
| `vendor/appflowy-editor/example/pubspec.yaml` | `appflowy_editor_sync_plugin` | `https://github.com/Musta-Pollo/appflowy_editor_sync_plugin.git ref=main` |
| `vendor/appflowy-editor/example/pubspec.yaml` | `appflowy_editor_plugins` | `https://github.com/AppFlowy-IO/AppFlowy-plugins.git path=packages/appflowy_editor_plugins ref=ca82890` |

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
