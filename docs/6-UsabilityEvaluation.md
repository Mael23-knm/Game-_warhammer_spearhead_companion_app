# Usability Evaluation

## Accessibility Evaluation

Hier wird das Vorgehen zur Accessibility dokumentiert. Das heißt es wurden von allen betreffenden Screens Screenshots mittels Accessibility Scanner angefertigt (z.B. Phase Page nicht relevant weil nichts gefunden oder Ingame Opponent Page, da gleich wie Wiki). Diese werden hier aufgelistet mit allen Mängeln nebst theoretischer Lösung des Problems.

### Wiki-Seite

<div style="display: flex; align-items: flex-start;">

  <img src="assets/images/accessibility_eval_docu/wiki_main.jpg" onerror="this.src='../assets/images/accessibility_eval_docu/wiki_main.jpg';" alt="Wiki Main Screenshot" width="30%">

  <img src="assets/images/accessibility_eval_docu/wiki_faction.jpg" onerror="this.src='../assets/images/accessibility_eval_docu/wiki_faction.jpg';" alt="Wiki Faction Screenshot" width="30%" margin-right="10%">

  <div style="width:30%;">
    <p>
      Hier ist der Screenshot der Wiki-Hauptseite. Im zweiten Screenshot ist schon detailliert der erste Accessibility-technische Mangel zu sehen. Dieser zeichnet sich durch einen Mangel an Kontrast aus und kann daher durch eine Erhöhung der Helligkeit im Hintergrund bzw. eine Verdunklung des Vordergrundes behoben werden. Eine weitere Möglichkeit besteht in der Wahl einer komplett anderen Farbpalette.
    </p>
  </div>

</div>
<div style="display: flex; align-items: flex-start;">

  <img src="assets/images/accessibility_eval_docu/wiki_item.jpg" onerror="this.src='../assets/images/accessibility_eval_docu/wiki_item.jpg';" alt="Wiki Item Screenshot" width="30%" >
  
  <img src="assets/images/accessibility_eval_docu/wiki_faction_desc.jpg" onerror="this.src='../assets/images/accessibility_eval_docu/wiki_faction_desc.jpg';" alt="Wiki Faction Description Screenshot" width="30%" margin-right="10%">

  <div style="width:30%;">
    <p>
      Hier ist links der Teil der Wikiseite zu sehen, welcher sich auf die Items bezieht. Hier wird mehrfach eine zu geringe Größe des "Touch-Target" bemängelt. Dies ließe sich durch die festlegung einer Mindesthöhe des Containers mit dem GestureDetector von 48dp erreichen.
    </p>
    <p>
      Auf der rechten Seite ist ein Screenshot des oberen Teils der Wikipage einer Faction zu sehen. Hier wurde angemerkt, dass dort ein Teil der Content Description überflüssig ist. Dies kommt durch das Ausblenden des restlichen Textes in der UI zustande und muss daher eigentlich nicht gefixt werden, da der restliche Text vorhanden aber eingeklappt ist.
    </p>
  </div>

</div>
<div style="display: flex; align-items: flex-start;">

   <img src="assets/images/accessibility_eval_docu/wiki_faction_occurence.jpg" onerror="this.src='../assets/images/accessibility_eval_docu/wiki_faction_occurence.jpg';" alt="Wiki Faction Occurrence" width="30%">

   <img src="assets/images/accessibility_eval_docu/wiki_faction_unit.jpg" onerror="this.src='../assets/images/accessibility_eval_docu/wiki_faction_unit.jpg';" alt="Wiki Faction Unit Screenshot" width="30%" margin-right="10%">

   <div style="width:30%;">
    <p>
      Der linke der beiden Screenshots zeigt die Occurrence auf der Faction Wiki Page. Hier wird bemerkt, dass das Touch Target zu klein sei. Dies wird bei allen Occurrences angemerkt, auch wenn der Text kurz genug ist, dass das Touch Target nicht zur Anwendung kommt. Dies kann durch Erhöhen der Mindesttextgröße bzw. Einführen einer Mindesthöhe für den Container bzw. den GestureDetector erreicht werden.
    </p>
    <p>
      Der rechte Screenshot zeigt den Unit-Abschnitt der Wikipage. Hier wird nur ein das Fehlen eines Item Labels für die Pfeile links und rechts des Page Indicators bemängelt. Dies ist bei allen Card Caroussels innerhalb der App der Fall und ließe sich durch ein hinzufügen des Item Labels innerhalb der PageIndicator-Klasse lösen.
    </p>
  </div>

