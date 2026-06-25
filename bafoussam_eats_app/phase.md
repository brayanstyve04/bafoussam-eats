# Plan de phases du MVP - Bafoussam Eats

Ce document sert à guider la progression du projet depuis l’état actuel jusqu’à un MVP mobile fonctionnel, en gardant l’authentification en mode démo pour le moment et en priorisant tout ce qui peut être réalisé directement avec Flutter.

## Statut global des phases

- [ ] Phase 1 - Stabiliser la base du projet

---

## Phase 1 - Stabiliser la base du projet
Objectif : s’assurer que le projet actuel est propre, compilable et prêt à évoluer.

### Tâches
- [x] Vérifier que l’application compile correctement sur Android et iOS
- [x] Nettoyer les écrans déjà existants et supprimer les éléments inutiles
- [x] Harmoniser le style visuel avec le thème actuel
- [x] Vérifier la navigation entre les écrans principaux
- [x] Documenter les écrans déjà présents et ce qu’il reste à faire

### Livrable attendu
Une base stable, propre et compréhensible pour continuer le développement.

### Phase 2 - Structurer l’architecture Flutter du MVP
Objectif : organiser le projet avec une structure plus claire et plus maintenable pour un débutant.

### Tâches
- [x] Créer une structure de dossiers claire avec un thème centralisé
- [x] Introduire un modèle de données dédié pour les plats
- [x] Ajouter un provider simple pour gérer la liste des plats
- [x] Relier l’écran d’accueil à cette nouvelle structure
- [x] Adapter les composants d’UI existants à la nouvelle architecture

### Livrable attendu
Une architecture Flutter plus propre, simple à comprendre et prête pour la suite du MVP.

### Phase 3 - Implémenter le catalogue et les données locales
Objectif : rendre le catalogue plus réaliste, plus structuré et plus proche d’un vrai menu de restaurant mobile.

### Tâches
- [x] Ajouter une base de données locale de plats sous forme de seed
- [x] Structurer les plats par catégories visibles dans l’interface
- [x] Améliorer la présentation des cartes de menu
- [x] Préparer la base du catalogue pour une future évolution vers un panier et une commande

### Livrable attendu
Un catalogue plus riche, plus clair et prêt à être utilisé comme base du MVP.

### Phase 4 - Ajouter le panier et le flux de commande
Objectif : permettre à l’utilisateur de commander de manière simple depuis l’application, même si la commande reste locale pour l’instant.

### Tâches
- [x] Créer un panier local simple avec ajout et suppression
- [x] Ajouter un écran de panier avec résumé du montant
- [x] Permettre la validation locale d’une commande
- [x] Ajouter un retour utilisateur clair après ajout au panier

### Livrable attendu
Un flux de commande de base, fonctionnel sur mobile, sans dépendre du backend.

---

## Notes de progression

- Cette première phase est pensée pour un projet de débutant en Flutter.
- L’authentification reste en mode démo pour l’instant.
- Les priorités sont orientées vers ce qui peut être réalisé directement avec Flutter sans dépendre d’un backend complexe.
- Une fois cette phase terminée, nous ajouterons la phase suivante.
