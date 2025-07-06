# Implementation

## Screenshots InApp

<h3>Join Seite</h3>

<div style="display: flex; align-items: flex-start;">

  <img src="assets/images/Join.png" onerror="this.src='../assets/images/Join.png';" alt="Join Seite" width="50%" >

<div>

<h3> Create Seite</h3>

<div style="display: flex; align-items: flex-start;">

  <img src="assets/images/Create.png" onerror="this.src='../assets/images/Create.png';" alt="Create Seite" width="50%" >

<div>

<h3>Game Lobby Seite</h3>

<div style="display: flex; align-items: flex-start;">

  <img src="assets/images/Gamelobby.png" onerror="this.src='../assets/images/Gamelobby.png';" alt="Game Lobby Seite" width="50%" >

<div>

<h3>Wiki Menü Seite</h3>

<div style="display: flex; align-items: flex-start;">

  <img src="assets/images/Wiki.png" onerror="this.src='../assets/images/Wiki.png';" alt="Wiki Menü Seite, nichts ausgeklappt" width="50%" >
  <img src="assets/images/Wiki2.png" onerror="this.src='../assets/images/Wiki2.png';" alt="Wiki Menü Seite, Fraktionen ausgeklappt" width="50%" >
<div>

<div style="display: flex; align-items: flex-start;">

  <img src="assets/images/Wiki3.png" onerror="this.src='../assets/images/Wiki3.png';" alt="Game Lobby Seite" width="50%" >
  <img src="assets/images/Wiki4.png" onerror="this.src='../assets/images/Wiki4.png';" alt="Game Lobby Seite" width="50%" >
<div>

<h3>Wiki Faction Seite</h3>

<div style="display: flex; align-items: flex-start;">
  <img src="assets/images/Wiki_Factionpage0.png" onerror="this.src='../assets/images/Wiki_Factionpage0.png';" alt="Wiki Faction Seite 1" width="50%" >
  <img src="assets/images/Wiki_Factionpage1.png" onerror="this.src='../assets/images/Wiki_Factionpage1.png';" alt="Wiki Faction Seite 2" width="50%" >
<div>

<div style="display: flex; align-items: flex-start;">
  <img src="assets/images/Wiki_Factionpage2.png" onerror="this.src='../assets/images/Wiki_Factionpage2.png';" alt="Wiki Faction Seite 3" width="30%" >
  <img src="assets/images/Wiki_Factionpage3.png" onerror="this.src='../assets/images/Wiki_Factionpage3.png';" alt="Wiki Faction Seite 4" width="30%" >
  <img src="assets/images/Wiki_Factionpage4.png" onerror="this.src='../assets/images/Wiki_Factionpage4.png';" alt="Wiki Faction Seite 5" width="30%" >
<div>

<h2> Class Diagram</h2>

<h3> Class Diagramm vereinfacht</h3>

<img src="assets/images/class_diagram_simplified.png" onerror="this.src='../assets/images/class_diagram_simplified.png';" alt="Vereinfachtes Klassendiagramm" width="100%" >

