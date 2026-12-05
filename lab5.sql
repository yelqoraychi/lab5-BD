
CREATE DATABASE IF NOT EXISTS bibliotheque2;
USE bibliotheque2;


CREATE TABLE AUTEUR (
    id INT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);


CREATE TABLE OUVRAGE (
    id INT PRIMARY KEY,
    titre VARCHAR(200) NOT NULL,
    disponible BOOLEAN DEFAULT TRUE,
    annee_publication INT
);


CREATE TABLE AUTEUR_OUVRAGE (
    id_auteur INT,
    id_ouvrage INT,
    PRIMARY KEY (id_auteur, id_ouvrage),
    FOREIGN KEY (id_auteur) REFERENCES AUTEUR(id),
    FOREIGN KEY (id_ouvrage) REFERENCES OUVRAGE(id)
);


CREATE TABLE MEMBRE (
    id INT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    date_inscription DATE
);


CREATE TABLE EMPRUNT (
    id INT PRIMARY KEY,
    id_membre INT,
    id_ouvrage INT,
    date_emprunt DATE,
    date_retour DATE,
    FOREIGN KEY (id_membre) REFERENCES MEMBRE(id),
    FOREIGN KEY (id_ouvrage) REFERENCES OUVRAGE(id)
);

INSERT INTO AUTEUR (id, nom) VALUES
(1, 'Victor Hugo'),
(2, 'Albert Camus'),
(3, 'Moliere'),
(4, 'Jules Verne'),
(5, 'Emile Zola'),
(6, 'George Orwell'),
(7, 'J.K. Rowling'),
(8, 'Antoine de Saint-Exupery'),
(9, 'Homer'),
(10, 'Franz Kafka');

INSERT INTO OUVRAGE (id, titre, disponible, annee_publication) VALUES
(1, 'Les Miserables', TRUE, 1862),
(2, 'Notre-Dame de Paris', TRUE, 1831),
(3, 'L Etranger', FALSE, 1942),
(4, 'La Peste', TRUE, 1947),
(5, 'Le Malade imaginaire', TRUE, 1673),
(6, 'L Avare', FALSE, 1668),
(7, 'Vingt mille lieues sous les mers', TRUE, 1870),
(8, 'Le Tour du monde en 80 jours', FALSE, 1872),
(9, 'Germinal', TRUE, 1885),
(10, 'L Assommoir', TRUE, 1877),
(11, '1984', FALSE, 1949),
(12, 'La Ferme des animaux', TRUE, 1945),
(13, 'Harry Potter a l ecole des sorciers', TRUE, 1997),
(14, 'Harry Potter et la chambre des secrets', FALSE, 1998),
(15, 'Le Petit Prince', TRUE, 1943),
(16, 'Vol de nuit', TRUE, 1931),
(17, 'L Iliade', FALSE, -700),
(18, 'L Odyssee', TRUE, -700),
(19, 'La Metamorphose', TRUE, 1915),
(20, 'Le Proces', FALSE, 1925);

INSERT INTO AUTEUR_OUVRAGE (id_auteur, id_ouvrage) VALUES
(1, 1),
(1, 2),
(2, 3),
(2, 4),
(3, 5),
(3, 6),
(4, 7),
(4, 8),
(5, 9),
(5, 10),
(6, 11),
(6, 12),
(7, 13),
(7, 14),
(8, 15),
(8, 16),
(9, 17),
(9, 18),
(10, 19),
(10, 20),
(1, 3),
(2, 11),
(4, 15),
(6, 19),
(7, 20);

INSERT INTO MEMBRE (id, nom, date_inscription) VALUES
(1, 'Youssef', '2025-01-10'),
(2, 'Sara', '2025-02-15'),
(3, 'Amine', '2025-03-20'),
(4, 'Salma', '2025-04-05'),
(5, 'Hamza', '2025-05-12'),
(6, 'Nour', '2025-06-18'),
(7, 'Omar', '2025-07-22'),
(8, 'Imane', '2025-08-09'),
(9, 'Mehdi', '2025-09-14'),
(10, 'Lina', '2025-10-30');