</div>

<div style="display: flex; align-items: flex-start;">

  <img src="assets/images/accessibility_eval_docu/wiki_faction_unit_color.jpg" onerror="this.src='../assets/images/accessibility_eval_docu/wiki_faction_unit_color.jpg';" alt="Wiki Faction Unit Color" width="30%" margin-right="5%">

   <div style="width:65%;">
    <p>
      Auf diesem Screenshot ist der untere Teil des Unit-Abschnitts der Faction Wiki Page zu sehen. Der Mangel hier ist ein Fehlen an Kontrast zwischen Vorder- und Hintergrund. Dieser lässt sich wie bei den Kontrastmängeln oben bereits erwähnt beheben.
    </p>
  </div>

</div>

### Join- & Hostpage

<div style="display: flex; align-items: flex-start;">

  <img src="assets/images/accessibility_eval_docu/host_id.jpg" onerror="this.src='../assets/images/accessibility_eval_docu/host_id.jpg';" alt="Host Screenshot ID field" width="30%">
  <img src="assets/images/accessibility_eval_docu/host_copy.jpg" onerror="this.src='../assets/images/accessibility_eval_docu/host_copy.jpg';" alt="Host Screenshot Copy Btn" width="30%" margin-right="10%">

  <div style="width:30%;">
    <p>
      Auf dem linken Screenshot ist das Menü des Host zu sehen, bei welchem das Fehlen eines Accessibility Labels bemängelt wird. Dies kann durch hinzufügen eines solchen beseitigt werden.
    </p>
    <p>
      Auf dem rechten Screenshot hingegen ist der Copy-Button nebst der GameID zu sehen, welcher kein für Screenreader verständliches Label habe. Dies lässt sich wie bei den Card Caroussels oben beheben. Dieser Fehler in der Zugänglichkeit ist ebenso bei der JoinPage zu betrachten und auf die gleiche Weise zu beheben. Sonst sind keine Fehler auf der Join- & HostPage aufgetreten.
    </p>
  </div>

</div>

### Ingame-Pages

<div style="display: flex; align-items: flex-start;">

  <img src="assets/images/accessibility_eval_docu/ingame_lobby.jpg" onerror="this.src='../assets/images/accessibility_eval_docu/ingame_lobby.jpg';" alt="Ingame Lobby Main Screenshot" width="30%">
  <img src="assets/images/accessibility_eval_docu/ingame_lobby_players.jpg" onerror="this.src='../assets/images/accessibility_eval_docu/ingame_lobby_players.jpg';" alt="Ingame Lobby Players Screenshot" width="30%" margin-right="10%">

  <div style="width:30%;">
    <p>
      Auf dem linken Screenshot ist die Ingame Lobby komplett zu sehen. Die Lösung von zwei der hier bemängelten Punkte wurden schon weiter oben in anderen Screens besprochen (Label des Copy Button & Kontrast des FactionSelect GestureDetectors und dem Hintergrund)
    </p>
    <p>
      Auf dem rechten Screenshot ist die Anzeige der GameID, als auch der teilnehmenden Spieler, zu sehen. Hier wird ein Mangel des Textes im accessibility label angezeigt, welcher sich, wie weiter oben ebenfalls bereits schon erwähnt, durch ein hinzufügen eines solchen beheben lässt. 
    </p>
  </div>

</div>