```mermaid
classDiagram

%% ======================
%% DOMAIN CLASSES
%% ======================

class EntityBase {
  <<abstract>>
  -_key: String
  -_title: String
  -_description: String
  -_keywords: List~String~
  +getPageArgs: Map~dynamic,dynamic~
  +getKey() String
  +getTitle() String
  +getDescription() String
  +getKeywords() List~String~
  +setTitle(newTitle: String) void
  +toJson() Map~String,dynamic~
  +getPage(context: BuildContext, zIndex: int = 0): Widget
  +getMenuItemCard(context: BuildContext): Card
  +getMenuItem(context: BuildContext): GestureDetector
  +getTraitPropertyRichText(title: String, text: String, style: TextStyle?): Widget
  +getTitleContainer(firstElement: bool = false): Widget
  +getDescriptionWidget(): Widget
  +getKeywordsContainer(isFooterContainer: bool = true): Container
  +getImagePath(): String
}

class TraitBase {
  <<abstract>>
  -_occurrence: String
  -_effect: String
  -_declare: String
  -_usedBy: String
  +getOccurrence() String
  +getEffect() String
  +getDeclare() String
  +getUsedBy() String
  +getOccurrenceTextStyle(): TextStyle?
  +getOccurrenceContainer(): Container
  +getEffectRichText(): Widget
  +getDeclareRichText(): Widget
  +getUsedByRichText(): Widget
}

class Battletrait {
  -_battletraitTable: Map~String,List~String~~
  -_runes: List~Rune~
  +getBattletraitTable() Map~String,List~String~~
  +getRunes() List~Rune~
  +fromJson(json: Map~String,dynamic~): Battletrait
  +toJson(): Map~String,dynamic~
  +getPage(zIndex: int = 1): Widget
  +getRunesCard(): Card
  +getBattletraitTableWidget(): Card
  +getWrappedTableCellKey(text: String): TableCell
  +getWrappedTableCellValueList(values: List~String~): TableCell
}

class Rune {
  -_name: String
  -_standardEffect: String
  -_enhancedEffect: String
  +get name(): String
  +get standardEffect(): String
  +get enhancedEffect(): String
  +fromJson(json: Map~String,dynamic~): Rune
  +toJson(): Map~String,dynamic~
}

class Faction {
  -_regimentabilities: List~RegimentAbility~
  -_battletraits: List~Battletrait~
  -_units: List~Unit~
  -_imagePath: String
  +getImagePath(): String
  +getUnits(): List~Unit~
  +getBattletraits(): List~Battletrait~
  +getRegimentAbilities(): List~RegimentAbility~
  +fromJson(json: Map~String,dynamic~): Faction
  +toJson(): Map~String,dynamic~
  +getMenuItem(): GestureDetector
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
  +fromJson(json: Map~String,dynamic~): IngameFaction
  +toJson(): Map~String,dynamic~
  +fromFaction(baseFaction: Faction): IngameFaction
  -_buildIngameUnits(faction: Faction): List~IngameUnit~
}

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
  +getPage(zIndex: int = 1): Widget
  +getStatCard(): Card
  +getUnitInfoWidget(): Widget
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
  +getPage(zIndex: int = 1, opponentView: bool = false): Widget
  +getStatCard(opponentView: bool = false): Card
  +getUnitInfoWidget(): Widget
}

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
  +getPage(zIndex: int = 1): Widget
  +getStatTable(): Widget
  +getTableRow(iconData: IconData, propertyName: String, propertyValue: String): TableRow
  +getMenuItem(): GestureDetector
}

class UnitAbility {
  -_occurrence: String
  -_effect: String
  -_declare: String
  -_usedBy: String
  +getPage(zIndex: int = 2): Widget
}

class RegimentAbility {
  +getPage(zIndex: int = 1): Widget
}

class Enhancement {
  +getPage(zIndex: int = 2): Widget
}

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
  +fromJson(json: Map~String,dynamic~): GameState
  +toJson(): Map~String,dynamic~
}

class Player {
  -_userName: String
  -_chosenFaction: IngameFaction?
  +setChosenFaction(faction: Faction)
  +getChosenFaction(): IngameFaction?
  +getUsername(): String
  +fromJson(json: Map~String,dynamic~): Player
  +toJson(): Map~String,dynamic~
}

%% ======================
%% REPOSITORY CLASSES
%% ======================

class GameStateRepository {
  +getGameState(): GameState
}

class FactionRepository {
  -_factions: List~Faction~
  +fromJson(jsonPath: String = "data/factions_template_strict.json"): Future~FactionRepository~
  +getAllFactions(): List~Faction~
  +getFactionByKey(key: String): Faction
  +addFaction(faction: Faction): void
}

%% ======================
%% INHERITANCE RELATIONS
%% ======================
EntityBase <|-- TraitBase
EntityBase <|-- Faction
EntityBase <|-- IngameFaction
EntityBase <|-- Unit
EntityBase <|-- IngameUnit
EntityBase <|-- Weapon
TraitBase <|-- Battletrait
TraitBase <|-- RegimentAbility
TraitBase <|-- UnitAbility
TraitBase <|-- Enhancement

%% ======================
%% COMPOSITION RELATIONS
%% ======================
Faction "1" *-- "*" Unit
Faction "1" *-- "*" Battletrait
Faction "1" *-- "*" RegimentAbility
IngameFaction "1" *-- "1" Faction
IngameFaction "1" *-- "*" IngameUnit
Unit "1" *-- "*" Weapon
Unit "1" *-- "*" UnitAbility
Battletrait "1" *-- "*" Rune
IngameUnit "1" *-- "1" Unit
GameState "1" *-- "*" Player
GameState "1" *-- "1" GamePhase


%% ======================
%% AGGREGATION RELATIONS
%% ======================
GameStateRepository "1" --> "1" GameState
FactionRepository "1" --> "*" Faction
```


