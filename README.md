# Snapcast apps for Home Assistant (unofficial fork)

[Deutsche Anleitung](README.de.md)

> **Snapserver app in preparation:** It will follow with a later release and has not been tested on Home Assistant yet.

[Snapcast](https://github.com/snapcast/snapcast) plays music in sync in several rooms. This repository contains an app (formerly "add-on") for Home Assistant:

| App | Purpose |
| --- | --- |
| [Snapclient](snapclient/DOCS.md) | Plays the audio on the sound output of the Home Assistant device |

**Unofficial:** The app uses the packages of the fork [SupperCraft5000/snapcast](https://github.com/SupperCraft5000/snapcast). It doesn't come from the developers of Snapcast or Home Assistant. Please report problems with this app here, not to the original projects.

## Requirements

- A Snapserver in the network, e.g. the one in Music Assistant
- Home Assistant with apps, i.e. Home Assistant OS. A plain container installation (Home Assistant Container) has no apps.
- A 64 bit processor: `amd64` or `aarch64` (e.g. Raspberry Pi 4 or 5 with a 64 bit system)

## Installation

1. In Home Assistant, open **Settings → Apps** and then the app store.
2. Open **Repositories** in the menu at the top right.
3. Add `https://github.com/SupperCraft5000/snapcast-ha-apps`.
4. Install **Snapclient**, check the options and start the app.

[![Add repository to Home Assistant](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2FSupperCraft5000%2Fsnapcast-ha-apps)

## Security

The app opens no ports. It runs without host network, without additional privileges and with its own AppArmor profile.

## New version

For maintainers:

1. Set `RELEASE_TAG` in the `Dockerfile` of the app to the tag of the [Snapcast release](https://github.com/SupperCraft5000/snapcast/releases).
2. Replace the two lines in `packages.sha256` with the lines of the release's `SHA256SUMS`: `with-pulse_trixie` for `amd64` and `arm64`.
3. Set the same version as the release in `config.yaml` (e.g. `36.4`) and add it to `CHANGELOG.md`. If only the app changes, append a number (e.g. `36.4.1`).
4. Start the workflow **Build app** without publishing. If it succeeds, start it again on `main` with **publish**.

Home Assistant offers an update as soon as `config.yaml` on `main` has a new version. So publish the image right after the merge. After the first publication, the package on GitHub must be set to public once.

## Credits and license

- [Snapcast](https://github.com/snapcast/snapcast) and [Snapweb](https://github.com/snapcast/snapweb) by Johannes Pohl and [contributors](https://github.com/snapcast/snapcast/graphs/contributors), GPL-3.0. The logo also comes from Snapcast.
- Source code of the packages used: [SupperCraft5000/snapcast](https://github.com/SupperCraft5000/snapcast/releases) and [SupperCraft5000/snapweb](https://github.com/SupperCraft5000/snapweb)

This repository is licensed under the [GPL-3.0](LICENSE).
