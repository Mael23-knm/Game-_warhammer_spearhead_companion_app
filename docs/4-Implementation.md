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

    %% ENTITY-BASIS
    class EntityBase {
        -_key: String
        -_title: String
        -_description: String
        -_keywords: List~String~
        +getPageArgs: Map~dynamic, dynamic~
        +getKey(): String
        +getTitle(): String
        +getDescription(): String
        +getKeywords(): List~String~
        +setTitle(newTitle: String): void
        +toJson(): Map~String, dynamic~
        +getPage(context: BuildContext, zIndex: int): Widget
        +getMenuItemCard(context: BuildContext): Card
        +getMenuItem(context: BuildContext): GestureDetector
        +getTraitPropertyRichText(context: BuildContext, title: String, text: String, style: TextStyle?): Widget
        +getTitleContainer(context: BuildContext, firstElement: bool): Widget
        +getDescriptionWidget(context: BuildContext): Widget
        +getKeywordsContainer(context: BuildContext, isFooterContainer: bool): Container
        +getImagePath(): String
    }

    %% TRAIT-BASIS & ABLEITUNGEN
    class TraitBase {
        -_occurrence: String
        -_effect: String
        -_declare: String
        -_usedBy: String
        +getOccurrence(): String
        +getEffect(): String
        +getDeclare(): String
        +getUsedBy(): String
        +getOccurrenceTextStyle(context: BuildContext): TextStyle?
        +getOccurrenceContainer(context: BuildContext): Container
        +getEffectRichText(context: BuildContext): Widget
        +getDeclareRichText(context: BuildContext): Widget
        +getUsedByRichText(context: BuildContext): Widget
    }
    TraitBase <|-- UnitAbility
    TraitBase <|-- RegimentAbility
    TraitBase <|-- Enhancement
    TraitBase <|-- Battletrait

    class Enhancement {
        +fromJson(json: Map~String, dynamic~): Enhancement
        +toJson(): Map~String, dynamic~
        +getPage(context: BuildContext, zIndex: int): Widget
    }

    class Battletrait {
        -_battletraitTable: Map~String, List~String~~
        -_runes: List~Rune~
        +getBattletraitTable(): Map~String, List~String~~
        +getRunes(): List~Rune~
        +fromJson(json: Map~String, dynamic~): Battletrait
        +toJson(): Map~String, dynamic~
        +getPage(context: BuildContext, zIndex: int): Widget
        +getRunesCard(context: BuildContext): Card
        +getBattletraitTableWidget(context: BuildContext): Card
        +getWrappedTableCellKey(text: String): TableCell
        +getWrappedTableCellValueList(values: List~String~, context: BuildContext): TableCell
    }
    Battletrait *-- "0..*" Rune

    class Rune {
        -_name: String
        -_standardEffect: String
        -_enhancedEffect: String
        +name: String
        +standardEffect: String
        +enhancedEffect: String
        +fromJson(json: Map~String, dynamic~): Rune
        +toJson(): Map~String, dynamic~
    }

    class RegimentAbility {
        +RegimentAbility(key, occurrence, title, description, effect, declare, usedBy, keywords)
        +fromJson(json: Map~String, dynamic~): RegimentAbility
        +toJson(): Map~String, dynamic~
        +getPage(context: BuildContext, zIndex: int): Widget
    }

    class UnitAbility {
        +UnitAbility(key, occurrence, title, description, effect, declare, usedBy, keywords)
        +fromJson(json: Map~String, dynamic~): UnitAbility
        +toJson(): Map~String, dynamic~
        +getPage(context: BuildContext, zIndex: int): Widget
    }

    %% FACTION & INGAMEFACTION
    class Faction {
        -_regimentabilities: List~RegimentAbility~
        -_battletraits: List~Battletrait~
        -_units: List~Unit~
        -_imagePath: String
        +getImagePath(): String
        +getUnits(): List~Unit~
        +getBattletraits(): List~Battletrait~
        +getRegimentAbilities(): List~RegimentAbility~
        +fromJson(json: Map~String, dynamic~): Faction
        +toJson(): Map~String, dynamic~
        +getMenuItem(context: BuildContext): GestureDetector
    }

    class IngameFaction {
        -_baseFaction: Faction
        -_regimentabilities: List~RegimentAbility~
        -_battletraits: List~Battletrait~
        -_units: List~IngameUnit~
        -_imagePath: String
        +getImagePath(): String
        +getUnits(): List~IngameUnit~
        +getBattletraits(): List~Battletrait~
        +getRegimentAbilities(): List~RegimentAbility~
        +fromJson(json: Map~String, dynamic~): IngameFaction
        +toJson(): Map~String, dynamic~
        +fromFaction(baseFaction: Faction): IngameFaction
        -_buildIngameUnits(faction: Faction): List~IngameUnit~
    }
    Faction <|-- IngameFaction
    EntityBase <|-- Faction
    EntityBase <|-- IngameFaction

    Faction o-- "0..*" RegimentAbility
    Faction o-- "0..*" Battletrait
    Faction o-- "0..*" Unit

    IngameFaction *-- Faction
    IngameFaction o-- "0..*" RegimentAbility
    IngameFaction o-- "0..*" Battletrait
    IngameFaction o-- "0..*" IngameUnit

    %% UNIT & INGAMEUNIT & WEAPON
    class Unit {
        -_imagePath: String
        -_count: int
        -_health: int
        -_move: double
        -_save: int
        -_control: int
        -_weapons: List~Weapon~
        -_abilities: List~UnitAbility~
        -_possibleGeneralEnhancements: List~Enhancement~
        -_isGeneral: bool
        +getImagePath(): String
        +getCount(): int
        +getHealth(): int
        +getMove(): double
        +getSave(): int
        +getControl(): int
        +getWeapons(): List~Weapon~
        +getAbilities(): List~UnitAbility~
        +getPossibleGeneralEnhancements(): List~Enhancement~
        +isGeneral(): bool
        +getPage(context: BuildContext, zIndex: int): Widget
        +getStatCard(context: BuildContext): Card
        +getUnitInfoWidget(context: BuildContext): Widget
    }
    class IngameUnit {
        -_imagePath: String
        -_health: int
        -_move: double
        -_save: int
        -_control: int
        -_weapons: List~Weapon~
        -_abilities: List~UnitAbility~
        -_possibleGeneralEnhancements: List~Enhancement~
        -_isGeneral: bool
        -_baseUnit: Unit
        +getImagePath(): String
        +getHealth(): int
        +getMove(): double
        +getSave(): int
        +getControl(): int
        +getWeapons(): List~Weapon~
        +getAbilities(): List~UnitAbility~
        +getPossibleGeneralEnhancements(): List~Enhancement~
        +isGeneral(): bool
        +decreaseHealth(amount: int)
        +increaseHealth(amount: int)
        +decreaseMove(amount: double)
        +increaseMove(amount: double)
        +getPage(context: BuildContext, zIndex: int, opponentView: bool): Widget
        +getStatCard(context: BuildContext, opponentView: bool): Card
        +getUnitInfoWidget(context: BuildContext): Widget
    }
    IngameUnit *-- Unit
    Unit o-- "0..*" Weapon
    Unit o-- "0..*" UnitAbility
    Unit o-- "0..*" Enhancement
    IngameUnit o-- "0..*" Weapon
    IngameUnit o-- "0..*" UnitAbility
    IngameUnit o-- "0..*" Enhancement

    class Weapon {
        -_type: String
        -_range: int
        -_attacks: String
        -_hit: int
        -_wound: int
        -_rend: int
        -_damage: String
        -_ability: String
        +isMelee(): bool
        +getPage(context: BuildContext, zIndex: int): Widget
        +getStatTable(context: BuildContext): Widget
        +getTableRow(iconData: IconData, propertyName: String, propertyValue: String, context: BuildContext): TableRow
        +getMenuItem(context: BuildContext): GestureDetector
    }
    EntityBase <|-- Weapon

    %% GAME & PHASES & PLAYER
    class GamePhase {
        -_currentPhase: Phase
        +setCurrentPhase(phase: Phase): void
        +getCurrentPhase(): Phase
        +advancePhase(): void
        +fromPhase(currentPhase: Phase): GamePhase
        +fromJson(newPhaseStr: String): GamePhase
        +toJson(): String
    }
    class GameState {
        +gameId: String
        +host: Player
        +client: Player?
        +currentPhase: GamePhase?
        +roundNr: int?
        +currentPlayerUsername: String?
        +players: List~Player~
        +setClient(client: Player): void
        +initGame(beginningPlayer: Player): void
        +getGameId(): String
        +getHost(): Player
        +getClient(): Player?
        +getCurrentPhase(): GamePhase?
        +getRoundNr(): int?
        +getCurrentPlayerUserName(): String?
        +addPlayer(player: Player): void
        +fromJson(json: Map~String, dynamic~): GameState
        +toJson(): Map~String, dynamic~
    }
    GameState o-- "0..1" GamePhase
    GameState o-- "1" Player : host
    GameState o-- "0..1" Player : client
    GameState o-- "0..*" Player : players

    class Player {
        -_userName: String
        -_chosenFaction: IngameFaction?
        +setChosenFaction(faction: Faction)
        +getChosenFaction(): IngameFaction?
        +getUsername(): String
        +fromJson(json: Map~String, dynamic~): Player
        +toJson(): Map~String, dynamic~
    }
    Player --> IngameFaction : chosenFaction

    %% Sichtbarkeiten schon in Methoden/Attributen verarbeitet. Mehrzweck/Fokus auf Beziehungen.

