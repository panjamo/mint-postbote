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
lokal "$HOME/.config/postbote/postbote.conf" <<'E'
# Einstellungen des Postboten. Zeilen mit # sind Kommentare.

# Gmail-Adresse, deren Posteingang geprüft wird (Analyse-Mails gehen an dieselbe Adresse).
# Ohne diese Zeile tut der Postbote nichts. Das App-Passwort kommt in den Schlüsselbund, nicht hierher.
# gmail = vorname.nachname@gmail.com

# So spricht der Postbote dich an. Ohne Angabe: Name des Linux-Kontos.
# name = Erika

# Dateien mit Terminen und Vorgängen, eine Zeile je Datei, beliebig viele. Aufbau einer solchen Datei:
#   ## Termine
#   | Datum | Erinnern ab | Was |
#   |---|---|---|
#   | 2027-03-31 | 2027-03-15 | Steuererklärung abgeben |
#   ## Mails ablegen            (optional: Mails dieser Absender als .eml in den Ordner „Eingang“ daneben)
#   - @finanzamt.example.org
# themen_datei = ~/Dokumente/Steuer/00_Postbote.md
E
lokal "$HOME/.config/postbote/themen.md" <<'E'
# Laufende Angelegenheiten

<!-- Hier steht, worauf der Postbote beim Bewerten neuer Mails achten soll. Pro Thema: worum es geht,
woran man passende Mails erkennt, wo die Unterlagen liegen. Je genauer, desto besser.
Text in solchen Kommentarklammern ist nur Erklärung. Beispiel:

## Umzug nach Musterstadt
- Erkennen: Hausverwaltung Muster, @spedition.example.org, Stichworte Kaution, Übergabe, Nebenkosten
- Unterlagen: `~/Dokumente/Umzug/`
- Wichtig: Fristen und Beträge immer nennen
-->
E
von_hand "signal-cli als Gerät mit dem Handy verbinden: signal-cli link -n Postbote"
von_hand "Gmail-App-Passwort in den Schlüsselbund; der Befehl wartet auf die Eingabe: keyring-secret store postbote-gmail 'Postbote Gmail'"
timer postbote.timer "alle 5 Minuten Mails und Fragen prüfen"
fertig