<h3>Klassendiagramm</h3>

<img src="assets/images/mermaid-diagram-2025-07-03-132604.svg" onerror="this.src='../assets/images/mermaid-diagram-2025-07-03-132604.svg';" alt="Klassendiagramm" width="100%" >


```mermaid
classDiagram

%% ======================
%% DOMAIN CLASSES
%% ======================

class EntityBase {
  <<abstract>>
  -_key: String
  -_title: String
  -_description: String
  -_keywords: List~String~
  +getPageArgs: Map~dynamic,dynamic~
  +getKey() String
  +getTitle() String
  +getDescription() String
  +getKeywords() List~String~
  +setTitle(newTitle: String) void
  +toJson() Map~String,dynamic~
  +getPage(context: BuildContext, zIndex: int = 0): Widget
  +getMenuItemCard(context: BuildContext): Card
  +getMenuItem(context: BuildContext): GestureDetector
  +getTraitPropertyRichText(title: String, text: String, style: TextStyle?): Widget
  +getTitleContainer(firstElement: bool = false): Widget
  +getDescriptionWidget(): Widget
  +getKeywordsContainer(isFooterContainer: bool = true): Container
  +getImagePath(): String
}

class TraitBase {
  <<abstract>>
  -_occurrence: String
  -_effect: String
  -_declare: String
  -_usedBy: String
  +getOccurrence() String
  +getEffect() String
  +getDeclare() String
  +getUsedBy() String
  +getOccurrenceTextStyle(): TextStyle?
  +getOccurrenceContainer(): Container
  +getEffectRichText(): Widget
  +getDeclareRichText(): Widget
  +getUsedByRichText(): Widget
}

class Battletrait {
  -_battletraitTable: Map~String,List~String~~
  -_runes: List~Rune~
  +getBattletraitTable() Map~String,List~String~~
  +getRunes() List~Rune~
  +fromJson(json: Map~String,dynamic~): Battletrait
  +toJson(): Map~String,dynamic~
  +getPage(zIndex: int = 1): Widget
  +getRunesCard(): Card
  +getBattletraitTableWidget(): Card
  +getWrappedTableCellKey(text: String): TableCell
  +getWrappedTableCellValueList(values: List~String~): TableCell
}

class Rune {
  -_name: String
  -_standardEffect: String
  -_enhancedEffect: String
  +get name(): String
  +get standardEffect(): String
  +get enhancedEffect(): String
  +fromJson(json: Map~String,dynamic~): Rune
  +toJson(): Map~String,dynamic~
}

class Faction {
  -_regimentabilities: List~RegimentAbility~
  -_battletraits: List~Battletrait~
  -_units: List~Unit~
  -_imagePath: String
  +getImagePath(): String
  +getUnits(): List~Unit~
  +getBattletraits(): List~Battletrait~
  +getRegimentAbilities(): List~RegimentAbility~
  +fromJson(json: Map~String,dynamic~): Faction
  +toJson(): Map~String,dynamic~
  +getMenuItem(): GestureDetector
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
  +fromJson(json: Map~String,dynamic~): IngameFaction
  +toJson(): Map~String,dynamic~
  +fromFaction(baseFaction: Faction): IngameFaction
  -_buildIngameUnits(faction: Faction): List~IngameUnit~
}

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
  +getPage(zIndex: int = 1): Widget
  +getStatCard(): Card
  +getUnitInfoWidget(): Widget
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
  +getPage(zIndex: int = 1, opponentView: bool = false): Widget
  +getStatCard(opponentView: bool = false): Card
  +getUnitInfoWidget(): Widget
}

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
  +getPage(zIndex: int = 1): Widget
  +getStatTable(): Widget
  +getTableRow(iconData: IconData, propertyName: String, propertyValue: String): TableRow
  +getMenuItem(): GestureDetector
}

class UnitAbility {
  -_occurrence: String
  -_effect: String
  -_declare: String
  -_usedBy: String
  +getPage(zIndex: int = 2): Widget
}

class RegimentAbility {
  +getPage(zIndex: int = 1): Widget
}

class Enhancement {
  +getPage(zIndex: int = 2): Widget
}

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
  +fromJson(json: Map~String,dynamic~): GameState
  +toJson(): Map~String,dynamic~
}

class Player {
  -_userName: String
  -_chosenFaction: IngameFaction?
  +setChosenFaction(faction: Faction)
  +getChosenFaction(): IngameFaction?
  +getUsername(): String
  +fromJson(json: Map~String,dynamic~): Player
  +toJson(): Map~String,dynamic~
}

%% ======================
%% REPOSITORY CLASSES
%% ======================

class GameStateRepository {
  +getGameState(): GameState
}

class FactionRepository {
  -_factions: List~Faction~
  +fromJson(jsonPath: String = "data/factions_template_strict.json"): Future~FactionRepository~
  +getAllFactions(): List~Faction~
  +getFactionByKey(key: String): Faction
  +addFaction(faction: Faction): void
}

%% ======================
%% UI CLASSES
%% ======================

class JoinPage {
  -gameStateRepository: GameStateRepository
  +JoinPage(gameStateRepository: GameStateRepository)
  +createState(): State~JoinPage~
}

class _JoinPageState {
  -_gameIdController: TextEditingController
  -_hasScanned: bool
  +_onQRCodeScanned(capture: BarcodeCapture): void
  +dispose(): void
  +build(): Widget
}

class CreatePage {
  -gameStateRepository: GameStateRepository
  +CreatePage(gameStateRepository: GameStateRepository)
  +createState(): State~CreatePage~
}

class _CreatePageState {
  -_gameIdController: TextEditingController
  +dispose(): void
  +build(): Widget
}

class GameLobbyPage {
  -gameStateRepository: GameStateRepository
  +GameLobbyPage(gameStateRepository: GameStateRepository)
  +build(): Widget
}

class WhoBeginsPage {
  -gameStateRepository: GameStateRepository
  +WhoBeginsPage(gameStateRepository: GameStateRepository)
  +createState(): State~WhoBeginsPage~
}

class _WhoBeginsPageState {
  -_currentDiceFace: int
  -_timer: Timer?
  -_random: Random
  -_winner: Player?
  +_rollDice(gameState: GameState): void
  +dispose(): void
  +build(): Widget
}

class PhasePage {
  -gameStateRepository: GameStateRepository
  +PhasePage(gameStateRepository: GameStateRepository)
  +createState(): State~PhasePage~
}

class _PhasePageState {
  -_animationController: AnimationController
  -_slideAnimation: Animation~double~
  -_scaleAnimation: Animation~double~
  -_opacityAnimation: Animation~double~
  -_redirectTimer: Timer?
  -_currentPhaseIndex: int
  -_isSpecialPhase: bool
  +initState(): void
  +dispose(): void
  +navigateToNextPage(): void
  +build(): Widget
}

class IngameFactionPage {
  -gameStateRepository: GameStateRepository
  -zIndex: int
  -opponentview: bool
  +IngameFactionPage(gameStateRepository: GameStateRepository, opponentview: bool)
  +build(): Widget
  -getPageScaffold(factionObj: IngameFaction): Scaffold
  -getPageScaffoldOpponent(factionObj: IngameFaction): Scaffold
}

class DoubleDownwardChevronClipper {
  -cutHeight: double
  +DoubleDownwardChevronClipper(cutHeight: double)
  +getClip(size: Size): Path
  +shouldReclip(oldClipper: CustomClipper~Path~): bool
}

class CardCaroussel {
  +itemlist: List~EntityBase~
  +title: String
  +titleStyle: TextStyle?
  +zIndex: int
  +getPageArgs: Map~dynamic,dynamic~
  +createState(): State~CardCaroussel~
}

class _CardCarousselState {
  -_tabController: TabController
  -_currentPageIndex: int
  +initState(): void
  +dispose(): void
  +build(): Widget
  +_handlePageChanged(currentPageIndex: int): void
  +_updateCurrentPageIndex(index: int): void
}

class Titlebar {
  +title: String
  +hasIcon: bool
  +iconPath: String
  +preferredSize: Size
  +build(): Widget
  +getAppbarWithoutIcon(): Widget
  +getAppbarWithIcon(): Widget
  +getTitleText(textTheme: TextTheme): AutoSizeText
}

class ScaffoldWithNavigationBar {
  +navigationShell: StatefulNavigationShell
  +build(): Widget
  -_onDestinationSelected(index: int): void
}

class PageIndicator {
  +tabController: TabController
  +currentPageIndex: int
  +onUpdateCurrentPageIndex: void Function(int)
  +build(): Widget
}

class JiggleWidget {
  +child: Widget
  +shouldJiggle: bool
  +duration: Duration
  +maxRotation: double
  +maxOffset: double
  +createState(): State~JiggleWidget~
}

class _JiggleWidgetState {
  -_controller: AnimationController
  -_rotationAnimation: Animation~double~
  -_offsetAnimation: Animation~Offset~
  +initState(): void
  +didUpdateWidget(oldWidget: JiggleWidget): void
  -_setupAnimations(): void
  -_startJiggling(): void
  -_stopJiggling(): void
  +dispose(): void
  +build(): Widget
}

class ExpandableText {
  +text: String
  +style: TextStyle?
  +maxLines: int
  +textAlign: TextAlign
  +createState(): State~ExpandableText~
}

class _ExpandableTextState {
  -expanded: bool
  +build(): Widget
}

class DividerWidget {
  +height: double
  +indent: double
  +color: Color
  +radius: BorderRadius
  +build(): Widget
}

class CustomCard {
  +widgetList: List~Widget~
  +zIndex: int
  +build(): Widget
}

class IngameButtomNav {
  +build(): Widget
  -_navButton(label: String, onPressed: VoidCallback, bgColor: Color): Widget
}

class FactionPage {
  +factionObj: Faction
  +zIndex: int
  +build(): Widget
}

class WikiPage {
  +createState(): State~WikiPage~
}

class _WikiPageState {
  -_searchController: TextEditingController
  -_searchQuery: String
  -factionItems: List~Faction~
  -unitItems: List~Unit~
  -itemItems: List~Weapon~
  -_filteredFactions: List~Faction~
  -_filteredUnits: List~Unit~
  -_filteredItems: List~Weapon~
  +initState(): void
  +dispose(): void
  +_onSearchChanged(): void
  +build(): Widget
}

class UnitPage {
  +unitObj: Unit
  +zIndex: int
  +build(): Widget
}

%% ======================
%% THEME CLASSES
%% ======================

class AppColors {
  <<final>>
  +bgColor1: Color
  +textColor1: Color
  +highlightTextColor1: Color
  +highlightBorderColor1: Color
  +highlightBgColor1: Color
  +highlightBorderColor2: Color
  +appBgColor1: Color
  +darkerAppBgColor: Color
  +darkerAppTextColor: Color
  +darkColorScheme: ColorScheme
}

class Dimens {
  <<abstract final>>
  +paddingHorizontal: double
  +paddingVertical: double
  -paddingScreenHorizontal: double
  -paddingScreenVertical: double
  -profilePictureSize: double
  -edgeInsetsScreenHorizontal: EdgeInsets
  -edgeInsetsScreenSymmetric: EdgeInsets
  +desktop: Dimens
  +mobile: Dimens
  +of(context: BuildContext): Dimens
}

class _DimensMobile {
  <<final>>
  +paddingScreenHorizontal: double
  +paddingScreenVertical: double
  +profilePictureSize: double
}

class _DimensDesktop {
  <<final>>
  +paddingScreenHorizontal: double
  +paddingScreenVertical: double
  +profilePictureSize: double
}

class AppTheme {
  <<abstract final>>
  -_textTheme: TextTheme
  -_inputDecorationTheme: InputDecorationTheme
  +darkTheme: ThemeData
  +getTextTheme(): TextTheme
}

%% ======================
%% INHERITANCE RELATIONS
%% ======================
EntityBase <|-- TraitBase
EntityBase <|-- Faction
EntityBase <|-- IngameFaction
EntityBase <|-- Unit
EntityBase <|-- IngameUnit
EntityBase <|-- Weapon
TraitBase <|-- Battletrait
TraitBase <|-- RegimentAbility
TraitBase <|-- UnitAbility
TraitBase <|-- Enhancement
Dimens <|-- _DimensMobile
Dimens <|-- _DimensDesktop

%% ======================
%% COMPOSITION RELATIONS
%% ======================
Faction "1" *-- "*" Unit
Faction "1" *-- "*" Battletrait
Faction "1" *-- "*" RegimentAbility
IngameFaction "1" *-- "1" Faction
IngameFaction "1" *-- "*" IngameUnit
Unit "1" *-- "*" Weapon
Unit "1" *-- "*" UnitAbility
Battletrait "1" *-- "*" Rune
IngameUnit "1" *-- "1" Unit
GameState "1" *-- "*" Player
GameState "1" *-- "1" GamePhase
_JoinPageState "1" *-- "1" TextEditingController
_CreatePageState "1" *-- "1" TextEditingController
_CardCarousselState "1" *-- "1" TabController
_JiggleWidgetState "1" *-- "1" AnimationController
_WikiPageState "1" *-- "1" TextEditingController

%% ======================
%% AGGREGATION RELATIONS
%% ======================
GameStateRepository "1" --> "1" GameState
FactionRepository "1" --> "*" Faction
JoinPage "1" --> "1" GameStateRepository
CreatePage "1" --> "1" GameStateRepository
GameLobbyPage "1" --> "1" GameStateRepository
WhoBeginsPage "1" --> "1" GameStateRepository
PhasePage "1" --> "1" GameStateRepository
IngameFactionPage "1" --> "1" GameStateRepository
CardCaroussel "1" --> "*" EntityBase
CustomCard "1" --> "*" Widget
AppTheme "1" --> "1" AppColors
AppTheme "1" --> "1" TextTheme
FactionPage "1" --> "1" Faction
UnitPage "1" --> "1" Unit
WikiPage "1" --> "*" Faction
WikiPage "1" --> "*" Unit
WikiPage "1" --> "*" Weapon

%% ======================
%% DEPENDENCY RELATIONS
%% ======================
_JoinPageState ..> LocalPlayerProvider
_JoinPageState ..> GameState
_JoinPageState ..> Titlebar
_JoinPageState ..> MobileScanner
_JoinPageState ..> GoRouter
_CreatePageState ..> LocalPlayerProvider
_CreatePageState ..> GameState
_CreatePageState ..> GoRouter
_WhoBeginsPageState ..> GameState
_WhoBeginsPageState ..> Player
_PhasePageState ..> GamePhase
IngameFactionPage ..> FactionRepository
IngameFactionPage ..> IngameFaction
CardCaroussel ..> PageIndicator
CardCaroussel ..> ExpandablePageView
Titlebar ..> TextTheme
ScaffoldWithNavigationBar ..> StatefulNavigationShell
PageIndicator ..> TabController
JiggleWidget ..> Animation
JiggleWidget ..> AnimationController
FactionPage ..> Titlebar
FactionPage ..> ExpandableText
FactionPage ..> CardCaroussel
WikiPage ..> Titlebar
WikiPage ..> FactionRepository
UnitPage ..> Titlebar
```
