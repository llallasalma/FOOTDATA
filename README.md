# FOOTDATA — Football Tournament Management & Analytics

## 1. Problème traité
Les organisateurs d'une compétition de football doivent centraliser les informations sur les équipes, les joueurs, les stades, les matchs et les arbitres. Lorsque ces informations sont dispersées, il devient difficile de suivre le calendrier, de vérifier les affectations et de produire des statistiques fiables.

## 2. Utilisateurs concernés
- Organisateurs d'un tournoi ;
- responsables de la programmation des matchs ;
- responsables des infrastructures ;
- analystes sportifs.

## 3. Ce que la base permet de savoir
La base permet de consulter les équipes et les joueurs, de relier chaque rencontre aux deux équipes, de suivre les scores et les stades, de contrôler les affectations des arbitres et de produire des statistiques simples pour aider à la décision.

## 4. Schéma relationnel
- `EQUIPE` (PK `equipe_id`)
- `JOUEUR` (PK `joueur_id`, FK `equipe_id` vers `EQUIPE`, nullable pour représenter un joueur non affecté)
- `STADE` (PK `stade_id`)
- `ARBITRE` (PK `arbitre_id`)
- `MATCH_TOURNOI` (PK `match_id`, deux FK vers `EQUIPE`, FK nullable vers `STADE`)
- `ARBITRAGE` (PK composée `match_id`, `arbitre_id`, deux FK vers `MATCH_TOURNOI` et `ARBITRE`)

Relations principales :
- Une équipe peut avoir plusieurs joueurs.
- Une équipe peut participer à plusieurs matchs, comme équipe à domicile ou extérieure.
- Un stade peut accueillir plusieurs matchs.
- Un arbitre peut être affecté à plusieurs matchs.
- `ARBITRAGE` matérialise la relation plusieurs-à-plusieurs entre matchs et arbitres.

## 5. Particularités et intérêt
Les données sont fictives. Certaines informations facultatives sont volontairement NULL : un joueur n'est pas encore affecté à une équipe et un match n'a pas encore de stade. Un stade et un arbitre restent sans affectation. Ces cas permettent de démontrer les jointures externes et `NOT EXISTS`, et de poser des questions opérationnelles plutôt que de stocker uniquement des données.

## 6. Exécution sur Oracle
Utiliser Oracle FreeSQL (ou un environnement Oracle compatible) avec un schéma vide.
Exécuter les fichiers dans cet ordre :
1. `01_schema.sql`
2. `02_data.sql`
3. `03_queries.sql`
4. `04_transaction.sql`

Les fichiers utilisent la syntaxe Oracle : `VARCHAR2`, `NUMBER`, `DATE`, `TO_DATE`, `NVL` et `SAVEPOINT`.

## 7. Questions d'analyse
Les dix questions et leurs requêtes sont dans `03_queries.sql`. Après exécution, vérifier les résultats affichés et les comparer aux indications de contrôle placées à la fin du fichier.

## 8. Limites
Le modèle est une maquette pédagogique : il ne gère pas les remplacements, les cartons, les blessures, les phases éliminatoires ni les règles officielles d'une fédération. Les données ne décrivent aucune personne réelle.

## 9. Évolution possible
Ajouter les événements de match (buts, cartons, remplacements), les billets ou la billetterie, puis comparer la fréquentation des stades et la demande du public.

## 10. Auteur et déclaration
Projet individuel réalisé dans le cadre du cours SQL avec Oracle. Les outils d'IA utilisés et les vérifications à effectuer sont décrits dans `AI.md`.
