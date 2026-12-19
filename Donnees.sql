-- Insérer les données de test issues des fichiers Excel

Use tifosi;
-- Nettoyage: permet de rejouer le script sans erreur
-- On vide les tables qui dépendent des autres
DELETE FROM achete;
DELETE FROM contient;
DELETE FROM comprend;
DELETE FROM menu;
DELETE FROM boisson;
DELETE FROM focaccia;
DELETE FROM ingredient;
DELETE FROM marque;
DELETE FROM client;

-- Marques (marque.xlsx)

INSERT INTO marque (id_marque, nom) VALUES
(1, 'Coca-cola'),
(2, 'Cristalline'),
(3, 'Monster'),
(4, 'Pepsico');

-- Ingrédient (ingredient.xlsx)

INSERT INTO ingredient (id_ingredient, nom) VALUES
(1, 'Ail'),
(2, 'Ananas'),
(3, 'Artichaut'),
(4, 'Bacon'),
(5, 'Base Tomate'),
(6, 'Base crème'),
(7, 'Champignon'),
(8, 'Chevre'),
(9, 'Cresson'),
(10, 'Emmental'),
(11, 'Gorgonzola'),
(12, 'Jambon cuit'),
(13, 'Jambon fumé'),
(14, 'Oeuf'),
(15, 'Oignon'),
(16, 'Olive noire'),
(17, 'Olive verte'),
(18, 'Parmesan'),
(19, 'Piment'),
(20, 'Poivre'),
(21, 'Pomme de terre'),
(22, 'Raclette'),
(23, 'Salami'),
(24, 'Tomate cerise'),
(25, 'Mozarella');

-- Boissons (boisson.xlsx)
-- La colonne "marque" du fichier est remplacée par la clé étrangère
-- id_marque: 1= Coca-cola, 2= Cristalline, 3= Monster, 4= Pepsico

INSERT INTO boisson (id_boisson, nom, id_marque) VALUES
(1, 'Coca-cola zéro', 1),
(2, 'Coca-cola original', 1),
(3, 'Fanta citron', 1),
(4, 'Fanta orange', 1),
(5, 'Capri-sun', 1),
(6, 'Pepsi', 4),
(7, 'Pepsi Max Zéro', 4),
(8, 'Lipton zéro citron', 4),
(9, 'Lipton Peach', 4),
(10, 'Monster energy ultra gold', 3),
(11, 'Monster energy ultra blue', 3),
(12, 'Eau de source', 2);

-- Focaccia(focaccia.xlsx)

INSERT INTO focaccia (id_focaccia, nom, prix) VALUES
(1,	'Mozaccia',	9.80),
(2,	'Gorgonzollaccia', 10.80),
(3,	'Raclaccia', 8.90),
(4,	'Emmentalaccia', 9.80),
(5,	'Tradizione', 8.90),
(6,	'Hawaienne', 11.20),
(7,	'Américaine', 10.80),
(8,	'Paysanne',	12.80);

-- Composition des focaccia ( colone "ingrédients" de focaccia.xlsx)
-- Format: (id_focaccia, id_ingredient, quantité en gramme)
-- la quantité est celle de chaque ingrédient. Exceptions: Trandizione( champignon 80, olive noire 10,
-- olive verte 10) et Americaine(pomme de terre 40).
-- Repère des ingrédients et quatités :1 Ail : 2, 2 Ananas : 40, 3 Artichaut : 20, 4 Bacon : 80, 5 Base Tomate : 200, 6 Base crème : 200,
-- 7 Champignon : 40, 8 Chevre : 50, 9 Cresson : 20, 10 Emmental : 50, 11 Gorgonzola : 50, 12 Jambon cuit : 80, 13 Jambon fumé : 80, 
-- 14 Œuf : 50, 15 Oignon : 20, 16 Olive noire : 20, 17 Olive verte : 20, 18 Parmesan : 50, 19 Piment : 2, 20 Poivre : 1, 21 Pomme de terre : 80
-- 22 Raclette : 50, 23 Salami : 80, 24 Tomate cerise : 40, 25 Mozarella : 50

INSERT INTO comprend (id_focaccia, id_ingredient, quantite) VALUES

-- Mozaccia

(1, 5, 200), (1, 25, 50), (1, 9, 20), (1, 13, 80), (1, 1, 2),
(1, 3, 20), (1, 7, 40), (1, 18, 50), (1, 20, 1), (1, 16, 20),

-- Gorgonzollaccia

(2, 5, 200), (2, 11, 50), (2, 9, 20), (2, 1, 2),
(2, 7, 40), (2, 18, 50), (2, 20, 1), (2, 16, 20),

-- Raclaccia

(3, 5, 200), (3, 22, 50), (3, 9, 20), (3, 1, 2),
(3, 7, 40), (3, 18, 50), (3, 20, 1),

-- Emmentalaccia

(4, 6, 200), (4, 10, 50), (4, 9, 20), (4, 7, 40),
(4, 18, 50), (4, 20, 1), (4, 15, 20),

-- Tradizione (champignon 80g, olives noire et verte 10g)

(5, 5, 200), (5, 25, 50), (5, 9, 20), (5, 12, 80), (5, 7, 80),
(5, 18, 50), (5, 20, 1), (5, 16, 10), (5, 17, 10),

-- Hawaienne

(6, 5, 200), (6, 25, 50), (6, 9, 20), (6, 4, 80), (6, 2, 40),
(6, 19, 2), (6, 18, 50),(6, 20, 1), (6, 16, 20),

-- Amériaine (pomme de terre 40g)

(7, 5, 200), (7, 25, 50), (7, 9, 20), (7, 4, 80),
(7, 21, 40), (7, 18, 50), (7, 20, 1), (7, 16, 20),

-- Paysanne
(8, 6, 200), (8, 8, 50), (8, 9, 20), (8, 21, 80), (8, 13, 80), (8, 1, 2),
(8, 3, 20), (8, 7, 40), (8, 18, 50), (8, 20, 1), (8, 16, 20), (8, 14, 50);

