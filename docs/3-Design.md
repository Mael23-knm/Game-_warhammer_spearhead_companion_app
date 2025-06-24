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

## App-Aufgaben zur Bewertung

1. „Finde heraus, wie die Fraktion „Stormcast Eternals“ funktioniert.“
2. „Stell dir vor, dein Gegner spielt „Skaven“. Nutze die App, um dich darüber zu informieren, was du wissen solltest.“
3. „Bereite dich auf dein nächstes Spiel mit deiner Lieblingsfraktion vor.“
4. „Spiele ein komplettes Spiel im Modus der verbundenen App.“

### Test cases and testing process.
**Testfall 1: Choose Faction** 

Ziel:  Sicherstellen, dass der Benutzer eine Fraktion aus der verfügbaren Liste korrekt auswählen und speichern kann.

Testschritte:

-Klicke auf das Dropdown-Menü oder Auswahlfeld für Fraktionen
-Wähle eine Fraktion aus der Liste, z. B. „Adeptus Mechanicus“
-Bestätige die Auswahl


**Erwartete Ergebnis:** 

Nur einheitenrelevante Daten dieser Fraktion sind verfügbar (Z.B Einheitsliste)
Die Armee wird regelkonform validiert basierend auf der gewählten Fraktion

**Testfall 2: Phase Screen **

-Ziel: Sicherstellen, dass der Phase-Screen die Spielphasen in korrekter Reihenfolge darstellt und Benutzer sauber von einer Phase zur nächsten wechseln kann

 wir nehmen an dass der Spiel schon gestartet hat, dass die Armee schon erstellt sind und dass Spieler im aktiver spielmodus sind

**Testschritte:**

-Starte ein neues Spiel
-Öffne den Phase Screen
-Überprüfe die angezeigten Phasen (Reihenfolge siehe unten)
-Klicke auf „Nächste Phase“
-Wiederhole, bis alle Phasen durchlaufen sind
-Versuche, von der letzten Phase wieder zur ersten zu wechseln

**Erwartete Phasenreihenfolge:**

1-Start of Turn 
2-Hero Phase
3-Movement Phase
4-Shooting Phase
5-Charge Phase
6-Combat Phase
7-End of Turn

Erwartete Ergebnis:
-Alle Phasen werden korrekt angezeigt
- Der Spieler kann per Button Phase wechseln
- UI zeigt deutlich, in welcher Phase sich der Spieler befindet

## Demo



# Zusammenfassung der wichtigsten Erkenntnisse und Anpassungen (Reflexion auf den UI-Test):
Beim UI-Test und durch Rückmeldungen aus der Nutzung des Paper-Prototyps ergaben sich mehrere Verbesserungspotenziale in Bezug auf Benutzerführung, visuelle Gestaltung und Funktionsverständnis:

## 1. Suchfunktion und Wiki-Zugriff:

Der aktuelle Search Button im Wiki wurde von Testpersonen leicht übersehen.

Verbesserungsvorschlag: Eine prominentere Suchleiste statt eines Buttons.

Die Longpress-Funktion zur Fraktionsinfo war unklar. Stattdessen wurde vorgeschlagen, ein Kontextmenü oder ein Bottom-Sheet über einen einfachen Klick zu öffnen – z. B. mit Verlinkung zum Wiki oder einer kurzen Fraktionsinfo.

Ergänzend: Ein Info-Icon neben dem Fraktionsnamen wäre intuitiver als eine versteckte Longpress-Funktion.

## 2. Präsentation & Navigation:

Die Detailansicht der Einheiten wurde als unübersichtlich empfunden. Hier wird eine Überarbeitung des Layouts angestrebt.

Ein Hauptmenü oder Tutorial fehlt derzeit und wurde mehrfach als notwendig genannt, besonders für Erstnutzer:innen.

## 3. Farben, Schrift & Logo:

