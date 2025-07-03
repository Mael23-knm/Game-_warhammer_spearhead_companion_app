# Usability Evaluation

## Dokumentation Accessibility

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

  <img src="assets/images/accessibility_eval_docu/wiki_item.jpg" onerror="this.src='../assets/images/accessibility_eval_docu/wiki_item.jpg';" alt="Wiki Item Screenshot" width="30%" margin-right="5%">
  
  <div style="width:30%;">
    <p>
      Hier ist links der Teil der Wikiseite zu sehen, welcher sich auf die Items bezieht. Hier wird mehrfach eine zu geringe Größe des "Touch-Target" bemängelt. Dies ließe sich durch die festlegung einer Mindesthöhe des Containers mit dem GestureDetector von 48dp erreichen.
    </p>
    <p>
      Auf der rechten Seite ist ein Screenshot des oberen Teils der Wikipage einer Faction zu sehen. Hier wurde angemerkt, dass dort ein Teil der Content Description überflüssig ist. Dies kommt durch das Ausblenden des restlichen Textes in der UI zustande und muss daher eigentlich nicht gefixt werden, da der restliche Text vorhanden aber eingeklappt ist.
    </p>
  </div>

  <img src="assets/images/accessibility_eval_docu/wiki_faction_desc.jpg" onerror="this.src='../assets/images/accessibility_eval_docu/wiki_faction_desc.jpg';" alt="Wiki Faction Description Screenshot" width="30%" margin-left="5%">

</div>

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
