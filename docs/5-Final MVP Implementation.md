# Abschluss MVP Implementation

## Reflexion:

### Was gut lief:

- Arbeitsteilung und Zusammenarbeit: Die Aufgaben konnten effizient aufgeteilt werden, was eine reibungslose Zusammenarbeit ermöglichte – auch ohne ständiges gemeinsames Arbeiten vor Ort.

- Kommunikation im Team: Trotz einzelner Herausforderungen funktionierte der grundsätzliche Austausch im Team gut genug, um die Projektziele zu erreichen.

- Technische Umsetzung: Die Codeverwaltung über GitLab lief stabil und zuverlässig. Auch die Umsetzung der Anwendung (z. B. mit Flutter) funktionierte gut.

- Prozessmethoden: Methoden wie teilstandardisierte Interviews und das Durchsprechen eines Paper Prototypes mit Nutzer:innen erwiesen sich als hilfreich für das Projekt.

### Was schlecht lief:

- Unklare Spezifikationen: Mehrarbeit entstand vor allem durch unzureichend definierte oder kommunizierte Aufgaben. Dies führte teils zu fehlerhaften oder abweichenden Umsetzungen, etwa bei der Animation im Phasescreen.

- Mangel an übergreifendem Wissen: Zu wenige Personen hatten Einblick in alle Aspekte des Projekts, was die Arbeitsteilung in manchen Situationen erschwerte.

- Dokumentation und Aufgabenbeschreibung: Aufgaben wurden teilweise nicht präzise genug dokumentiert, was spätere Korrekturen nötig machte.

Was sich wie Zeitverschwendung angefühlt hat

- Nacharbeiten aufgrund unklarer Aufgaben: Die Anpassungen von bereits umgesetzten Features (z. B. Animationen) hätten durch klarere Spezifikationen im Vorfeld vermieden werden können.

- Doppelarbeit durch vage Designvorgaben: Entwürfe oder Anforderungen, die nachträglich angepasst werden mussten, führten zu ineffizientem Ressourceneinsatz.

## Finale Kritische außeinandersetzung:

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

### MVP-Größe

Die Größe unseres Projektes ist definitiv in dem Rahmen, den wir uns zu Beginn vorgestellt haben.
Einfügen der verschiedenen Funktionalitäten, das Lesen von QR-Codes, die Erstellung eines Spiels und Fraktionen finden war für uns von großer Wichtigkeit.
Ein Hinzufügen der Multiplayer Funktionalität und die Vervollständigung der JSON-Datei hingegen hätte den Rahmen gesprengt und unverhältnismäßig zeitlichen Aufwand verursacht.

Daher ist der Stand der App, den wir innerhalb dieses Projektes erreichen konnten, für uns zufriedenstellend.

## Implementations Dokumentation

### Layout Wiki

<div style="display: flex; align-items: flex-start;">

  <img src="assets/images/Final screens/Final Wiki page.jpg" onerror="this.src='../assets/images/Final screens/Final Wiki page.jpg';" alt="Wiki Screenshot" width="30%" >

  <div style="width:70%;">
    <p>
      Als wir angefangen haben, mit Hilfe von Figma das Layout zu konzipieren, war es uns wichtig, schnell an die Informationen heranzukommen, die man gerade braucht. Deshalb haben wir ein einfach zu verstehendes Menü gewählt, das nur in 3 Seiten unterteilt ist.
    </p>
    <p>
      Spiel betreten, Wiki und Spiel erstellen.
      Als wir die Wiki Page aufgebaut haben, war es uns wichtig, schnell sowohl Fraktionen und deren Einheiten zu sehen.
    </p>
    <p>
      Hier sieht man auf der Wiki Page sowohl die Factions, auf die man drücken kann, um alle Informationen zu bekommen, oder man drückt auf die einzelnen Einheiten, um nur ihre Informationen zu bekommen.
    </p>
    <p>
      Unser Farbschema hat während der Entwicklung viele Veränderungen gesehen.
      Ebenfalls wurden sowohl die Unit- und Faction Icons geändert, um leichter zu erkennen, welche Einheit dargestellt wird.
      Zuletzt wurde das App-Icon durch KI geprompted, dieses ging ebenfalls durch mehrere Variationen.
    </p>
  </div>

