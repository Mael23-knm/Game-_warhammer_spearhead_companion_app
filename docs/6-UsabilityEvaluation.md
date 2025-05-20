# Usability Evaluation
Document your usability evaluation (plan and findings).
Usability Evaluation 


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