Zwei alternative Farbpaletten wurden vorgeschlagen – eine mit kräftigen Kontrasten (#36009C vs. #00669C), die andere mit dunklem Hintergrund und goldfarbenen Akzenten (#1E2A45 + #D4AF37).

Als Schriften wurden Inter (für Lesbarkeit) und Cinzel (für thematische Wirkung) gewählt.

Zwei Logo-Vorschläge stammen aus recraft.ai und ChatGPT (DALL·E), die noch weiter evaluiert werden.

## 4. Evaluierte Aufgaben (App-Tasks):
Die folgenden Nutzungsszenarien wurden erfolgreich getestet:

Fraktionsinformationen abrufen („Stormcast Eternals“)

Strategische Infos zu Gegnerfraktionen finden („Skaven“)

Spielvorbereitung mit Lieblingsfraktion

Komplettes Spiel im vernetzten Modus durchführen


1. Gedanken zu den Methoden : 

Die Prototyping-Methoden (Papierprototyp, Figma, Flutter) waren sinnvoll und effektiv, um frühzeitig Feedback zu sammeln und die Benutzerfreundlichkeit zu testen:

- Papierprototyp (Low-Fidelity):

✔ Schnell & kostengünstig – Erlaubte frühe Tests ohne Code.

✔ Direktes Feedback (z. B. unklare Longpress-Funktion, Suchbutton-Problem).

✖ Limitiert für Interaktionen – Manche Funktionen (z. B. dynamische Menüs) waren schwer darstellbar.

- Figma (High-Fidelity Prototyp):

✔ Realistischere UI-Interaktionen (z. B. Phasenwechsel, Fraktionsauswahl).

✔ Visuelles Feedback (Farben, Schriftarten, Layout).

✖ Keine echte Logik – Funktionen wie Armee-Validierung blieben abstrakt.

- Flutter (Finales Design):

✔ Funktionsfähiger Prototyp – Näher am Endprodukt.

✔ Testfälle überprüfbar (z. B. Phasenablauf, Fraktionsfilter).

✖ Mehr Aufwand für Änderungen im Vergleich zu Figma/Papier.

2. Sinnhaftigkeit der Prototypen :

Ja, sie waren sehr hilfreich!

Frühe Usability-Probleme wurden erkannt (z. B. Suchfunktion, Longpress-Unklarheit).

Iterative Verbesserung durch Feedback (z. B. Kontextmenü statt Longpress, bessere Einheiten-Darstellung).

Visuelle Entscheidungen (Farben, Schriftarten, Logo) konnten fundiert getroffen werden.

3. Verwendete Quellen/Hilfsmittel : 

AI-Tools für Logo-Design:2

recraft.ai → Logo-Vorschlag 1

ChatGPT (DALL·E) → Logo-Vorschlag 2

Müssen in lit.bib referenziert werden (z. B. als "Generierte Logos mittels KI-Tool").

- Farb- & Schriftwahl:

Google Fonts (Inter, Cinzel) → Korrekte Links in der Dokumentation angeben.

Farbpaletten-Tools (z. B. Adobe Color) → Falls verwendet, referenzieren.


## Reflexion des Designprozesses

Der gesamte Designprozess vom Papierprototyp über Figma bis zur Flutter-Implementierung ermöglichte eine strukturierte und iterative Entwicklung der Benutzeroberfläche. Dabei wurden verschiedene Erkenntnisse gewonnen und gezielte Anpassungen vorgenommen.

### Iterative Entwicklung mit klaren Schritten

- **Papierprototyp**:  
  Diente als erste Visualisierung der Grundidee. Die einfache Darstellung ermöglichte es, frühzeitig strukturelle Probleme und Missverständnisse im UI zu identifizieren. Rückmeldungen anderer Teams (z. B. zu versteckten Funktionen wie dem Longpress) halfen dabei, Designentscheidungen zu überdenken.

- **Figma-Prototyp**:  
  In Figma wurde das Design deutlich verfeinert. Hier erfolgte die Umsetzung des Farbschemas, der finalen Typografie und der Seitenstruktur. Besonders positiv war, dass viele Elemente aus dem Papierprototyp direkt übernommen werden konnten etwa die Join-Game- und Phase-Seiten und nur vereinzelt visuelle oder funktionale Anpassungen notwendig waren (z. B. neue WhoBegins-Seite, ergänzte Navigationsleiste).

- **Flutter-Implementierung**:  
  Die technische Umsetzung in Flutter ermöglichte schließlich echte Interaktivität. Die Nutzerführung, das Layout und die Farben wurden wie im Figma-Prototyp übernommen. Einige Elemente etwa QR-Code-Funktionalitäten oder das Menü in der GameLobby konnten jetzt praktisch erlebbar gemacht und getestet werden.

### Stärken des Prozesses

- Die **frühe Nutzerperspektive** durch Feedbackrunden war entscheidend für das Herausarbeiten intuitiver UI-Elemente.
- Der **schrittweise Aufbau der Prototypen** hat sich bewährt: vom einfachen Skizzen-Feedback bis zur nutzbaren App.
- Die **Wahl eines konsistenten Farbschemas** sowie der gezielte Einsatz von Typografie und Iconografie haben dem UI ein professionelles und thematisch passendes Erscheinungsbild verliehen.

### Herausforderungen & Learnings

- Manche Ideen wirkten auf Papier funktional, erwiesen sich aber in der realen Anwendung als unpraktisch
- Der Aufwand für Änderungen nahm mit jedem Schritt zu. Änderungen, die im Papier noch in Sekunden machbar waren, mussten in Flutter technisch geplant und umgesetzt werden.

### Fazit

Der Designprozess war insgesamt sehr erfolgreich. Die iterative Vorgehensweise hat nicht nur zur Verbesserung der Usability beigetragen, sondern auch zur Klarheit im Team beigetragen, was Struktur, Designprinzipien und technische Umsetzung betrifft. Durch die direkte Rückkopplung aus Tests und Nutzerfeedback konnte ein durchdachtes, konsistentes und funktionales App-Design realisiert werden.
