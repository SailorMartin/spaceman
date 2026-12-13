# Protokoll

Datierte Einträge, neueste unten. Format: Datum — was geändert, geprüft oder entschieden wurde; was offen ist. Zeiten in Europe/Berlin.

## 2026-12-13 — Fork angelegt und eigener Stil gebaut

Gearbeitet mit Claude (claude.ai, Cloud-Arbeitsbereich ohne Zugriff auf die Macs). Claude schrieb Änderungsdateien (`.patch`), Martin spielte sie mit `git apply` ein, committete, pushte und baute in Xcode. Jeder Schritt wurde von Martin auf dem Mac getestet.

1. **Fork** `SailorMartin/spaceman` von `Jaysce/Spaceman` (Stand Original: `a7d74a2`, Februar 2026), Zweig `current-space-name`. Erster Commit `d642d72`.
2. **Neuer Stil „Current space: number and name“** (`SpacemanStyle.currentName`): Text statt Bild in der Menüleiste (`StatusBar.updateStatusBar(withTitle:)`), Titel in `AppDelegate.currentSpaceTitle`, Namensgrenze 30 statt 3 Zeichen in `PreferencesView`. Getestet: lange Namen erscheinen.
3. **Signatur:** Team auf None, „Sign to Run Locally“, Bundle-ID `de.sailormartin.spaceman`. Xcodes Bitte um Zugriff auf das GitHub-Konto abgelehnt; Pakete luden trotzdem. Build erfolgreich.
4. **Nummern pro Bildschirm:** Titel nutzt `desktopNumber` statt der durchlaufenden `spaceNumber`. Getestet.
5. **Nur der Bildschirm mit den meisten Desktops:** Zählung pro `displayID` in `currentSpaceTitle`. Getestet.
6. **Fehler im Einstellungsfenster behoben** (auch im Original vorhanden): `PreferencesViewModel.selectedSpace` lädt beim Wechsel den gespeicherten Namen (`loadSelectedName`), `loadData` springt nicht mehr auf den ersten Desktop zurück, `updateSpace` prüft den Index. Getestet.
7. **Beschriftung der Auswahlliste** nach Bildschirm und Desktop: `SpaceNameInfo` speichert zusätzlich `displayNum`, `desktopNum`, `isCurrent` (optional, damit alte Daten weiter laden); `SpaceObserver` füllt sie; `PreferencesViewModel.label(for:)`. Getestet.
8. **Installation ohne Xcode** mit `xcodebuild`. Erster Start brach ab: Sparkle trägt die Team-ID der Sparkle-Entwickler, die lokal signierte App keine; macOS lädt die Bibliothek dann nicht („different Team IDs“). Behoben durch komplettes Nachsignieren: `codesign --force --deep --sign - --preserve-metadata=entitlements`. Läuft auf beiden Macs.
9. Nach dem Wechsel von der Xcode-Version zur installierten fehlten die Namen einmal; neu vergeben, sie überstanden danach Beenden und Neustart von Spaceman.
10. Zwei überzählige `Spaceman.app` (Build-Ordner, Xcode DerivedData) wurden von Spotlight gefunden und gelöscht. Künftig Build-Ordner `build.noindex`.
11. Projektdateien angelegt: `AGENTS.md`, `PROJECT.md`, `SPEC.md`, `LOG.md`, `scripts/install-local.sh`, `build.noindex/` in `.gitignore`. Das Skript ist **ungetestet**; es enthält die Befehle, die einzeln funktioniert haben.

**Offen:** Sparkle entfernen (optional); AC-8 (Namen nach Neubau) prüfen; ob die Änderung an `Spaceman.xcodeproj` (Signatur, Bundle-ID) im Fork committet ist, mit `git log -p -- Spaceman.xcodeproj` prüfen.
