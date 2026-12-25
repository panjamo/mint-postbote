# Postbote

{NAME}s Mail-Agent. Die Dateien liegen hier, an den Einsatzorten stehen Verknüpfungen hierher:

- `bin/` → `~/.local/bin/`
- `config/` → `~/.config/postbote/`
- `systemd/` → `~/.config/systemd/user/`

Nicht im Repo: Stand und Log (`~/.local/state/postbote/`), Gmail-App-Passwort (Schlüsselbund),
Themenlisten (`00_Postbote.md` je Thema).

Änderungen immer hier machen, nicht die Verknüpfungen ersetzen (z. B. mit `sed -i`).

## Einrichten auf einem anderen Rechner

`./install.sh --pruefen` zeigt, was fehlt, `./install.sh` richtet ein (fragt vor sudo und Timern).
Der Postbote darf nur auf einem Rechner laufen, sonst wird doppelt gemeldet und geantwortet.
