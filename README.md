<img src="docs/assets/burrow-nameplate.png" alt="Burrow" width="760">

[![CI](https://github.com/376east/burrow/actions/workflows/ci.yml/badge.svg?branch=master&event=push)](https://github.com/376east/burrow/actions/workflows/ci.yml) [![Stack](https://img.shields.io/badge/Stack-Electron%20%C2%B7%20TypeScript-555?style=flat)](package.json)

**[Download Burrow](https://github.com/376east/burrow/releases/latest)** · [Русский](README.ru.md)

Burrow is a desktop launcher for Minecraft Java Edition. Choose a game version and mod loader, install Modrinth modpacks, and manage mods and worlds from the library.

Burrow supports offline profiles and compatible third-party Yggdrasil accounts. Microsoft sign-in is unavailable.

## Run

1. Download the package for your system from the [latest release](https://github.com/376east/burrow/releases/latest). On Windows, run Setup. On macOS, open the DMG and drag Burrow into Applications. On Linux, mark the AppImage as executable and open it.
2. Open Burrow. Enter a nickname on the **Play** screen for an offline profile, or add a compatible Yggdrasil account in Settings.
3. Choose a Minecraft version and press **Play**. To use your own modpack, open **Library** and create or select a pack.

Check the release notes for signing information and SHA-256 checksums before opening the download. Quilt is currently unsupported.

## Support

[User guide](docs/en/user-guide.md) · [Known limitations](docs/en/known-issues.md) · [Report a problem](https://github.com/376east/burrow/issues/new) · [Report a vulnerability](SECURITY.md)

## Development

To run from source, install Node.js 24 and npm 11.

```sh
git clone https://github.com/376east/burrow.git
cd burrow
npm ci
npm run dev
```

[Development guide](docs/en/development.md) · [Changelog](CHANGELOG.md) · [MIT](LICENSE) · [Third-party notices](THIRD_PARTY_NOTICES.md)
