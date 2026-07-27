-- ============================================================
-- Artisans de confiance - Script MySQL
-- Genere automatiquement a partir des exports CSV de la base
-- (structure basee sur le MCD/MLD du projet - cf docs/MCD_TPD.pdf)
-- ============================================================

CREATE DATABASE IF NOT EXISTS artisans_de_confiance;
USE artisans_de_confiance;

-- ------------------------------------------------------------
-- Table: acheter
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `acheter`;
CREATE TABLE `acheter` (
  `idacheter` VARCHAR(150),
  PRIMARY KEY (`idacheter`)
);

-- ------------------------------------------------------------
-- Table: materiel
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `materiel`;
CREATE TABLE `materiel` (
  `idmateriel` VARCHAR(150),
  `type_materiel` VARCHAR(150),
  `idacheter` VARCHAR(150),
  PRIMARY KEY (`idmateriel`)
);

-- ------------------------------------------------------------
-- Table: fournisseur
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `fournisseur`;
CREATE TABLE `fournisseur` (
  `idfournisseur` VARCHAR(150),
  `nom_fournisseur` VARCHAR(150),
  `type_fournisseur` VARCHAR(150),
  `adresse_fournisseur` VARCHAR(150),
  `mail_fournisseur` VARCHAR(150),
  `telephone_fournisseur` VARCHAR(150),
  `idmateriel` VARCHAR(150),
  PRIMARY KEY (`idfournisseur`)
);

-- ------------------------------------------------------------
-- Table: reduction
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `reduction`;
CREATE TABLE `reduction` (
  `ID_Réduc` VARCHAR(150),
  `Type_réduc` VARCHAR(150),
  `Montant_réduc` VARCHAR(150),
  PRIMARY KEY (`ID_Réduc`)
);

-- ------------------------------------------------------------
-- Table: compte_fidelite
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `compte_fidelite`;
CREATE TABLE `compte_fidelite` (
  `idcompte_fidelite` VARCHAR(150),
  `idreduction` VARCHAR(150),
  PRIMARY KEY (`idcompte_fidelite`)
);

-- ------------------------------------------------------------
-- Table: types_prestation
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `types_prestation`;
CREATE TABLE `types_prestation` (
  `idtypes_prestation` VARCHAR(150),
  `nom_types_prestation` VARCHAR(150),
  `prix_types_prestation` VARCHAR(150),
  `description_types_prestation` VARCHAR(150),
  PRIMARY KEY (`idtypes_prestation`)
);

-- ------------------------------------------------------------
-- Table: fiche_presentation
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `fiche_presentation`;
CREATE TABLE `fiche_presentation` (
  `idfiche_presentation` VARCHAR(150),
  `activites_fiche` VARCHAR(150),
  `tarifs_principaux_fiche` VARCHAR(150),
  `coordonnees_fiche` INT,
  `avis_fiche` VARCHAR(150),
  `notes_clients_fiche` VARCHAR(150),
  `disponibilites_fiche` VARCHAR(150),
  PRIMARY KEY (`idfiche_presentation`)
);

-- ------------------------------------------------------------
-- Table: paiement
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `paiement`;
CREATE TABLE `paiement` (
  `idpaiement` INT,
  `type_paiement` VARCHAR(150),
  PRIMARY KEY (`idpaiement`)
);

-- ------------------------------------------------------------
-- Table: artisan
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `artisan`;
CREATE TABLE `artisan` (
  `idartisan` VARCHAR(150),
  `nom_artisan` VARCHAR(150),
  `specialite_artisan` VARCHAR(150),
  `type_de_travaux` VARCHAR(150),
  `disponibilite_artisan` VARCHAR(150),
  `code_postal_artisan` INT,
  `tarif_artisan` VARCHAR(150),
  `telephone_artisan` VARCHAR(150),
  `mail_artisan` VARCHAR(150),
  `idfiche_presentation` VARCHAR(150),
  `idintervention` VARCHAR(150),
  `idacheter` VARCHAR(150),
  PRIMARY KEY (`idartisan`)
);

-- ------------------------------------------------------------
-- Table: artisan_has_types_prestation
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `artisan_has_types_prestation`;
CREATE TABLE `artisan_has_types_prestation` (
  `artisan_idartisan` VARCHAR(150),
  `artisan_fiche_presentation_idfiche_presentation` VARCHAR(150),
  `types_prestation_idtypes_prestation` VARCHAR(150),
  PRIMARY KEY (`artisan_idartisan`)
);

-- ------------------------------------------------------------
-- Table: fournisseur_has_artisan
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `fournisseur_has_artisan`;
CREATE TABLE `fournisseur_has_artisan` (
  `fournisseur_idfournisseur` VARCHAR(150),
  `artisan_idartisan` VARCHAR(150),
  `artisan_fiche_presentation_idfiche_presentation` VARCHAR(150),
  PRIMARY KEY (`fournisseur_idfournisseur`)
);

-- ------------------------------------------------------------
-- Table: partenariat
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `partenariat`;
CREATE TABLE `partenariat` (
  `fournisseur_idfournisseur` VARCHAR(150),
  `artisan_idartisan` VARCHAR(150),
  `artisan_fiche_presentation_idfiche_presentation` VARCHAR(150),
  `reduction_idreduction` VARCHAR(150),
  PRIMARY KEY (`fournisseur_idfournisseur`)
);

-- ------------------------------------------------------------
-- Table: delai
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `delai`;
CREATE TABLE `delai` (
  `iddelai` VARCHAR(150),
  `artisan_idartisan` VARCHAR(150),
  `artisan_fiche_presentation_idfiche_presentation` VARCHAR(150),
  `horaire_prevu` VARCHAR(150),
  `horaire_reel` VARCHAR(150),
  PRIMARY KEY (`iddelai`)
);

-- ------------------------------------------------------------
-- Table: facture
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `facture`;
CREATE TABLE `facture` (
  `idfacture` VARCHAR(150),
  `idartisan` VARCHAR(150),
  `idfiche_presentation` VARCHAR(150),
  `idpaiement` INT,
  PRIMARY KEY (`idfacture`)
);

-- ------------------------------------------------------------
-- Table: commande
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `commande`;
CREATE TABLE `commande` (
  `idcommande` VARCHAR(150),
  `reduction_commande` VARCHAR(150),
  `qualite_commande` VARCHAR(150),
  `date_debut_commmande` VARCHAR(150),
  `date_fin_commande` VARCHAR(150),
  `statut_commande` VARCHAR(150),
  `cout_commande` VARCHAR(150),
  `idintervention` VARCHAR(150),
  `idfacture` VARCHAR(150),
  `date_livraison_prévu` VARCHAR(150),
  `date_livraison_reel` VARCHAR(150),
  PRIMARY KEY (`idcommande`)
);

-- ------------------------------------------------------------
-- Table: commande_has_artisan
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `commande_has_artisan`;
CREATE TABLE `commande_has_artisan` (
  `commande_idcommande` VARCHAR(150),
  `artisan_idartisan` VARCHAR(150),
  `artisan_fiche_presentation_idfiche_presentation` VARCHAR(150),
  PRIMARY KEY (`commande_idcommande`)
);

-- ------------------------------------------------------------
-- Table: types_prestation_has_commande
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `types_prestation_has_commande`;
CREATE TABLE `types_prestation_has_commande` (
  `types_prestation_idtypes_prestation` VARCHAR(150),
  `commande_idcommande` VARCHAR(150),
  PRIMARY KEY (`types_prestation_idtypes_prestation`)
);

-- ------------------------------------------------------------
-- Table: devis
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `devis`;
CREATE TABLE `devis` (
  `iddevis` VARCHAR(150),
  `type_devis` VARCHAR(150),
  `idcommande` VARCHAR(150),
  PRIMARY KEY (`iddevis`)
);

-- ------------------------------------------------------------
-- Table: client
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `client`;
CREATE TABLE `client` (
  `idclient` VARCHAR(150),
  `nom_client` VARCHAR(150),
  `code_postal_client` INT,
  `compte_fidelite_client` VARCHAR(150),
  `iddevis` VARCHAR(150),
  `idartisan` VARCHAR(150),
  `idcommande` VARCHAR(150),
  `idcompte_fidelite` VARCHAR(150),
  `idpaiement` INT,
  PRIMARY KEY (`idclient`)
);

-- Donnees: acheter
INSERT INTO `acheter` (`idacheter`) VALUES
('ACH1'),
('ACH2'),
('ACH3'),
('ACH4'),
('ACH5'),
('ACH6'),
('ACH7'),
('ACH8'),
('ACH9'),
('ACH10'),
('ACH11'),
('ACH12'),
('ACH13'),
('ACH14'),
('ACH15'),
('ACH16'),
('ACH17'),
('ACH18'),
('ACH19'),
('ACH20'),
('ACH21'),
('ACH22'),
('ACH23'),
('ACH24'),
('ACH25'),
('ACH26'),
('ACH27'),
('ACH28'),
('ACH29'),
('ACH30'),
('ACH31'),
('ACH32'),
('ACH33'),
('ACH34'),
('ACH35'),
('ACH36'),
('ACH37'),
('ACH38'),
('ACH39'),
('ACH40');

