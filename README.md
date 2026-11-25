<h1 align="center" style="border-bottom: none">
    <b>
        <a href="https://www.appflowy.com">AppFlowy</a><br>
    </b>
    ⭐️  The Open Source Alternative To Notion  ⭐️ <br>
</h1>

<p align="center">
AppFlowy is the AI workspace where you achieve more without losing control of your data
</p>

<p align="center">
<a href="https://discord.gg/9Q2xaN37tV"><img src="https://img.shields.io/badge/AppFlowy.IO-discord-orange"></a>
<a href="https://github.com/AppFlowy-IO/appflowy"><img src="https://img.shields.io/github/stars/AppFlowy-IO/appflowy.svg?style=flat&logo=github&colorB=deeppink&label=stars"></a>
<a href="https://github.com/AppFlowy-IO/appflowy"><img src="https://img.shields.io/github/forks/AppFlowy-IO/appflowy.svg"></a>
<a href="https://opensource.org/licenses/AGPL-3.0"><img src="https://img.shields.io/badge/license-AGPL-purple.svg" alt="License: AGPL"></a>

</p>

<p align="center">
    <a href="https://www.appflowy.com"><b>Website</b></a> •
    <a href="https://forum.appflowy.io/"><b>Forum</b></a> •
    <a href="https://discord.gg/9Q2xaN37tV"><b>Discord</b></a> •
    <a href="https://www.reddit.com/r/AppFlowy"><b>Reddit</b></a> •
    <a href="https://twitter.com/appflowy"><b>Twitter</b></a>
</p>

<p align="center"><img src="https://appflowy.com/_next/static/media/tasks.796c753e.png" alt="AppFlowy Kanban Board for To-dos"  /></p>
<p align="center"><img src="https://appflowy.com/_next/static/media/Grid.9e30484b.png" alt="AppFlowy Databases for Tasks and Projects"  /></p>
<p align="center"><img src="https://appflowy.com/_next/static/media/sites.a8d5b2b9.png" alt="AppFlowy Sites for Beautiful documentation"  /></p>
<p align="center"><img src="https://appflowy.com/_next/static/media/ai.e1460982.png" alt="AppFlowy AI" /></p>
<p align="center"><img src="https://appflowy.com/_next/static/media/template.9ea13c3b.png" alt="AppFlowy Templates"  /></p>

<br></br>
<p align="center" >
    <img src="https://github.com/user-attachments/assets/5841c491-b564-4a26-b9b6-191def430911" alt="Work across devices" width="1040px" /></p>
<p align="center" >
    <img src="https://github.com/user-attachments/assets/c2ba6bb8-746c-4743-9393-d008a669be95" alt="Work across devices" width="1040px" /></p>
<p align="center" >
    <img src="https://github.com/user-attachments/assets/e83dd1a3-4975-4d0e-91a1-9eb6e0d248cd" alt="Work across devices" width="1040px" /></p>

## User Installation

