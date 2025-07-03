# Abschluss MVP Implementation

## Screenshots InApp

### Zukünftige features die implementiert werden müssen:
Vollständige Implementierung von Mehrspieler-Funktionen

- Richtige QR-Code-Verbindung

- Möglichkeit, einen Benutzernamen auszuwählen

- Wir haben eine grundlegende Funktion hinzugefügt, die QR-Codes lesen kann sowie das Einfügen von Codes ermöglicht.

- Die Mehrspieler-Funktionalität ist jedoch noch nicht enthalten.

Möglichkeit, mehrere Runden zu spielen, ohne dass nach einer Runde Fehler auftreten

- Implementierung von mehreren Runden, mit konsistenter Verfolgung von HP, Fähigkeitsnutzung und mehr

- Zurzeit funktionieren die Animationen während der verschiedenen Phasen, jedoch gibt es einen Fehler nach dem Abschluss einer kompletten Spielrunde.

Möglichkeit, mehrere Runden zu spielen, ohne dass nach einer Runde Fehler auftreten

- Implementierung von mehreren Runden, mit konsistenter Verfolgung von HP, Fähigkeitsnutzung und mehr

- Zurzeit funktionieren die Animationen während der verschiedenen Phasen, jedoch gibt es einen Fehler nach dem Abschluss einer kompletten Spielrunde.

Barrierefreiheits-Verbesserungen

- Zusätzliche Accessibility Scans von neu implementierten Funktionen

- Langer Druck auf eine Fraktion bringt user zur wiki seite

- Es besteht der Bedarf, weitere Barrierefreiheits-Verbesserungen umzusetzen, um die Benutzerfreundlichkeit zu erhöhen und Unübersichtlichkeit zu reduzieren.

Spiel-Verbesserungen

- Entfernung jedes einzelnen Modells im Spielbereich – die gesamte Einheit sollte ein einziges Profil sein

- Anzeigen, ob eine Fähigkeit im Spielmodus bereits verwendet wurde

- Änderung des Abschnitts „Waffe“ in der Wiki zu „Verbesserungen“

Aktuell ist eine vollständige Spielrunde spielbar. Es gibt jedoch einige Verbesserungen, um das Spiel reibungsloser zu gestalten, zusätzlich zur Mehr-Runden-Funktion.
Zum einen gab es einen Kommunikationsfehler bei der Erstellung des Spielbereichs, der nun jedes einzelne Modell als Profil anzeigt.
In den meisten Fällen hat ein Modell nur 1 HP, was die Anzeige mehrerer Einheiten-Statblöcke unnötig und unübersichtlich macht.
Modelle mit mehreren HP haben normalerweise eine geringe Anzahl, was die Option zur Mehrfacheinheitenanzeige nur als mögliche, optionale Ergänzung sinnvoll macht.

Ergänzungen in Sprachdateien
- In bestimmten Fällen fehlen noch Einträge in den Sprachdateien – diese müssen ergänzt und korrekt implementiert werden.


### Implementations Dokumentation

</div>
<div style="display: flex; align-items: flex-start;">

  <img src="assets/images/Final screens/Final Wiki page.jpg" onerror="this.src='../assets/images/Final screens/Final Wiki page.jpg';" alt="Wiki Screenshot" width="30%" >

  <div style="width:30%;">
    <p>
      Als wir angefangen haben, mit der Hilfe von Figma das Layout zu konzipieren, war es uns wichtig, schnell an die Informationen heranzukommen, die man gerade braucht. Deshalb haben wir ein einfach zu verstehendes Menü gewählt, das nur in 3 Seiten unterteilt ist.
    </p>
    <p>
      Spiel betreten, Wiki und Spiel erstellen.
      Als wir die Wiki Page aufgebaut haben, war es uns wichtig, schnell sowohl Fraktionen und deren Einheiten zu sehen.
    </p>
    <p>
      Hier sieht man auf der Wiki page sowohl die Factions, auf die man pressen kann, um alle Informationen zu bekommen, oder man drückt auf die einzelnen Einheiten, um nur ihre Informationen zu bekommen.
    </p>
    <p>
      Unser Farbschema hat während der Entwicklung viele Veränderungen gesehen.
      Ebenfalls wurden sowohl die Unit- und Faction Icons geändert, um leichter zu erkennen, welche Einheit dargestellt wird.
      Zuletzt wurde das App-Icon durch KI geprompted, dieses ging ebenfalls durch mehrere variationen.
    </p>
  </div>

