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

