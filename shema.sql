
--create database --
CREATE DATABASE yllaeats;

--use datbase yallaeats --

\c yallaeats;

--create | typecuisine | marocaine, italienne, streetfood, healthy ou dessert |--
 CREATE TYPE type_cuisine AS ENUM ('marocaine','italienne','streetfood','healthy','dessert');

-- create table restaurants --
CREATE TABLE restaurants(id SERIAL PRIMARY KEY,
                         nom VARCHAR(100) NOT NULL,
                         pseudo_gerant VARCHAR(100) NOT NULL,
                         cuisine type_cuisine,
                         ouvert BOOLEAN DEFAULT TRUE,
                         date_inscription DATE DEFAULT CURRENT_DATE);



-- create table plats --

CREATE TABLE plats(id SERIAL PRIMARY KEY,
                    nom VARCHAR(100) NOT NULL,
                    categorie VARCHAR(40) NOT NULL,
                    prix INT NOT NULL CHECK (prix > 0),
                    temps_preparation INT NOT NULL CHECK (temps_preparation > 0),
                    calories INT,
                    nombre_commandes INT DEFAULT 0 CHECK (nombre_commandes >= 0),
                    date_ajout DATE DEFAULT CURRENT_DATE,
                    restaurant_id INT NOT NULL, CONSTRAINT fk_plats_restaurant FOREIGN KEY (restaurant_id) REFERENCES restaurants(id) ON DELETE CASCADE
);

-- show database structure --
\d plats;
\d restaurants;