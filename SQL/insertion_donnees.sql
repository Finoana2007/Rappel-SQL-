(25, 'ROM025', 'bon', 9),
(26, 'ROM026', 'bon', 9),
(27, 'ROM027', 'bon', 10),
(28, 'ROM028', 'bon', 10),
(29, 'INF001', 'mauvais', 11),
(30, 'INF002', 'bon', 12),
(31, 'INF003', 'mauvais', 13),
(32, 'INF004', 'bon', 14),
(33, 'INF005', 'bon', 15),
(34, 'INF006', 'mauvais', 16),
(35, 'INF007', 'bon', 17),
(36, 'SCI001', 'bon', 18),
(37, 'HIS001', 'bon', 19),
(38, 'PHI001', 'bon', 20);

-- Adherents et liens de parrainage
INSERT INTO adherent (id_adherent, nom, prenom, email, id_parrain) VALUES
                                                                       (1, 'Rakotomalala', 'Andrianina', 'andrianina@gmail.com', NULL),
                                                                       (2, 'Rabe', 'Mialy', 'mialy@gmail.com', 1),
                                                                       (3, 'Rasoa', 'Mamy', 'r_mamy@gmail.com', 1),
                                                                       (4, 'Rasoanaivo', 'Lova', 'lova@gmail.com', 1),
                                                                       (5, 'Rakoto', 'Hery', 'hery@gmail.com', NULL),
                                                                       (6, 'Ranaivo', 'Fara', 'fara@gmail.com', 5),
                                                                       (7, 'Rasolofoniaina', 'Tiana', 'tiana@gmail.com', 5),
                                                                       (8, 'Rabeharisoa', 'Nina', 'nina@gmail.com', NULL),
                                                                       (9, 'Andriamihaja', 'Kanto', 'kanto@gmail.com', 8),
                                                                       (10, 'Razafy', 'Soa', 'soa@gmail.com', NULL),
                                                                       (11, 'Ramanantsoa', 'Miora', 'miora@gmail.com', 10),
                                                                       (12, 'Rakotondrabe', 'Haja', 'haja@gmail.com', NULL),
                                                                       (13, 'Rajaonarison', 'Faly', 'faly@gmail.com', NULL),
                                                                       (14, 'Ravelo', 'Tovo', 'tovo@gmail.com', NULL),
                                                                       (15, 'Ratsimandresy', 'Noro', 'noro@gmail.com', NULL),
                                                                       (16, 'Rasolonjatovo', 'Mamy', 'r_mamy2@gmail.com', NULL),
                                                                       (17, 'Andrianjafy', 'Solo', 'solo@gmail.com', NULL),
                                                                       (18, 'Rakotobe', 'Lina', 'lina@gmail.com', NULL),
                                                                       (19, 'Razanakoto', 'Tojo', 'tojo@gmail.com', NULL);

-- 117 emprunts de livres Roman.
-- Les 21 premiers sont ceux de Lova. Le 21e n'est pas rendu.
-- Les emprunts 22 a 31 forment 5 adherents avec 2 emprunts actifs chacun.
WITH serie AS (
    SELECT
        n,
        CASE
            WHEN n <= 17 THEN 1 + ((n - 1) % 3)
    WHEN n <= 33 THEN 4 + ((n - 18) % 3)
            WHEN n <= 48 THEN 7 + ((n - 34) % 3)
            WHEN n <= 62 THEN 10 + ((n - 49) % 3)
            WHEN n <= 75 THEN 13 + ((n - 63) % 3)
            WHEN n <= 87 THEN 16 + ((n - 76) % 3)
            WHEN n <= 98 THEN 19 + ((n - 88) % 3)
            WHEN n <= 108 THEN 22 + ((n - 99) % 3)
            ELSE 25 + ((n - 109) % 2)
END AS id_exemplaire,
        CASE
            WHEN n <= 21 THEN 4
            WHEN n <= 31 THEN 6 + 2 * ((n - 22) / 2)
            ELSE (ARRAY[1,2,3,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19])
                 [((n - 32) % 18) + 1]
END AS id_adherent,
        CASE
            WHEN n <= 102 THEN DATE '2024-01-01' + (n * 7)
            ELSE DATE '2026-10-01' + (n - 103)
END AS date_emprunt
    FROM generate_series(1, 117) AS g(n)
)
INSERT INTO emprunt
(date_emprunt, date_retour, date_retour_prevue, id_adherent, id_exemplaire)
SELECT
    date_emprunt,
    CASE
        WHEN n BETWEEN 21 AND 31 THEN NULL
        WHEN n % 4 = 0 THEN date_emprunt + 12
        ELSE date_emprunt + 7
        END,
    date_emprunt + 10,
    id_adherent,
    id_exemplaire
FROM serie;

-- 10 emprunts pour les autres categories.
INSERT INTO emprunt
(date_emprunt, date_retour, date_retour_prevue, id_adherent, id_exemplaire)
VALUES
    ('2025-01-10', '2025-01-17', '2025-01-20', 1, 29),
    ('2025-02-10', '2025-02-22', '2025-02-20', 2, 30),
    ('2025-03-10', '2025-03-17', '2025-03-20', 3, 31),
    ('2025-04-10', '2025-04-22', '2025-04-20', 5, 32),
    ('2025-05-10', '2025-05-17', '2025-05-20', 7, 33),
    ('2025-06-10', '2025-06-22', '2025-06-20', 9, 34),
    ('2025-07-10', '2025-07-17', '2025-07-20', 11, 35),
    ('2025-08-10', '2025-08-17', '2025-08-20', 13, 36),
    ('2025-09-10', '2025-09-20', '2025-09-20', 15, 37),
    ('2025-10-10', '2025-10-22', '2025-10-20', 17, 38);

-- Synchronisation des sequences apres insertion avec identifiants explicites.
SELECT setval(pg_get_serial_sequence('categorie','id_categorie'), (SELECT MAX(id_categorie) FROM categorie));
SELECT setval(pg_get_serial_sequence('auteur','id_auteur'), (SELECT MAX(id_auteur) FROM auteur));
SELECT setval(pg_get_serial_sequence('livre','id_livre'), (SELECT MAX(id_livre) FROM livre));
SELECT setval(pg_get_serial_sequence('exemplaire','id_exemplaire'), (SELECT MAX(id_exemplaire) FROM exemplaire));
SELECT setval(pg_get_serial_sequence('adherent','id_adherent'), (SELECT MAX(id_adherent) FROM adherent));
SELECT setval(pg_get_serial_sequence('emprunt','id_emprunt'), (SELECT MAX(id_emprunt) FROM emprunt));
