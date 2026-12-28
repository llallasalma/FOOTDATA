-- FOOTDATA | Oracle SQL
-- 04_transaction.sql
-- Objectif : montrer comment annuler une modification faite par erreur.
-- Exécuter après le chargement des données. Ce script restaure la valeur initiale.

SAVEPOINT avant_correction;

-- Simulation d'une erreur de saisie : on remplace provisoirement la capacité du stade 1.
UPDATE stade
SET capacite = 1
WHERE stade_id = 1;

-- Vérification de la valeur temporaire.
SELECT stade_id, nom, capacite
FROM stade
WHERE stade_id = 1;

-- Protection : annuler uniquement les changements faits après le SAVEPOINT.
ROLLBACK TO avant_correction;

-- Vérifier que la capacité d'origine est restaurée.
SELECT stade_id, nom, capacite
FROM stade
WHERE stade_id = 1;

-- Aucun changement utile n'est conservé par cette démonstration.
COMMIT;
