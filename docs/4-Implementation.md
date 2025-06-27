# Implementation

## Screenshots InApp

### Join Seite
![Join Seite](assets/images/Join.png)

### Create Seite
![Create Seite](assets/images/Create.png)

### Game Lobby Seite
![Game Lobby Seite](assets/images/Gamelobby.png)

### Wiki Menü Seite
![Wiki Menü Seite, nichts ausgeklappt](assets/images/Wiki.png)
![Wiki Menü Seite, Fraktionen ausgeklappt](assets/images/Wiki2.png)
![Wiki Menü Seite, Units ausgeklappt](assets/images/Wiki3.png)
![Wiki Menü Seite, Items ausgeklappt](assets/images/Wiki4.png)

### Wiki Faction Seite
![Wiki Faction Seite 1](assets/images/Wiki_Factionpage0.png)
![Wiki Faction Seite 2](assets/images/Wiki_Factionpage1.png)
![Wiki Faction Seite 3](assets/images/Wiki_Factionpage2.png)
![Wiki Faction Seite 4](assets/images/Wiki_Factionpage3.png)
![Wiki Faction Seite 5](assets/images/Wiki_Factionpage4.png)


## Class Diagram
Document your app with a rough [class diagram in mermaid]()

``` mermaid
classDiagram

    %% Klassen-Definitionen

    class FactionRepository {
        - List~Faction~ _factions
        + FactionRepository(List~Faction~ initialFactions)
        + fromJson(String jsonPath) FactionRepository$
        + List~Faction~ getAllFactions()
        + Faction getFactionByKey(String key)
        + void addFaction(Faction faction)
    }

    class GameStateRepository {
        - GameState _gameState
        + GameStateRepository(GameState initialGameState)
        + GameState getGameState()
        + Player~?~ getCurrentPlayer()
        + Player~?~ findPlayerByUsername(String~?~ username)
        + void decreaseHealth(Player player, String unitKey)
    }

    class Faction {
        + String key
        + String name
        + Faction(String key, String name)
        + String getKey()
        + String getName()
    }

    class GameState {
        + String currentPlayerUsername
        + Player getHost()
        + Player getClient()
    }

    class Player {
        + String username
        + String getUsername()
        + Faction~?~ getChosenFaction()
    }

    class InGameUnit {
        + String unitKey
        + String getUnitKey()
    }

    %% Beziehungen

    FactionRepository o-- "1..*" Faction : enthält
    GameStateRepository *-- GameState : besitzt
    GameState o-- Player : enthält
    Player o-- Faction : kann wählen
    %% Hinweis: InGameUnit wird genutzt, aber keine direkte Beziehung zu einer Klasse

    %% Zusätzliche Hinweise
    note for FactionRepository "Aggregation: enthält Liste von Faction"
    note for GameStateRepository "Komposition: besitzt GameState, Aggregation: nutzt Player"
    note for GameState "Aggregation: enthält Player"
    note for Player "Aggregation: wählt Faction"
    note for InGameUnit "Von Player/Faction verwendet"
