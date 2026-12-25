# mint-postbote

Persönlicher Mail-Assistent. Er prüft alle 5 Minuten das Gmail-Postfach, lässt Claude neue Mails samt Anhängen bewerten und
meldet nur, was wichtig ist.

## Was er kann

- **Mails bewerten:** 🔴 Handeln nötig, 🟡 wichtig zu wissen, ⚪ unwichtig. Gemeldet werden nur 🔴 und 🟡, per Signal und als Analyse-Mail an die eigene Adresse.
- **Fragen beantworten:** in Signal als „Notiz an mich“ mit `?` am Anfang, oder per Mail als Antwort auf eine Analyse bzw. mit Betreff `Postbote: …` an sich selbst.
- **An Termine erinnern:** aus Tabellen in eigenen Themen-Dateien, ohne Claude.
- **Mails ablegen:** Mails bestimmter Absender als `.eml` neben die Themen-Datei.

## Sicherheit

Das Postfach wird nur gelesen, Mails bleiben ungelesen. Mails schreibt er ausschließlich an die eigene Adresse. Claude darf dabei
nur lesen und suchen, Mailinhalte gelten als fremder Text und nicht als Anweisung. Text und Anhänge neuer Mails gehen zur
Bewertung an Claude.

## Einrichten

Für Linux Mint / Ubuntu. Als normaler Benutzer, ohne sudo:

```bash
git clone https://github.com/panjamo/mint-postbote.git
cd mint-postbote
./install.sh --pruefen   # zeigt nur, was fehlt
./install.sh             # richtet ein
```

Das Skript fragt, bevor es Pakete installiert oder den Timer einschaltet, und lässt sich beliebig oft ausführen. Vorhandene andere Dateien
legt es als `.vorher` beiseite. Was von Hand zu tun bleibt, steht am Ende der Ausgabe.

Außerdem nötig:

- Claude Code, [signal-cli](https://github.com/AsamK/signal-cli) (`signal-cli link -n Postbote`), `csearch` und `keyring-secret` aus den Repos [mint-csearch](https://github.com/panjamo/mint-csearch) und [mint-werkzeuge](https://github.com/panjamo/mint-werkzeuge)
- ein Gmail-App-Passwort: `keyring-secret store postbote-gmail 'Postbote Gmail'`

**Nur auf einem Rechner je Postfach laufen lassen**, sonst wird doppelt gemeldet und geantwortet.

## Eigene Werte

Persönliches liegt in `~/.config/postbote/`, nicht im Repo. `install.sh` legt beide Dateien mit Erklärung und Beispiel an:

| Datei | Inhalt |
|---|---|
| `postbote.conf` | Gmail-Adresse, Name, Themen-Dateien. Ohne Adresse tut der Postbote nichts |
| `themen.md` | laufende Angelegenheiten, auf die er achten soll |

Die allgemeinen Anweisungen an Claude stehen in `config/auftrag.md`, `{NAME}` wird durch den Namen aus `postbote.conf` ersetzt.

## Ausprobieren

```bash
postbote.py --trocken                   # nur anzeigen, nichts senden
journalctl --user -u postbote -n 20     # letzte Läufe
```

Stand und Protokoll liegen in `~/.local/state/postbote/`.

Installiert werden Verknüpfungen in dieses Repo: Den Ordner also behalten und Änderungen hier machen, sie wirken sofort.

## Lizenz

[MIT](LICENSE)

---

Entstanden mit [Claude Code](https://claude.com/claude-code). `einrichten.sh` enthält die Funktionen von `install.sh` und ist in allen
meinen Repos gleich.