-- Donnees: materiel
INSERT INTO `materiel` (`idmateriel`, `type_materiel`, `idacheter`) VALUES
('M1', 'Marteau', 'ACH1'),
('M2', 'Tuyaux', 'ACH2'),
('M3', 'Tuyaux', 'ACH3'),
('M4', 'Tuyaux', 'ACH4'),
('M5', 'Scie', 'ACH5'),
('M6', 'Tuyaux', 'ACH6'),
('M7', 'Ciment', 'ACH7'),
('M8', 'Tuyaux', 'ACH8'),
('M9', 'Perceuse', 'ACH9'),
('M10', 'Perceuse', 'ACH10'),
('M11', 'Scie', 'ACH11'),
('M12', 'Scie', 'ACH12'),
('M13', 'Perceuse', 'ACH13'),
('M14', 'Scie', 'ACH14'),
('M15', 'Scie', 'ACH15'),
('M16', 'Marteau', 'ACH16'),
('M17', 'Tuyaux', 'ACH17'),
('M18', 'Ciment', 'ACH18'),
('M19', 'Tuyaux', 'ACH19'),
('M20', 'Marteau', 'ACH20'),
('M21', 'Marteau', 'ACH21'),
('M22', 'Marteau', 'ACH22'),
('M23', 'Tuyaux', 'ACH23'),
('M24', 'Ciment', 'ACH24'),
('M25', 'Perceuse', 'ACH25'),
('M26', 'Tuyaux', 'ACH26'),
('M27', 'Scie', 'ACH27'),
('M28', 'Marteau', 'ACH28'),
('M29', 'Ciment', 'ACH29'),
('M30', 'Câbles', 'ACH30'),
('M31', 'Tuyaux', 'ACH31'),
('M32', 'Ciment', 'ACH32'),
('M33', 'Scie', 'ACH33'),
('M34', 'Perceuse', 'ACH34'),
('M35', 'Scie', 'ACH35'),
('M36', 'Câbles', 'ACH36'),
('M37', 'Marteau', 'ACH37'),
('M38', 'Tuyaux', 'ACH38'),
('M39', 'Marteau', 'ACH39'),
('M40', 'Scie', 'ACH40');

-- Donnees: fournisseur
INSERT INTO `fournisseur` (`idfournisseur`, `nom_fournisseur`, `type_fournisseur`, `adresse_fournisseur`, `mail_fournisseur`, `telephone_fournisseur`, `idmateriel`) VALUES
('F1', 'Morvan Besnard et Fils', 'Matériaux', 'Place du Marché', 'martin@sfr.fr', '01 64 25 53 24', 'M1'),
('F2', 'Boulay', 'Electricité', 'Place des Écoles', 'robert@sfr.fr', '09 57 12 81 26', 'M2'),
('F3', 'Poulain S.A.', 'Plomberie', 'Rue de la République', 'martin@gmail.fr', '07 45 65 10 88', 'M3'),
('F4', 'Bailly', 'Divers', 'Place Victor Hugo', 'richard@free.fr', '04 86 47 20 40', 'M4'),
('F5', 'Martinez Bourgeois S.A.S.', 'Matériaux', 'Place du Marché', 'richard@free.fr', '03 11 13 68 99', 'M5'),
('F6', 'Morel', 'Electricité', 'Boulevard des Écoles', 'martin@orange.fr', '01 44 42 43 35', 'M6'),
('F7', 'Gautier', 'Plomberie', 'Place de la République', 'thomas@gmail.fr', '05 66 84 30 49', 'M7'),
('F8', 'Buisson S.A.S.', 'Divers', 'Place des Écoles', 'dubois@sfr.fr', '05 35 38 32 41', 'M8'),
('F9', 'Brun Renaud SARL', 'Matériaux', 'Boulevard du Marché', 'dupont@sfr.fr', '05 93 18 16 69', 'M9'),
('F10', 'Antoine', 'Electricité', 'Rue de la République', 'leroy@gmail.fr', '02 64 46 87 41', 'M10'),
('F11', 'Pinto SARL', 'Plomberie', 'Place du Marché', 'richard@gmail.fr', '05 66 86 10 15', 'M11'),
('F12', 'Texier Guillet et Fils', 'Divers', 'Place de la Gare', 'robert@gmail.fr', '02 11 80 22 82', 'M12'),
('F13', 'Delmas', 'Matériaux', 'Avenue Victor Hugo', 'petit@gmail.fr', '05 37 52 59 89', 'M13'),
('F14', 'Louis SA', 'Electricité', 'Boulevard du Marché', 'robert@gmail.fr', '02 35 28 82 47', 'M14'),
('F15', 'Rocher', 'Plomberie', 'Rue des Écoles', 'dupont@free.fr', '03 43 69 83 62', 'M15'),
('F16', 'Gautier', 'Divers', 'Rue du Marché', 'thomas@gmail.fr', '05 62 26 26 62', 'M16'),
('F17', 'Rossi', 'Matériaux', 'Avenue du Marché', 'bernard@yahoo.fr', '09 16 93 22 71', 'M17'),
('F18', 'Meyer', 'Electricité', 'Place des Écoles', 'leroy@orange.fr', '03 33 10 32 58', 'M18'),
('F19', 'Rey', 'Plomberie', 'Rue de la République', 'robert@orange.fr', '01 83 81 61 40', 'M19'),
('F20', 'Becker S.A.S.', 'Divers', 'Boulevard de la République', 'dubois@free.fr', '01 94 68 30 23', 'M20'),
('F21', 'Vaillant Chrétien S.A.R.L.', 'Matériaux', 'Boulevard des Écoles', 'leroy@sfr.fr', '05 54 80 75 79', 'M21'),
('F22', 'Lefèvre et Fils', 'Electricité', 'Boulevard Victor Hugo', 'thomas@yahoo.fr', '04 78 58 90 60', 'M22'),
('F23', 'Léger S.A.S.', 'Plomberie', 'Place du Marché', 'dubois@gmail.fr', '06 90 47 42 57', 'M23'),
('F24', 'Antoine Jacquot S.A.', 'Divers', 'Boulevard du Marché', 'leroy@free.fr', '08 57 28 65 38', 'M24'),
('F25', 'Guillaume SARL', 'Matériaux', 'Avenue de la Gare', 'bernard@gmail.fr', '04 91 68 69 39', 'M25'),
('F26', 'Dupuis S.A.', 'Electricité', 'Rue des Écoles', 'dupont@orange.fr', '08 51 89 98 79', 'M26'),
('F27', 'Fontaine SARL', 'Plomberie', 'Boulevard de la République', 'bernard@gmail.fr', '04 34 76 42 47', 'M27'),
('F28', 'Jacob SARL', 'Divers', 'Rue Victor Hugo', 'petit@yahoo.fr', '04 11 21 44 34', 'M28'),
('F29', 'Mercier S.A.R.L.', 'Matériaux', 'Boulevard du Marché', 'thomas@sfr.fr', '06 29 91 72 87', 'M29'),
('F30', 'Leblanc Deschamps S.A.S.', 'Electricité', 'Rue de la Gare', 'robert@sfr.fr', '04 14 15 51 54', 'M30'),
('F31', 'Martin et Fils', 'Plomberie', 'Rue des Écoles', 'bernard@orange.fr', '03 57 14 15 94', 'M31'),
('F32', 'Robert et Fils', 'Divers', 'Avenue du Marché', 'petit@gmail.fr', '04 73 38 81 12', 'M32'),
('F33', 'Martin', 'Matériaux', 'Place de la République', 'robert@sfr.fr', '06 43 57 81 52', 'M33'),
('F34', 'Richard EURL', 'Electricité', 'Rue de la République', 'robert@gmail.fr', '01 43 98 86 55', 'M34'),
('F35', 'Richard et Fils', 'Plomberie', 'Boulevard de la Gare', 'dupont@free.fr', '04 59 70 99 64', 'M35'),
('F36', 'Martin SARL', 'Divers', 'Place du Marché', 'richard@yahoo.fr', '05 85 79 31 41', 'M36'),
('F37', 'Thomas et Fils', 'Matériaux', 'Avenue des Écoles', 'dubois@orange.fr', '05 55 71 97 62', 'M37'),
('F38', 'Dubois S.A.', 'Electricité', 'Place Victor Hugo', 'dupont@sfr.fr', '01 59 64 35 48', 'M38'),
('F39', 'Dupont SARL', 'Plomberie', 'Rue Victor Hugo', 'thomas@gmail.fr', '03 59 73 24 66', 'M39'),
('F40', 'Leroy EURL', 'Divers', 'Rue de la Gare', 'durand@free.fr', '09 73 31 20 38', 'M40');

