


## Diagramme de classes
Pour modéliser notre base de donnée, voici les differentes tables et attributs dans le diagramme suivant : 
Le diagramme suivant représente les huit tables de la base
de données SQLite ainsi que leurs relations.

```mermaid
classDiagram
    direction TB

    class User {
        TEXT id_user
        TEXT password
        TEXT name
    }

    class StandardUser {
        TEXT id_user
        TEXT password
        TEXT name
        INTEGER state
    }

    class Administrator {
        TEXT id_user
        TEXT password
        TEXT name
    }

    class Product {
        TEXT id_product
        INTEGER price
        TEXT name
        INTEGER stock
        INTEGER availability
    }

    class Menu {
        TEXT id_menu
        INTEGER price
        TEXT name
        INTEGER availability
        TEXT start_date
        TEXT end_date
    }

    class MenuProduct {
        TEXT id_product
        TEXT id_menu
        INTEGER quantity
    }

    class CustomerOrder {
        INTEGER id_order
        TEXT order_date
        TEXT pickup_date
        INTEGER unit_price
        TEXT status
        TEXT id_user
        TEXT id_product
        TEXT id_menu
    }

    class Closure {
        TEXT id_closure
        TEXT closure_date
        TEXT reason
    }

    User <|-- StandardUser
    User <|-- Administrator

    User "1" -- "0..*" CustomerOrder : passer

    CustomerOrder "0..*" -- "0..1" Product : concerner
    CustomerOrder "0..*" -- "0..1" Menu : concerner

    Product "1" -- "0..*" MenuProduct : appartenir
    Menu "1" -- "1..*" MenuProduct : composer
```

## Règles qu'on s'est donné  pour la modélisation

- StandardUser et Administrator héritent de User.
- Un utilisateur peut passer zéro ou plusieurs commandes.
- Une commande concerne exactement un produit ou un menu.
- Un menu doit être composé d'au moins un produit.
- Un produit peut appartenir à plusieurs menus.
- MenuProduct représente l'association entre Menu et Product.
- Closure représente les jours de fermeture de l'établissement.

## Contraintes d'intégrités et précisions

- Les prix sont exprimés en centimes.
- Les booléens sont représentés par les entiers 0 et 1.
- Les dates sont enregistrées au format YYYY-MM-DD.
- L'identifiant d'une commande est auto-incrémenté.
- La table menu_product possède une clé primaire composée.
- L'exclusivité entre produit et menu dans une commande est
  garantie par une contrainte CHECK.
- La composition minimale d'un menu et la cohérence de
  l'héritage doivent être vérifiées par le back-end.


