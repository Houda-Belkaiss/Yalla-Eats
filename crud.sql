---Manipuler les données (CRUD)--

---INSERT : ajouter un plat à un restaurant.---
INSERT INTO plats(nom,categorie,prix,temps_preparation,calories,nombre_commandes,date_ajout,restaurant_id)
VALUES 
    ('couscous','Couscous',85,60,800,95,'2026-03-10',1);

--- show table of plats --

SELECT * FROM plats;

---UPDATE : augmenter le nombre de commandes d'un plat de 1.--

UPDATE plats
    SET nombre_commandes =  nombre_commandes + 20
    WHERE id = 1;

--- show table of plats --

SELECT * FROM plats;

---DELETE : retirer un plat de la carte.--

DELETE FROM plats WHERE id = 3;

--- show table of plats --

SELECT * FROM plats;