<div style="display: flex; align-items: flex-start;">

  <img src="assets/images/accessibility_eval_docu/ingame_beginselection.jpg" onerror="this.src='../assets/images/accessibility_eval_docu/ingame_beginselection.jpg';" alt="Ingame Who Begins Screenshot" width="30%">
  
   <img src="assets/images/accessibility_eval_docu/ingame_beginselection_detail.jpg" onerror="this.src='../assets/images/accessibility_eval_docu/ingame_beginselection_detail.jpg';" alt="Ingame Who Begins Screenshot" width="30%" margin-right="10%">

  <div style="width:30%;">
    <p>
      Hier ist die "Who begins?" Page zu sehen. Der einzige Punkt, der hier seitens des Accessibility Scanners angemahnt wird ist die Erhöhung des Kontrastes zwischen dem Würfel und dem Hintergrund. Dies ließe sich durch eine Verdunklung des Hintergrundes oder einer farblichen Anpassung des Würfels beheben.
    </p>
  </div>

</div>

<div style="display: flex; align-items: flex-start;">

  <img src="assets/images/accessibility_eval_docu/ingame_faction.jpg" onerror="this.src='../assets/images/accessibility_eval_docu/ingame_faction.jpg';" alt="Ingame Faction Page Unit Screenshot" width="30%">
  <img src="assets/images/accessibility_eval_docu/ingame_faction_detail.jpg" onerror="this.src='../assets/images/accessibility_eval_docu/ingame_faction_detail.jpg';" alt="Ingame Faction Page Unit Detail Screenshot" width="30%" margin-right="10%">

  <div style="width:30%;">
    <p>
      Auf diesen Screenshots ist der Teil der Ingame-Faction-Page zu sehen, welcher sich von der regulären Wiki-Faction-Page unterscheidet, nämlich der Bereich für Veränderungen bestimmter Werte. Hier wird das Fehlen eines Item-Labels für die Plus-/Minusbuttons angemerkt, als auch die nicht hinreichende Größe dieser Buttons als Touch Target. Die Lösungen hierfür sind das hinzufügen entsprechender Labels bzw. das Einstellen einer Mindestgröße für diese Buttons.
    </p>
  </div>

</div>

## Heuristic Evaluation

**1. Sichtbarkeit des Systemstatus :**

   - Scan-Modus: Nach Eingabe in den Scan-Modus fehlt eine visuelle Rückmeldung („Scanning…“).
   - Seitenwechsel Wiki: Beim Wechsel zwischen Haupt-„Wiki“ und Unterseiten fehlt ein Lade-Spinner.
   - Lobby-Aufbau: Nach Klick auf Start Game gibt es keinen Ladeindikator.

**2. Abgleich mit der realen Welt :**

   - Mischung Deutsch und Englisch in Labels und Buttons.
   - Technische Bezeichnungen statt alltagsnaher Begriffe.
   - Inkonsistente Sprachverwendung in Tabs und Icons.

**3. Benutzerkontrolle und Freiheit :**

   - Scan-Modus: Kein klarer Abbrechen- oder ‚Zurück‘-Button.
   - ID-Eingabe: Keine Rückgängig-Option bei falscher Eingabe.- Navigation Wiki: Fehlende Breadcrumbs.
   - Spiel-Flow: Kein schneller Rückweg zur Fraktionsauswahl oder zu früheren Phasen.

**4. Konsistenz und Standards :**

   - Inkonsistente Button-Stile (Join/Start vs. Spiel verlassen).
   - Unterschiedliche Beschriftungen der Hauptfunktionen.
   - Gemischte Icon-Stile ohne System.
   - Variierende Scroll-Pager-Stile.
   - Unterschiedliche Abschnittsüberschriften layouts.

**5. Fehlerverhütung :**

   - Ungültige IDs/QR-Daten nicht validiert.
   - Fehlende Hinweise zum zulässigen ID-Format.
   - Start Game aktiv ohne Fraktionsauswahl.
   - Mehrfaches Würfeln ohne Warnung.

**6. Erkennung statt Erinnerung :**

   - GameID-Feld ohne Beispiel-Platzhalter oder Scan-Button.
   - Unklarer Such-Platzhalter im Wiki.
   - Überfüllte Listen erfordern Memorieren von Namen.
   - Aktuelle Phase hebt sich nur minimal ab.

