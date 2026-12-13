# Spezifikation: Stil „Current space: number and name“

Was der eigene Anzeigestil dieses Forks leisten muss. Die anderen Stile bleiben wie im Original.

## Verhalten

**Menüleiste**
- Angezeigt wird nur der aktive Desktop als `Nummer · Name`, zum Beispiel `2 · Recht`. Ohne Namen nur die Nummer.
- Die Nummer zählt die normalen Desktops **pro Bildschirm** ab 1. Ein Vollbild-Programm hat keine Nummer; ist es aktiv, steht nur sein Name da.
- **Ein Bildschirm:** dessen aktiver Desktop.
- **Mehrere Bildschirme:** nur der Bildschirm mit den meisten normalen Desktops. Haben mehrere gleich viele, werden alle angezeigt, getrennt durch einen breiten Abstand.
- Die Anzeige ist normaler Text der Menüleiste (kein Bild) und passt sich hellem und dunklem Modus an.

**Einstellungen**
- Der Stil heißt „Current space: number and name“ und steht als letzter in der Auswahl.
- Namen dürfen in diesem Stil bis 30 Zeichen lang sein, Emojis eingeschlossen; Leerzeichen am Anfang und Ende werden entfernt. In den Original-Stilen bleibt die Grenze von 3 Zeichen.
- Die Auswahlliste beschriftet jeden Desktop wie die Menüleiste: mit mehreren Bildschirmen `Display N · Desktop M`, mit einem `Desktop M`, Vollbild als `Full screen`. Ein `●` markiert den aktiven Desktop jedes Bildschirms.
- Wird ein anderer Desktop ausgewählt, zeigt das Textfeld dessen gespeicherten Namen (leer, wenn keiner vergeben ist). Gespeichert wird nur mit **Update name** oder Enter.
- Nach dem Speichern bleibt der bearbeitete Desktop ausgewählt.

**Namen**
- Ein Name gehört zum Desktop, nicht zur Nummer: Verschiebt sich die Nummer, weil ein Desktop dazukommt oder wegfällt, bleibt der Name beim richtigen Desktop.
- Namen bleiben erhalten, wenn Spaceman beendet und neu gestartet wird.

## Prüfliste (nach jeder Änderung)

- [ ] AC-1: Ein Bildschirm, Desktops 1–3 benannt: Beim Wechseln zeigt die Menüleiste jeweils `N · Name`.
- [ ] AC-2: Zwei Bildschirme, links 1 Desktop, rechts 3: Nur der rechte erscheint, mit Nummern 1–3.
- [ ] AC-3: Links einen zweiten Desktop hinzufügen: Rechts bleiben Nummern und Namen unverändert.
- [ ] AC-4: Beide Bildschirme mit gleich vielen Desktops: Beide erscheinen.
- [ ] AC-5: Ein Vollbild-Programm aktiv: Nur sein Name, keine Nummer.
- [ ] AC-6: In den Einstellungen zwischen Desktops wechseln: Das Textfeld zeigt jeweils den gespeicherten Namen; nichts wird ohne Update name überschrieben.
- [ ] AC-7: Spaceman beenden und neu öffnen: Namen sind noch da.
- [ ] AC-8: Neu bauen und mit dem Skript installieren: Namen sind noch da. **Bisher ungeprüft**; wenn nicht, Sandbox und Signatur überdenken.
- [ ] AC-9: Nach einem Neustart des Macs startet Spaceman von selbst (Launch at login).
