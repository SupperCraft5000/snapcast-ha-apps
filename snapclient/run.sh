#!/bin/bash
# Translates the app options to command line options and starts Snapclient as unprivileged user
set -euo pipefail

readonly OPTIONS=/data/options.json

# Value of an option, empty if not set
option() {
    jq -r --arg key "$1" '.[$key] | if . == null then "" else tostring end' "$OPTIONS"
}

player=pulse
player_options=$(option player_options)
if [[ -n $player_options ]]; then
    player+=":$player_options"
fi

# Without --hostID the server would identify this client by the MAC address of the container,
# which can change
args=(
    --logsink=stdout
    --logfilter="*:$(option log_level)"
    --hostID="$(option client_name)"
    --player="$player"
    --latency="$(option latency)"
    --mixer="$(option mixer)"
)

initial_volume=$(option initial_volume)
if [[ -n $initial_volume ]]; then
    args+=(--initial-volume="$initial_volume")
fi

sampleformat=$(option sampleformat)
if [[ -n $sampleformat ]]; then
    args+=(--sampleformat="$sampleformat")
fi

export HOME=/var/lib/snapclient
cd "$HOME"

exec setpriv --reuid=snapclient --regid=snapclient --init-groups --no-new-privs -- \
    /usr/bin/snapclient "${args[@]}" "$(option server)"
