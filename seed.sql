--- Étape 2 — Insérer les données --

--- insert les restaurant ---
INSERT INTO restaurants(nom,pseudo_gerant,cuisine,ouvert)
VALUES
    ('five-palmes','chef-ahmed','marocaine',TRUE),
    ('Dar-daba','chef-yassine','italienne',FALSE),
    ('Asrir','chef-houssam','streetfood',TRUE),
    ('Roftoop','chef-said','healthy',TRUE),
    ('Cuisto','chef-aziz','marocaine',TRUE);

--chow information of table restaurants--
SELECT * FROM restaurants;

--- insert les plats ---

INSERT INTO plats(nom,categorie,prix,temps_preparation,calories,nombre_commandes,date_ajout,restaurant_id)
VALUES
   ('Tajine Poulet','Tajine',65,45,650,120,'2026-01-15',1),
('Tajine Viande','Tajine',85,60,820,95,'2026-02-10',1),
('Couscous Royal','Couscous',90,75,950,150,'2026-03-05',1),
('Couscous Poulet','Couscous',75,60,780,100,'2026-04-12',1),
('Pastilla Poulet','Pastilla',55,40,600,85,'2026-02-20',1),
('Pastilla Fruits de Mer','Pastilla',80,50,720,70,'2026-05-15',1),
('Pizza Margherita','Pizza',55,20,700,200,'2026-01-20',2),
('Pizza 4 Fromages','Pizza',75,25,850,130,'2026-02-18',2),
('Pizza Vegetarienne','Pizza',60,22,620,80,'2026-04-12',2),
('Burger Classic','Burger',45,15,550,180,'2026-03-15',3),
('Burger Cheese','Burger',55,18,680,210,'2026-04-08',3),
('Burger Chicken','Burger',50,17,620,90,'2026-05-11',3),
('Salade Avocat','Salade',40,10,320,75,'2026-01-25',4),
('Salade Cesar','Salade',45,12,420,65,'2026-02-22',4),
('Salade Fruits','Salade',28,8,180,70,'2026-06-14',4),
('Brownie Chocolat','Dessert',25,20,400,160,'2026-03-20',1),
('Cheesecake','Dessert',35,30,480,140,'2026-04-25',2),
('Jus Orange','Boisson',20,5,120,190,'2026-05-19',3),
('Jus Detox','Boisson',30,5,150,110,'2026-07-10',4),
('Milkshake Fraise','Boisson',32,8,250,125,'2026-10-18',4);

--chow information of table plats--
SELECT * FROM plats;
