-- Fichier requetes

USE tifosi;

-- Requête1: Afficher la liste des noms des focaccias par ordre alphabétique croissant

SELECT nom 
FROM focaccia
ORDER BY nom ASC;

-- Resultat attendu: Américaine, Emmentalaccia, Gorgonzollaccia, Hawaienne, Mozaccia, Paysanne, Raclaccia, Tradizione
-- resultat obtenu: 8 lignes dans le même ordre que le resutat attendu
-- Commentaire sur les ecarts: Aucun

-- Requête2: Afficher le nombre total d'ingrédients

SELECT COUNT(*) AS nombre_ingredients
FROM ingredient;

-- Resultat attendu: 25
-- Rsultat obtenu: 25
-- Commentaire sur les ecarts: Aucun

-- Requête3: Afficher le prix moyen des focaccias

SELECT ROUND(AVG(prix), 2) AS prix_moyen
FROM focaccia;

-- Resultat attendu: 10,375 arrondi à 10,38 (Somme des prix = 83,00 pour 8 focaccias)
-- Resultat Obtenu: 10,38
-- Ecarts: Aucun

-- Requête4: Afficher la liste des boissons avec leur marque,triée par nom de boisson

SELECT b.nom AS boisson,
m.nom AS marque
FROM boisson b 
INNER JOIN marque m ON m.id_marque = b.id_marque
ORDER BY b.nom ASC;

-- Resultat attendu 12 lignes: les boissons et les marques correspondant
-- Resultat Obtenu: Même chose que le resultat attendu
-- Ecarts: Aucun

-- Requête5: Afficher la liste des ingrédients pour une Raclaccia

SELECT i.nom AS ingredient,
c.quantite AS quantite_grammes
FROM focaccia f 
INNER JOIN comprend c ON c.id_focaccia = f.id_focaccia
INNER JOIN ingredient i ON i.id_ingredient = c.id_ingredient
WHERE f.nom = 'Raclaccia'
ORDER BY i.nom ASC;

-- Resultat attendu: Ail 2, Base tomate 200, Champignon 40, Cresson 20,
-- Parmesan 50, Poivre 1, Raclette 50
-- Resultat obtenu: Même chose
-- Ecarts: Aucun

-- Requête6: Afficher le nom et le nombre d'ingrédients pour chaque focaccia

SELECT f.nom AS focaccia,
COUNT(c.id_ingredient) AS nombre_ingredients
FROM focaccia f 
INNER JOIN comprend c ON c.id_focaccia = f.id_focaccia
GROUP BY f.id_focaccia, f.nom
ORDER BY f.id_focaccia;

-- Resultat attendu: Mozccia 10, Gorgonzollaccia 8, Raclaccia 7, Emmentalaccia 7, Tradizione 9, Hawaienne 9, Américaine 8, Paysanne 12
-- Resultat obtenu: Même chose
-- Ecarts: Aucun

-- Requête 7: Afficher le nom de la focccia qui a le plus d'ingrédients

SELECT f.nom AS focaccia,
COUNT(c.id_ingredient) AS nombre_ingredients
FROM focaccia f 
INNER JOIN comprend c ON c.id_focaccia = f.id_focaccia
GROUP BY f.id_focaccia, f.nom
HAVING COUNT(c.id_ingredient) = ( 
    SELECT MAX(nb)
    FROM (
        SELECT COUNT(*) AS nb
        FROM comprend
        GROUP BY id_focaccia
    ) AS totaux
);

-- Resultat attendu: Paysanne 12
-- Resultat Obtenu:Paysanne 12
-- Ecarts: Aucun

-- Requête8: Afficher la liste des focaccia qui contient l'ail

SELECT f.nom AS focaccia
FROM focaccia f 
INNER JOIN comprend c ON c.id_focaccia = f.id_focaccia
INNER JOIN ingredient i ON i.id_ingredient = c.id_ingredient
WHERE i.nom = 'Ail'
ORDER BY f.nom ASC;

-- Resultat attendu: Gorgonzollaccia, Mozaccia, Paysanne, Raclaccia
-- Resultat Obtenu:Même chose
-- Ecart: Aucun

-- Requête9: Afficher la liste des ingrédients inutilisés

SELECT i.nom AS ingredient_inutilise
FROM ingredient i 
LEFT JOIN comprend c ON c.id_ingredient = i.id_ingredient
WHERE c.id_ingredient IS NULL
ORDER BY i.nom ASC;

-- Resultat attendu: Salami, Tomate cerise
-- Resultat obtenu: même resultat
-- Ecarts: Aucun

-- Requête10: Afficher la liste des focaccias qui n'ont pas de champignons

SELECT f.nom AS focaccia
FROM focaccia f 
WHERE NOT EXISTS (
    SELECT 1
    FROM comprend c 
    INNER JOIN ingredient i ON i.id_ingredient = c.id_ingredient
    WHERE c.id_focaccia = f.id_focaccia
    AND i.nom = 'Champignon'
)
ORDER BY f.nom ASC;

-- Resultat attendu: Américaine, Hawaienne
-- Resultat obtenu: Même resultat
-- Ecarts: Aucun
