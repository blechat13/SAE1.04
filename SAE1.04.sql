CREATE TABLE ASSURANCE(
   Id_Assurance INT,
   Nom_Assurance VARCHAR(20) NOT NULL,
   Exp_Assurance DATE NOT NULL,
   Statut_Assurance VARCHAR(10) NOT NULL,
   PRIMARY KEY(Id_Assurance)
);

CREATE TABLE LIVRAISON(
   Id_Livraison INT,
   Etat_Livraison VARCHAR(20) NOT NULL,
   Frais_Livraison DECIMAL(6,2) NOT NULL,
   PRIMARY KEY(Id_Livraison)
);

CREATE TABLE CLIENT(
   Id_Client INT,
   Nom_Client VARCHAR(20) NOT NULL,
   Prenom_Client VARCHAR(20) NOT NULL,
   NuméroTel BIGINT NOT NULL,
   RIB VARCHAR(34),
   PRIMARY KEY(Id_Client)
);

CREATE TABLE FOURNISSEUR(
   Id_Fourn_Siret INT,
   Anciennete_Fourn VARCHAR(25) NOT NULL,
   Adresse_Fourn VARCHAR(50) NOT NULL,
   PRIMARY KEY(Id_Fourn_Siret)
);

CREATE TABLE ARTICLE(
   Id_Article INT,
   Etat VARCHAR(20) NOT NULL,
   Couleur VARCHAR(15) NOT NULL,
   Stockage SMALLINT NOT NULL,
   Marque VARCHAR(15) NOT NULL,
   Modèle VARCHAR(15) NOT NULL,
   Prix SMALLINT NOT NULL,
   Id_Assurance INT,
   PRIMARY KEY(Id_Article),
   FOREIGN KEY(Id_Assurance) REFERENCES ASSURANCE(Id_Assurance)
);

CREATE TABLE COMMANDE(
   Id_Commande INT,
   Adresse_Commande VARCHAR(40) NOT NULL,
   Id_Client INT NOT NULL,
   Id_Livraison INT NOT NULL,
   PRIMARY KEY(Id_Commande),
   FOREIGN KEY(Id_Client) REFERENCES CLIENT(Id_Client),
   FOREIGN KEY(Id_Livraison) REFERENCES LIVRAISON(Id_Livraison)
);

CREATE TABLE CONTENU(
   Id_Commande INT,
   Id_Article INT,
   PRIMARY KEY(Id_Commande, Id_Article),
   FOREIGN KEY(Id_Commande) REFERENCES COMMANDE(Id_Commande),
   FOREIGN KEY(Id_Article) REFERENCES ARTICLE(Id_Article)
);

CREATE TABLE JEU(
   Id_Jeu INT,
   Nom_Jeu VARCHAR(30) NOT NULL,
   Prix_Jeu DECIMAL(5,2) NOT NULL,
   Plateforme_Jeu VARCHAR(10) NOT NULL,
   Editeur_Jeu VARCHAR(20) NOT NULL,
   Id_Commande INT,
   Id_Fourn_Siret INT NOT NULL,
   PRIMARY KEY(Id_Jeu),
   FOREIGN KEY(Id_Commande) REFERENCES COMMANDE(Id_Commande),
   FOREIGN KEY(Id_Fourn_Siret) REFERENCES FOURNISSEUR(Id_Fourn_Siret)
);

CREATE TABLE AVIS(
   Id_avis INT,
   Avis_Commentaires VARCHAR(1500) NOT NULL,
   Avis_Note DECIMAL(1,1) NOT NULL,
   Avis_Date DATE NOT NULL,
   Id_Jeu INT NOT NULL,
   Id_Article INT NOT NULL,
   PRIMARY KEY(Id_avis),
   FOREIGN KEY(Id_Jeu) REFERENCES JEU(Id_Jeu),
   FOREIGN KEY(Id_Article) REFERENCES ARTICLE(Id_Article)
);


