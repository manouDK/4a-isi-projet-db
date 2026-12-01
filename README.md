
# 4a-isi-projet-db
Il s'agit du dépôt consacré à la Base de donnée du projet de développement d'une application de services ("Pol-eat-heck") pour permettre de créer des menus permanents à la semaine, avec un système de réservation.
Les membres du groupe sont : 
1. Manuella (responsable de la partie)
2. Ahmad
3. Jephte

## 1. Répartition des tâches

### Manuella — Chef de groupe et responsable de la base de données

- **Modélisation et conception**
  * Réalisation du modèle conceptuel de données (MCD).
  * Réalisation du modèle logique de données (MLD).
  * Réalisation du diagramme de classes avec Mermaid.
  * Réalisation du diagramme de flux de données entre le front-end, le back-end et la base de données.

- **Développement de la base de données**
  * Définition des tables, des attributs et des contraintes.
  * Insertion des données fictives.
  * Implémentation des requêtes SQL et des tests.
  * Rédaction de la documentation technique.

- **Organisation et coordination du projet**
  * Mise en place de la structure du projet.
  * Création des dépôts GitHub et ajout des membres du groupe.
  * Élaboration de la charte d'organisation et de collaboration.
  * Conception des routes en collaboration avec Ahmad.

### Jephte (Miguel) — Responsable du back-end

- Conception et développement du back-end.
- Mise en place de la connexion entre le back-end et la base de données.
- Rédaction de la documentation technique du back-end.

### Ahmad — Responsable du front-end

- Conception des routes en collaboration avec Manuella.
- Conception et développement du front-end.
- Rédaction de la documentation technique du front-end.


## 2. Charte d'organisation et de collaboration

Afin de faciliter la collaboration et d'assurer la cohérence
du projet, nous avons défini les règles suivantes :

1. **Répartition des responsabilités :** chaque membre est
   responsable d'une partie du projet : Manuella pour la base
   de données, Jephte pour le back-end et Ahmad pour le front-end.

2. **Organisation du projet :** une arborescence commune est
   définie au préalable. Chaque membre peut l'adapter aux
   besoins de sa partie.

3. **Convention de nommage :** les noms des tables, des
   attributs et des variables sont rédigés en anglais.
   La documentation et les commentaires sont rédigés en français.

4. **Documentation :** chaque membre est responsable de la
   rédaction et de la mise à jour de la documentation
   de sa partie.

5. **Gestion des commits :** les messages de commit respectent
   la convention Gitmoji. Chaque commit correspond à une
   modification logique et possède une description explicite.

6. **Gestion des branches :** deux branches principales sont
   utilisées :
   * `dev` : branche de développement et d'intégration.
   * `main` : branche réservée aux versions stables et testées.

7. **Communication entre les parties :** les routes et les
   formats d'échange de données sont définis en commun afin
   d'assurer la compatibilité entre les différentes parties.

8. **Réunion de mise en commun :** une réunion est prévue avant
   les séances de TP afin de présenter les travaux individuels,
   comprendre les contributions de chacun et effectuer les
   premiers tests d'intégration.

9. **Gestion des fichiers :** les fichiers générés, les fichiers
   temporaires et les données sensibles ne doivent pas être
   versionnés sur GitHub.

10. **Maîtrise du code :** chaque membre doit comprendre et
    être capable d'expliquer le code développé dans sa partie.