**7. Flexibilität und Effizienz :**

   - Keine Auswahl kürzlich verwendeter GameIDs.
   - Scannen und manuelle Eingabe getrennt, kein Fallback.
   - Wiki ohne Schnellfilter und ‚Zum Anfang‘-Button.

**8. Ästhetik und minimalistisches Design :**

   - Überdimensionaler Scan-Bereich wirkt unausgewogen.
   - Dominante Elemente konkurrieren visuell.
   - Dicht gepackte Kästen erzeugen visuelles Rauschen.
   - Geringer Kontrast bei Labels.
   - Unterschiedliche Header-Stile in verschiedenen Bereichen.

**9. Hilfe bei Erkennung, Diagnose und Fehlerbehebung :**

   - Scan-Modus: Keine Fehlermeldung bei ungültigem QR-Code.
   - Keine Hinweise zur optimalen Code-Positionierung.
   - Würfelergebnis ohne Erläuterung.
   - Fehlende Warnung bei unvollständiger Phase.

**10. Hilfe und Dokumentation :**

    - Keine Tooltipps oder Anleitung zum Scan-Modus.
    - Wiki ohne weiterführende Anleitung oder Glossar.
    - Spiel-Flow ohne Onboarding.
    - Keine Links zu offiziellen Regeln oder FAQs.

## Kognitiver Durchgang (Cognitive Walkthrough)

### Einleitung

Als einzelner Tester habe ich die Warhammer Companion App aus der Perspektive eines erstmaligen Nutzers evaluiert. Aus der Sicht eines Warhammer-Spielers, aber neu mit dieser App, dokumentierte ich jeden Interaktionsschritt.

### Aufgabenanalyse

#### Aufgabe 1: Fraktionsinformationen finden

**Mein Ziel:** Informationen zu "Faction 1" (Kampfeigenschaften und Einheiten) finden

**Optimaler Pfad:**

1. App öffnen
2. Auf "Wiki"-Button tippen
3. "Factions" auswählen
4. "Faction 1" in alphabetischer Liste finden
5. Nach rechts scrollen für alle Battle Traits
6. Zurück-Button oben links nutzen

**Nutzererlebnis:**

1. "Ich öffne die App und sehe drei klar beschriftete Buttons (Join, Wiki, Create) in der unteren Navigationsleiste. Der Wiki-Button ist intuitiv für Informationssuche.

2. Nach dem Tippen auf Wiki lande ich im Wiki-Hauptmenü. Ich muss nach unten scrollen, um die drei Optionen (Factions, Units, Items) zu sehen. Als Neuling mit der App bin ich unsicher, ob ich direkt zu 'Factions' gehen soll die Trennung ist klar, aber die Bedeutung der Kategorien nicht sofort ersichtlich.

3. Ich wähle 'Factions' und sehe eine lange, alphabetisch sortierte Liste. Das Scrolling fühlt sich flüssig an.

4. Nach etwas Scrollen finde ich 'Faction 1'. Die Anzeige zeigt zunächst nur einen "Battle Trait". Erst nachdem ich versehentlich nach rechts gewischt habe, bemerke ich, dass es sich um ein scrollbares Element handelt. Unterhalb davon befinden sich Pfeile, die nach links und rechts zeigen. Diese nehme ich zunächst fälschlicherweise als Buttons wahr ich denke also, dass ich sie anklicken muss, um weiterzublättern, anstatt zu erkennen, dass ich einfach horizontal scrollen kann.

5. Zum Zurückgehen suche ich vergeblich nach einem Button. Der zurück-Pfeil oben links hat zu wenig Kontrast und fällt mir erst nach bewusstem Suchen auf."

#### Aufgabe 2: Spiel beitreten

**Mein Ziel:** Mit Game-ID "WH2028" einem Spiel beitreten

**Optimaler Pfad:**

1. App öffnen
2. "Join Game" auswählen
3. QR-Code scannen oder "ID eingeben" tippen
4. "WH2028" eingeben
5. Auf "Join" tippen

**Nutzererlebnis:**

1. "Ich öffne die App und sehe die klare Navigationsleiste unten. Der 'Join Game'-Button ist deutlich sichtbar.

