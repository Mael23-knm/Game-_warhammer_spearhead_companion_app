# Design

## Papier Prototypen

### Papier Prototyp 1
![Paper Prototype 1 by Johannes](assets/images/paperprototype1.jpg)

Feedback vom anderen Praktika Team:

- Suchbutton im Wiki wird leicht übersehen => stattdessen Suchleiste?

- Longpress-Funktion in Fraktionsauswahl für User unklar => stattdessen Longclick --> Popup-Menü von unten mit Link zum Wiki oder Kontextmenü?

- Vielleicht Info-Icon neben der Fraktionsüberschrift statt longpress


### Paper Prototype 2
![Paper Prototype 2 by Max](assets/images/paperprototype2.jpg)

Feedback vom anderen Praktika Team:

- Präsentation der Einheiten (im Einzelnen das Layout, in dem sie präsentiert werden)

- fehlendes Hauptmenü oder Tutorial

### Finales Figma Prototype
![Warhammer Figma Design](assets/WarhammerFigmaDesign.pdf)

## Adaption des Papier-Prototyps zum finalen Figma-Prototyp

Der finale Figma-Prototyp basiert in weiten Teilen auf dem zuvor erstellten Papier-Prototyp. Viele Layouts und UI-Elemente wurden direkt übernommen und anschließend im Designsystem (Farben, Typografie, Icons) verfeinert.

**Übernommene Elemente:**  
- Die Join-Game-Seite und fast alle weiteren Screens wurden nahezu unverändert umgesetzt.  
- Die untere Navigationsleiste wurde ergänzt, ist aber die einzige strukturelle Änderung auf diesen Seiten.  
- Buttons und Eingabefelder zur Eingabe der Game-ID wurden direkt übernommen.    
- Die Phase-Screen-Seite wurde inhaltlich übernommen und farblich angepasst.  
- Die Item-Detailansicht wurde vollständig aus dem Papierprototyp übernommen.  
- Das definierte Farbschema aus dem Papierprototyp wurde durchgehend umgesetzt.

**Überarbeitete Elemente:**  
- In der GameLobby wurde ein zusätzliches Menü ergänzt.  
- Bei der Anzeige der Game-ID in der GameLobby wurde ein Button zum Kopieren der ID hinzugefügt.  
- Die WhoBegins-Seite wurde vollständig neu gestaltet, um sich visuell besser in das Gesamtdesign einzufügen.

**Fazit:**  
Die meisten Änderungen betrafen die visuelle Verfeinerung sowie kleinere Erweiterungen zur Verbesserung der Benutzerfreundlichkeit.


### Finales Flutter Design
![Wiki](assets/images/Wiki.png)
![Wiki2](assets/images/Wiki2.png)
![Wiki3](assets/images/Wiki3.png)
![Wiki4](assets/images/Wiki4.png)
![Wiki_Factionpage0.png](assets/images/Wiki_Factionpage0.png)
![Wiki_Factionpage1.png](assets/images/Wiki_Factionpage1.png)
![Wiki_Factionpage2.png](assets/images/Wiki_Factionpage2.png)
![Wiki_Factionpage3.png](assets/images/Wiki_Factionpage3.png)
![Wiki_Factionpage4.png](assets/images/Wiki_Factionpage4.png)

## Schriftarten und Farben

### Vorgeschlagenes Farbschema 1 (geteilte Komplementärfarbe)

Primäre Farbe: #36009C Background ![#36009C](https://placehold.co/15x15/36009C/36009C.png)

Sekundäre Farbe: #9C8400 Text ![#9C8400](https://placehold.co/15x15/9C8400/9C8400.png)

Tertiärfarbe: #00669C Interaction ![#00669C](https://placehold.co/15x15/00669C/00669C.png)

### Vorgeschlagenes Farbschema 2

**Primäre Farben:**

Background #1E2A45 ![#1E2A45](https://placehold.co/15x15/1E2A45/1E2A45.png)

Akzentfarben für Icons usw. #D4AF37 ![#D4AF37](https://placehold.co/15x15/D4AF37/D4AF37.png)

**Sekundäre Farben:**

Text #CCCCCC ![#CCCCCC](https://placehold.co/15x15/CCCCCC/CCCCCC.png)

Interaktion (z. B. Hover) #4C6FFF ![#4C6FFF](https://placehold.co/15x15/4C6FFF/4C6FFF.png)

### Vorgeschlagene Schriftkombination

Primäre Schriftart: Inter

Sekundäre Schriftart: Cinzel

Inter: https://fonts.google.com/specimen/Inter

Cinzel: https://fonts.google.com/specimen/Cinzel

## Finales Farbeschema

### Primäre Farben