INSERT INTO EMPRUNT
(id, id_membre, id_ouvrage, date_emprunt, date_retour)
VALUES

(1, 1, 1, '2026-01-05', '2026-01-15'),
(2, 1, 3, '2026-02-10', '2026-02-20'),
(3, 1, 5, '2026-03-01', '2026-03-12'),
(4, 1, 7, '2026-04-05', NULL),
(5, 1, 9, '2026-05-10', '2026-05-25'),


(6, 2, 2, '2026-01-08', '2026-01-18'),
(7, 2, 4, '2026-02-12', '2026-02-22'),
(8, 2, 6, '2026-03-15', NULL),
(9, 2, 8, '2026-04-20', '2026-04-30'),
(10, 2, 10, '2026-05-25', '2026-06-05'),


(11, 3, 11, '2026-01-12', '2026-01-22'),
(12, 3, 13, '2026-02-18', NULL),
(13, 3, 15, '2026-03-20', '2026-03-30'),
(14, 3, 17, '2026-04-25', '2026-05-05'),
(15, 3, 19, '2026-06-01', '2026-06-12'),


(16, 4, 1, '2026-01-15', '2026-01-25'),
(17, 4, 4, '2026-02-20', '2026-03-02'),
(18, 4, 7, '2026-03-25', NULL),
(19, 4, 10, '2026-05-01', '2026-05-11'),
(20, 4, 13, '2026-06-10', '2026-06-20'),


(21, 5, 2, '2026-01-20', '2026-01-30'),
(22, 5, 5, '2026-02-25', NULL),
(23, 5, 8, '2026-04-01', '2026-04-11'),
(24, 5, 11, '2026-05-15', '2026-05-25'),
(25, 5, 14, '2026-06-20', '2026-06-30'),


(26, 6, 3, '2026-01-25', '2026-02-04'),
(27, 6, 6, '2026-03-01', '2026-03-11'),
(28, 6, 9, '2026-04-05', NULL),
(29, 6, 12, '2026-05-20', '2026-05-30'),
(30, 6, 15, '2026-07-01', '2026-07-11'),


(31, 7, 4, '2026-02-01', '2026-02-11'),
(32, 7, 7, '2026-03-05', NULL),
(33, 7, 10, '2026-04-10', '2026-04-20'),
(34, 7, 16, '2026-05-25', '2026-06-04'),
(35, 7, 18, '2026-07-10', '2026-07-20'),


(36, 8, 5, '2026-02-05', '2026-02-15'),
(37, 8, 8, '2026-03-10', '2026-03-20'),
(38, 8, 11, '2026-04-15', NULL),
(39, 8, 14, '2026-06-01', '2026-06-11'),
(40, 8, 17, '2026-07-15', '2026-07-25'),


(41, 9, 6, '2026-02-10', '2026-02-20'),
(42, 9, 9, '2026-03-15', NULL),
(43, 9, 12, '2026-04-20', '2026-04-30'),
(44, 9, 15, '2026-06-05', '2026-06-15'),
(45, 9, 19, '2026-07-20', '2026-07-30'),


(46, 10, 10, '2026-02-15', '2026-02-25'),
(47, 10, 13, '2026-03-20', '2026-03-30'),
(48, 10, 16, '2026-05-01', NULL),
(49, 10, 18, '2026-06-15', '2026-06-25'),
(50, 10, 20, '2026-08-01', '2026-08-11');
SELECT COUNT(*) AS total_emprunts FROM EMPRUNT;
SELECT COUNT(date_retour) AS emprunts_retournes FROM EMPRUNT;
SELECT AVG(annee_publication) AS annee_moyenne FROM OUVRAGE;
SELECT MIN(annee_publication) AS annee_min, MAX(annee_publication) AS annee_max
FROM OUVRAGE;
SELECT a.nom AS auteur, COUNT(o.id) AS nombre_ouvrages
FROM AUTEUR a
JOIN AUTEUR_OUVRAGE ao ON a.id = ao.id_auteur
JOIN OUVRAGE o ON ao.id_ouvrage = o.id
GROUP BY a.nom
ORDER BY nombre_ouvrages DESC;
SELECT a.nom AS auteur, COUNT(o.id) AS nombre_ouvrages
FROM AUTEUR a
JOIN AUTEUR_OUVRAGE ao ON a.id = ao.id_auteur
JOIN OUVRAGE o ON ao.id_ouvrage = o.id
GROUP BY a.nom
HAVING COUNT(o.id) > 2
ORDER BY nombre_ouvrages DESC;
SELECT 
  EXTRACT(YEAR FROM e.date_emprunt) AS annee,
  EXTRACT(MONTH FROM e.date_emprunt) AS mois,
  COUNT(*) AS nb_emprunts