INSERT INTO LIVRAISON (Id_Livraison, Etat_Livraison, Frais_Livraison) VALUES (1, 'livré', 4.99), (2, 'non livré', 9.99), (3, 'livré', 2.99), (4, 'non livré', 14.99), (5, 'livré', 1.99), (6, 'livré', 4.99), (7, 'non livré', 9.99), (8, 'livré', 2.49), (9, 'non livré', 12.99), (10,'livré', 0.00); 


INSERT INTO CLIENT (Id_Client, Nom_Client, Prenom_Client, NuméroTel, RIB) VALUES (1, 'Martin', 'Alex', 601010101, 'FR7612345987650123456789012'), (2, 'Dubois', 'Claire', 602020202, 'FR7612345987650123456789013'), (3, 'Durand', 'Lucas', 603030303, 'FR7612345987650123456789014'), (4, 'Petit', 'Emma', 604040404, 'FR7612345987650123456789015'), (5, 'Moreau', 'Hugo', 605050505, 'FR7612345987650123456789016'), (6, 'Fournier', 'Lena', 606060606, 'FR7612345987650123456789017'), (7, 'Roux', 'Noah', 607070707, 'FR7612345987650123456789018'), (8, 'Vincent', 'Chloe', 608080808, 'FR7612345987650123456789019'), (9, 'Leroy', 'Tom', 609090909, 'FR7612345987650123456789020'), (10,'Garcia', 'Sarah', 611111111, 'FR7612345987650123456789021'); 

INSERT INTO FOURNISSEUR (Id_Fourn_Siret, Anciennete_Fourn, Adresse_Fourn) VALUES (40483304800022, 'Depuis janv. 2015', '12 rue des Jeux, 75010 Paris'), (34513048800132, 'Depuis mars 2018', '5 avenue du Pixel, 69003 Lyon'), (78467169500087, 'Depuis juin 2020', '33 boulevard Gamer, 31000 Toulouse'), (23165498712315, 'Depuis sept. 2012', '8 impasse Console, 13001 Marseille'), (34513048800611, 'Depuis nov. 2010', '45 rue du Retro, 44000 Nantes'), (40483304800103, 'Depuis févr. 2019', '2 rue du Cloud, 35000 Rennes'), (78467169500095, 'Depuis mai 2016', '7 allée du Pad, 59000 Lille'), (34513048800017, 'Depuis avr. 2014', '9 rue des Editeurs, 34000 Montpellier'), (23165498700012, 'Depuis août 2021', '3 quai du eSport, 67000 Strasbourg'), (40483304800079, 'Depuis déc. 2017', '20 rue du Marché, 33000 Bordeaux'); 

INSERT INTO JEU (Id_Jeu, Nom_Jeu, Prix_Jeu, Plateforme_Jeu, Editeur_Jeu, Id_Commande, Id_Fourn_Siret) VALUES (1, 'Minecraft', 24.99, 'PC', 'Mojang', 1, 1001), (2, 'Grand Theft Auto V', 29.99, 'PS5', 'Rockstar', 2, 1002), (3, 'EA Sports FC 25', 69.99, 'PS5', 'EA Sports', 3, 1003), (4, 'Call of Duty: MW III', 74.99, 'Xbox', 'Activision', 4, 1004), (5, 'Mario Kart 8 Deluxe', 59.99, 'Switch','Nintendo', 5, 1005), (6, 'The Legend of Zelda TOTK', 69.99, 'Switch','Nintendo', 6, 1006), (7, 'Hogwarts Legacy', 59.99, 'PS5', 'WB Games', 7, 1007), (8, 'Fortnite (Pack)', 19.99, 'PS5', 'Epic Games', 8, 1008), (9, 'Animal Crossing NH', 59.99, 'Switch','Nintendo', 9, 1009), (10,'FIFA 23', 39.99, 'PS4', 'EA Sports', 10, 1010); 

