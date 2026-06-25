# Plan d'Action & Démarche d'Implémentation SQLite - Bafoussam Eats

Ce document sert de feuille de route (plan d'action) pour le développement des fonctionnalités réelles de l'application en utilisant une base de données locale **SQLite** (via le package `sqflite`) à la place de Firebase.

---

## 1. Choix Technologique : SQLite local (`sqflite`)
Pour éviter la complexité d'un serveur ou d'un service cloud, tout en ayant de vraies fonctionnalités de persistance de données (sauvegarde des plats, du panier, historique et suivi des commandes), nous utiliserons une base de données locale SQLite intégrée à l'appareil.

### Avantages :
*   **Zéro configuration cloud :** Pas de compte Firebase, pas de clé API, pas de dépendance réseau.
*   **Données persistantes :** Les commandes et le menu restent sauvegardés même après fermeture de l'application.
*   **Vitesse d'exécution :** Les requêtes SQL locales sont instantanées.

---

## 2. Structure Proposée de la Base de Données (Schéma SQL)
Pour gérer à la fois le client et la gestion du restaurant, nous aurons besoin des tables suivantes :

1.  **`menu_items` (Catalogue des plats) :**
    *   `id` (INTEGER PRIMARY KEY AUTOINCREMENT)
    *   `name` (TEXT)
    *   `description` (TEXT)
    *   `price` (INTEGER - en FCFA)
    *   `category` (TEXT)
    *   `icon_code` (INTEGER - pour stocker l'icône Material sous forme d'identifiant)
    *   `is_available` (INTEGER - 0 pour faux, 1 pour vrai)
2.  **`orders` (Commandes passées) :**
    *   `id` (INTEGER PRIMARY KEY AUTOINCREMENT)
    *   `client_phone` (TEXT)
    *   `total_amount` (INTEGER)
    *   `status` (TEXT - ex: 'Reçue', 'En préparation', 'Prête', 'Livrée')
    *   `payment_method` (TEXT)
    *   `created_at` (TEXT - format ISO8601 pour les dates)
3.  **`order_items` (Contenu de chaque commande - Table de liaison) :**
    *   `id` (INTEGER PRIMARY KEY AUTOINCREMENT)
    *   `order_id` (INTEGER, FOREIGN KEY vers `orders`)
    *   `item_name` (TEXT)
    *   `quantity` (INTEGER)
    *   `price` (INTEGER)

---

## 3. Plan d'Action Général (En attente de tes instructions spécifiques)

Voici les étapes que nous allons suivre. Je mettrai à jour ce plan au fur et à mesure que tu me donneras tes instructions :

*   [ ] **Étape 1 :** Ajout et configuration des dépendances SQLite (`sqflite` et `path`) dans `pubspec.yaml`.
*   [ ] **Étape 2 :** Création du service de base de données (`DatabaseHelper`) pour initialiser le fichier de base de données et créer les tables.
*   [ ] **Étape 3 :** Implémentation des opérations CRUD pour les plats (permettant au mode admin de modifier le menu) et chargement du menu initial à partir du seed existant.
*   [ ] **Étape 4 :** Implémentation de la création de commande dans la base SQLite lors de la validation du panier.
*   [ ] **Étape 5 :** Développement de l'écran d'administration (Restaurant) qui liste et met à jour en temps réel les commandes stockées dans SQLite.
*   [ ] **Étape 6 :** Développement de l'écran de suivi client connecté à SQLite pour lire le statut de sa dernière commande.
