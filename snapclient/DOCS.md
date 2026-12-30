# Snapclient

[Deutsch](#deutsch)

Unofficial app based on the fork [SupperCraft5000/snapcast](https://github.com/SupperCraft5000/snapcast) of [Snapcast](https://github.com/snapcast/snapcast) by Johannes Pohl.

## First steps

1. Enter the address of the Snapserver in the options. The default `tcp://homeassistant:1704` is a Snapserver on this device, e.g. the one in Music Assistant. The client **can't find servers automatically**.
2. Select the sound output of the app under **Audio** on the configuration page.
3. Start the app. The client appears on the server with the configured name.

## Notes

- The name is also the unique ID of the client. Every client needs its own name. After a change, the client appears as a new one and the old one can be deleted on the server.
- The app plays via PulseAudio of Home Assistant, other apps can use the same output.
- If the sound is ahead of or behind other rooms, change the latency.
- If the playback stutters, try a larger buffer as PulseAudio player option, e.g. `buffer_time=200` (default: 100 ms).
- If the server uses a different port, change it in the address.

---

# Deutsch

Inoffizielle App auf Basis des Forks [SupperCraft5000/snapcast](https://github.com/SupperCraft5000/snapcast) von [Snapcast](https://github.com/snapcast/snapcast) von Johannes Pohl.

## Erste Schritte

1. In den Optionen die Adresse des Snapservers eintragen. Die Vorgabe `tcp://homeassistant:1704` ist ein Snapserver auf diesem Gerät, z. B. der in Music Assistant. Der Client **findet Server nicht automatisch**.
2. Auf der Konfigurationsseite unter **Audio** den Tonausgang der App auswählen.
3. Die App starten. Der Client erscheint auf dem Server unter dem eingestellten Namen.

## Hinweise

- Der Name ist zugleich die eindeutige Kennung des Clients. Jeder Client braucht einen eigenen Namen. Nach einer Änderung erscheint er als neuer Client, der alte lässt sich auf dem Server löschen.
- Die App spielt über PulseAudio von Home Assistant, andere Apps können denselben Ausgang verwenden.
- Ist der Ton früher oder später als in anderen Räumen, die Latenz ändern.
- Bei Aussetzern einen größeren Puffer als Option für die PulseAudio-Ausgabe versuchen, z. B. `buffer_time=200` (Standard: 100 ms).
- Verwendet der Server einen anderen Port, diesen in der Adresse ändern.
