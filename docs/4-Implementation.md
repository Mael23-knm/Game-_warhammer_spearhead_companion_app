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

%% ==== DOMAIN/MODEL CORE ====  
class Faction {
  +List~Unit~ getUnits()
  +List~BattleTrait~ getBattletraits()
  +List~RegimentAbility~ getRegimentAbilities()
  +String getImagePath()
  +Map~String, dynamic~ toJson()
}

class Unit {
  +String name
  +String role
  +int count
  +List~Item~ items
}

class UnitAbility {
  +factory fromJson(Map~String, dynamic~)
  +Map~String, dynamic~ toJson()
}

class BattleTrait
class RegimentAbility
class Enhancement

class IngameFaction {
  +Faction baseFaction
  +List~IngameUnit~ units
}

class IngameUnit {
  +Unit baseUnit
  +String title
}

class Player {
  +String userName
  +IngameFaction? chosenFaction
}

class GamePhase {
  +Phase getCurrentPhase()
  +advancePhase()
}

class GameState {
  +Player host
  +Player? client
  +GamePhase? currentPhase
  +int? roundNr
  +List~Player~ players
}

%% ==== PROVIDER / DATA ====  
class FactionRepository {
  +List~Faction~ loadFactions()
}

class GameStateRepository {
  +GameState currentState
  +void updateState()
}

class LocalPlayerProvider {
  +Player localPlayer
}

%% ==== UI LAYER ====  
class MainApp {
  +Widget build(BuildContext context)
}

class GameLobbyPage
class CreatePage
class JoinPage
class PhasePage
class AppRouter

%% ==== RELATIONSHIPS ====  
Faction "1" --> "*" Unit
Unit "1" --> "*" UnitAbility
Faction --> BattleTrait
Faction --> RegimentAbility
Faction --> Enhancement

GameState --> Player : host/client
GameState --> GamePhase
GameState --> Player : players

IngameFaction --> Faction
IngameFaction --> IngameUnit
IngameUnit --> Unit

LocalPlayerProvider --> Player
GameStateRepository --> GameState
FactionRepository --> Faction

MainApp --> FactionRepository
MainApp --> GameStateRepository
MainApp --> LocalPlayerProvider

GameLobbyPage --> GameStateRepository
CreatePage --> GameStateRepository
JoinPage --> GameStateRepository
PhasePage --> GameStateRepository

