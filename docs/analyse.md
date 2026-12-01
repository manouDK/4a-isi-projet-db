
# Analyse de la base de données — Pol-eat-heck

## 1. Démarche de conception et justification des choix

### 1.1. Modèle conceptuel de données (MCD)

Nous sommes partis d'une analyse des besoins fonctionnels
de l'application afin d'identifier les différentes entités
et les relations qui les unissent.

Nous avons identifié deux catégories d'utilisateurs :
les utilisateurs standards et les administrateurs.
Ces derniers possèdent des caractéristiques communes,
mais disposent de droits différents. Nous avons donc
choisi une relation d'héritage dans laquelle StandardUser
et Administrator héritent de l'entité User.

Un utilisateur peut passer plusieurs commandes, tandis
qu'une commande appartient à un seul utilisateur.
Chaque commande concerne soit un produit, soit un menu,
ce qui implique une contrainte d'exclusivité entre
ces deux possibilités.

Un menu pouvant être composé de plusieurs produits,
et un produit pouvant appartenir à plusieurs menus,
nous avons établi une association entre ces deux entités,
en précisant la quantité de chaque produit dans le menu.

Enfin, nous avons introduit une entité Closure permettant
de gérer les jours de fermeture de l'établissement.

<p align="center">
  <img src="images/mcd.png" width="800" alt="MCD">
</p>

<p align="center">
  <em>Figure 1 — Modèle conceptuel de données</em>
</p>

### 1.2. Modèle logique de données (MLD)

À partir du MCD, nous avons élaboré le modèle logique
de données en nous appuyant sur les cardinalités
et les contraintes définies précédemment.

Les entités ont été transformées en tables, leurs
identifiants en clés primaires et leurs associations
en clés étrangères ou en tables associatives.

La relation plusieurs-à-plusieurs entre les produits
et les menus a notamment conduit à la création de
la table associative menu_product, possédant une
clé primaire composée.

Cette démarche nous a permis d'obtenir un modèle
relationnel constitué de huit tables.

<p align="center">
  <img src="images/mld.png" width="800" alt="MLD">
</p>

<p align="center">
  <em>Figure 2 — Modèle logique de données</em>
</p>

### 1.3. Diagramme de classes et implémentation

À partir du MLD, nous avons réalisé un diagramme
de classes avec Mermaid afin de documenter les
structures de données, leurs attributs et leurs relations.

Le modèle a ensuite été implémenté en SQL sous SQLite,
conformément aux exigences du projet.

[Consulter le diagramme de classes Mermaid](modele-donnees.md)

## 2. Analyse de la solution

### 2.1. Sécurité

**Comment protéger les données et empêcher les
opérations non autorisées ?**

L'intégrité des données est assurée par les contraintes
PRIMARY KEY, FOREIGN KEY, NOT NULL, UNIQUE et CHECK.
Ces contraintes permettent de limiter les incohérences,
les doublons et l'insertion de données invalides.

La distinction entre administrateurs et utilisateurs
standards permet de représenter les différents niveaux
d'accès. Toutefois, la vérification effective des droits
doit être assurée par le back-end.

Pour renforcer la sécurité, il est également nécessaire
de hacher les mots de passe, d'utiliser des requêtes
paramétrées afin de prévenir les injections SQL et de
restreindre l'accès au fichier de la base de données.

### 2.2. Extensibilité

**Comment faire évoluer la base de données pour répondre
à de nouveaux besoins ?**

L'organisation de la base en tables distinctes facilite
son évolution. Par exemple, la table associative
menu_product permet de modifier la composition des menus
sans modifier la structure de la base.

De nouvelles fonctionnalités, telles que la gestion des
catégories de produits, des allergènes ou des commandes
contenant plusieurs articles, pourront être intégrées
par l'ajout ou la modification de tables.

L'utilisation de scripts de migration permettra de faire
évoluer le schéma tout en préservant les données existantes.
Des index pourront également être ajoutés pour optimiser
les performances lorsque le volume de données augmentera.

### 2.3. Résilience

**Comment préserver les données et assurer leur
récupération en cas de défaillance ?**

L'utilisation des transactions permet de garantir
l'atomicité des opérations et de limiter les incohérences
en cas d'interruption ou d'erreur.

La séparation du schéma et des données fictives dans
les fichiers schema.sql et data.sql permet de reconstruire
facilement un environnement de développement ou de test.

Cependant, la récupération des données réelles nécessite
la mise en place de sauvegardes régulières et de
procédures de restauration.

SQLite fournit également des mécanismes de vérification,
tels que PRAGMA integrity_check et PRAGMA foreign_key_check,
permettant de contrôler l'intégrité de la base.

## 3. Limites et perspectives

La duplication des attributs communs dans les tables
d'utilisateurs constitue un risque d'incohérence qui
nécessite une synchronisation des données.

Certaines règles métier, notamment la vérification des
stocks, des jours de fermeture et des droits d'accès,
doivent être complétées par le back-end.

Le renforcement de la sécurité, l'optimisation des
requêtes et l'automatisation des sauvegardes constituent
des perspectives d'amélioration de notre solution.