Background: ![#E8E9F3](https://placehold.co/15x15/E8E9F3/E8E9F3.png)
    
Text: ![#230007](https://placehold.co/15x15/230007/230007.png)

### Sekundäre Farben

Highlight Text: ![#D2BF55](https://placehold.co/15x15/D2BF55/D2BF55.png)

Highlight Background: ![#0D00A4](https://placehold.co/15x15/0D00A4/0D00A4.png)

Highlight Border 1: ![#D2BF55](https://placehold.co/15x15/D2BF55/D2BF55.png)

Highlight Border 2: ![#0D00A4](https://placehold.co/15x15/0D00A4/0D00A4.png)

### Tertiärfarben / Ergänzende Farben

App Background: ![#95969D](https://placehold.co/15x15/95969D/95969D.png)

Dunklerer App Background: ![#414245](https://placehold.co/15x15/414245/414245.png)

Helle Textfarbe auf dunklem Grund: ![#FFFFFF](https://placehold.co/15x15/FFFFFF/FFFFFF.png)

## Logo-Vorschläge

Dies ist der von recraft.ai erstellte Logo-Vorschlag 1

![Logo-Vorschlag 1 von recraft.ai](assets/images/logo1.png)

Dies ist das vorgeschlagene Logo 2, erstellt von ChatGPT (DALLE)

![Logo-Vorschlag 2 von ChatGPT (DALLE)](assets/images/logo2.png)

### Data Flow Diagram
![Data Flow Diagram by Max](assets/images/Data_flow_diagram.png)

### User Flow Diagram
![User Flow Diagram by Nick](assets/images/User_flow_diagram.png)

**Anmerkung:**  
Im Diagramm ist kein zentrales Hauptmenü eingezeichnet, da die Anwendung kein klassisches Hauptmenü besitzt. 
Der Einstiegspunkt ist die Wiki-Seite, die als Startseite dient. Die Navigation zwischen den Hauptbereichen erfolgt über eine dauerhaft sichtbare Navigationsleiste am unteren Bildschirmrand.(Siehe oben "Finales Flutter Design")

## Testfälle und Testprozess

### Testfall 1: **Fraktion auswählen**

**Ziel:**  
Sicherstellen, dass Nutzer:innen eine Fraktion korrekt auswählen und speichern können.

**Testschritte:**

- Dropdown-Menü zur Fraktionsauswahl öffnen  
- „Adeptus Mechanicus“ (oder andere) auswählen  
- Auswahl bestätigen

**Erwartetes Ergebnis:**

- Nur einheitenrelevante Daten dieser Fraktion sind sichtbar  
- Armee-Validierung erfolgt korrekt auf Basis der Auswahl

---

### Testfall 2: **Phase Screen**

**Ziel:**  
Sicherstellen, dass der Phase-Screen alle Spielphasen korrekt und in Reihenfolge darstellt.

**Testvoraussetzung:**  
Spiel wurde gestartet, Armeen erstellt, Spieler:innen befinden sich im aktiven Spielmodus.

**Testschritte:**

1. Neues Spiel starten  
2. Phase-Screen öffnen  
3. Phasen prüfen  
4. „Nächste Phase“-Button betätigen  
5. Durch alle Phasen navigieren  
6. Rücksprung zur ersten Phase testen

**Erwartete Phasenreihenfolge:**

1. Start of Turn  
2. Hero Phase  
3. Movement Phase  
4. Shooting Phase  
5. Charge Phase  
6. Combat Phase  
7. End of Turn

**Erwartetes Ergebnis:**

- Alle Phasen werden angezeigt  
- Phase-Wechsel per Button möglich  
- UI zeigt die aktive Phase deutlich an

## App-Aufgaben zur Bewertung

### Evaluierte Nutzungsszenarien

1. **„Finde heraus, wie die Fraktion Stormcast Eternals funktioniert.“**  
   → Nutzer:innen konnten gezielt über die Wiki-Ansicht Fraktionsdetails recherchieren.

2. **„Stell dir vor, dein Gegner spielt Skaven.“**  
   → Die App bot schnellen Zugriff auf gegnerische Stärken und Schwächen über das Wiki.

3. **„Bereite dich auf dein nächstes Spiel mit deiner Lieblingsfraktion vor.“**  
   → Armee-Erstellung, Einheiten-Infos und strategische Phasenansicht wurden erfolgreich genutzt.

4. **„Spiele ein komplettes Spiel im Modus der verbundenen App.“**  
   → Spieler:innen konnten mit ihrer Armee durch die Spielphasen geführt werden.

## Erkenntnisse aus UI-Tests

### 1. **Suchfunktion & Wiki-Zugriff**

- Der ursprüngliche **Search-Button** wurde leicht übersehen  
  → **Verbesserung**: Suchleiste prominent platzieren
- Die **Longpress-Funktion** zur Fraktionsinfo war unklar  
  → **Alternative**: Kontextmenü per Klick oder Info-Icon neben dem Fraktionsnamen

---

### 2. **Präsentation & Navigation**

- Einheitenansicht wurde als unübersichtlich empfunden  
  → **Verbesserung**: Überarbeitung des Layouts  
- **Hauptmenü oder Tutorial** fehlte, insbesondere für neue Nutzer:innen  
  → wurde mehrfach als notwendig genannt

---

### 3. **Farben, Schrift & Logo**

- Zwei alternative **Farbpaletten** getestet:  
  1. Kräftiger Kontrast (#36009C vs. #00669C)  
  2. Dunkler Hintergrund mit Goldakzenten (#1E2A45 + #D4AF37)
- Schriften:  
  - **Inter** (Lesbarkeit)  
  - **Cinzel** (thematisch passend)
- Logos:  
  - Vorschlag 1 via **recraft.ai**  
  - Vorschlag 2 via **ChatGPT (DALL·E)**  
  → Beide müssen in der `lit.bib` als KI-generiert referenziert werden



## Reflexion: Methoden & Vorgehen

### 1. **Einsatz der Prototypen**

- **Papierprototyp** (Low-Fidelity)  
  ✔ Schnell, günstig, gutes Feedback (z. B. Longpress-Problematik)  
  ✖ Kaum Interaktionen möglich

- **Figma** (High-Fidelity)  
  ✔ Visuelles UI-Feedback, Navigation testbar  
  ✖ Keine echte Logik (z. B. Armeeprüfung bleibt simuliert)

- **Flutter** (Umsetzung)  
  ✔ Funktionsfähig, testbare Interaktionen  
  ✖ Höherer Änderungsaufwand, technisches Know-how notwendig

### 2. **Sinnhaftigkeit der Prototypen**

- Ja, die Prototypen waren extrem hilfreich:  
  → Frühzeitiges Identifizieren von UX-Problemen  
  → Iterative Verbesserung möglich  
  → Visuelle und funktionale Entscheidungen wurden fundiert getroffen


## Reflexion des Designprozesses

Der gesamte Designprozess vom Papierprototyp über Figma bis zur Flutter-Implementierung ermöglichte eine strukturierte und iterative Entwicklung der Benutzeroberfläche. Dabei wurden verschiedene Erkenntnisse gewonnen und gezielte Anpassungen vorgenommen.

### Iterative Entwicklung mit klaren Schritten

- **Papierprototyp**:  
  Diente als erste Visualisierung der Grundidee. Die einfache Darstellung ermöglichte es, frühzeitig strukturelle Probleme und Missverständnisse im UI zu identifizieren. Rückmeldungen anderer Teams halfen dabei, Designentscheidungen zu überdenken.

- **Figma-Prototyp**:  
  In Figma wurde das Design deutlich verfeinert. Hier erfolgte die Umsetzung des Farbschemas, der finalen Typografie und der Seitenstruktur. Besonders positiv war, dass viele Elemente aus dem Papierprototyp direkt übernommen werden konnten etwa die Join-Game- und Phase-Seiten und nur vereinzelt visuelle oder funktionale Anpassungen notwendig waren (z. B. neue WhoBegins-Seite, ergänzte Navigationsleiste).

- **Flutter-Implementierung**:  
  Die technische Umsetzung in Flutter ermöglichte schließlich echte Interaktivität. Die Nutzerführung, das Layout und die Farben wurden wie im Figma-Prototyp übernommen. Einige Elemente etwa QR-Code-Funktionalitäten oder das Menü in der GameLobby konnten jetzt praktisch erlebbar gemacht und getestet werden.

### Stärken des Prozesses

- Die **frühe Nutzerperspektive** durch Feedbackrunden war entscheidend für das Herausarbeiten intuitiver UI-Elemente.
- Der **schrittweise Aufbau der Prototypen** hat sich bewährt: vom einfachen Skizzen-Feedback bis zur nutzbaren App.
- Die **Wahl eines konsistenten Farbschemas** sowie der gezielte Einsatz von Typografie und Iconografie haben dem UI ein professionelles und thematisch passendes Erscheinungsbild verliehen.

### Herausforderungen & Zeitfresser

- Manche Ideen wirkten auf Papier funktional, erwiesen sich aber in der realen Anwendung als unpraktisch
- Der Aufwand für Änderungen nahm mit jedem Schritt zu. Änderungen, die im Papier noch in Sekunden machbar waren, mussten in Flutter technisch geplant und umgesetzt werden.

### Fazit

Der Designprozess war insgesamt sehr erfolgreich. Die iterative Vorgehensweise hat nicht nur zur Verbesserung der Usability beigetragen, sondern auch zur Klarheit im Team beigetragen, was Struktur, Designprinzipien und technische Umsetzung betrifft. Durch die direkte Rückkopplung aus Tests und Nutzerfeedback konnte ein durchdachtes, konsistentes und funktionales App-Design realisiert werden.

### 3. **Quellen & Hilfsmittel**

- **KI-Tools für Logo-Design**  
  - `recraft.ai`  
  - `ChatGPT (DALL·E)`
- **Farb- & Schriftwahl**  
  - `Google Fonts`: [Inter](https://fonts.google.com/specimen/Inter), [Cinzel](https://fonts.google.com/specimen/Cinzel)  
  - Farbpaletten-Tools: z. B. Adobe Color  