-- Donnees: reduction
INSERT INTO `reduction` (`ID_Réduc`, `Type_réduc`, `Montant_réduc`) VALUES
('R1', 'Réduction de bienvenue', '0.15'),
('R2', 'Réduction fidélité', '0.1'),
('R3', 'Réduction saisonnière', '0.35'),
('R4', 'Réduction flash', '0.45'),
('R5', 'Réduction parrainage', '0.15'),
('R6', 'Réduction groupée', '0.2'),
('R7', 'Réduction étudiant', '0.15'),
('R8', 'Réduction senior', '0.15'),
('R9', 'Réduction militaire', '0.15'),
('R10', 'Réduction famille nombreuse', '0.2'),
('R11', 'Réduction première commande', '0.18'),
('R12', 'Réduction abonnement annuel', '0.15'),
('R13', 'Réduction early bird', '0.2'),
('R14', 'Réduction last minute', '0.35'),
('R15', 'Réduction cashback', '0.05'),
('R16', 'Réduction code promo', '0.25'),
('R17', 'Livraison gratuite', '0.2'),
('R18', 'Réduction produit complémentaire', '0.2'),
('R19', 'Réduction volume', '0.13'),
('R20', 'Réduction pack', '0.2'),
('R21', 'Réduction reconditionné', '0.35'),
('R22', 'Réduction fin de série', '0.4'),
('R23', 'Réduction anniversaire', '0.15'),
('R24', 'Réduction événementielle', '0.2'),
('R25', 'Réduction parrainage réseau social', '0.05'),
('R26', 'Réduction carte de crédit spécifique', '0.1'),
('R27', 'Réduction réservation en ligne', '0.05'),
('R28', 'Réduction paiement comptant', '0.05'),
('R29', 'Réduction renouvellement', '0.2'),
('R30', 'Réduction parrainage professionnel', '0.15'),
('R31', 'Réduction produit défectueux', '0.3'),
('R32', 'Réduction achat groupé', '0.2'),
('R33', 'Réduction abonnement longue durée', '0.2'),
('R34', 'Réduction client VIP', '0.1'),
('R35', 'Réduction achat en magasin', '0.05'),
('R36', 'Réduction produit local', '0.05'),
('R37', 'Réduction écoresponsable', '0.05'),
('R38', 'Réduction achat multiple', '0.25'),
('R39', 'Réduction abonnement familial', '0.15'),
('R40', 'Réduction achat en vrac', '0.1');

-- Donnees: compte_fidelite
INSERT INTO `compte_fidelite` (`idcompte_fidelite`, `idreduction`) VALUES
('CF1', 'R1'),
('CF2', 'R2'),
('CF3', 'R3'),
('CF4', 'R4'),
('CF5', 'R5'),
('CF6', 'R6'),
('CF7', 'R7'),
('CF8', 'R8'),
('CF9', 'R9'),
('CF10', 'R10'),
('CF11', 'R11'),
('CF12', 'R12'),
('CF13', 'R13'),
('CF14', 'R14'),
('CF15', 'R15'),
('CF16', 'R16'),
('CF17', 'R17'),
('CF18', 'R18'),
('CF19', 'R19'),
('CF20', 'R20'),
('CF21', 'R21'),
('CF22', 'R22'),
('CF23', 'R23'),
('CF24', 'R24'),
('CF25', 'R25'),
('CF26', 'R26'),
('CF27', 'R27'),
('CF28', 'R28'),
('CF29', 'R29'),
('CF30', 'R30'),
('CF31', 'R31'),
('CF32', 'R32'),
('CF33', 'R33'),
('CF34', 'R34'),
('CF35', 'R35'),
('CF36', 'R36'),
('CF37', 'R37'),
('CF38', 'R38'),
('CF39', 'R39'),
('CF40', 'R40');

-- Donnees: types_prestation
INSERT INTO `types_prestation` (`idtypes_prestation`, `nom_types_prestation`, `prix_types_prestation`, `description_types_prestation`) VALUES
('P1', 'Réparation fuite d''eau', '150€', 'Prestation de plomberie: réparation fuite d''eau'),
('P2', 'Installation prise', '60€', 'Prestation de electricité: installation prise'),
('P3', 'Création ouverture', '450€', 'Prestation de maçonnerie: création ouverture'),
('P4', 'Pose fenêtre', '200€', 'Prestation de menuiserie: pose fenêtre'),
('P5', 'Débouchage canalisation', '120€', 'Prestation de plomberie: débouchage canalisation'),
('P6', 'Remplacement tableau électrique', '300€', 'Prestation de electricité: remplacement tableau électrique'),
('P7', 'Pose carrelage', '50€', 'Prestation de maçonnerie: pose carrelage au m2'),
('P8', 'Installation porte', '180€', 'Prestation de menuiserie: installation porte'),
('P9', 'Remplacement robinet', '80€', 'Prestation de plomberie: remplacement robinet'),
('P10', 'Pose luminaire', '45€', 'Prestation de electricité: pose luminaire'),
('P11', 'Construction muret', '250€', 'Prestation de maçonnerie: construction muret'),
('P12', 'Montage placard', '150€', 'Prestation de menuiserie: montage placard'),
('P13', 'Installation chauffe-eau', '350€', 'Prestation de plomberie: installation chauffe-eau'),
('P14', 'Mise aux normes', '500€', 'Prestation de electricité: mise aux normes tableau'),
('P15', 'Réfection joint', '40€', 'Prestation de maçonnerie: réfection joint pierre'),
('P16', 'Réparation volet roulant', '90€', 'Prestation de menuiserie: réparation volet roulant'),
('P17', 'Réparation chasse d''eau', '70€', 'Prestation de plomberie: réparation chasse d''eau'),
('P18', 'Recherche panne', '90€', 'Prestation de electricité: recherche panne électrique'),
('P19', 'Dallage terrasse', '60€', 'Prestation de maçonnerie: dallage terrasse au m2'),
('P20', 'Pose parquet', '45€', 'Prestation de menuiserie: pose parquet au m2'),
('P21', 'Raccordement lave-linge', '50€', 'Prestation de plomberie: raccordement lave-linge'),
('P22', 'Installation radiateur électrique', '120€', 'Prestation de electricité: installation radiateur'),
('P23', 'Pose enduit', '30€', 'Prestation de maçonnerie: pose enduit façade'),
('P24', 'Création étagère', '80€', 'Prestation de menuiserie: création étagère sur mesure'),
('P25', 'Recherche de fuite', '110€', 'Prestation de plomberie: recherche de fuite non destructive'),
('P26', 'Domotique', '250€', 'Prestation de electricité: installation module domotique'),
('P27', 'Coffrage', '100€', 'Prestation de maçonnerie: réalisation coffrage béton'),
('P28', 'Rabotage porte', '60€', 'Prestation de menuiserie: rabotage porte intérieure'),
('P29', 'Pose de lavabo', '140€', 'Prestation de plomberie: pose de lavabo complet'),
('P30', 'Câblage réseau', '80€', 'Prestation de electricité: câblage prise rj45'),
('P31', 'Démolition cloison', '200€', 'Prestation de maçonnerie: démolition cloison brique'),
('P32', 'Pose plinthes', '20€', 'Prestation de menuiserie: pose plinthes au ml'),
('P33', 'Entretien chaudière', '110€', 'Prestation de plomberie: entretien annuel chaudière'),
('P34', 'Remplacement interrupteur', '30€', 'Prestation de electricité: remplacement interrupteur'),
('P35', 'Ragréage sol', '25€', 'Prestation de maçonnerie: ragréage sol au m2'),
('P36', 'Installation cuisine', '400€', 'Prestation de menuiserie: pose meubles cuisine'),
('P37', 'Remplacement joint', '20€', 'Prestation de plomberie: remplacement joint silicone'),
('P38', 'Pose VMC', '180€', 'Prestation de electricité: installation vmc simple flux'),
('P39', 'Pose briques', '60€', 'Prestation de maçonnerie: pose briques rouges'),
('P40', 'Menuiserie sur mesure', '500€', 'Prestation de menuiserie: fabrication meuble sur mesure');

