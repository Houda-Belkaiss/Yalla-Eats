
---Explorer la carte--

--Niveau 1 — Lire--

--- Afficher tous les plats--
SELECT * FROM plats;

---Afficher le nom et le prix des plats.--
SELECT nom,prix FROM plats;

-- Afficher les restaurants et leur type de cuisine.--
SELECT nom,cuisine FROM restaurants;

-- Afficher les catégories sans doublons.---

SELECT DISTINCT categorie FROM plats;

--Niveau 2 — Filtrer

--- Afficher les desserts.--
SELECT * FROM plats WHERE categorie = 'Dessert';

---Afficher les plats du restaurant n°2.--
SELECT * FROM plats WHERE restaurant_id = 2;

--Afficher les plats nécessitant plus de 45 minutes--
SELECT * FROM plats WHERE temps_preparation > 45;

--Afficher les plats entre 30 et 80 DH.--
SELECT * FROM plats WHERE prix BETWEEN 30 AND 80;

--Rechercher les plats contenant « poulet » dans leur nom.--
SELECT * FROM plats WHERE nom ILIKE '%poulet%';

--Afficher les Tajines, Couscous et Pastillas en une requête--
SELECT * FROM plats WHERE categorie IN('Tajine','Pastilla','Couscous');

--Afficher les restaurants fermés de type healthy.--
SELECT * FROM restaurants WHERE cuisine ='healthy' AND ouvert ='FALSE';

---Niveau 3 — Trier et limiter--

--Trier les plats du plus récent au plus ancien--
SELECT * FROM plats ORDER BY date_ajout DESC;

--Afficher le Top 5 des plats les plus commandés.--
SELECT * FROM plats ORDER BY nombre_commandes DESC LIMIT 5;

-- Afficher les 3 plats les moins chers.--
SELECT * FROM plats ORDER BY prix ASC LIMIT 3;

--Trier par catégorie.--
SELECT * FROM plats ORDER BY categorie;

--Trier par catégorie.--
SELECT * FROM plats ORDER BY nom;

--Afficher les 10 derniers plats ajoutés--
SELECT * FROM plats ORDER BY date_ajout DESC LIMIT 10;

--Niveau 4 — Calculer--
--Compter le nombre total de plats.--
SELECT COUNT(*) AS nomber_total_plats FROM plats;

-- Calculer le prix moyen avec 2 décimales.--
SELECT ROUND(AVG(prix),2) AS prix_moyen FROM plats;

---Afficher le prix minimum et maximum.--
SELECT MAX(prix) AS prix_max FROM plats;
SELECT MIN(prix) AS prix_min FROM plats;

-- Calculer le nombre total de commandes.--
SELECT SUM(nombre_commandes) AS total_commandes FROM plats;

 --Calculer le temps total de préparation en heures.--
 SELECT ROUND(SUM(temps_preparation) /60.0, 2) AS total_temps_preparation FROM plats;

 --Compter les plats du restaurant n°1--
SELECT COUNT(*) AS plats_of_restaurant_1 FROM plats WHERE restaurant_id = 1;

--Niveau 5 — Regrouper--

-- Compter les plats par catégorie.--
SELECT categorie, COUNT(*) AS number_de_plats FROM plats GROUP BY categorie;

--Calculer les commandes par catégorie, de la plus à la moins commandée--
SELECT categorie, SUM(nombre_commandes) AS nombre_de_commande_par_categorie FROM plats GROUP BY categorie ORDER BY SUM(nombre_commandes) DESC;

--Afficher les catégories contenant au moins 3 plats.--
SELECT categorie, COUNT(*) AS number_de_plats FROM plats GROUP BY categorie HAVING COUNT(*) <= 3;

---Compter les plats par restaurant-- 
SELECT restaurant_id, COUNT(*) AS number_plats_restaurant FROM plats GROUP BY restaurant_id;

--  Afficher les restaurants proposant au moins 5 plats.--
SELECT restaurant_id, COUNT(*) AS number_plats_restaurant FROM plats GROUP BY restaurant_id HAVING COUNT(*) <= 5;