- [Download AppFlowy Desktop (macOS, Windows, and Linux)](https://github.com/AppFlowy-IO/AppFlowy/releases)
- Other
  channels: [FlatHub](https://flathub.org/apps/io.appflowy.AppFlowy), [Snapcraft](https://snapcraft.io/appflowy), [Sourceforge](https://sourceforge.net/projects/appflowy/)
- Available on
    - [App Store](https://apps.apple.com/app/appflowy/id6457261352): iPhone
    - [Play Store](https://play.google.com/store/apps/details?id=io.appflowy.appflowy): Android 10 or above; ARMv7 is
      not supported
- [Self-hosting AppFlowy](https://appflowy.com/docs/self-host-appflowy-overview)
- [Source](https://docs.appflowy.io/docs/documentation/appflowy/from-source)

## Built With

- [Flutter](https://flutter.dev/)

- [Rust](https://www.rust-lang.org/)

## Stay Up-to-Date

<p align="center"><img src="https://github.com/AppFlowy-IO/appflowy/blob/main/doc/imgs/howtostar.gif" alt="AppFlowy Github - how to star the repo" width="100%" /></p>

## Monorepo layout and local compilation

```sh
git clone https://github.com/kawakaze430/prestise.git
cd prestise
```

`frontend/` contains the AppFlowy desktop and mobile client. `vendor/` contains
Cloud, Web, GoTrue auth, the Dart editor and board, Web Editor, Chat, and Local AI.
[VERSIONS.lock](VERSIONS.lock) records the upstream commits and licenses.
[DEPENDENCY_AUDIT.md](DEPENDENCY_AUDIT.md) lists local paths and remaining Git
sources. Read [SECURITY_NOTES.md](SECURITY_NOTES.md) before starting the server.

### Desktop and mobile

Use Rust 1.85.1 (the `1.85` channel pin), Flutter 3.32.4 with its bundled Dart
3.8.1, and cargo-make 0.37.18. Install the
[OS-specific AppFlowy build prerequisites](https://docs.appflowy.io/docs/documentation/appflowy/from-source)
for your target. The cargo-make tasks build the Rust FFI, generate Dart bindings,
and invoke Flutter.

```sh
(cd frontend && cargo install cargo-make --version 0.37.18 --locked)
(cd frontend && cargo make appflowy-flutter-deps-tools)
(cd frontend/rust-lib && cargo metadata --format-version=1 --no-deps)
(cd frontend/appflowy_flutter && flutter pub get)
```

From the repository root, choose the command for your target. The iOS build
requires Xcode on macOS. The Android build requires the Android SDK and NDK.

```sh
(cd frontend && cargo make --profile development-linux-x86_64 appflowy-linux-dev)
(cd frontend && cargo make --profile development-mac-arm64 appflowy-macos-dev)
(cd frontend && cargo make --profile development-windows-x86 appflowy-windows-dev)
(cd frontend && cargo make --profile development-ios-arm64 appflowy-ios-dev)
(cd frontend && cargo make --profile development-android appflowy-android-dev)
```

The `development-linux-aarch64` and `development-mac-x86_64` profiles in
[`frontend/Makefile.toml`](frontend/Makefile.toml) select the other architectures.

The Flutter overrides select the imported editor and board. The desktop's Cargo
lock still selects the upstream Cloud API revision required by its sync feature.
Local AI is a desktop plugin workspace with its own Rust 1.81.0 pin.

### Cloud and GoTrue

Cloud uses Rust 1.86.0. Build with SQLx offline metadata and the native
dependencies listed in [its Dockerfile](vendor/AppFlowy-Cloud/Dockerfile).
GoTrue uses Go 1.23.7.

```sh
(cd vendor/AppFlowy-Cloud && SQLX_OFFLINE=true cargo build --locked --bin appflowy_cloud)
(cd vendor/auth && CGO_ENABLED=0 go build -mod=readonly -buildvcs=false -o /tmp/prestise-gotrue .)
```

### Editor and Web

Use Node.js 20.12.0. Build the local Editor and Chat packages before installing
and building the Web application. pnpm 10.9.0 serves Editor and Web, and pnpm
8.5.0 serves Chat’s upstream lockfile.

```sh
(cd vendor/AppFlowy-Web-Editor && npx --yes pnpm@10.9.0 install --frozen-lockfile && npx --yes pnpm@10.9.0 run build)
(cd vendor/AppFlowy-Chat && npx --yes pnpm@8.5.0 install --frozen-lockfile && npx --yes pnpm@8.5.0 run build)
(cd vendor/AppFlowy-Web && CYPRESS_INSTALL_BINARY=0 npx --yes pnpm@10.9.0 install --frozen-lockfile && npx --yes pnpm@10.9.0 run type-check && NODE_OPTIONS=--max-old-space-size=4096 npx --yes pnpm@10.9.0 run build)
```

### Full local stack

Use Docker Engine and the Docker Compose v2 plugin. The local configuration was
validated with Docker 29.9.2 and Compose 2.40.3.

```sh
cp .env.example .env
# Edit .env and replace the sample credentials before starting the stack.
docker compose -f docker-compose.local.yml up --build -d --wait
```

Open `http://localhost:8000`. The reverse proxy listens on loopback. Cloud, its
worker and admin frontend, Web, and GoTrue build from the source in this
checkout. Postgres, Redis, MinIO, and Nginx provide the backing services.
The MinIO image builds from the pinned official Community Edition source
using Go 1.24.8 inside Docker.
[.env.example](.env.example) lists the supported addresses and credentials.
Set the optional AppFlowy AI server endpoint separately. The desktop LAI plugin
uses the Ollama address configured in the desktop app.

## Roadmap

- [AppFlowy Roadmap ReadMe](https://docs.appflowy.io/docs/appflowy/roadmap)
- [AppFlowy Public Roadmap](https://github.com/orgs/AppFlowy-IO/projects/5/views/12)

If you'd like to propose a feature, submit a feature
request [here](https://github.com/AppFlowy-IO/AppFlowy/issues/new?assignees=&labels=&template=feature_request.yaml&title=%5BFR%5D+) <br/>
If you'd like to report a bug, submit a bug
report [here](https://github.com/AppFlowy-IO/AppFlowy/issues/new?assignees=&labels=&template=bug_report.yaml&title=%5BBug%5D+)

## **Releases**

Please see the [changelog](https://appflowy.com/what-is-new) for more details about a given release.

## Contributing

Contributions make the open-source community a fantastic place to learn, inspire, and create. Any contributions you make
are **greatly appreciated**. Please look
at [Contributing to AppFlowy](https://docs.appflowy.io/docs/documentation/software-contributions/contributing-to-appflowy)
for details.

If your Pull Request is accepted as it fixes a bug, adds functionality, or makes AppFlowy's codebase significantly
easier to use or understand, **Congratulations!** If your administrative and managerial work behind the scenes sustains
the community, **Congratulations!** You are now an official contributor to AppFlowy.

## Translations 🌎🗺

[![translation badge](https://inlang.com/badge?url=github.com/AppFlowy-IO/AppFlowy)](https://inlang.com/editor/github.com/AppFlowy-IO/AppFlowy?ref=badge)

To add translations, you can manually edit the JSON translation files in `/frontend/resources/translations`, use
the [inlang online editor](https://inlang.com/editor/github.com/AppFlowy-IO/AppFlowy), or
run `npx inlang machine translate` to add missing translations.

## Join the community to build AppFlowy together

<a href="https://github.com/AppFlowy-IO/AppFlowy/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=AppFlowy-IO/AppFlowy" />
</a>

## Why Are We Building This?

Notion has been our favourite project and knowledge management tool in recent years because of its aesthetic appeal and
functionality. Our team uses it daily, and we are on its paid plan. However, as we all know, Notion has its limitations.
These include weak data security and poor compatibility with mobile devices. Likewise, alternative collaborative
workplace management tools also have their constraints.

The limitations we encountered using these tools and our past work experience with collaborative productivity tools have
led to our firm belief that there is a glass ceiling on what's possible for these tools in the future. This emanates
from the fact that these tools will probably struggle to scale horizontally at some point and be forced to prioritize a
proportion of customers whose needs differ from the rest. While decision-makers want a workplace OS, it is impossible to
come up with a one-size fits all solution in such a fragmented market.

When a customer's evolving core needs are not satisfied, they either switch to another or build one from the ground up,
in-house. Consequently, they either go under another ceiling or buy an expensive ticket to learn a hard lesson. This is
a requirement for many resources and expertise, building a reliable and easy-to-use collaborative tool, not to mention
the speed and native experience. The same may apply to individual users as well.

All these restrictions necessitate our mission - to make it possible for anyone to create apps that suit their needs
well.

- To individuals, we would like to offer Notion's functionality, data security, and cross-platform native experience.
- To enterprises and hackers, AppFlowy is dedicated to offering building blocks and collaboration infra services to
  enable you to make apps on your own. Moreover, you have 100% control of your data. You can design and modify AppFlowy
  your way, with a single codebase written in Flutter and Rust supporting multiple platforms armed with long-term
  maintainability.

We decided to achieve this mission by upholding the three most fundamental values:

- Data privacy first
- Reliable native experience
- Community-driven extensibility

We do not claim to outperform Notion in terms of functionality and design, at least for now. Besides, our priority
doesn't lie in more functionality at the moment. Instead, we would like to cultivate a community to democratize the
knowledge and wheels of making complex workplace management tools while enabling people and businesses to create
beautiful things on their own by equipping them with a versatile toolbox of building blocks.

## License

Distributed under the AGPLv3 License. See [`LICENSE.md`](https://github.com/AppFlowy-IO/AppFlowy/blob/main/LICENSE) for
more information.

## Acknowledgments

Special thanks to these amazing projects which help power AppFlowy:

- [cargo-make](https://github.com/sagiegurari/cargo-make)
- [contrib.rocks](https://contrib.rocks)
- [flutter_chat_ui](https://pub.dev/packages/flutter_chat_ui)