-- Donnees: fiche_presentation
INSERT INTO `fiche_presentation` (`idfiche_presentation`, `activites_fiche`, `tarifs_principaux_fiche`, `coordonnees_fiche`, `avis_fiche`, `notes_clients_fiche`, `disponibilites_fiche`) VALUES
('FP1', 'Plomberie', '96€/h', 1020301, 'Excellent', '3.5/5', '2025-12-07 23:17:03'),
('FP2', 'Plomberie', '95€/h', 1020302, 'Bon', '4.4/5', '2025-02-11 05:33:13'),
('FP3', 'Plomberie', '97€/h', 1020303, 'Très bon', '4.7/5', '2025-05-03 11:52:01'),
('FP4', 'Plomberie', '86€/h', 1020304, 'Excellent', '4.9/5', '2025-07-19 14:44:10'),
('FP5', 'Electricité', '78€/h', 1020305, 'Bon', '3.8/5', '2025-07-09 16:55:19'),
('FP6', 'Electricité', '53€/h', 1020306, 'Très bon', '3.5/5', '2025-03-08 04:55:31'),
('FP7', 'Maçonnerie', '97€/h', 1020307, 'Moyen', '4.3/5', '2025-02-23 01:22:27'),
('FP8', 'Maçonnerie', '95€/h', 1020308, 'Bon', '4.2/5', '2025-07-30 06:12:13'),
('FP9', 'Maçonnerie', '35€/h', 1020309, 'Excellent', '4.5/5', '2025-07-20 08:19:43'),
('FP10', 'Maçonnerie', '95€/h', 1020310, 'Excellent', '4.6/5', '2025-05-11 15:45:19'),
('FP11', 'Plomberie', '80€/h', 1020311, 'Excellent', '4.2/5', '2025-10-06 03:58:59'),
('FP12', 'Menuiserie', '49€/h', 1020312, 'Très bon', '4.9/5', '2025-10-19 22:15:57'),
('FP13', 'Plomberie', '58€/h', 1020313, 'Très bon', '4.4/5', '2025-09-09 19:52:48'),
('FP14', 'Plomberie', '71€/h', 1020314, 'Très bon', '3.2/5', '2025-02-20 01:53:26'),
('FP15', 'Electricité', '87€/h', 1020315, 'Excellent', '3.1/5', '2025-07-31 18:28:42'),
('FP16', 'Plomberie', '85€/h', 1020316, 'Bon', '3.5/5', '2025-06-25 18:33:37'),
('FP17', 'Plomberie', '70€/h', 1020317, 'Très bon', '4.0/5', '2025-01-13 04:38:36'),
('FP18', 'Plomberie', '82€/h', 1020318, 'Excellent', '3.4/5', '2025-02-13 00:39:19'),
('FP19', 'Maçonnerie', '57€/h', 1020319, 'Moyen', '4.0/5', '2025-12-23 15:06:42'),
('FP20', 'Electricité', '36€/h', 1020320, 'Bon', '3.5/5', '2025-01-04 04:12:26'),
('FP21', 'Electricité', '72€/h', 1020321, 'Bon', '4.1/5', '2025-08-22 09:03:41'),
('FP22', 'Menuiserie', '81€/h', 1020322, 'Moyen', '3.6/5', '2025-11-22 06:31:22'),
('FP23', 'Electricité', '70€/h', 1020323, 'Très bon', '4.1/5', '2025-07-28 04:57:22'),
('FP24', 'Maçonnerie', '97€/h', 1020324, 'Moyen', '4.3/5', '2025-03-28 08:17:29'),
('FP25', 'Plomberie', '70€/h', 1020325, 'Excellent', '3.1/5', '2025-09-18 11:29:05'),
('FP26', 'Menuiserie', '31€/h', 1020326, 'Très bon', '3.3/5', '2025-02-28 23:32:48'),
('FP27', 'Plomberie', '63€/h', 1020327, 'Très bon', '4.2/5', '2025-11-27 07:21:21'),
('FP28', 'Menuiserie', '93€/h', 1020328, 'Bon', '4.3/5', '2025-05-14 12:10:26'),
('FP29', 'Electricité', '35€/h', 1020329, 'Bon', '4.4/5', '2025-04-13 17:10:21'),
('FP30', 'Maçonnerie', '33€/h', 1020330, 'Excellent', '4.6/5', '2025-07-26 22:05:07'),
('FP31', 'Menuiserie', '82€/h', 1020331, 'Moyen', '3.8/5', '2025-02-10 15:22:21'),
('FP32', 'Plomberie', '42€/h', 1020332, 'Moyen', '3.2/5', '2025-02-28 09:55:48'),
('FP33', 'Maçonnerie', '30€/h', 1020333, 'Très bon', '5.0/5', '2025-12-13 05:08:41'),
('FP34', 'Plomberie', '63€/h', 1020334, 'Moyen', '3.5/5', '2025-08-12 11:02:03'),
('FP35', 'Plomberie', '87€/h', 1020335, 'Excellent', '3.1/5', '2025-07-23 17:18:44'),
('FP36', 'Plomberie', '92€/h', 1020336, 'Moyen', '4.3/5', '2025-10-08 14:38:04'),
('FP37', 'Menuiserie', '83€/h', 1020337, 'Excellent', '3.6/5', '2025-08-24 20:10:13'),
('FP38', 'Plomberie', '92€/h', 1020338, 'Moyen', '3.0/5', '2025-04-05 16:55:43'),
('FP39', 'Electricité', '75€/h', 1020339, 'Moyen', '3.1/5', '2025-06-20 08:24:29'),
('FP40', 'Maçonnerie', '57€/h', 1020340, 'Moyen', '3.3/5', '2025-04-12 11:25:46');

-- Donnees: paiement
INSERT INTO `paiement` (`idpaiement`, `type_paiement`) VALUES
(1, 'CB'),
(2, 'Virement'),
(3, 'Espèces'),
(4, 'Paypal');

