# 🛠️ Artisans de confiance

Projet transverse VBA / MySQL — **EPF, S5 P2028** (Méthodes et Outils de Traitement des Données, 2025-2026)

## 📋 Description

**Artisans de confiance** est une plateforme fictive qui met en relation des clients avec des artisans locaux (plomberie, maçonnerie, menuiserie, électricité, etc.). Ce projet a pour objectif de fournir au client un ensemble d'outils de pilotage et de suivi de son activité, développés en parallèle sous deux technologies :

- **Excel / VBA** : interface utilisateur complète avec formulaires (UserForms) permettant la gestion des artisans, des fournisseurs, des clients, des commandes et le suivi de la performance commerciale.
- **MySQL** : structuration et interrogation de la base de données via des requêtes SQL.

## 👥 Équipe

- MOUSAIN Amandine
- COSTA Lucy
- LEMAITRE Daphné
- NARE Alexandra
- CHARDON Juliane

## ⚙️ Fonctionnalités principales

### 1. Gestion des artisans et des fournisseurs
- Ajout, modification, suppression d'un artisan
- Fiche artisan détaillée (recherche par produit) avec fournisseurs et stock associés
- Fiche fournisseur avec historique d'approvisionnement
- Bilan des stocks avec seuil critique paramétrable
- Prix moyen d'un type de travaux par région
- Liste des artisans indisponibles (déjà affectés)

### 2. Gestion des commandes clients
- Création de compte client et visualisation des informations personnelles
- Fiche client avec historique des commandes et factures (recherche par nom ou initiale)
- Liste des commandes par statut, avec client associé
- Commandes bénéficiant de la réduction de 10 %
- Indicateurs de qualité des délais et des commandes
- Nombre de commandes se terminant dans le mois
- Indice de confiance sur les commandes en cours

### 3. Gestion commerciale
- Bilan des ventes annuelles et comparaison avec l'année n-1
- Bilan des ventes par catégorie de travaux
- Nombre de commandes terminées par artisan et par région
- Chiffre d'affaires des travaux d'urgence
- Suivi des travaux en retard
- Statistiques globales (satisfaction client, causes de retard, meilleurs/pires artisans)

## 🗂️ Structure du dépôt

```
artisans-confiance/
├── README.md
├── docs/
│   ├── sujet_projet.pdf              # Cahier des charges complet
│   ├── MCD_TPD.pdf                   # Modèle conceptuel et logique de données
│   ├── guide_utilisation.pdf         # Guide d'utilisation de l'outil VBA
│   ├── guide_fonctionnement.pdf      # Guide technique / fonctionnement du code VBA
│   └── cahier_de_recettes.pdf        # Jeux de tests et validation du cahier des charges
├── vba/
│   └── ArtisansDeConfiance.xlsm      # Outil Excel/VBA
└── sql/
    └── artisans_de_confiance.sql     # Script de création et de peuplement de la BDD MySQL
```

## 🏗️ Modèle de données

Le projet repose sur un modèle relationnel articulé autour des entités principales suivantes : `artisan`, `client`, `commande`, `fournisseur`, `materiel`, `facture`, `devis`, `paiement`, `delai`, `fiche_presentation`, ainsi que plusieurs tables de liaison (`commande_has_artisan`, `fournisseur_has_artisan`, `types_prestation_has_commande`, etc.). Le détail complet est disponible dans `docs/MCD_TPD.pdf`.

## 🚀 Utilisation

1. Ouvrir le fichier `.xlsm` en autorisant les macros.
2. Cliquer sur le bouton **« Menu Principale ! »** dans la feuille *Menu principal*.
3. Naviguer entre les trois grandes parties : *Gestion des Artisans et des Fournisseurs*, *Gestion des Commandes Clients*, *Gestion Commerciale*.

Voir `docs/guide_utilisation.pdf` pour le détail de chaque fonctionnalité, écran par écran.

## 🧪 Tests

L'ensemble des cas de test (20 au total, couvrant les trois parties du cahier des charges) est documenté dans `docs/cahier_de_recettes.pdf`, avec jeux de données d'entrée et résultats attendus/obtenus.

## 📄 Licence

Projet académique réalisé dans le cadre du cursus EPF — usage pédagogique.
