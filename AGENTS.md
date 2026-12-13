# Spaceman (Martins Fork) – Hinweise für die KI

Dies ist Martins privater Fork von [Jaysce/Spaceman](https://github.com/Jaysce/Spaceman), einer Menüleisten-App für macOS-Desktops (Spaces). Er hat nichts mit TinkerBuddy zu tun und unterliegt nicht dessen Regeln.

Lies zuerst:

1. **[PROJECT.md](PROJECT.md)** – Zweck, Entscheidungen, aktueller Stand, Bauen und Installieren, Übernahme neuer Originalversionen.
2. **[SPEC.md](SPEC.md)** – wie sich der eigene Anzeigestil verhalten muss; die Prüfliste nach jeder Änderung.
3. **[LOG.md](LOG.md)** – datiertes Protokoll: was wann geändert, geprüft oder entschieden wurde.

Die übrigen Dateien (`README.md`, `CHANGELOG.md`, `RELEASING.md`) stammen aus dem Original und beschreiben das Original.

## Arbeitsweise

- Gearbeitet wird im Zweig `current-space-name`. `main` bleibt eine unveränderte Kopie des Originals.
- Änderungen klein halten und auf das Gewünschte beschränken; den Code des Originals nicht umbauen oder umformatieren. So bleiben neue Versionen des Originals leicht übernehmbar.
- Gebaut und getestet wird nur auf einem Mac mit Xcode. Eine KI ohne Mac kann den Code schreiben, aber nicht bauen: sag dann klar, dass die Änderung ungetestet ist.
- Nach jeder Änderung: die Prüfliste in SPEC.md durchgehen, einen Eintrag in LOG.md schreiben, bei neuen Entscheidungen PROJECT.md nachziehen.
- Neue Entscheidungen von Martin mit Datum und Grund in PROJECT.md §Entscheidungen festhalten.
