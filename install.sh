#!/bin/bash
# Richtet dieses Repo auf dem Rechner ein. --pruefen zeigt nur, was fehlt. Siehe README.md.
set -uo pipefail
REPO="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
. "$REPO/einrichten.sh"
optionen "$@"

if ! systemctl --user is-enabled -q postbote.timer 2>/dev/null; then
    echo "ACHTUNG: Der Postbote darf nur auf EINEM Rechner laufen, sonst wird doppelt gemeldet und geantwortet."
    echo "Auf dem alten Rechner zuerst: systemctl --user disable --now postbote.timer"
fi
pakete python3 poppler-utils tesseract-ocr tesseract-ocr-deu libnotify-bin
programm claude "https://claude.com/claude-code"
programm keyring-secret "aus dem Repo linux-werkzeuge: ./install.sh system"
programm csearch "aus dem Repo csearch"
programm signal-cli "https://github.com/AsamK/signal-cli/releases"
ordner "$REPO"
for f in "$REPO"/config/*; do verknuepfe "$f" "$HOME/.config/postbote/${f##*/}"; done
von_hand "signal-cli als Gerät mit dem Handy verbinden: signal-cli link -n Postbote"
von_hand "Gmail-App-Passwort in den Schlüsselbund; der Befehl wartet auf die Eingabe: keyring-secret store postbote-gmail 'Postbote Gmail'"
von_hand "Themenlisten 00_Postbote.md an die Orte aus TERMIN_DATEIEN (postbote.py) kopieren"
timer postbote.timer "alle 5 Minuten Mails und Fragen prüfen"
fertig
