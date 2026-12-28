-- FOOTDATA | Oracle SQL
-- 03_queries.sql
-- Questions formulées comme un organisateur de tournoi.
-- Exécuter après 01_schema.sql et 02_data.sql.

-- Q1. Quelles équipes participent au tournoi, et dans quel groupe ?
SELECT nom, pays, groupe_tournoi
FROM equipe
ORDER BY groupe_tournoi, pays;

-- Q2. Quels joueurs sont affectés à une équipe et lesquels attendent encore une affectation ?
SELECT INITCAP(prenom || ' ' || nom) AS joueur,
       NVL(TO_CHAR(equipe_id), 'Non affecté') AS equipe
FROM joueur
ORDER BY nom;

-- Q3. Quels matchs ont été disputés entre le 1er et le 10 janvier 2027 ?
SELECT match_id, date_match, buts_domicile, buts_exterieur
FROM match_tournoi
WHERE date_match BETWEEN DATE '2027-01-01' AND DATE '2027-01-10'
ORDER BY date_match;

-- Q4. Comment les matchs se présentent-ils avec les noms des deux équipes ?
SELECT m.match_id,
       e1.nom AS equipe_domicile,
       e2.nom AS equipe_exterieure,
       m.buts_domicile || '-' || m.buts_exterieur AS score
FROM match_tournoi m
JOIN equipe e1 ON m.equipe_domicile = e1.equipe_id
JOIN equipe e2 ON m.equipe_exterieure = e2.equipe_id
ORDER BY m.match_id;

-- Q5. Quels matchs n'ont pas encore de stade attribué, et quels stades n'ont accueilli aucun match ?
SELECT s.nom AS stade, m.match_id
FROM stade s
FULL OUTER JOIN match_tournoi m ON s.stade_id = m.stade_id
WHERE s.stade_id IS NULL OR m.match_id IS NULL
ORDER BY s.nom;

-- Q6. Combien de matchs chaque stade a-t-il accueillis ? (les stades sans match restent visibles)
SELECT s.nom,
       COUNT(m.match_id) AS nombre_matchs,
       s.capacite
FROM stade s
LEFT JOIN match_tournoi m ON s.stade_id = m.stade_id
GROUP BY s.nom, s.capacite
ORDER BY nombre_matchs DESC, s.nom;

-- Q7. Quelles équipes ont marqué au moins 5 buts au total comme équipe à domicile ?
SELECT e.nom, SUM(m.buts_domicile) AS buts_marques
FROM equipe e
JOIN match_tournoi m ON e.equipe_id = m.equipe_domicile
GROUP BY e.nom
HAVING SUM(m.buts_domicile) >= 5
ORDER BY buts_marques DESC;

-- Q8. Quels matchs ont un nombre total de buts supérieur à la moyenne du tournoi ?
SELECT match_id, buts_domicile + buts_exterieur AS total_buts
FROM match_tournoi
WHERE buts_domicile + buts_exterieur >
      (SELECT AVG(buts_domicile + buts_exterieur) FROM match_tournoi)
ORDER BY total_buts DESC, match_id;

-- Q9. Quels arbitres n'ont jamais été affectés à un match ?
SELECT a.arbitre_id, a.prenom, a.nom
FROM arbitre a
WHERE NOT EXISTS (
    SELECT 1
    FROM arbitrage ar
    WHERE ar.arbitre_id = a.arbitre_id
)
ORDER BY a.nom;

-- Q10. Quels matchs sont des victoires à domicile, des victoires à l'extérieur ou des nuls ?
SELECT match_id,
       CASE
           WHEN buts_domicile > buts_exterieur THEN 'Victoire domicile'
           WHEN buts_domicile < buts_exterieur THEN 'Victoire extérieur'
           ELSE 'Match nul'
       END AS resultat
FROM match_tournoi
ORDER BY match_id;

-- Résultats attendus à contrôler dans Oracle FreeSQL :
-- Q1 : 8 équipes.
-- Q2 : 49 joueurs, dont 1 non affecté.
-- Q3 : 10 matchs.
-- Q4 : 20 matchs avec les noms des deux équipes.
-- Q5 : au moins le match 15 sans stade et le stade 8 sans match.
-- Q6 : 8 stades, y compris celui qui n'a accueilli aucun match.
-- Q7 : équipes dépassant le seuil de 5 buts à domicile.
-- Q8 : matchs au-dessus de la moyenne de buts.
-- Q9 : l'arbitre 8 n'a jamais été affecté.
-- Q10 : 20 résultats classés.