</div>

### Logo und Farbwahl

<div style="display: flex; align-items: flex-start;">

  <img src="assets/images/Final screens/AOS symbol.jpg" onerror="this.src='../assets/images/Final screens/AOS symbol.jpg';" alt="AOS symbol" width="30%" >

  <img src="assets/images/logo1.png" onerror="this.src='../assets/images/logo1.png';" alt="Logo 1" width="30%">

  <img src="assets/images/logo2.png" onerror="this.src='../assets/images/logo2.png';" alt="Logo 2" width="30%">

</div>

<div style="display: flex; align-items: flex-start;">
  <div style="width:100%;">
    <p>
      Wir hatten zu beginn 2 Farbschemas, an die wir uns zum Teil noch halten:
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

### Army Page

<div style="display: flex; align-items: flex-start;">

  <img src="assets/images/Final screens/Final Faction page Battle traits.jpg" onerror="this.src='../assets/images/Final screens/Final Faction page Battle traits.jpg';" alt="Final Faction page Battle traits" width="30%" >

  <img src="assets/images/Final screens/Final Faction page Unit.jpg" onerror="this.src='../assets/images/Final screens/Final Faction page Unit.jpg';" alt="Final Faction page Unit" width="30%" >

  <img src="assets/images/Final screens/Final Faction page Abilities.jpg" onerror="this.src='../assets/images/Final screens/Final Faction page Abilities.jpg';" alt="Final Faction page Abilities" width="30%" >

</div>

<div style="display: flex; align-items: flex-start;">
  <div style="width:100%;">
    <p>
      Wenn man in der Wiki page auf eine der Factions drücken sollte, kommt man auf die “Army-Page”, diese bietet alle Informationen dar, die wichtig sind, um seine Fraktion spielen zu können.
    </p>
    <p>
      über diesem Text sieht man den Aufbau einer Faction, oben sieht man die “Battle Traits”, Armee übergreifende Regeln, mit denen jede Fraktion sich anders spielen lässt.
    </p>
    <p>
      Darunter sieht man die Einheiten, einzelne Helden oder Gruppen an Modellen, die durch bestimmte Waffen oder Fähigkeiten ihre Armee zum Sieg bringen sollen. 
      Einheiten können mit mehreren Waffen oder Fähigkeiten ausgerüstet sein.
      Jede Einheit hat ihre eigenen Fähigkeiten und Waffen, die durch wischen durchgewechselt werden können.
    </p>
    <p>
      Darunter sieht man die spezifischen Enhancements, die nur auf Generälen verwendet werden können.
      Von diesen Enhancements muss eins ausgewählt werden, die Anderen können nicht genutzt werden.
    </p>
  </div>

</div>

### Spiel betreten/erstellen

<div style="display: flex; align-items: flex-start;">
  <img src="assets/images/Final screens/Final Join game.jpg" onerror="this.src='../assets/images/Final screens/Final Join game.jpg';" alt="Final Join game" width="50%" >

  <img src="assets/images/Final screens/Final Create Game.jpg" onerror="this.src='../assets/images/Final screens/Final Create Game.jpg';" alt="Final Create Game" width="50%" >

</div>

