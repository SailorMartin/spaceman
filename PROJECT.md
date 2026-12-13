# Projekt: Spaceman für Martins Macs

## Zweck

Martin arbeitet auf zwei MacBooks mit mehreren Desktops; jeder Desktop ist ein Aufgabenbereich (zum Beispiel Recht, TinkerReady, Entwicklungsserver). macOS kann Desktops keine Namen geben. Dieser Fork zeigt in der Menüleiste den **aktuellen Desktop als Nummer und Namen**, zum Beispiel `2 · Recht`, und sonst nichts.

## Entscheidungen

| Datum | Entscheidung | Grund |
|---|---|---|
| 2026-12-13 | Eigener Fork `SailorMartin/spaceman` statt einer fertigen App (Desktop Space Renamer, Deskspace) | Genau die gewünschte Anzeige; Quellcode unter MIT-Lizenz und klein |
| 2026-12-13 | Neuer Stil „Current space: number and name“: nur der aktive Desktop, Nummer und Name, Namen bis 30 Zeichen, Emojis erlaubt | Die Original-Stile zeigen alle Desktops; mit Namen ist das zu breit für die Menüleiste neben der Notch |
| 2026-12-13 | Nummern zählen **pro Bildschirm** ab 1; Vollbild-Programme bekommen keine Nummer | Durchlaufende Nummern änderten sich, sobald links ein Desktop hinzukam |
| 2026-12-13 | Bei mehreren Bildschirmen wird nur der Bildschirm mit den **meisten Desktops** angezeigt; bei Gleichstand alle | Martins linker Bildschirm hat meist nur einen Desktop. macOS verrät die Lage links/rechts nicht verlässlich; „meiste Desktops“ folgt der Arbeit, auch wenn der Monitor umgestellt wird |
| 2026-12-13 | Einstellungen beschriften die Auswahl als „Display 2 · Desktop 1 ●“ (mit einem Bildschirm nur „Desktop 1“); ● = aktiver Desktop | Die durchlaufenden Nummern im Auswahlfeld passten nicht zur Menüleiste |
| 2026-12-13 | Lokal signieren („Sign to Run Locally“), eigene Bundle-ID `de.sailormartin.spaceman`, Bauen im Terminal mit `xcodebuild` | Kein Apple-Entwicklerkonto nötig; läuft ohne geöffnetes Xcode |
| 2026-12-13 | Kein Zugriff von Xcode auf das GitHub-Konto | Martins Wunsch; die Pakete sind öffentlich und laden ohne Anmeldung |

## Aktueller Stand

- Läuft auf beiden MacBooks aus `/Applications/Spaceman.app`, gebaut aus dem Zweig `current-space-name`.
- Geänderte Dateien gegenüber dem Original: `AppDelegate.swift`, `StatusBar.swift`, `SpacemanStyle.swift`, `SpaceNameInfo.swift`, `SpaceObserver.swift`, `PreferencesView.swift`, `PreferencesViewModel.swift`; dazu die Signatur-Einstellungen in `Spaceman.xcodeproj`. Details in LOG.md.
- Behoben, auch ein Fehler des Originals: Beim Wechsel im Auswahlfeld blieb der alte Name im Textfeld stehen und überschrieb den nächsten Desktop.

**Bekannte Schwächen**

- Die Update-Komponente **Sparkle** ist noch eingebaut. Sie bietet Updates des Originals an; ein installiertes Update ersetzt diese Version. Update-Angebote nicht annehmen. Weil Sparkle mit fremder Team-ID signiert ist, muss die App nach dem Kopieren noch einmal komplett lokal signiert werden (das Skript erledigt das).
- Die Namen liegen im Sandbox-Datenordner der App. macOS ordnet ihn über die Signatur zu, und eine lokale Signatur ändert sich bei jedem Build. Nach einem Neubau können die Namen deshalb fehlen. Ungeprüft; siehe SPEC.md AC-8.
- Wird der Desktop gewechselt, während im Einstellungsfenster ein Name getippt wird, springt das Feld auf den gespeicherten Namen zurück.
- Namen werden nicht zwischen den Macs synchronisiert; jeder Mac kennzeichnet seine Desktops anders.

## Bauen und installieren

Voraussetzung: Xcode aus dem App Store (nicht nur die Command Line Tools).

```bash
cd ~/projects/spaceman
./scripts/install-local.sh
```

Das Skript baut mit `xcodebuild` in den Ordner `build.noindex` (Spotlight ignoriert ihn), beendet ein laufendes Spaceman, ersetzt `/Applications/Spaceman.app`, signiert die ganze App lokal und startet sie. Ohne Skript stehen dieselben Befehle darin zum Nachlesen.

Zum Ausprobieren während einer Änderung geht auch Xcode: `Spaceman.xcodeproj` öffnen, **Cmd + R**. Diese Testversion landet unter `~/Library/Developer/Xcode/DerivedData/Spaceman-*` und taucht in Spotlight als weitere App auf; danach löschen mit `rm -rf ~/Library/Developer/Xcode/DerivedData/Spaceman-*`.

Einmalig pro Mac:
- In Spaceman unter **Preferences** den Stil „Current space: number and name“ wählen, **Launch Spaceman at login** einschalten, Namen vergeben.
- **Systemeinstellungen → Schreibtisch & Dock → Mission Control → „Spaces automatisch anhand der letzten Verwendung anordnen“ ausschalten.** Sonst ändert macOS die Reihenfolge der Desktops.

## Änderungen auf den anderen Mac bringen

```bash
cd ~/projects/spaceman
git pull
./scripts/install-local.sh
```

## Neue Versionen des Originals übernehmen

`gh repo fork --clone` hat das Original als Remote `upstream` eingetragen (prüfen mit `git remote -v`).

```bash
git fetch upstream
git switch main && git merge --ff-only upstream/main && git push
git switch current-space-name && git merge main
```

Bei Konflikten die eigenen Änderungen anhand von LOG.md und SPEC.md wiederherstellen, dann bauen und die Prüfliste durchgehen.

## Wo was liegt

| Was | Wo |
|---|---|
| Einstieg für die KI | `AGENTS.md` |
| Zweck, Entscheidungen, Stand, Anleitung | `PROJECT.md` |
| Soll-Verhalten und Prüfliste | `SPEC.md` |
| Datiertes Protokoll | `LOG.md` |
| Bau- und Installationsskript | `scripts/install-local.sh` |
| Quellcode | `Spaceman/` (Original-Struktur) |
| Repository | GitHub `SailorMartin/spaceman`, Zweig `current-space-name`; lokal `~/projects/spaceman` auf beiden Macs |

## Nächster sinnvoller Schritt

Optional: Sparkle entfernen. Dann entfallen das Nachsignieren und die Update-Angebote. Danach auch prüfen, ob die Sandbox nötig ist (Namen nach einem Neubau, AC-8).
