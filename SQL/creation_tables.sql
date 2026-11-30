/* Livres Informatique parus après 2000 */
SELECT *
FROM livre
WHERE id_categorie = 3
  AND annee_publication > 2000
ORDER BY annee_publication ASC;


/* Adresses e-mail commençant par m */
SELECT *
FROM adherent
WHERE LOWER(email) LIKE 'm%';


/* Emprunts d'octobre 2026 */
SELECT *
FROM emprunt
WHERE date_emprunt >= '2026-10-01'
  AND date_emprunt < '2026-11-01'
ORDER BY date_emprunt ASC;