<div style="display: flex; align-items: flex-start;">
  <div style="width:100%;">
    <p>
      Wenn zugelassen, aktiviert sich die Kamera, liest den QR-Code ein und fügt es bei der Game-ID ein.
      Im Moment werden Game ID’s bzw. QR-Codes allgemein gelesen, aber eine richtige Verbindung ist nicht implementiert.
    </p>
    <p>
      Zusätzlich ist das wählen eines Usernames zurzeit nicht implementiert, der User ist zurzeit in der “Spiel Erstellen” Page immer “HostPlayer”
    </p>
    <p>
      Auf der "Spiel Erstellen" Page wird die Game-ID eingegeben, der Host und der Client angezeigt und die Möglichkeit gegeben, das Spiel zu starten.
    </p>
    <p>
      Hier ist gerade ebenfalls noch keine korrekte Implementation der Verbindung erstellt, es ist also immer “Default” Host und Client, die gegeneinander spielen.
    </p>
    </div>

</div>

### Game Lobby und Start

<div style="display: flex; align-items: flex-start;">

  <img src="assets/images/Final screens/Final Join game lobby.jpg" onerror="this.src='../assets/images/Final screens/Final Join game lobby.jpg';" alt="Final Join game lobby" width="50%" >

  <img src="assets/images/Final screens/Final who starts.jpg" onerror="this.src='../assets/images/Final screens/Final who starts.jpg';" alt="Final who starts" width="50%" >
</div>

<div style="display: flex; align-items: flex-start;">
  <div style="width:100%;">
    <p>
      Sobald beide Spieler bereit sind und gestartet wird, wählen beide Spieler ihre Fraktion, haben aber ebenfalls die Möglichkeit, die Game Lobby zu verlassen.
      Die GameID, der Host und der Client werden hier angezeigt, um sicher zu sein, dass die Spieler in der gleichen Lobby sind.
    </p>
    <p>
      Nach der Armeewahl muss entschieden werden, wer den ersten Zug hat.
      Mit einer Animation wird nun einer der Spieler gewählt, wonach das Spiel beginnt.
    </p>
  </div>

</div>

### Ingame und Phasen

<div style="display: flex; align-items: flex-start;">

  <img src="assets/images/Final screens/Final Phases screen.jpg" onerror="this.src='../assets/images/Final screens/Final Phases screen.jpg';" alt="Final Phases screen" width="50%" >
  <img src="assets/images/Final screens/Final Ingame Screen.jpg" onerror="this.src='../assets/images/Final screens/Final Ingame Screen.jpg';" alt="Final Ingame Screen" width="50%" >
</div>

<div style="display: flex; align-items: flex-start;">
  <div style="width:100%;">
    <p>
      Nach dem Auswürfen des ersten Spielers wird nun eine Animation gezeigt, die jede neue “Spielphase” verkündet.
      Diese Spielphasen sind relevant, um bestimmte Fähigkeiten zu verwenden, mit Fern- oder Nahkampfwaffen zu kämpfen oder um Magie zu nutzen.
    </p>
    <p>
      Diese Animation zeigt klar und deutlich an, in welcher Phase sich das Spiel befindet.
      Hier sieht man ebenfalls erneut eine Page, die der Wiki ähnelt, jedoch können hier Lebenspunkte abgezogen oder hinzugefügt werden, Movement reduziert und erhöht werden oder Einheiten-Fähigkeiten überprüft werden.
    </p>
    <p>
      Ebenfalls gibt es die Möglichkeit, Informationen des Gegenspielers zu sehen, um immer zu wissen, wie verwundet seine Armee ist, oder wie viele Fähigkeiten verwendet wurden.
      Das Spiel kann hier ebenfalls verlassen werden, sollte man aufgeben, keine Zeit mehr haben oder einen Fehler bspw. bei der Fraktionswahl gemacht haben. Es kann auch für den sog. "Rage Quit" genutzt werden.
      Dazu kann man von hier auch in die nächste Phase übergehen, welche wieder eine kurze Animation zeigt.
    </p>
    <p>
      Zurzeit fehlt noch die Implementierung, Fähigkeiten zu entfernen, sollten sie bereits verwendet worden sein.
      Die Darstellung von Fähigkeiten in bestimmten Phasen ist ebenfalls noch nicht implementiert, also sieht man gerade alle Fähigkeiten zu jeder Zeit.
    </p>
  </div>

</div>
