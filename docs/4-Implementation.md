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
    note "From Duck till Zebra"
    Animal <|-- Duck
    note for Duck "can fly\ncan swim\ncan dive\ncan help in debugging"
    Animal <|-- Fish
    Animal <|-- Zebra
    Animal : +int age
    Animal : +String gender
    Animal: +isMammal()
    Animal: +mate()
    class Duck{
        +String beakColor
        +swim()
        +quack()
    }
    class Fish{
        -int sizeInFeet
        -canEat()
    }
    class Zebra{
        +bool is_wild
        +run()
    }
```