INSERT INTO AVIS (Id_avis, Avis_Commentaires, Avis_Note, Avis_Date, Id_Jeu, Id_Article) VALUES (1, 'Très bon rapport qualité prix.', 4.5, '2025-01-10', 1, 1), (2, 'Livraison rapide et appareil propre.', 5.0, '2025-01-12', 2, 2), (3, 'Jeu immersif, téléphone correct.', 4.0, '2025-01-15', 3, 3), (4, 'Quelques rayures mais fonctionne bien.', 3.5, '2025-01-18', 4, 4), (5, 'Parfait pour jouer en ligne.', 4.8, '2025-01-20', 5, 5), (6, 'Batterie moyenne, jeu top.', 3.8, '2025-01-22', 6, 6), (7, 'Bundle très satisfaisant.', 4.6, '2025-01-25', 7, 7), (8, 'Image superbe, console silencieuse.', 4.9, '2025-01-27', 8, 8), (9, 'Service client réactif.', 4.2, '2025-01-30', 9, 9), (10,'Un peu cher mais contenu excellent.', 3.9, '2025-02-02', 10, 10); 



INSERT INTO CONTENU (Id_Commande, Id_Article) VALUES (1, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 6), (6, 7), (7, 8), (8, 9), (9, 10); 


INSERT INTO COMMANDE (Id_Commande, Adresse_Commande, Id_Client, Id_Livraison) VALUES (1, '15 rue des Lilas, 75010 Paris', 1, 1), (2, '8 avenue du Port, 69002 Lyon', 2, 2), (3, '3 rue des Fleurs, 31000 Toulouse', 3, 3), (4, '20 boulevard Sud, 13008 Marseille', 4, 4), (5, '5 rue des Arts, 44000 Nantes', 5, 5), (6, '10 rue de la Gare, 35000 Rennes', 6, 1), (7, '2 impasse du Jeu, 59000 Lille', 7, 2), (8, '7 place Centrale, 34000 Montpellier', 8, 3), (9, '12 rue du Marché, 67000 Strasbourg', 9, 4), (10, '18 rue Victor Hugo, 33000 Bordeaux', 10, 1); 

INSERT INTO ARTICLE (Id_Article, Etat, Couleur, Stockage, Marque, Modèle, Prix, Id_Assurance) VALUES (1, 'Très bon état', 'Noir', 64, 'Apple', 'iPhone 12', 430, 1), (2, 'Bon état', 'Blanc', 128, 'Apple', 'iPhone 11', 350, 2), (3, 'Correct', 'Bleu', 64, 'Samsung', 'Galaxy S20', 320, 3), (4, 'Comme neuf', 'Noir', 256, 'Apple', 'iPhone 13', 600, 5), (5, 'Bon état', 'Rouge', 128, 'Xiaomi', 'Mi 11', 300, 6), (6, 'Correct', 'Gris', 32, 'Samsung', 'Galaxy A51', 210, 7), (7, 'Très bon état', 'Noir', 512, 'Apple', 'iPhone 13P', 750, 5), (8, 'Correct', 'Vert', 64, 'Oppo', 'Find X3', 280, 9), (9, 'Bon état', 'Noir', 128, 'Google', 'Pixel 6', 420, 1), (10,'Comme neuf', 'Blanc', 256, 'Apple', 'iPhone 14', 820, 10); 


INSERT INTO ASSURANCE (Id_Assurance, Nom_Assurance, Exp_Assurance, Statut_Assurance) VALUES (1, 'Bris Ecran', '2026-01-15', 'Actif'), (2, 'Casse Vol', '2026-06-30', 'Actif'), (3, 'Extension 2 ans', '2027-03-01', 'Actif'), (4, 'Sans Assurance', '2025-12-12', 'Inactif'), (5, 'Premium Plus', '2027-09-10', 'Actif'), (6, 'Standard', '2026-11-05', 'Actif'), (7, 'Reprise 1 an', '2026-04-20', 'Actif'), (8, 'Pro Entreprise', '2027-02-28', 'Actif'), (9, 'Occasion Basic', '2025-09-01', 'Inactif'), (10,'Etudiant', '2026-10-01', 'Actif'); 