2. Beim Tippen auf 'Join Game' öffnet sich sofort die Kamera unerwartet, da ich nur eine ID eingeben will. Die Systemabfrage nach Kameraberechtigung kommt erst nach diesem Schritt.

3. Nach ein paar Sekunden Suche entdecke ich den kleinen 'ID eingeben'-Text unter dem Kamerafenster.

4. Im Eingabefeld für die Game-ID bin ich unsicher: Muss ich 'WH2028' oder 'wh2028' eingeben? Die App gibt keine Rückmeldung zur korrekten Formatierung.

5. Der 'Join'-Button signalisiert mir keine Aktivierung und gibt mir keine Rückmeldung. Nach dem Tippen passiert zunächst nichts. Erst nach 3 Sekunden wechselt der Bildschirm in der Zwischenzeit denke ich, die App sei abgestürzt."

#### Aufgabe 3: Spiel erstellen

**Mein Ziel:** Neues Spiel hosten und starten

**Optimaler Pfad:**

1. App öffnen
2. "Create Game" wählen
3. Fraktion aus Dropdown auswählen
4. "Start Game" tippen
5. Würfeln und Würfelergebnis klar ablesen. Zufälliger Player wird bestimmt.
6. Automatisch zum Phase Screen und Wiki wechseln

**Nutzererlebnis:**

1. "Ich öffne die App und wähle 'Create Game' aus der Navigationsleiste. Die Auswahl ist klar.

2. Der Create-Game-Screen zeigt einen großen QR-Code, aber die Game-ID darunter ist in sehr kleiner Schrift. Ich muss mein Handy näher ans Gesicht halten, um sie zu lesen.

3. Für die Faction-Auswahl muss ich ein Dropdown-Menü nutzen. Der kleine Pfeil daneben sieht aus wie ein Dekoelement und ist kaum als interaktives Element erkennbar.

4. Ich tippe auf den Button "Start Game".

5. Eine Würfel Animation beginnt auf einem neuen Screen. Die Würfelphase ist gut gestaltet: Die Animation ist ansprechend und das Ergebnis ('username2 gewinnt') ist prominent dargestellt.

6. Ein plötlicher Screen wechsel beginnt. Der automatische Wechsel zum Phase Screen ist zu abrupt. Ich habe kaum Zeit, die angezeigte Phase zu erfassen, bevor schon die Wiki-Ansicht erscheint."

### Spezifische Probleme

#### Visuelle Wahrnehmung

1. **Scroll-Indikatoren:**

   - Bei den Battle Traits fehlten klare visuelle Hinweise auf die Scrollbarkeit

2. **Kontrastprobleme:**
   - Der Zurück-Pfeil oben links hatte zu wenig Kontrast
   - Die Game-ID unter dem QR-Code war in zu kleiner, Schrift
   - Wichtige interaktive Elemente (wie Kopierbutton) heben sich nicht genug ab

#### Feedback-Mängel

1. **Systemstatus:**

   - Keine Rückmeldung bei:
     - Game-ID-Eingabe (korrektes Format?)
     - Join-Button-Aktivierung
     - Verbindungsaufbau

2. **Erwartungskonflikte:**
   - Zu schnelle Übergänge zwischen Screens
   - Dropdown-Menüs nicht als interaktiv erkennbar

## Thinking aloud tests

### Interview 1:

User hatte keine Spielerfahrung.

### Kritikpunkte während thinking aloud:

- Ausgegraute buttons ingame (enemy faction und next phase), wusste nicht dass man die drücken kann.

- Erst nach kurzem sagen herausgefunden, dass man swipen kann.

### Mochte:

- Die Farben, fand den Kontrast gut, vielleicht noch drop shadows hinzufügen

- Einheitenbilder, waren sehr übersichtlich

### Interview 2:

Spiel-erfahrugsgrad: Hoch
Informatiker mit IT Kenntnisse

### Kritikpunkte während thinking aloud:

- Navigatuonskonzept:
- Geriffelte Ecken bei Fenstern, damit gewiss ist, dass geswiped werden kann, scrollwheels und co.
- Trapeze für units, um sie zu verkleinern
- Farben waren sehr schnell stark bemängelt, zu starke Farben

