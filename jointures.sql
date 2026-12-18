
---Afficher les plats avec le nom et le type de cuisine de leur restaurant.--
SELECT plats.nom,restaurants.nom,restaurants.cuisine 
FROM plats 
INNER JOIN restaurants 
ON plats.restaurant_id = restaurants.id;

----Calculer le prix moyen des plats par restaurant avec son nom.----
SELECT restaurants.nom, 
ROUND(AVG(plats.prix),2) AS prix_moyen 
FROM plats 
INNER JOIN restaurants 
ON plats.restaurant_id = restaurants.id 
GROUP BY restaurants.nom;

---Afficher les restaurants sans aucun plat.---
SELECT plats.nom,restaurants.nom 
FROM restaurants 
LEFT JOIN plats 
ON plats.id = restaurants.id 
WHERE IS plats.id IS NULL;

---Compter les plats par type de cuisine.--
SELECT COUNT(plats.id),restaurants.cuisine
FROM plats 
LEFT JOIN restaurants
ON plats.restaurant_id = restaurants.id 
GROUP BY restaurants.cuisine;






