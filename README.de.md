# Snapcast-Apps für Home Assistant (inoffizieller Fork)

[English instructions](README.md)

> **Snapserver-App in Vorbereitung:** Sie folgt mit einem späteren Release und ist noch nicht auf Home Assistant getestet.

[Snapcast](https://github.com/snapcast/snapcast) spielt Musik synchron in mehreren Räumen. Dieses Repository enthält eine App (früher „Add-on“) für Home Assistant:

| App | Zweck |
| --- | --- |
| [Snapclient](snapclient/DOCS.md#deutsch) | Spielt das Audio über den Tonausgang des Home-Assistant-Geräts ab |

**Inoffiziell:** Die App verwendet die Pakete des Forks [SupperCraft5000/snapcast](https://github.com/SupperCraft5000/snapcast). Sie stammt nicht von den Entwicklern von Snapcast oder Home Assistant. Probleme mit dieser App bitte hier melden, nicht bei den Originalprojekten.

## Voraussetzungen

- Ein Snapserver im Netzwerk, z. B. der in Music Assistant
- Home Assistant mit Apps, also Home Assistant OS. In der reinen Container-Installation (Home Assistant Container) gibt es keine Apps.
- Ein 64-Bit-Prozessor: `amd64` oder `aarch64` (z. B. Raspberry Pi 4 oder 5 mit 64-Bit-System)

## Installation

1. In Home Assistant **Einstellungen → Apps** und dort den App-Store öffnen.
2. Im Menü oben rechts **Repositories** öffnen.
3. `https://github.com/SupperCraft5000/snapcast-ha-apps` hinzufügen.
4. **Snapclient** installieren, die Optionen prüfen und die App starten.

[![Repository zu Home Assistant hinzufügen](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2FSupperCraft5000%2Fsnapcast-ha-apps)

## Sicherheit

Die App öffnet keine Ports. Sie läuft ohne Host-Netzwerk, ohne zusätzliche Rechte und mit eigenem AppArmor-Profil.

## Mitwirkende und Lizenz

- [Snapcast](https://github.com/snapcast/snapcast) und [Snapweb](https://github.com/snapcast/snapweb) von Johannes Pohl und [Mitwirkenden](https://github.com/snapcast/snapcast/graphs/contributors), GPL-3.0. Auch das Logo stammt von Snapcast.
- Quellcode der verwendeten Pakete: [SupperCraft5000/snapcast](https://github.com/SupperCraft5000/snapcast/releases) und [SupperCraft5000/snapweb](https://github.com/SupperCraft5000/snapweb)

Dieses Repository steht unter der [GPL-3.0](LICENSE). Hinweise für neue Versionen stehen in der [englischen Anleitung](README.md#new-version).
