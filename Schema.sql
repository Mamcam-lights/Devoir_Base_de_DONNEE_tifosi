-- Création de la base. 
CREATE DATABASE IF NOT EXISTS tifosi
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- Création de l'utilisateur pour l'administration de la base.
CREATE USER IF NOT EXISTS 'tifosi'@'localhost'
IDENTIFIED BY 'Devoirbase';
-- Droit limité à la seule base tifosi.
GRANT ALL PRIVILEGES ON tifosi.* to 'tifosi'@'localhost';
FLUSH PRIVILEGES;

USE tifosi;

-- Nettoiyage: permet de rejouer le script sans erreur.
DROP TABLE IF EXISTS achete;
DROP TABLE IF EXISTS contient;
DROP TABLE IF EXISTS comprend;
DROP TABLE IF EXISTS menu;
DROP TABLE IF EXISTS boisson;
DROP TABLE IF EXISTS focaccia;
DROP TABLE IF EXISTS client;
DROP TABLE IF EXISTS ingredient;
DROP TABLE IF EXISTS marque;

-- Création des Tables indépendantes
-- Marques des boissons
CREATE TABLE marque (
    id_marque INT NOT NULL AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_marque),
    CONSTRAINT up_marque_nom UNIQUE (nom)
) ENGINE=InnoDB;

-- Ingrédient utilisés dans les focaccias
CREATE TABLE ingredient (
    id_ingredient INT NOT NULL AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_ingredient),
    CONSTRAINT up_ingredient_nom UNIQUE (nom)
) ENGINE=InnoDB;

-- Focaccias proposées à la carte
CREATE TABLE focaccia (
    id_focaccia INT NOT NULL AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    prix DECIMAL(5,2) NOT NULL,
    PRIMARY KEY(id_focaccia),
    CONSTRAINT up_focaccia_nom UNIQUE (nom),
    CONSTRAINT ck_focaccia_prix CHECK (prix > 0)
) ENGINE=InnoDB;

-- Clients du restaurant
CREATE TABLE client (
    id_client INT NOT NULL AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL,
    code_postal CHAR(5) NOT NULL,
    PRIMARY KEY (id_client),
    CONSTRAINT up_client_email UNIQUE (email)
) ENGINE=InnoDB;

-- Création des tables dépendantes

-- Boissons : chaque boisson appartient à exactement une marque(cardinalité 1,1)
CREATE TABLE boisson (
    id_boisson INT NOT NULL AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    id_marque INT NOT NULL,
    PRIMARY KEY (id_boisson),
    CONSTRAINT up_boisson_nom UNIQUE (nom),
    CONSTRAINT fk_boisson_marque
    FOREIGN KEY (id_marque) REFERENCES marque (id_marque)
    ON UPDATE CASCADE
    ON DELETE RESTRICT     -- impossible de supprimer une marque utilisée
) ENGINE=InnoDB;

-- Menus: chaque menu est constitué d'une focaccia ( cardinalité 1,1)
CREATE TABLE menu (
    id_menu INT NOT NULL AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    prix DECIMAL(5,2) NOT NULL,
    id_focaccia INT NOT NULL,
    PRIMARY KEY (id_menu),
    CONSTRAINT up_menu_nom UNIQUE (nom),
    CONSTRAINT ck_menu_prix CHECK (prix > 0),
    CONSTRAINT fk_menu_focaccia
    FOREIGN KEY (id_focaccia) REFERENCES focaccia (id_focaccia)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Tables de liaison ( la clé primaire composée empêche les doublons)

-- Relation "comprend" quels ingrédients dans quelle focaccia et en quelle quantité
CREATE TABLE comprend (
    id_focaccia INT NOT NULL,
    id_ingredient INT NOT NULL,
    quantite INT NOT NULL,
    PRIMARY KEY (id_focaccia, id_ingredient),
    CONSTRAINT ck_comprend_quantite CHECK (quantite > 0),
    CONSTRAINT fk_comprend_focaccia
    FOREIGN KEY (id_ingredient) REFERENCES ingredient (id_ingredient)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Relation "contient" quelles boissions sont proposées dans quel menu
CREATE TABLE contient (
    id_menu INT NOT NULL,
    id_boisson INT NOT NULL,
    PRIMARY KEY (id_menu, id_boisson),
    CONSTRAINT fk_contient_menu
    FOREIGN KEY (id_menu) REFERENCES menu (id_menu)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
    CONSTRAINT fk_contient_boisson
    FOREIGN KEY (id_boisson) REFERENCES boisson (id_boisson)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Relation "achete" historique des achats de menu par les clients
-- la date fait partie de la clé: un client peut racheter le même menu un autre jour
CREATE TABLE achete (
    id_client INT NOT NULL,
    id_menu INT NOT NULL,
    date_achat DATE NOT NULL,
    PRIMARY KEY (id_client, id_menu, date_achat),
    CONSTRAINT fk_achete_client
    FOREIGN KEY (id_client) REFERENCES client (id_client)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
    CONSTRAINT fk_achete_menu
    FOREIGN KEY (id_menu) REFERENCES menu (id_menu)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE=InnoDB;