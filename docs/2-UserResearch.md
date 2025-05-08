# User Research

Document your user research (plan and findings).

## Mkdocs snippets
- unordered list with - and four spaces for sub list
- ordered list with 1.
- links with [mkdocs-material](https://squidfunk.github.io/mkdocs-material/reference/)
- references defined in docs/lit.bib may be referenced with [@hciscript]
- reference a chapter of your docs [demo](./3-Design.md#demo)
- code snippets

```dart
Future<void> printOrderMessage() async {
  print('Awaiting user order...');
  var order = await fetchUserOrder();
  print('Your order is: $order');
}
```

- You may include images like this

![demo1](assets/images/mobile.jpg)

![demo2](assets/images/mobile.jpg){: height="5em" width="5em"}
![fbi](https://fbi.h-da.de/Cms/Resources/Public/Design/i-lgo.svg)

	
<figure markdown="span">
  ![UX Methods](https://media.nngroup.com/media/editor/2017/01/12/ux_methods_activities_nng_800px.png){width=200}
  <figcaption>
    <a href="https://www.nngroup.com/articles/ux-research-cheat-sheet/">UX Research Cheat Sheet</a>: UX Methods
  </figcaption>
</figure>

- admonitions

!!! note
	this is a note
	
!!! abstract "title"
	this is an admonition with title
	
!!! info ""
	an info without title
	
!!! tip
	a tip

!!! example
	an example


!!! warning
	a warning
	
!!! cite
	"this is a cite"[@hciscript]

- [mermaid graphics](https://mermaid.js.org/intro/)

``` mermaid
graph LR
  A[Start] --> B[stakeholders] --> C[problem and context] --> D[classes of users] -->E[hypothesis] --> F[interview questions];
  D --> G[persona];
  F --> G;
  C --> H[scenarios];
  F --> H;
  G --> H;
```

- [emojis](https://squidfunk.github.io/mkdocs-material/reference/icons-emojis/)
	- :smile:
	- :video_camera:
	- :fontawesome-solid-user:




## Problembeschreibung

Aktuell gibt es nur unübersichtliche Companion-Apps, welche dem Nutzer nur über sehr umständliche Untermenüs Informationen bereitstellen.
Zusätzlich ist Warhammer ein komplexes Spiel, bei welchem Informationen von entscheidendem Nutzen sind.

## Stakeholder

Die Spieler sind ganz klare Stakeholders, da es sich bei ihnen um die Hauptnutzergruppe handelt. Ebenfalls Stakeholder sind die Hersteller des Produktes, weil diese ein Interesse daran haben, dass möglichst viele Menschen das Spiel übersichtlich spielen können. Die Veranstalter des Kurses und wir als Entwicklungsteam selbst haben ebenfalls ein Interesse am Erfolg des Projektes.

## Zielgruppe

Die Spieler des Spiels Warhammer Spearhead und solche die es noch werden wollen sind unsere Hauptzielgruppe, da sie Informationen über 
das Spiel möglichst einfach beziehen möchten.

## User Kriterien

  • Zeit eine Franktion zu wählen (10 min, 20 min)

  • hat alle relevanten Details wie Warscrolls, Battle Traits usw (ja, nein)

  • Erfahrung im Spiel (0-10)

  • Motivation

  • Alter (<30, <50, <70)

  • Wünsche für leichtigkeit im spiel?

  • Interesse an einer App


## Hypothese

Eine App würde es Warhammer Spielern erleichtern, einen Überblick über jede Fraktion, Einheiten, Spezialfertigkeiten usw. zu bekommen.

## Szenario

| Actor         | Motivator     | Intention     | Action        | Resolution    |
| ------------- | ------------- | ------------- | ------------- | ------------- |
| Max Mustermann  | Will Warhammer spielen  | Muss einfach und effektiv eine Fraktion wählen  | Max sucht bspw online nach einer Fraktion und deren Details  | Max wählt eine Fraktion  |

## Intro Fragenkatalog

- Vielen Dank für die Teilnahme

- Dauer 10 mins

- Hinweise auf Datenschutz / Speicherung der Infos (anonymisiert)

"Ist es in Ordnung für Sie, wenn wir Ihre Informationen speichern, bis das Projekt abgeschlossen ist?"

## Fragen

"Wie heißt du?"

"Wie alt bist du?"

"Wie oft spielst du? Wie komplex findest du das Grundspiel?"

"Wie kompetitiv bist du im Spiel? --Folgefrage (falls kompetitiv)--> "Wie viele Notizen bzw. Leseaufwand machst du dir normalerweise vor einem Spiel?" --Folgefrage--> "Würde dieser Aufwand verringert werden, wenn es eine App geben sollte?" 

"Ist es dir wichtig, die Regeln deines Gegners zu kennen?" --Folgefrage (falls wichtig)--> "Wie schnell / detailliert möchtest du darauf zugreifen können?"

"Welche Art der Informationsbeschaffung nutzt du normalerweise für Informationen über Fraktionen usw.? (Online, App, Buch, etc.)" --Folgefrage--> "Welche?"

"Hast du schon mal eine App dafür genutzt?" --Folgefrage (falls ja)--> "Was ist dir gut / schlecht in Erinnerung geblieben?"

"Was genau wäre dir persönlich an einer App für dieses Spiel wichtig?"

"Was wäre die wichtigste Funktion in einer App wie dieser?"

"Du hast 2 Wünsche frei. Welche Features wünschst du dir?"

"Was wäre für dich ein absolutes No-Go für so eine App?"

"Wenn man zwei oder mehr Apps vernetzen könnte, was für Features wären dir bei einer solchen Vernetzung wichtig?"



## Anforderungen

"Die App soll dem Nutzer eine schnelle Übersicht über die Fraktionen ermöglichen"

"Die App soll für den Nutzer selbsterklärend sein. / Die App soll minimalistisch sein, damit sie für den Nutzer intuitiv bedienbar ist."

"Die App soll dem Nutzer einen schnellen Überblick über Fähigkeiten usw. geben."

"Die App soll die Eigenschaften und eine visuelle Repräsentation der einzelnen Einheiten einer Fraktion anzeigen können."

"Die App sollte vom Nutzer mit anderen Apps verbunden werden können, um ein gemeinsames Spiel verwalten und anzeigen zu können."

"Die App sollte dem Nutzer ermöglichen, die Gesundheit seiner Einheiten zu überwachen (+ / - Button)"

## Zusätzliche User-Research Methoden 

Die Feldstudie würde sich eignen, da es viele Turniere und ähnliche Veranstaltungen gibt, bei denen das natürliche Verhalten der Spieler
beobachtet werden kann. Dadurch können Informationen über das Verhalten während des Spiels als auch der Vorbereitung gesammelt werden.

Die Fokusgruppe wäre ebenfalls eine nützliche Möglichkeit, um Einblicke in das Verhalten und Meinung des Users im Bezug auf die App zu bekommen. 
