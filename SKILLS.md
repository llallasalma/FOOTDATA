# SKILLS — compétences SQL mobilisées

Les codes ci-dessous correspondent aux compétences proposées dans le cahier des charges. Les lignes sont à vérifier après toute modification des scripts.

| Code | Où le projet l'utilise | Pourquoi |
|---|---|---|
| S1.1 | `01_schema.sql` lignes 4–6 ; `03_queries.sql` Q1 | Identifier tables, colonnes et clés ; sélectionner les informations utiles. |
| S1.2 | `03_queries.sql` Q2 et Q4 | Expressions, alias et concaténation. |
| S1.3 | `03_queries.sql` Q2 | Observer le traitement d'une valeur NULL dans `equipe_id` avec `NVL`. |
| S1.4 | `03_queries.sql` Q3 | Filtrer une période avec `BETWEEN` et des dates Oracle. |
| S2.1 | `03_queries.sql` Q2 | Transformer l'affichage du nom avec `INITCAP`. |
| S2.4 | `03_queries.sql` Q2 | Remplacer une valeur NULL avec `NVL`. |
| S3.1 | `03_queries.sql` Q4 | Relier trois tables avec `JOIN ... ON`. |
| S3.2 | `03_queries.sql` Q5 et Q6 | Utiliser `FULL OUTER JOIN` et `LEFT JOIN` pour conserver les lignes sans correspondance. |
| S4.1 | `03_queries.sql` Q6 et Q7 | Utiliser `COUNT` et `SUM` pour calculer des indicateurs. |
| S4.2 | `03_queries.sql` Q7 | Regrouper avec `GROUP BY` et filtrer les groupes avec `HAVING`. |
| S5.1 | `03_queries.sql` Q8 | Comparer chaque match à une moyenne calculée par une sous-requête. |
| S5.2 | `03_queries.sql` Q9 | Sous-requête corrélée avec `NOT EXISTS`. |
| S5.4 | `03_queries.sql` Q5, Q8 et Q9 | Vérifier que les requêtes répondent à une question métier et tiennent compte des absences d'affectation. |
| S6.1 | `02_data.sql` ; `04_transaction.sql` | Insérer les données et modifier temporairement une capacité avec `UPDATE`. |
| S6.2 | `01_schema.sql` | Définir les tables et choisir les types Oracle (`NUMBER`, `VARCHAR2`, `DATE`). |
| S6.3 | `01_schema.sql` | Déclarer clés primaires, clés étrangères et contraintes `NOT NULL`, `UNIQUE`, `CHECK`. |
| S6.4 | `04_transaction.sql` | Protéger les données avec `SAVEPOINT` et `ROLLBACK TO`. |

## Important pour l'évaluation
Ce tableau décrit la présence des notions dans le projet, pas le niveau personnel acquis sur la plateforme. Pour obtenir les points associés, résoudre les challenges et réussir les quiz demandés par le professeur. Être capable d'expliquer et de modifier chaque requête.