-- Donnees: artisan
INSERT INTO `artisan` (`idartisan`, `nom_artisan`, `specialite_artisan`, `type_de_travaux`, `disponibilite_artisan`, `code_postal_artisan`, `tarif_artisan`, `telephone_artisan`, `mail_artisan`, `idfiche_presentation`, `idintervention`, `idacheter`) VALUES
('A1', 'Delmas Marchal S.A.', 'Plomberie', 'Installation', 'Disponible', 36992, '56€/h', '0578228052', 'jerome58@hotmail.fr', 'FP1', 'I1', 'B1'),
('A2', 'Lemaire S.A.', 'Electricité', 'Réparation', 'Occupé', 34177, '45€/h', '0155167183', 'clemencefaure@tele2.fr', 'FP2', 'I2', 'B2'),
('A3', 'Lemaire SARL', 'Maçonnerie', 'Rénovation', 'Disponible', 75363, '50€/h', '06 69 99 61 88', 'leroy@free.fr', 'FP3', 'I3', 'B3'),
('A4', 'Garcia', 'Menuiserie', 'Réparation', 'Occupé', 60408, '74€/h', '01 29 75 19 60', 'leroy@sfr.fr', 'FP4', 'I4', 'B4'),
('A5', 'Leduc Pichon SARL', 'Plomberie', 'Rénovation', 'Disponible', 51531, '59€/h', '01 69 74 31 60', 'thomas@gmail.fr', 'FP5', 'I5', 'B5'),
('A6', 'Jacob S.A.S.', 'Electricité', 'Construction', 'Occupé', 79051, '78€/h', '04 92 58 26 39', 'durand@orange.fr', 'FP6', 'I6', 'B6'),
('A7', 'Mathieu', 'Maçonnerie', 'Entretien', 'Disponible', 75263, '55€/h', '07 18 89 28 23', 'martin@sfr.fr', 'FP7', 'I7', 'B7'),
('A8', 'Allard SA', 'Menuiserie', 'Entretien', 'Occupé', 12065, '53€/h', '04 94 14 77 11', 'leroy@yahoo.fr', 'FP8', 'I8', 'B8'),
('A9', 'Peltier', 'Plomberie', 'Rénovation', 'Disponible', 27844, '67€/h', '05 14 72 78 34', 'robert@orange.fr', 'FP9', 'I9', 'B9'),
('A10', 'Gallet', 'Electricité', 'Réparation', 'Occupé', 39232, '76€/h', '02 24 73 97 51', 'martin@sfr.fr', 'FP10', 'I10', 'B10'),
('A11', 'Maury', 'Maçonnerie', 'Réparation', 'Disponible', 12601, '47€/h', '02 71 62 37 92', 'bernard@yahoo.fr', 'FP11', 'I11', 'B11'),
('A12', 'Pelletier', 'Menuiserie', 'Rénovation', 'Occupé', 38150, '48€/h', '06 48 73 81 88', 'dubois@orange.fr', 'FP12', 'I12', 'B12'),
('A13', 'Regnier Benoit S.A.R.L.', 'Plomberie', 'Construction', 'Disponible', 44391, '51€/h', '09 82 81 38 34', 'thomas@orange.fr', 'FP13', 'I13', 'B13'),
('A14', 'Leblanc SARL', 'Electricité', 'Entretien', 'Occupé', 54472, '62€/h', '01 61 18 84 29', 'bernard@gmail.fr', 'FP14', 'I14', 'B14'),
('A15', 'Lévêque', 'Maçonnerie', 'Construction', 'Disponible', 43849, '49€/h', '05 60 89 10 99', 'thomas@gmail.fr', 'FP15', 'I15', 'B15'),
('A16', 'Pascal SA', 'Menuiserie', 'Rénovation', 'Occupé', 30642, '70€/h', '02 93 84 79 16', 'richard@sfr.fr', 'FP16', 'I16', 'B16'),
('A17', 'Raynaud S.A.R.L.', 'Plomberie', 'Construction', 'Disponible', 28361, '42€/h', '04 32 54 60 86', 'durand@sfr.fr', 'FP17', 'I17', 'B17'),
('A18', 'Duval Fontaine et Fils', 'Electricité', 'Rénovation', 'Occupé', 23924, '77€/h', '02 91 14 77 83', 'richard@free.fr', 'FP18', 'I18', 'B18'),
('A19', 'Ferrand', 'Maçonnerie', 'Construction', 'Disponible', 54822, '50€/h', '01 33 34 80 29', 'dubois@sfr.fr', 'FP19', 'I19', 'B19'),
('A20', 'Collin', 'Menuiserie', 'Réparation', 'Occupé', 27265, '55€/h', '07 67 76 80 41', 'durand@orange.fr', 'FP20', 'I20', 'B20'),
('A21', 'Ferreira', 'Plomberie', 'Construction', 'Disponible', 23634, '64€/h', '03 75 93 16 35', 'petit@yahoo.fr', 'FP21', 'I21', 'B21'),
('A22', 'Gaillard', 'Electricité', 'Réparation', 'Occupé', 15089, '60€/h', '02 65 90 66 36', 'durand@yahoo.fr', 'FP22', 'I22', 'B22'),
('A23', 'Léger Hernandez S.A.S.', 'Maçonnerie', 'Rénovation', 'Disponible', 91905, '50€/h', '03 27 76 86 94', 'dupont@sfr.fr', 'FP23', 'I23', 'B23'),
('A24', 'Parent', 'Menuiserie', 'Réparation', 'Occupé', 81963, '49€/h', '05 82 63 80 87', 'leroy@yahoo.fr', 'FP24', 'I24', 'B24'),
('A25', 'Besnard', 'Plomberie', 'Rénovation', 'Disponible', 55665, '53€/h', '01 22 90 24 63', 'dubois@free.fr', 'FP25', 'I25', 'B25'),
('A26', 'Lefèvre Laporte S.A.', 'Electricité', 'Entretien', 'Occupé', 81772, '72€/h', '06 68 86 99 14', 'thomas@free.fr', 'FP26', 'I26', 'B26'),
('A27', 'Munoz', 'Maçonnerie', 'Entretien', 'Disponible', 24484, '47€/h', '08 70 74 24 91', 'durand@sfr.fr', 'FP27', 'I27', 'B27'),
('A28', 'Guillaume et Fils', 'Menuiserie', 'Rénovation', 'Occupé', 21744, '49€/h', '04 79 57 94 83', 'richard@orange.fr', 'FP28', 'I28', 'B28'),
('A29', 'Boulanger S.A.', 'Plomberie', 'Réparation', 'Disponible', 20540, '57€/h', '04 12 34 20 76', 'dubois@yahoo.fr', 'FP29', 'I29', 'B29'),
('A30', 'Perez', 'Electricité', 'Construction', 'Occupé', 61859, '59€/h', '07 48 21 13 22', 'martin@orange.fr', 'FP30', 'I30', 'B30'),
('A31', 'Artisan Leroy S.A.', 'Maçonnerie', 'Rénovation', 'Disponible', 76244, '94€/h', '08 17 89 49 12', 'dupont@orange.fr', 'FP31', 'I31', 'B31'),
('A32', 'Artisan Leroy', 'Menuiserie', 'Réparation', 'Occupé', 70895, '53€/h', '06 65 81 71 83', 'durand@yahoo.fr', 'FP32', 'I32', 'B32'),
('A33', 'Artisan Thomas SARL', 'Plomberie', 'Entretien', 'Disponible', 64676, '49€/h', '04 48 19 35 35', 'thomas@gmail.fr', 'FP33', 'I33', 'B33'),
('A34', 'Artisan Durand SARL', 'Electricité', 'Construction', 'Occupé', 27140, '51€/h', '05 90 93 37 94', 'richard@free.fr', 'FP34', 'I34', 'B34'),
('A35', 'Artisan Martin S.A.', 'Maçonnerie', 'Entretien', 'Disponible', 76292, '97€/h', '08 65 75 50 78', 'dupont@yahoo.fr', 'FP35', 'I35', 'B35'),
('A36', 'Artisan Leroy', 'Menuiserie', 'Réparation', 'Occupé', 80117, '91€/h', '01 56 64 23 61', 'richard@gmail.fr', 'FP36', 'I36', 'B36'),
('A37', 'Artisan Robert EURL', 'Plomberie', 'Rénovation', 'Disponible', 15133, '62€/h', '02 39 69 86 96', 'bernard@sfr.fr', 'FP37', 'I37', 'B37'),
('A38', 'Artisan Martin EURL', 'Electricité', 'Réparation', 'Occupé', 68943, '90€/h', '06 20 30 75 66', 'richard@orange.fr', 'FP38', 'I38', 'B38'),
('A39', 'Artisan Bernard EURL', 'Maçonnerie', 'Rénovation', 'Disponible', 15060, '41€/h', '01 55 37 11 24', 'dupont@sfr.fr', 'FP39', 'I39', 'B39'),
('A40', 'Artisan Dubois EURL', 'Menuiserie', 'Réparation', 'Occupé', 27743, '52€/h', '03 93 20 36 74', 'thomas@free.fr', 'FP40', 'I40', 'B40');

-- Donnees: artisan_has_types_prestation
INSERT INTO `artisan_has_types_prestation` (`artisan_idartisan`, `artisan_fiche_presentation_idfiche_presentation`, `types_prestation_idtypes_prestation`) VALUES
('A1', 'AFP1', 'P1'),
('A2', 'AFP2', 'P2'),
('A3', 'AFP3', 'P3'),
('A4', 'AFP4', 'P4'),
('A5', 'AFP5', 'P5'),
('A6', 'AFP6', 'P6'),
('A7', 'AFP7', 'P7'),
('A8', 'AFP8', 'P8'),
('A9', 'AFP9', 'P9'),
('A10', 'AFP10', 'P10'),
('A11', 'AFP11', 'P11'),
('A12', 'AFP12', 'P12'),
('A13', 'AFP13', 'P13'),
('A14', 'AFP14', 'P14'),
('A15', 'AFP15', 'P15'),
('A16', 'AFP16', 'P16'),
('A17', 'AFP17', 'P17'),
('A18', 'AFP18', 'P18'),
('A19', 'AFP19', 'P19'),
('A20', 'AFP20', 'P20'),
('A21', 'AFP21', 'P21'),
('A22', 'AFP22', 'P22'),
('A23', 'AFP23', 'P23'),
('A24', 'AFP24', 'P24'),
('A25', 'AFP25', 'P25'),
('A26', 'AFP26', 'P26'),
('A27', 'AFP27', 'P27'),
('A28', 'AFP28', 'P28'),
('A29', 'AFP29', 'P29'),
('A30', 'AFP30', 'P30'),
('A31', 'AFP31', 'P31'),
('A32', 'AFP32', 'P32'),
('A33', 'AFP33', 'P33'),
('A34', 'AFP34', 'P34'),
('A35', 'AFP35', 'P35'),
('A36', 'AFP36', 'P36'),
('A37', 'AFP37', 'P37'),
('A38', 'AFP38', 'P38'),
('A39', 'AFP39', 'P39'),
('A40', 'AFP40', 'P40');

-- Donnees: fournisseur_has_artisan
INSERT INTO `fournisseur_has_artisan` (`fournisseur_idfournisseur`, `artisan_idartisan`, `artisan_fiche_presentation_idfiche_presentation`) VALUES
('F1', 'A1', 'AFP1'),
('F2', 'A2', 'AFP2'),
('F3', 'A3', 'AFP3'),
('F4', 'A4', 'AFP4'),
('F5', 'A5', 'AFP5'),
('F6', 'A6', 'AFP6'),
('F7', 'A7', 'AFP7'),
('F8', 'A8', 'AFP8'),
('F9', 'A9', 'AFP9'),
('F10', 'A10', 'AFP10'),
('F11', 'A11', 'AFP11'),
('F12', 'A12', 'AFP12'),
('F13', 'A13', 'AFP13'),
('F14', 'A14', 'AFP14'),
('F15', 'A15', 'AFP15'),
('F16', 'A16', 'AFP16'),
('F17', 'A17', 'AFP17'),
('F18', 'A18', 'AFP18'),
('F19', 'A19', 'AFP19'),
('F20', 'A20', 'AFP20'),
('F21', 'A21', 'AFP21'),
('F22', 'A22', 'AFP22'),
('F23', 'A23', 'AFP23'),
('F24', 'A24', 'AFP24'),
('F25', 'A25', 'AFP25'),
('F26', 'A26', 'AFP26'),
('F27', 'A27', 'AFP27'),
('F28', 'A28', 'AFP28'),
('F29', 'A29', 'AFP29'),
('F30', 'A30', 'AFP30'),
('F31', 'A31', 'AFP31'),
('F32', 'A32', 'AFP32'),
('F33', 'A33', 'AFP33'),
('F34', 'A34', 'AFP34'),
('F35', 'A35', 'AFP35'),
('F36', 'A36', 'AFP36'),
('F37', 'A37', 'AFP37'),
('F38', 'A38', 'AFP38'),
('F39', 'A39', 'AFP39'),
('F40', 'A40', 'AFP40');