ingame:

- Suchte Nach Punkte-Tracking.
- Wollte sofort in der animation zu shooting phase, fand das 2 mal drücken um nach vorne zu kommen nicht so gut.

### "Don't make me think"

sagte er musste immer kurz nachdenken, gerne immer so kleine Hilfen damit man intuitiv weiß, was gemacht werden muss.
Nicht nachdenken, intuitiv zum Ergebnis geführt werden

### Mochte:

- Initiative
- Super Idee, Hilfe für nicht allzu analoge Spieler
- phase Animation, Sehr angenehmes Konzept, gut für anfänger
- ingame
- Gute Hilfe für das wissen, wo man gerade ist, gut für Einfachheit.

### Veränderungsvorschläge finales interview:

- mehr auf Fokus Punkte tracken, HP tracking für ihn nicht so wichtig. Punkte, Rechnen und co
- super Konzept, jetzt nur ein paar kleine Quality of life issues.
- app sollte neue Spieler mit regeln animieren, um nicht sich um den Spielfluss zu sorgen.

## Tabellarische Übersicht und Bewertung der Usability Findings

### Bewertungsskala der Usability Findings

| Severity     | Beschreibung                                                     | Auswirkungen auf den Nutzer                                 | Priorität |
| ------------ | ---------------------------------------------------------------- | ----------------------------------------------------------- | --------- |
| **Critical** | Verhindert zentrale Aufgaben oder verursacht gravierende Fehler. | Nutzung wird abgebrochen oder Ziel nicht erreicht.          | Sehr hoch |
| **Major**    | Erhebliche Behinderung, aber Aufgabe bleibt mit Mühe lösbar.     | Hohe Frustration, Umwege notwendig.                         | Hoch      |
| **Minor**    | Geringfügige Irritation oder Inkonsistenz ohne Funktionsverlust. | Kaum Beeinträchtigung, aber kleine Unzufriedenheit möglich. | Niedrig   |

### Auflistung und Bewertung der Findings

