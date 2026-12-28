-- FOOTDATA | Oracle SQL
-- 01_schema.sql
-- Execute on an empty Oracle schema (for example, Oracle FreeSQL).

CREATE TABLE equipe (
    equipe_id       NUMBER(3) CONSTRAINT pk_equipe PRIMARY KEY,
    nom             VARCHAR2(60) NOT NULL,
    pays            VARCHAR2(60) NOT NULL,
    groupe_tournoi  CHAR(1) NOT NULL,
    CONSTRAINT uq_equipe_pays UNIQUE (pays),
    CONSTRAINT ck_equipe_groupe CHECK (groupe_tournoi IN ('A','B','C','D'))
);

CREATE TABLE stade (
    stade_id        NUMBER(3) CONSTRAINT pk_stade PRIMARY KEY,
    nom             VARCHAR2(80) NOT NULL,
    ville           VARCHAR2(60) NOT NULL,
    capacite        NUMBER(7) NOT NULL,
    CONSTRAINT uq_stade_nom_ville UNIQUE (nom, ville),
    CONSTRAINT ck_stade_capacite CHECK (capacite > 0)
);

CREATE TABLE joueur (
    joueur_id       NUMBER(4) CONSTRAINT pk_joueur PRIMARY KEY,
    nom             VARCHAR2(60) NOT NULL,
    prenom          VARCHAR2(60) NOT NULL,
    date_naissance  DATE,
    poste           VARCHAR2(20) NOT NULL,
    numero_maillot  NUMBER(2),
    equipe_id       NUMBER(3),
    CONSTRAINT fk_joueur_equipe FOREIGN KEY (equipe_id) REFERENCES equipe(equipe_id),
    CONSTRAINT ck_joueur_poste CHECK (poste IN ('Gardien','Défenseur','Milieu','Attaquant')),
    CONSTRAINT ck_joueur_numero CHECK (numero_maillot BETWEEN 1 AND 99)
);

CREATE TABLE arbitre (
    arbitre_id      NUMBER(3) CONSTRAINT pk_arbitre PRIMARY KEY,
    nom             VARCHAR2(60) NOT NULL,
    prenom          VARCHAR2(60) NOT NULL,
    pays            VARCHAR2(60) NOT NULL,
    experience_annees NUMBER(2),
    CONSTRAINT ck_arbitre_experience CHECK (experience_annees >= 0)
);

CREATE TABLE match_tournoi (
    match_id        NUMBER(4) CONSTRAINT pk_match PRIMARY KEY,
    date_match      DATE NOT NULL,
    equipe_domicile NUMBER(3) NOT NULL,
    equipe_exterieure NUMBER(3) NOT NULL,
    buts_domicile   NUMBER(2) DEFAULT 0 NOT NULL,
    buts_exterieur  NUMBER(2) DEFAULT 0 NOT NULL,
    stade_id        NUMBER(3),
    CONSTRAINT fk_match_dom FOREIGN KEY (equipe_domicile) REFERENCES equipe(equipe_id),
    CONSTRAINT fk_match_ext FOREIGN KEY (equipe_exterieure) REFERENCES equipe(equipe_id),
    CONSTRAINT fk_match_stade FOREIGN KEY (stade_id) REFERENCES stade(stade_id),
    CONSTRAINT ck_match_equipes CHECK (equipe_domicile <> equipe_exterieure),
    CONSTRAINT ck_match_buts CHECK (buts_domicile >= 0 AND buts_exterieur >= 0)
);

CREATE TABLE arbitrage (
    match_id        NUMBER(4) NOT NULL,
    arbitre_id      NUMBER(3) NOT NULL,
    role_arbitre    VARCHAR2(20) DEFAULT 'Principal' NOT NULL,
    CONSTRAINT pk_arbitrage PRIMARY KEY (match_id, arbitre_id),
    CONSTRAINT fk_arb_match FOREIGN KEY (match_id) REFERENCES match_tournoi(match_id),
    CONSTRAINT fk_arb_arbitre FOREIGN KEY (arbitre_id) REFERENCES arbitre(arbitre_id),
    CONSTRAINT ck_arb_role CHECK (role_arbitre IN ('Principal','Assistant','VAR'))
);