-- Donnees: partenariat
INSERT INTO `partenariat` (`fournisseur_idfournisseur`, `artisan_idartisan`, `artisan_fiche_presentation_idfiche_presentation`, `reduction_idreduction`) VALUES
('F1', 'A1', 'AFP1', 'R1'),
('F2', 'A2', 'AFP2', 'R2'),
('F3', 'A3', 'AFP3', 'R3'),
('F4', 'A4', 'AFP4', 'R4'),
('F5', 'A5', 'AFP5', 'R5'),
('F6', 'A6', 'AFP6', 'R6'),
('F7', 'A7', 'AFP7', 'R7'),
('F8', 'A8', 'AFP8', 'R8'),
('F9', 'A9', 'AFP9', 'R9'),
('F10', 'A10', 'AFP10', 'R10'),
('F11', 'A11', 'AFP11', 'R11'),
('F12', 'A12', 'AFP12', 'R12'),
('F13', 'A13', 'AFP13', 'R13'),
('F14', 'A14', 'AFP14', 'R14'),
('F15', 'A15', 'AFP15', 'R15'),
('F16', 'A16', 'AFP16', 'R16'),
('F17', 'A17', 'AFP17', 'R17'),
('F18', 'A18', 'AFP18', 'R18'),
('F19', 'A19', 'AFP19', 'R19'),
('F20', 'A20', 'AFP20', 'R20'),
('F21', 'A21', 'AFP21', 'R21'),
('F22', 'A22', 'AFP22', 'R22'),
('F23', 'A23', 'AFP23', 'R23'),
('F24', 'A24', 'AFP24', 'R24'),
('F25', 'A25', 'AFP25', 'R25'),
('F26', 'A26', 'AFP26', 'R26'),
('F27', 'A27', 'AFP27', 'R27'),
('F28', 'A28', 'AFP28', 'R28'),
('F29', 'A29', 'AFP29', 'R29'),
('F30', 'A30', 'AFP30', 'R30'),
('F31', 'A31', 'AFP31', 'R31'),
('F32', 'A32', 'AFP32', 'R32'),
('F33', 'A33', 'AFP33', 'R33'),
('F34', 'A34', 'AFP34', 'R34'),
('F35', 'A35', 'AFP35', 'R35'),
('F36', 'A36', 'AFP36', 'R36'),
('F37', 'A37', 'AFP37', 'R37'),
('F38', 'A38', 'AFP38', 'R38'),
('F39', 'A39', 'AFP39', 'R39'),
('F40', 'A40', 'AFP40', 'R40');

-- Donnees: delai
INSERT INTO `delai` (`iddelai`, `artisan_idartisan`, `artisan_fiche_presentation_idfiche_presentation`, `horaire_prevu`, `horaire_reel`) VALUES
('D1', 'A1', 'FP1', '4h', '4h'),
('D2', 'A2', 'FP2', '2h', '3h'),
('D3', 'A3', 'FP3', '8h', '7h'),
('D4', 'A4', 'FP4', '1h', '1h'),
('D5', 'A5', 'FP5', '5h', '6h'),
('D6', 'A6', 'FP6', '3h', '3h'),
('D7', 'A7', 'FP7', '6h', '6h'),
('D8', 'A8', 'FP8', '2h', '2h'),
('D9', 'A9', 'FP9', '4h', '5h'),
('D10', 'A10', 'FP10', '1h', '1h'),
('D11', 'A11', 'FP11', '7h', '8h'),
('D12', 'A12', 'FP12', '3h', '2h'),
('D13', 'A13', 'FP13', '2h', '2h'),
('D14', 'A14', 'FP14', '5h', '5h'),
('D15', 'A15', 'FP15', '4h', '4h'),
('D16', 'A16', 'FP16', '6h', '7h'),
('D17', 'A17', 'FP17', '1h', '1h'),
('D18', 'A18', 'FP18', '2h', '3h'),
('D19', 'A19', 'FP19', '8h', '9h'),
('D20', 'A20', 'FP20', '3h', '3h'),
('D21', 'A21', 'FP21', '2h', '2h'),
('D22', 'A22', 'FP22', '4h', '4h'),
('D23', 'A23', 'FP23', '5h', '4h'),
('D24', 'A24', 'FP24', '1h', '1h'),
('D25', 'A25', 'FP25', '6h', '7h'),
('D26', 'A26', 'FP26', '3h', '3h'),
('D27', 'A27', 'FP27', '2h', '2h'),
('D28', 'A28', 'FP28', '4h', '5h'),
('D29', 'A29', 'FP29', '7h', '7h'),
('D30', 'A30', 'FP30', '5h', '6h'),
('D31', 'A31', 'FP31', '2h', '2h'),
('D32', 'A32', 'FP32', '3h', '3h'),
('D33', 'A33', 'FP33', '8h', '8h'),
('D34', 'A34', 'FP34', '1h', '2h'),
('D35', 'A35', 'FP35', '4h', '4h'),
('D36', 'A36', 'FP36', '6h', '5h'),
('D37', 'A37', 'FP37', '2h', '2h'),
('D38', 'A38', 'FP38', '5h', '6h'),
('D39', 'A39', 'FP39', '3h', '3h'),
('D40', 'A40', 'FP40', '4h', '4h');

-- Donnees: facture
INSERT INTO `facture` (`idfacture`, `idartisan`, `idfiche_presentation`, `idpaiement`) VALUES
('FACT1', 'A1', 'FP1', 1),
('FACT2', 'A2', 'FP2', 2),
('FACT3', 'A3', 'FP3', 1),
('FACT4', 'A4', 'FP4', 1),
('FACT5', 'A5', 'FP5', 2),
('FACT6', 'A6', 'FP6', 3),
('FACT7', 'A7', 'FP7', 1),
('FACT8', 'A8', 'FP8', 3),
('FACT9', 'A9', 'FP9', 1),
('FACT10', 'A10', 'FP10', 4),
('FACT11', 'A11', 'FP11', 2),
('FACT12', 'A12', 'FP12', 2),
('FACT13', 'A13', 'FP13', 4),
('FACT14', 'A14', 'FP14', 3),
('FACT15', 'A15', 'FP15', 1),
('FACT16', 'A16', 'FP16', 4),
('FACT17', 'A17', 'FP17', 4),
('FACT18', 'A18', 'FP18', 1),
('FACT19', 'A19', 'FP19', 4),
('FACT20', 'A20', 'FP20', 2),
('FACT21', 'A21', 'FP21', 4),
('FACT22', 'A22', 'FP22', 1),
('FACT23', 'A23', 'FP23', 4),
('FACT24', 'A24', 'FP24', 3),
('FACT25', 'A25', 'FP25', 2),
('FACT26', 'A26', 'FP26', 2),
('FACT27', 'A27', 'FP27', 2),
('FACT28', 'A28', 'FP28', 1),
('FACT29', 'A29', 'FP29', 3),
('FACT30', 'A30', 'FP30', 4),
('FACT31', 'A31', 'FP31', 3),
('FACT32', 'A32', 'FP32', 1),
('FACT33', 'A33', 'FP33', 1),
('FACT34', 'A34', 'FP34', 1),
('FACT35', 'A35', 'FP35', 2),
('FACT36', 'A36', 'FP36', 2),
('FACT37', 'A37', 'FP37', 3),
('FACT38', 'A38', 'FP38', 1),
('FACT39', 'A39', 'FP39', 3),
('FACT40', 'A40', 'FP40', 2);