| Beschreibung des Problems                                                                 | Bewertung (minor, major, critical) | Verwendete Usability Method | Möglicher Fix                                                                                    |
| ----------------------------------------------------------------------------------------- | ---------------------------------- | --------------------------- | ------------------------------------------------------------------------------------------------ |
| **Accessibility Issues**                                                                  |
| Kontrast in Wiki Hauptseite, Faction Wiki Seite und Who Begins Seite in Teilen zu gering  | minor                              | Accessibility Evaluation    | Erhöhen des Kontrastes durch Änderung des Farbschemas                                            |
| TouchTarget teils zu klein bei GestureDetectors auf Wiki Hauptseite bei manchen der Items | minor                              | Accessibility Evaluation    | Mindesthöhe von 48dp für Buttons/GestureDetectors                                                |
| Fehlende Item Labels für manche der Icons                                                 | minor                              | Accessibility Evaluation    | Hinzufügen von Item Labels                                                                       |
| Fehlende Accessibility Labels für Eingabetexte                                            | minor                              | Accessibility Evaluation    | Hinzufügen der Accessibility Labels                                                              |
| **Thinking Aloud Test Issues**                                                            |
| Interviewee war mit Farbauswahl unzufrieden                                               | major                              | Thinking aloud test         | Farbpalette anpassen für bessere Übersicht                                                       |
| Navigationskonzept war zuerst verwirrend                                                  | major                              | Thinking aloud test         | Geriffelte Ecken, Trapeze für Units hinzufügen                                                   |
| Ausgegraute Buttons ingame nicht als klickbar erkannt                                     | major                              | Thinking aloud test         | Visuelle Hervorhebung inaktiver Buttons verbessern                                               |
| **Cognitive Walkthrough Issues**                                                          |
| Fehlende visuelle Hinweise auf Scrollbarkeit der Battle Traits                            | major                              | Cognitive Walkthrough       | Scroll-Indikatoren oder Karussell-Design hinzufügen                                              |
| Geringer Kontrast des Zurück-Pfeils                                                       | minor                              | Cognitive Walkthrough       | Dunklere Farbe oder Hintergrundfeld hinzufügen                                                   |
| Unklare Formatierung der Game-ID                                                          | minor                              | Cognitive Walkthrough       | Platzhaltertext hinzufügen                                                                       |
| Fehlendes Feedback nach Tippen auf "Join"-Button                                          | major                              | Cognitive Walkthrough       | Ladeanimation oder Bestätigungsmeldung einfügen                                                  |
| Automatischer Screen-Wechsel zu abrupt                                                    | major                              | Cognitive Walkthrough       | Anzeigedauer verlängern oder "Weiter"-Button                                                     |
| Dropdown-Menü nicht als interaktiv erkennbar                                              | major                              | Cognitive Walkthrough       | Pfeil vergrößern oder Hervorhebungs-Effekt                                                       |
| Game-ID unter QR-Code zu klein                                                            | minor                              | Cognitive Walkthrough       | Schrift vergrößern                                                                               |
| Unklare Trennung der Wiki-Kategorien                                                      | minor                              | Cognitive Walkthrough       | Bessere visuelle Trennung oder Tooltips                                                          |
| Fehlendes Label für horizontale Navigation                                                | minor                              | Cognitive Walkthrough       | Label "Scrollen" hinzufügen                                                                      |
| Keine Rückmeldung bei Game-ID-Eingabe                                                     | minor                              | Cognitive Walkthrough       | Echtzeit-Validierung implementieren                                                              |
| **Heuristic evaluation Issues**                                                           |
| Kein Scan-Status („Scanning…“) im QR-Modus, kein Spinner beim Lobby-Aufbau                | major                              | Heuristic Evaluation        | Visuelles Feedback einbauen (Pulsierender Rahmen, Spinner beim Seitenwechsel)                    |
| Mix aus Deutsch/Englisch in Labels (GameID vs. Spiel-Code)                                | minor                              | Heuristic Evaluation        | Einheitliche, alltagsnahe Terminologie („Spiel-Code“, „Spiel beitreten“)                         |
| Kein Abbrechen im Scan-Modus, kein Zurück zu Fraktions- oder Phasenauswahl                | major                              | Heuristic Evaluation        | Deutliche „Abbrechen“- und „Zurück“-Buttons in allen Modi ergänzen                               |
| Inkonsistente Button-Stile und Footer-Icons; variierende Pager-Stile                      | major                              | Heuristic Evaluation        | Einheitliches Style-Guide-System implementieren (Farben, Formen, Icon-Bibliothek)                |
| Keine Validierung von IDs/QR-Daten, falsche Fraktionswahl wird nicht vorgeworfen          | critical                           | Heuristic Evaluation        | Inline-Validierung (Regex/Formatcheck) und deaktivierten „Start Game“-Button bei Leerwahl nutzen |
| Leeres GameID-Feld ohne Platzhalter; Suchfeld-Unklarheit im Wiki                          | minor                              | Heuristic Evaluation        | Platzhaltertexte (z. B. „AB12-CD34“) und klarere Such-Scopes („Search Units/Items/Factions“)     |
| Keine Schnellzugriffe (zuletzt genutzte IDs, Filter, „Zum Anfang“-Button)                 | minor                              | Heuristic Evaluation        | Dropdown für letzte IDs, Filter-/Sortieroptionen im Wiki, „Zum Anfang“-Button                    |
| Überdimensionierter Scan-Bereich, visuelles Rauschen in Listen                            | minor                              | Heuristic Evaluation        | Scan-Fenster verkleinern, Listen dichter strukturieren, Kontrast verbessern                      |
| Keine Fehlermeldungen bei Scan-Timeout oder Phasen-Actions                                | major                              | Heuristic Evaluation        | Fehler-Popups einblenden („QR-Code nicht erkannt“, „Aktion fehlt in Heldenphase“)                |
| Keine Tooltips, kein Glossar, kein Onboarding                                             | minor                              | Heuristic Evaluation        | Kontext-Tooltips, kurzes Onboarding-Screenflow, Link zu Regel-FAQ im Footer ergänzen             |

