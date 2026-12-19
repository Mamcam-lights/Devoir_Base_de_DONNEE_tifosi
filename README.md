# Tifosi - Base de données MySQL

Base de données du restaurant de street-food italien **Tifosi**:
focaccias, ingrédients, boisson, marques, menus et clients.
Projet réalisé dans le cadre de la formation de développeur web (Centre Europeen de Formation).

## Contenu du dépot

| Fichier | Rôle |

| `Schema.sql` | Création de la base `tifosi`, de l'utilisateur `tifosi` et de toutes
les tables (clés, contraintes d'intégrité, valeurs uniques) |
| `Donees.sql` | Insertion des données de test (marques, ingrédients, boissons, focaccias et leur composition) |
| `Requetes.sql` | Les 10 requêtes de vérification, avec résultat attendu, résultat obtenu et Ecarts |
Il est possible d'ouvrir chaque fichier dans Mysql Workbench et de l'exécuter.

## Modèle de données
- `ingredient`, `marque`, `focaccia`, `client`: tables principales
- `boisson` : rattachée à une marque (`id_marque`, obligatoire)
- `menu` : composé d'une focaccia (`id_focaccia`, obligatoire)
- `comprend` : composition des focaccias (ingrédients et quantités en grammes)
- `contient` : boisson dans un menu
- `achete` : achats de menus par les clients, avec la date