-- Donnees: commande
INSERT INTO `commande` (`idcommande`, `reduction_commande`, `qualite_commande`, `date_debut_commmande`, `date_fin_commande`, `statut_commande`, `cout_commande`, `idintervention`, `idfacture`, `date_livraison_prévu`, `date_livraison_reel`) VALUES
('C1', '0', 'Premium', '2025-06-24', '2025-07-07', 'Terminé', '491€', 'INT1', 'FACT1', '2025-08-01', '22/10/2025'),
('C2', '0.2', 'Premium', '2025-07-03', '2025-08-01', 'Annulé', '1851€', 'INT2', 'FACT2', '17/01/2025', '28/05/2025'),
('C3', '0.1', 'Premium', '2025-12-24', '2026-01-16', 'Annulé', '425€', 'INT3', 'FACT3', '2025-04-02', '2025-12-07'),
('C4', '0.05', 'Urgent', '2025-09-17', '2025-09-22', 'Annulé', '947€', 'INT4', 'FACT4', '2025-06-02', '25/02/2025'),
('C5', '0.05', 'Premium', '2025-07-05', '2025-08-04', 'En cours', '1446€', 'INT5', 'FACT5', '20/02/2025', '30/10/2025'),
('C6', '0.05', 'Premium', '2025-04-02', '2025-04-21', 'Annulé', '699€', 'INT6', 'FACT6', '24/02/2025', '27/11/2025'),
('C7', '0.05', 'Urgent', '2025-05-18', '2025-06-09', 'Annulé', '764€', 'INT7', 'FACT7', '2025-10-03', '16/06/2025'),
('C8', '0.1', 'Urgent', '2025-04-19', '2025-04-25', 'En cours', '1257€', 'INT8', 'FACT8', '2025-11-03', '31/07/2025'),
('C9', '0.1', 'Premium', '2025-08-22', '2025-09-15', 'Annulé', '1220€', 'INT9', 'FACT9', '14/03/2025', '2025-04-04'),
('C10', '0', 'Premium', '2025-05-18', '2025-06-11', 'Terminé', '407€', 'INT10', 'FACT10', '13/04/2025', '2025-10-09'),
('C11', '0.1', 'Urgent', '2025-01-12', '2025-01-22', 'En cours', '1466€', 'INT11', 'FACT11', '24/04/2025', '2025-11-05'),
('C12', '0.1', 'Urgent', '2025-03-12', '2025-03-19', 'Annulé', '697€', 'INT12', 'FACT12', '2025-08-05', '21/07/2025'),
('C13', '0.1', 'Standard', '2025-04-21', '2025-05-20', 'Annulé', '1849€', 'INT13', 'FACT13', '2025-10-05', '29/06/2025'),
('C14', '0.1', 'Standard', '2025-06-06', '2025-06-20', 'Annulé', '1429€', 'INT14', 'FACT14', '18/05/2025', '2025-12-06'),
('C15', '0.05', 'Standard', '2025-11-28', '2025-12-22', 'Annulé', '1542€', 'INT15', 'FACT15', '30/05/2025', '2025-01-10'),
('C16', '0.05', 'Premium', '2025-02-08', '2025-03-09', 'Terminé', '863€', 'INT16', 'FACT16', '2025-12-06', '2025-10-07'),
('C17', '0.2', 'Standard', '2025-01-03', '2025-01-17', 'En cours', '900€', 'INT17', 'FACT17', '16/06/2025', '27/11/2025'),
('C18', '0.05', 'Urgent', '2025-09-25', '2025-10-16', 'Annulé', '583€', 'INT18', 'FACT18', '19/06/2025', '29/12/2025'),
('C19', '0.05', 'Urgent', '2025-05-30', '2025-06-05', 'Annulé', '926€', 'INT19', 'FACT19', '27/07/2025', '25/11/2025'),
('C20', '0.05', 'Standard', '2025-03-14', '2025-03-26', 'Terminé', '890€', 'INT20', 'FACT20', '28/07/2025', '14/08/2025'),
('C21', '0', 'Standard', '2025-12-23', '2025-12-28', 'Terminé', '1060€', 'INT21', 'FACT21', '30/07/2025', '28/08/2025'),
('C22', '0.1', 'Standard', '2025-03-25', '2025-03-28', 'Annulé', '1124€', 'INT22', 'FACT22', '2025-08-08', '14/12/2025'),
('C23', '0', 'Premium', '2025-06-14', '2025-06-26', 'Annulé', '1666€', 'INT23', 'FACT23', '2025-10-08', '2025-02-11'),
('C24', '0', 'Standard', '2025-07-07', '2025-07-29', 'Terminé', '542€', 'INT24', 'FACT24', '21/08/2025', '2025-10-12'),
('C25', '0', 'Premium', '2025-07-08', '2025-07-26', 'Annulé', '1302€', 'INT25', 'FACT25', '25/08/2025', '21/11/2025'),
('C26', '0.05', 'Urgent', '2025-05-27', '2025-06-02', 'Annulé', '1221€', 'INT26', 'FACT26', '29/08/2025', '31/12/2025'),
('C27', '0.05', 'Premium', '2025-09-12', '2025-09-30', 'En cours', '1633€', 'INT27', 'FACT27', '2025-05-09', '24/09/2025'),
('C28', '0.1', 'Urgent', '2025-01-25', '2025-02-13', 'Annulé', '1478€', 'INT28', 'FACT28', '28/09/2025', '15/11/2025'),
('C29', '0', 'Urgent', '2025-05-01', '2025-05-27', 'Terminé', '876€', 'INT29', 'FACT29', '17/10/2025', '24/12/2025'),
('C30', '0.05', 'Premium', '2025-08-17', '2025-09-14', 'En cours', '900€', 'INT30', 'FACT30', '22/10/2025', '18/11/2025'),
('C31', '0.05', 'Urgent', '2025-06-28', '2025-07-02', 'Terminé', '660€', 'INT31', 'FACT31', '30/10/2025', '25/11/2025'),
('C32', '0.2', 'Standard', '2025-11-04', '2025-11-18', 'Annulé', '1965€', 'INT32', 'FACT32', '2025-06-11', '2025-02-11'),
('C33', '0', 'Urgent', '2025-08-20', '2025-09-08', 'En cours', '444€', 'INT33', 'FACT33', '14/11/2025', '2025-12-11'),
('C34', '0.2', 'Standard', '2025-11-17', '2025-11-27', 'En cours', '727€', 'INT34', 'FACT34', '2025-01-12', '20/11/2025'),
('C35', '0.1', 'Urgent', '2025-03-04', '2025-03-19', 'Annulé', '833€', 'INT35', 'FACT35', '2025-05-12', '15/12/2025'),
('C36', '0', 'Urgent', '2025-01-20', '2025-02-01', 'En cours', '1650€', 'INT36', 'FACT36', '20/12/2025', '2025-11-12'),
('C37', '0.05', 'Standard', '2025-12-22', '2026-01-17', 'En cours', '201€', 'INT37', 'FACT37', '24/12/2025', '26/12/2025'),
('C38', '0.2', 'Urgent', '2025-05-11', '2025-06-08', 'Terminé', '1793€', 'INT38', 'FACT38', '2025-03-04', '2025-05-04'),
('C39', '0.1', 'Urgent', '2025-08-14', '2025-08-21', 'En cours', '1100€', 'INT39', 'FACT39', '2025-06-04', '2025-08-04'),
('C40', '0.05', 'Premium', '2025-05-24', '2025-06-22', 'Terminé', '307€', 'INT40', 'FACT40', '28/02/2025', '2025-01-03');

-- Donnees: commande_has_artisan
INSERT INTO `commande_has_artisan` (`commande_idcommande`, `artisan_idartisan`, `artisan_fiche_presentation_idfiche_presentation`) VALUES
('C1', 'A1', 'AFP1'),
('C2', 'A2', 'AFP2'),
('C3', 'A3', 'AFP3'),
('C4', 'A4', 'AFP4'),
('C5', 'A5', 'AFP5'),
('C6', 'A6', 'AFP6'),
('C7', 'A7', 'AFP7'),
('C8', 'A8', 'AFP8'),
('C9', 'A9', 'AFP9'),
('C10', 'A10', 'AFP10'),
('C11', 'A11', 'AFP11'),
('C12', 'A12', 'AFP12'),
('C13', 'A13', 'AFP13'),
('C14', 'A14', 'AFP14'),
('C15', 'A15', 'AFP15'),
('C16', 'A16', 'AFP16'),
('C17', 'A17', 'AFP17'),
('C18', 'A18', 'AFP18'),
('C19', 'A19', 'AFP19'),
('C20', 'A20', 'AFP20'),
('C21', 'A21', 'AFP21'),
('C22', 'A22', 'AFP22'),
('C23', 'A23', 'AFP23'),
('C24', 'A24', 'AFP24'),
('C25', 'A25', 'AFP25'),
('C26', 'A26', 'AFP26'),
('C27', 'A27', 'AFP27'),
('C28', 'A28', 'AFP28'),
('C29', 'A29', 'AFP29'),
('C30', 'A30', 'AFP30'),
('C31', 'A31', 'AFP31'),
('C32', 'A32', 'AFP32'),
('C33', 'A33', 'AFP33'),
('C34', 'A34', 'AFP34'),
('C35', 'A35', 'AFP35'),
('C36', 'A36', 'AFP36'),
('C37', 'A37', 'AFP37'),
('C38', 'A38', 'AFP38'),
('C39', 'A39', 'AFP39'),
('C40', 'A40', 'AFP40');