FROM EMPRUNT e
GROUP BY 
  EXTRACT(YEAR FROM e.date_emprunt),
  EXTRACT(MONTH FROM e.date_emprunt)
ORDER BY annee, mois;
SELECT 
  m.nom AS membre,
  SUM(CASE WHEN e.date_retour IS NULL THEN 1 ELSE 0 END) AS emprunts_en_cours,
  SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) AS emprunts_retournes
FROM MEMBRE m
JOIN EMPRUNT e ON m.id = e.id_membre
GROUP BY m.nom;
SELECT 
  o.titre,
  COUNT(e.id) AS nb_emprunts
FROM OUVRAGE o
JOIN EMPRUNT e ON o.id = e.id_ouvrage
GROUP BY o.titre
HAVING COUNT(e.id) > (
  SELECT AVG(nb) FROM (
    SELECT COUNT(*) AS nb
    FROM EMPRUNT
    GROUP BY id_ouvrage
  ) AS stats
);
SELECT COUNT(DISTINCT id_membre) AS nb_membres_actifs
FROM EMPRUNT;
SELECT 
  EXTRACT(YEAR FROM date_emprunt) AS annee,
  SUM(CASE WHEN date_retour IS NULL THEN 1 ELSE 0 END) AS non_retournes,
  AVG(CASE WHEN date_retour IS NOT NULL THEN 
      (date_retour - date_emprunt) 
    ELSE NULL END) AS duree_moyenne_retour
FROM EMPRUNT
GROUP BY EXTRACT(YEAR FROM date_emprunt);
SELECT 
  MIN(date_emprunt) AS premier_emprunt,
  MAX(date_emprunt) AS dernier_emprunt,
  (MAX(date_emprunt) - MIN(date_emprunt)) AS duree_activite_jours
FROM EMPRUNT;
SELECT 
  EXTRACT(YEAR FROM e.date_emprunt) AS annee,
  EXTRACT(MONTH FROM e.date_emprunt) AS mois,
  COUNT(*) AS nb_emprunts,
  COUNT(e.date_retour) AS nb_retours
FROM EMPRUNT e
WHERE EXTRACT(YEAR FROM e.date_emprunt) = 2023
GROUP BY 
  EXTRACT(YEAR FROM e.date_emprunt),
  EXTRACT(MONTH FROM e.date_emprunt)
ORDER BY annee, mois;
SELECT 
  AVG(CASE WHEN date_retour IS NOT NULL THEN 
      (date_retour - date_emprunt) 
    ELSE NULL END) AS duree_moyenne
FROM EMPRUNT;
SELECT 
  m.nom AS membre,
  COUNT(e.id) AS nb_emprunts,
  SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) AS nb_retours,
  ROUND(
    SUM(CASE WHEN e.date_retour IS NOT NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(e.id),
    2
  ) AS taux_retour
FROM MEMBRE m
JOIN EMPRUNT e ON m.id = e.id_membre
WHERE e.date_emprunt >= CURRENT_DATE - INTERVAL '12 months'
GROUP BY m.nom
HAVING COUNT(e.id) > 0
ORDER BY nb_emprunts DESC
LIMIT 10;
SELECT 
  AVG(CASE WHEN date_retour IS NOT NULL THEN 
      (date_retour - date_emprunt) 
    ELSE NULL END) AS duree_moyenne
FROM EMPRUNT;