</div>
<div style="display: flex; align-items: flex-start;">

  <img src="assets/images/Final screens/AOS symbol.jpg" onerror="this.src='../assets/images/Final screens/AOS symbol.jpg';" alt="AOS symbol" width="30%" >

  <img src="assets/images/logo1.jpg" onerror="this.src='../assets/images/logo1.jpg';" alt="Logo 1" width="30%" margin-right="10%">

  <img src="assets/images/logo2.jpg" onerror="this.src='../assets/images/logo2.jpg';" alt="Logo 2" width="30%" margin-right="10%">

  <div style="width:30%;">
    <p>
      Wir hatten zu beginn 2 Farbschemas, an die wir uns zum teile noch halten:
      Wir wollten, dass die Farben zu dem Farbschema von Warhammer 
      passen, damit bereits durch einen kurzen Blick erkannt werden kann 
      um was sich unsere App dreht.
      Anbei sieht man ein Logo für Warhammer, das viel Blau und Gold 
      beinhaltet die Farben, auf die wir uns geeinigt haben.
    </p>
    <p>
      Vorgeschlagenes Farbschema 1: (geteilte Komplementärfarbe)
      Primäre Farbe: #36009C 
      Background #36009C
      Sekundäre Farbe: #9C8400 
      Text #9C8400
      Tertiärfarbe: #00669C 
      Interaction #00669C
    </p>
    <p>
      Vorgeschlagenes Farbschema 2:
      Primäre Farben:
      Background #1E2A45
      Akzentfarben für Icons usw. #D4AF37
      Sekundäre Farben:
      Text #CCCCCC
      Interaktion (z. B. Hover) #4C6FFF
    </p>
    <p>
      Finales Farbeschema:
      Primäre Farben
      Background: #E8E9F3
      Text: #230007
      Sekundäre Farben
      Highlight Text: #D2BF55
      Highlight Background: #0D00A4
      Highlight Border 1: #D2BF55
      Highlight Border 2: #0D00A4
      Tertiärfarben / Ergänzende Farben
      App Background: #95969D
      Dunklerer App Background: #414245
      Helle Textfarbe auf dunklem Grund: #FFFFFF
    </p>
    <p>
      Unser erstes Icon wurde mit der Hilfe von Recraft.ai erstellt, jedoch waren wir hiermit nicht ganz zufrieden, also haben wir mit ChatGPT ein weiteres, finales Icon erstellt.
    </p>
  </div>

  </div>
<div style="display: flex; align-items: flex-start;">

  <img src="assets/images/Final screens/Final Faction page Battle traits.jpg" onerror="this.src='../assets/images/Final screens/Final Faction page Battle traits.jpg';" alt="Final Faction page Battle traits" width="30%" >

  <img src="assets/images/Final screens/Final Faction page Unit.jpg" onerror="this.src='../assets/images/Final screens/Final Faction page Unit.jpg';" alt="Final Faction page Unit" width="30%" >

  <img src="assets/images/Final screens/Final Faction page Abilities.jpg" onerror="this.src='../assets/images/Final screens/Final Faction page Abilities.jpg';" alt="Final Faction page Abilities" width="30%" >

  <div style="width:30%;">
    <p>
      Wenn man in der Wiki page auf eine der Factions drücken sollte, kommt man auf die “Army-Page”, diese bietet alle Informationen dar, die wichtig sind, um seine Fraktion spielen zu können.
    </p>
    <p>
      Zur Linken sieht man den Aufbau einer Faction, oben sieht man die “Battle Traits”, Armee übergreifende Regeln, mit denen jede Fraktion sich anders spielen lässt.
    </p>
    <p>
      Darunter sieht man die Einheiten, einzelne Helden oder Gruppen an Modellen, die durch bestimmte Waffen oder Fähigkeiten ihre Armee zum Sieg bringen sollen. 
      Einheiten können mit mehreren Waffen oder Fähigkeiten ausgerüstet sein.
      Jede Einheit hat ihre eigenen Fähigkeiten und Waffen, die durch einen Swipe durchsucht werden können.
    </p>
    <p>
      Darunter sieht man die spezifischen Enhancements, die nur auf Generälen verwendet werden können.
      Von diesen Enhancements muss ein einzelnes gewählt werden, die anderen verfallen dann während dem spiel
    </p>
  </div>