-- Donnees: types_prestation_has_commande
INSERT INTO `types_prestation_has_commande` (`types_prestation_idtypes_prestation`, `commande_idcommande`) VALUES
('P1', 'C1'),
('P2', 'C2'),
('P3', 'C3'),
('P4', 'C4'),
('P5', 'C5'),
('P6', 'C6'),
('P7', 'C7'),
('P8', 'C8'),
('P9', 'C9'),
('P10', 'C10'),
('P11', 'C11'),
('P12', 'C12'),
('P13', 'C13'),
('P14', 'C14'),
('P15', 'C15'),
('P16', 'C16'),
('P17', 'C17'),
('P18', 'C18'),
('P19', 'C19'),
('P20', 'C20'),
('P21', 'C21'),
('P22', 'C22'),
('P23', 'C23'),
('P24', 'C24'),
('P25', 'C25'),
('P26', 'C26'),
('P27', 'C27'),
('P28', 'C28'),
('P29', 'C29'),
('P30', 'C30'),
('P31', 'C31'),
('P32', 'C32'),
('P33', 'C33'),
('P34', 'C34'),
('P35', 'C35'),
('P36', 'C36'),
('P37', 'C37'),
('P38', 'C38'),
('P39', 'C39'),
('P40', 'C40');

-- Donnees: devis
INSERT INTO `devis` (`iddevis`, `type_devis`, `idcommande`) VALUES
('DEV1', 'Standard', 'C1'),
('DEV2', 'Standard', 'C2'),
('DEV3', 'Standard', 'C3'),
('DEV4', 'Standard', 'C4'),
('DEV5', 'Standard', 'C5'),
('DEV6', 'Standard', 'C6'),
('DEV7', 'Standard', 'C7'),
('DEV8', 'Standard', 'C8'),
('DEV9', 'Standard', 'C9'),
('DEV10', 'Standard', 'C10'),
('DEV11', 'Standard', 'C11'),
('DEV12', 'Standard', 'C12'),
('DEV13', 'Standard', 'C13'),
('DEV14', 'Standard', 'C14'),
('DEV15', 'Standard', 'C15'),
('DEV16', 'Standard', 'C16'),
('DEV17', 'Standard', 'C17'),
('DEV18', 'Standard', 'C18'),
('DEV19', 'Standard', 'C19'),
('DEV20', 'Standard', 'C20'),
('DEV21', 'Standard', 'C21'),
('DEV22', 'Standard', 'C22'),
('DEV23', 'Standard', 'C23'),
('DEV24', 'Standard', 'C24'),
('DEV25', 'Standard', 'C25'),
('DEV26', 'Standard', 'C26'),
('DEV27', 'Standard', 'C27'),
('DEV28', 'Standard', 'C28'),
('DEV29', 'Standard', 'C29'),
('DEV30', 'Standard', 'C30'),
('DEV31', 'Standard', 'C31'),
('DEV32', 'Standard', 'C32'),
('DEV33', 'Standard', 'C33'),
('DEV34', 'Standard', 'C34'),
('DEV35', 'Standard', 'C35'),
('DEV36', 'Standard', 'C36'),
('DEV37', 'Standard', 'C37'),
('DEV38', 'Standard', 'C38'),
('DEV39', 'Standard', 'C39'),
('DEV40', 'Standard', 'C40');

-- Donnees: client
INSERT INTO `client` (`idclient`, `nom_client`, `code_postal_client`, `compte_fidelite_client`, `iddevis`, `idartisan`, `idcommande`, `idcompte_fidelite`, `idpaiement`) VALUES
('CL1', 'Nicolas Dubois', 85951, 'Oui', 'DEV1', 'A1', 'C1', 'CF1', 4),
('CL2', 'Jacques Martin', 96208, 'Oui', 'DEV2', 'A2', 'C2', 'CF2', 1),
('CL3', 'Lucas Robert', 33042, 'Oui', 'DEV3', 'A3', 'C3', 'CF3', 4),
('CL4', 'Thomas Dubois', 47909, 'Oui', 'DEV4', 'A4', 'C4', 'CF4', 1),
('CL5', 'Pierre Moreau', 51013, 'Non', 'DEV5', 'A5', 'C5', 'CF5', 2),
('CL6', 'Paul Martin', 74319, 'Non', 'DEV6', 'A6', 'C6', 'CF6', 1),
('CL7', 'Sophie Robert', 79557, 'Oui', 'DEV7', 'A7', 'C7', 'CF7', 3),
('CL8', 'Julie Durand', 45154, 'Non', 'DEV8', 'A8', 'C8', 'CF8', 1),
('CL9', 'Sophie Martin', 24591, 'Oui', 'DEV9', 'A9', 'C9', 'CF9', 1),
('CL10', 'Sophie Martin', 79863, 'Non', 'DEV10', 'A10', 'C10', 'CF10', 4),
('CL11', 'Julie Dubois', 30674, 'Non', 'DEV11', 'A11', 'C11', 'CF11', 4),
('CL12', 'Thomas Moreau', 21649, 'Non', 'DEV12', 'A12', 'C12', 'CF12', 4),
('CL13', 'Julie Martin', 10856, 'Non', 'DEV13', 'A13', 'C13', 'CF13', 1),
('CL14', 'Pierre Richard', 10903, 'Oui', 'DEV14', 'A14', 'C14', 'CF14', 4),
('CL15', 'Jean Dubois', 52960, 'Non', 'DEV15', 'A15', 'C15', 'CF15', 1),
('CL16', 'Jacques Dubois', 66852, 'Non', 'DEV16', 'A16', 'C16', 'CF16', 4),
('CL17', 'Jacques Robert', 28421, 'Oui', 'DEV17', 'A17', 'C17', 'CF17', 4),
('CL18', 'Thomas Moreau', 94988, 'Oui', 'DEV18', 'A18', 'C18', 'CF18', 1),
('CL19', 'Lucas Martin', 26140, 'Non', 'DEV19', 'A19', 'C19', 'CF19', 1),
('CL20', 'Julie Durand', 51781, 'Oui', 'DEV20', 'A20', 'C20', 'CF20', 4),
('CL21', 'Nicolas Martin', 30168, 'Oui', 'DEV21', 'A21', 'C21', 'CF21', 2),
('CL22', 'Nicolas Durand', 70117, 'Non', 'DEV22', 'A22', 'C22', 'CF22', 3),
('CL23', 'Nicolas Richard', 59727, 'Non', 'DEV23', 'A23', 'C23', 'CF23', 4),
('CL24', 'Lucas Dubois', 57828, 'Oui', 'DEV24', 'A24', 'C24', 'CF24', 2),
('CL25', 'Jacques Leroy', 47305, 'Oui', 'DEV25', 'A25', 'C25', 'CF25', 1),
('CL26', 'Pierre Martin', 63760, 'Oui', 'DEV26', 'A26', 'C26', 'CF26', 1),
('CL27', 'Paul Robert', 48228, 'Oui', 'DEV27', 'A27', 'C27', 'CF27', 2),
('CL28', 'Thomas Petit', 63181, 'Non', 'DEV28', 'A28', 'C28', 'CF28', 2),
('CL29', 'Marie Bernard', 72984, 'Oui', 'DEV29', 'A29', 'C29', 'CF29', 4),
('CL30', 'Lucas Dubois', 85836, 'Non', 'DEV30', 'A30', 'C30', 'CF30', 2),
('CL31', 'Paul Durand', 13853, 'Non', 'DEV31', 'A31', 'C31', 'CF31', 4),
('CL32', 'Sophie Bernard', 84522, 'Oui', 'DEV32', 'A32', 'C32', 'CF32', 4),
('CL33', 'Marie Dubois', 27773, 'Non', 'DEV33', 'A33', 'C33', 'CF33', 3),
('CL34', 'Lucas Richard', 48160, 'Non', 'DEV34', 'A34', 'C34', 'CF34', 3),
('CL35', 'Paul Dubois', 21444, 'Non', 'DEV35', 'A35', 'C35', 'CF35', 3),
('CL36', 'Julie Robert', 45736, 'Non', 'DEV36', 'A36', 'C36', 'CF36', 4),
('CL37', 'Nicolas Leroy', 85123, 'Non', 'DEV37', 'A37', 'C37', 'CF37', 2),
('CL38', 'Lucas Thomas', 30133, 'Non', 'DEV38', 'A38', 'C38', 'CF38', 3),
('CL39', 'Lucas Leroy', 16490, 'Oui', 'DEV39', 'A39', 'C39', 'CF39', 4),
('CL40', 'Thomas Thomas', 20970, 'Oui', 'DEV40', 'A40', 'C40', 'CF40', 2);