## Reflexion und kritische Analyse der verwendeten Usability Methods

Die genutzten Usability Methods lieferten wertvolle Einblicke in die Barrieren und Schwächen der App, insbesondere im Hinblick auf Zugänglichkeit und intuitive Bedienung.

Der Accessibility Scanner war hilfreich, um Mängel in Bezug auf Kontrast, Touch-Targets und Screenreader-Kompatibilität zu identifizieren. Allerdings waren die hier gefundenen Punkte eher gering in der Auswirkung auf den Nutzer. Da sich der Accessibility Scanner in seinen Findings fast exklusiv auf die von ihm angefertigten Screenshots stützt stellt sich die Frage nach der Vollständigkeit der Ergebnisse, welche sich bei exklusiver Anwendung dieser Methodik erzielen lässt.

Der Cognitive Walkthrough ermöglichte es, die App aus Sicht eines neuen Nutzers zu bewerten. Diese Methode erwies sich als besonders effektiv, um Probleme in der Navigation und im Feedbackverhalten aufzudecken. Vor allem die Diskrepanz zwischen Nutzererwartungen und tatsächlichem Verhalten der App – etwa bei der Game-ID-Eingabe oder dem abrupten Screen-Wechsel – konnte durch diese qualitative Methode gut sichtbar gemacht werden. Gleichzeitig ist der Cognitive Walkthrough jedoch stark subjektiv geprägt und hängt von der Erfahrung und Wahrnehmung des Testers ab. Eine ergänzende Perspektive durch weitere Durchgänge mit anderen Personen hätte die Aussagekraft erhöht.

Die Heuristische Evaluation diente als strukturierter Rahmen, um die App zu analysieren. Sie half dabei systematische Probleme sichtbar zu machen, etwa im Hinblick auf Konsistenz, Sichtbarkeit von Statusinformationen oder Fehlervermeidung. Besonders nützlich war der Einsatz dieser Methode bei der Identifikation von visuellen und sprachlichen Inkonsistenzen, fehlendem Feedback sowie strukturellen Schwächen in der Nutzerführung. Gleichzeitig ist zu beachten, dass für eine fundierte Einschätzung der tatsächlichen Nutzungsauswirkungen, jedoch eine Ergänzung durch empirische Tests wie den Thinking-Aloud-Test essenziell ist.

Der ergänzend durchgeführte Thinking-Aloud-Test mit zwei Nutzern unterschiedlicher Erfahrungsstufen erwies sich als besonders aufschlussreich, um unmittelbare Gedanken, Irritationen und Erwartungen während der Nutzung zu erfassen. Dabei konnten sowohl typische Einstiegsprobleme von unerfahrenen Nutzern als auch vertiefte Nutzungserwartungen erfahrener Spieler identifiziert werden.

Der Thinking-Aloud-Test zeigte, dass die App eine gute Grundlage bietet, aber insbesondere bei der visuellen Führung und der Kennzeichnung von Interaktionen noch weiterentwickelt werden sollte. Die Methode erwies sich als äußerst hilfreich, um echte Nutzungshürden und Denkprozesse nachvollziehen zu können, die in anderen Testformen oft verborgen bleiben, auch wenn mit dem Einbezug echter Nutzer ein nicht unerheblicher Aufwand verbunden ist.

Die Kombination aus objektiver Scanner-Analyse, kognitiver Walkthrough-Methode, Thinking-Aloud-Tests mit unterschiedlichen Erfahrungsgraden und die Heuristische Evaluation ermöglichte eine vielschichtige Bewertung der App. Insgesamt zeigt sich, dass die grundlegenden Konzepte funktional funktionieren, jedoch im Detail noch Optimierungspotenzial insbesondere bei Nutzerführung, visueller Rückmeldung und teils Barrierefreiheit besteht. Zu den Thinking-Aloud Test lässts sich noch ergänzen, dass manche der Äußerungen von Testpersonen widersprüchlich sein können bzw. waren. Dies lässt sich auf Unterschiede in Geschmacksfragen, als auch unterschiedliche technische Expertise zurückführen.
