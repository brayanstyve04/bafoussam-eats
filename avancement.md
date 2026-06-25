# Rapport d'Avancement - Bafoussam Eats

Ce document présente l'analyse de l'architecture actuelle du projet, de sa logique métier, des fonctionnalités déjà implémentées, ainsi qu'une étude approfondie sur les fonctionnalités réelles manquantes (notamment la gestion du restaurant et le cycle de vie des commandes) et les solutions à y apporter.

---

## 1. Architecture Globale
L'application est structurée selon une architecture modulaire et propre (inspirée de l'approche MVP/Feature-First) :
*   **Présentation :** Séparée dans le dossier `screens/` pour les écrans et `widgets/` pour les composants réutilisables.
*   **Gestion d'état (Logique Métier) :** Gérée via le package **Provider** dans le dossier `providers/`.
*   **Données :** Modèles dans le dossier `models/` et données locales (seeds) dans le dossier `data/`.
*   **Services :** Stubs d'intégration externe dans le dossier `services/`.

---

## 2. Modèles de Données (`lib/models/`)
*   **`MenuItemModel` (et `MenuItem`) :**
    *   Représente un plat ou une boisson du catalogue.
    *   *Propriétés :* `name`, `description`, `price` (en FCFA), `category` (ex: Grillades, Traditionnel, Boissons...) et `icon` (icône Material).
    *   *Méthode :* `formattedPrice` pour afficher le prix suivi de la devise locale (ex: "8500 FCFA").
*   **`CartItemModel` :**
    *   Représente une ligne d'article dans le panier.
    *   *Propriétés :* Un plat (`MenuItemModel`) et sa `quantity` (quantité sélectionnée).
    *   *Propriété calculée :* `totalPrice` (`item.price * quantity`) pour calculer automatiquement le coût total de cette ligne.

---

