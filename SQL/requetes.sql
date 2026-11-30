
/* Exercice 1 : livres Informatique publies apres 2000 */
SELECT l.titre, l.annee_publication
FROM livre l
         JOIN categorie c ON l.id_categorie = c.id_categorie
WHERE c.id_categorie = 3
  AND l.annee_publication > 2000
ORDER BY l.annee_publication ASC;

/* Exercice 2 : adherents dont l'email commence par m */
SELECT nom, prenom, email
FROM adherent
WHERE LOWER(email) LIKE 'm%'
ORDER BY nom;

/*  Exercice 3 : emprunts effectues en octobre 2026 */
SELECT e.id_emprunt, e.date_emprunt, a.nom, a.prenom, ex.code_barres
FROM emprunt e
         JOIN adherent a ON e.id_adherent = a.id_adherent
         JOIN exemplaire ex ON e.id_exemplaire = ex.id_exemplaire
WHERE e.date_emprunt >= DATE '2026-10-01'
  AND e.date_emprunt < DATE '2026-11-01'
ORDER BY e.date_emprunt;


/* Exercice 4 : exemplaires en mauvais etat */
SELECT ex.code_barres, l.titre, c.libelle AS categorie
FROM exemplaire ex
         JOIN livre l ON ex.id_livre = l.id_livre
         JOIN categorie c ON l.id_categorie = c.id_categorie
WHERE LOWER(ex.etat) = 'mauvais'
ORDER BY ex.code_barres;

/* Exercice 5 : livres ecrits par Albert Camus */
SELECT l.titre, c.libelle AS categorie
FROM livre l
         JOIN livre_auteur la ON l.id_livre = la.id_livre
         JOIN auteur a ON la.id_auteur = a.id_auteur
         JOIN categorie c ON l.id_categorie = c.id_categorie
WHERE a.nom = 'Camus' AND a.prenom = 'Albert'
ORDER BY l.titre;

/* Exercice 6 : historique des emprunts de Lova Rasoanaivo */
SELECT e.id_emprunt, e.date_emprunt, e.date_retour,
       e.date_retour_prevue, l.titre, ex.code_barres
FROM emprunt e
         JOIN adherent a ON e.id_adherent = a.id_adherent
         JOIN exemplaire ex ON e.id_exemplaire = ex.id_exemplaire
         JOIN livre l ON ex.id_livre = l.id_livre
WHERE a.nom = 'Rasoanaivo' AND a.prenom = 'Lova'
ORDER BY e.date_emprunt DESC;


/* Exercice 7 : filleuls d'Andrianina Rakotomalala */
SELECT f.nom, f.prenom, f.email
FROM adherent p
         JOIN adherent f ON f.id_parrain = p.id_adherent
WHERE p.nom = 'Rakotomalala' AND p.prenom = 'Andrianina'
ORDER BY f.nom;

/* Exercice 8 : livres jamais empruntes */
SELECT l.id_livre, l.titre
FROM livre l
         LEFT JOIN exemplaire ex ON l.id_livre = ex.id_livre
         LEFT JOIN emprunt e ON ex.id_exemplaire = e.id_exemplaire
GROUP BY l.id_livre, l.titre
HAVING COUNT(e.id_emprunt) = 0;

/* Exercice 9 : auteurs ayant ecrit au moins 2 livres */
SELECT a.nom, a.prenom, COUNT(la.id_livre) AS nombre_livres
FROM auteur a
         JOIN livre_auteur la ON a.id_auteur = la.id_auteur
GROUP BY a.id_auteur, a.nom, a.prenom
HAVING COUNT(la.id_livre) >= 2
ORDER BY nombre_livres DESC;

/* Exercice 10 : les 5 livres les plus empruntes */
SELECT l.titre, COUNT(e.id_emprunt) AS nombre_emprunts
FROM livre l
         JOIN exemplaire ex ON l.id_livre = ex.id_livre
         JOIN emprunt e ON ex.id_exemplaire = e.id_exemplaire
GROUP BY l.id_livre, l.titre
ORDER BY nombre_emprunts DESC
    LIMIT 5;

/* Exercice 11 : nombre d'emprunts rendus en retard par adherent */
SELECT a.nom, a.prenom,
       COUNT(e.id_emprunt) FILTER (
           WHERE e.date_retour > e.date_retour_prevue
       ) AS emprunts_en_retard
FROM adherent a
         LEFT JOIN emprunt e ON a.id_adherent = e.id_adherent
GROUP BY a.id_adherent, a.nom, a.prenom
ORDER BY emprunts_en_retard DESC;

/* Exercice 12 : nombre de filleuls par parrain */
SELECT p.nom, p.prenom, COUNT(f.id_adherent) AS nombre_filleuls
FROM adherent p
         LEFT JOIN adherent f ON p.id_adherent = f.id_parrain
GROUP BY p.id_adherent, p.nom, p.prenom
HAVING COUNT(f.id_adherent) > 0
ORDER BY nombre_filleuls DESC;

/* Exercice 13 : duree moyenne des emprunts retournes par categorie */
SELECT c.libelle,
       ROUND(AVG((e.date_retour - e.date_emprunt)::numeric), 1)
           AS duree_moyenne_jours
FROM categorie c
         JOIN livre l ON c.id_categorie = l.id_categorie
         JOIN exemplaire ex ON l.id_livre = ex.id_livre
         JOIN emprunt e ON ex.id_exemplaire = e.id_exemplaire
WHERE e.date_retour IS NOT NULL
GROUP BY c.id_categorie, c.libelle
ORDER BY c.id_categorie;

/* Exercice 14 : adherents ayant plus d'un emprunt actif */
SELECT a.nom, a.prenom, COUNT(e.id_emprunt) AS emprunts_actifs
FROM adherent a
         JOIN emprunt e ON a.id_adherent = e.id_adherent
WHERE e.date_retour IS NULL
GROUP BY a.id_adherent, a.nom, a.prenom
HAVING COUNT(e.id_emprunt) > 1
ORDER BY emprunts_actifs DESC;

/* Exercice 15 : nombre de livres, exemplaires et emprunts par categorie */
SELECT c.libelle,
       COUNT(DISTINCT l.id_livre) AS nombre_livres,
       COUNT(DISTINCT ex.id_exemplaire) AS nombre_exemplaires,
       COUNT(DISTINCT e.id_emprunt) AS nombre_emprunts
FROM categorie c
         LEFT JOIN livre l ON c.id_categorie = l.id_categorie
         LEFT JOIN exemplaire ex ON l.id_livre = ex.id_livre
         LEFT JOIN emprunt e ON ex.id_exemplaire = e.id_exemplaire
GROUP BY c.id_categorie, c.libelle
ORDER BY c.id_categorie;