## 3. Logique Métier & Providers (`lib/providers/`)
*   **`CartProvider` (Gestion de l'état du panier) :**
    *   Stocke en mémoire la liste des éléments du panier (`_items`).
    *   *Getters :*
        *   `items` : Renvoie une liste immuable des articles du panier.
        *   `itemCount` : Nombre total d'articles (somme des quantités).
        *   `totalAmount` : Prix total général du panier (somme des `totalPrice` de chaque ligne).
        *   `isEmpty` : Indique si le panier est vide.
    *   *Méthodes de modification :*
        *   `addItem(MenuItemModel item)` : Ajoute un plat ou augmente sa quantité s'il est déjà présent.
        *   `incrementItem(String name)` / `decrementItem(String name)` : Modifie la quantité d'un article.
        *   `removeItem(String name)` : Enlève complètement un article du panier.
        *   `updateQuantity(String name, int quantity)` : Met à jour la quantité spécifiquement.
        *   `clear()` : Vide entièrement le panier.
*   **`MenuProvider` (Gestion du catalogue) :**
    *   Fournit la liste des plats disponibles en lecture seule (`List.unmodifiable`).
    *   S'appuie actuellement sur les données statiques fournies par la classe `MenuSeed`.

---

## 4. Données et Services (`lib/data/` et `lib/services/`)
*   **`MenuSeed` (Données de démonstration) :**
    *   Un catalogue local contenant 7 plats locaux (ex: Ndolé, Poulet Rôti, Aloco, Poisson Fumé, Attiéké, Soupe Oxtail, Jus de Gingembre) configurés avec des descriptions réalistes, des tarifs en FCFA et des icônes de catégorie.
*   **`FirebaseService` (Stub Firebase) :**
    *   Contient la signature d'initialisation de Firebase (`init`), non connectée pour le moment.
*   **`PhoneAuthService` (Stub Authentification OTP) :**
    *   Simule l'authentification par téléphone.
    *   `signInWithPhoneNumber` : Simule l'envoi de SMS avec un délai de 400ms et renvoie un jeton factice.
    *   `verifyOTP` : Vérifie que le code saisi fait bien 6 chiffres (délai de 300ms) et lève une exception s'il est invalide.

---

## 5. Interface Utilisateur & Flux Applicatif (`lib/screens/`)
L'application propose déjà un parcours utilisateur fonctionnel basé sur les écrans suivants :
1.  **`PublicHomeScreen` (Catalogue principal) :**
    *   Affiche les plats disponibles filtrables par catégories.
    *   Bouton d'ajout rapide au panier pour chaque plat.
    *   Bouton flottant "Panier" indiquant dynamiquement le nombre d'éléments.
2.  **`CartScreen` (Visualisation du panier) :**
    *   Affiche les plats ajoutés avec options de modification.
    *   Affiche le prix total dynamique.
3.  **`CheckoutScreen` (Validation et Paiement) :**
    *   Choix du mode de paiement (Mobile Money ou Espèces) et simulation de paiement.
4.  **Écrans d'Authentification (OTP) :**
    *   `auth_choice_screen.dart`, `connexion_otp_screen.dart`, `verification_otp_screen.dart` (en attente d'activation réelle).

---

## 6. Analyse des Manques (Fonctionnalités Réelles) & Pistes de Solutions

Effectivement, comme tu l'as souligné, **l'application manque actuellement de fonctionnalités réelles**. C'est une excellente interface utilisateur (Frontend), mais elle fonctionne entièrement "en circuit fermé" (simulation locale). Une fois que l'utilisateur clique sur "Payer", la commande disparaît dans le vide. Le restaurant ne la reçoit pas, et le client ne peut pas suivre son évolution.

Voici l'analyse des manques cruciaux et les solutions techniques pour y remédier :

### A. L'absence de Base de Données & Persistance
*   **Le problème :** Si tu fermes l'application, toutes les commandes simulées et l'état du panier sont perdus. De plus, le catalogue de plats est figé dans le code (`MenuSeed.dart`). Si le restaurant veut changer le prix du Ndolé ou désactiver un plat en rupture de stock, il faut recompiler et réinstaller l'application !
*   **La solution :** Connecter un service Cloud léger comme **Firebase Firestore** ou **Supabase**.
    *   Le catalogue des plats sera stocké dans une collection `menu`. L'application chargera les plats dynamiquement depuis cette base.
    *   Les commandes des utilisateurs seront enregistrées dans une collection `orders` avec des champs comme : `userId`, `items`, `totalAmount`, `status` (en attente, en préparation, livré), `createdAt`, et `paymentMethod`.

### B. Le Manque d'un Panneau d'Administration / Gestion du Restaurant
*   **Le problème :** Il n'y a aucun écran ou interface permettant au gérant du restaurant ou aux cuisiniers de voir les commandes arriver, de les accepter, ou de modifier les plats.
*   **La solution :** Créer un **Panneau d'Administration** intégré à l'application (ou une interface web séparée).
    *   **Gestion des commandes (Dashboard Restaurant) :** Un écran accessible uniquement aux utilisateurs ayant le rôle `'admin'` ou `'restaurant_staff'`. Cet écran listera toutes les commandes actives, triées par heure d'arrivée.
    *   **Changement de statut en temps réel :** Le restaurateur pourra cliquer sur un bouton pour faire progresser la commande :
        *   `Reçue` -> `En préparation` (le cuisinier commence le plat).
        *   `En préparation` -> `Prête` (le plat est prêt à être récupéré ou livré).
        *   `Prête` -> `En livraison / Livrée`.
    *   **Gestion du catalogue (Backoffice) :** Un écran permettant d'ajouter un nouveau plat (avec son prix, sa description, sa catégorie) ou de marquer un plat existant comme "indisponible" instantanément.

### C. L'absence de Suivi de Commande en Temps Réel pour le Client
*   **Le problème :** Une fois le paiement simulé validé, le client est redirigé vers l'accueil. Il n'a aucun moyen de savoir si le restaurant a reçu sa commande, si elle est en préparation, ou si elle est en route.
*   **La solution :** Implémenter un écran de **Suivi de Commande en Temps Réel (Order Tracking)**.
    *   Dès que le paiement est validé, au lieu de vider le panier et de retourner à l'accueil, l'utilisateur est redirigé vers un écran de suivi.
    *   Cet écran utilise un **Stream** (écouteur en temps réel de Firestore ou Supabase) connecté au document de la commande créée.
    *   L'écran affiche une barre de progression visuelle ou une timeline dynamique qui s'actualise automatiquement dès que le restaurateur change le statut de la commande depuis son panneau d'administration.

### D. Authentification par Téléphone Fictive
*   **Le problème :** La connexion par numéro de téléphone n'envoie pas de vrai SMS et accepte n'importe quel code de 6 chiffres.
*   **La solution :** Brancher **Firebase Authentication (Phone Auth)**. Cela enverra un véritable SMS avec un code de validation OTP à 6 chiffres sur le téléphone de l'utilisateur pour valider son compte et enregistrer son profil de manière sécurisée.

### E. Notifications Push & Alertes
*   **Le problème :** Si l'utilisateur réduit l'application pour faire autre chose, il ne saura pas quand son plat est prêt.
*   **La solution :** Intégrer **Firebase Cloud Messaging (FCM)** pour envoyer des notifications push sur le téléphone du client dès que le statut de sa commande passe à "En livraison" ou "Prête".

---

## 7. Plan d'Action Proposé pour Remédier à ces Manques

Pour transformer ce prototype en une véritable application fonctionnelle, nous pouvons procéder par étapes :

1.  **Étape 1 : Création de l'interface d'administration locale**
    *   Créer un écran "Gestion Restaurant" (sans base de données pour l'instant) avec une liste de commandes simulées et la possibilité de changer leur statut.
    *   Relier cet écran à un système d'état partagé afin que, lorsque tu passes une commande côté client, elle apparaisse instantanément sur l'écran d'administration (dans la même application).
2.  **Étape 2 : Création de l'écran de suivi client**
    *   Développer un écran avec une jolie timeline (Reçue -> En préparation -> Prête -> Livrée) pour le client.
3.  **Étape 3 : Connexion à une base de données (Firebase / Supabase)**
    *   Remplacer les données simulées par des requêtes réelles. Les commandes et les plats transiteront par internet en temps réel.
