show databases; (pour voir les bases de données disponibles dans le SGBD)

create database sil3_LMD; (pour créer une nouvelle base de données nommée SIL3_LMD)

drop database sil3_LMD; (pour supprimer la base de données nommée SIL3_LMD)

use sil3_LMD; (pour sélectionner la base de données SIL3_LMD afin de lutiliser)

show tables; (pour afficher les tables existantes dans la base de données sélectionnée)

DESCRIBE nom_de_la_table; (pour afficher la structure dune table spécifique) ou DESC nom_de_la_table;

drop table nom_de_la_table; (pour supprimer une table spécifique de la base de données)

alter table nom_de_la_table add nom_de_la_colonne type_de_donnee; (pour ajouter une nouvelle colonne à une table existante)

-- CHAR (prends 256 caractères au maximum)

-- VARCHAR (prends un nombre variable de caractères, jusquà une limite spécifiée 255)

-- INT (pour les nombres entiers)

-- BIGINT (pour les grands nombres entiers)

-- DATE (pour les dates au format AAAA-MM-JJ ou AA-MM-JJ)

-- DATETIME (pour les dates et heures au format AAAA-MM-JJ HH:MM:SS)

-- AUTO_INCREMENT (permet dimplementer les données dun attribut lors de linsertion dun nouvel enregistrement)

CREATE TABLE FILIERE (
    codFil char(10),
    libFil char(100),
	CONSTRAINT pk_FILIERE PRIMARY KEY(codFil),
	CONSTRAINT un_libFil UNIQUE(libFil)
);

CREATE TABLE ETUDIANT (
    id INT AUTO_INCREMENT,
    nom CHAR(50) NOT NULL,
    prenom VARCHAR(50),
	sexe char(1),
    dateNais DATE,
	codFil char(10),
	CONSTRAINT pk_ETUDIANT PRIMARY KEY(id),
    CONSTRAINT fk_ETUDIANT_codFil_FILIERE FOREIGN KEY (codFil) REFERENCES FILIERE(codFil)
);

DESCRIBE FILIERE; ou DESC FILIERE;

DESCRIBE ETUDIANT; ou DESC ETUDIANT;

Exercice
1. Créez une table cours
2. Ajouter une clé primaire
3. Ajouter une clé etrangère vers la table ETUDIANT

COURS (codCours, libCours, coeficient)
DISPENSER (#id,#codCours, coef)


CREATE TABLE COURS (
    codCours char(10),
    libCours char(100),
    CONSTRAINT pk_COURS PRIMARY KEY(codCours)
);

CREATE TABLE DISPENSER (
    id INT,
    codCours char(10),
    coef INT,
    CONSTRAINT pk_DISPENSER PRIMARY KEY(id, codCours),
    CONSTRAINT fk_DISPENSER_id_ETUDIANT FOREIGN KEY (id) REFERENCES ETUDIANT(id),
    CONSTRAINT fk_DISPENSER_codCours_COURS FOREIGN KEY (codCours) REFERENCES COURS(codCours)
);

-- Manipulation

INSERT INTO FILIERE (codFil, libFil) VALUES ('SIL', 'Systeme Informatique et Logiciel');
ou INSERT INTO FILIERE VALUES ('SIL', 'Systeme Informatique et Logiciel'); 
ou INSERT INTO FILIERE(codFil) VALUES ('SIR');

SELECT * FROM FILIERE; (pour lire toutes les colonnes et toutes les lignes de la table FILIERE)

INSERT INTO ETUDIANT (nom, prenom, sexe, dateNais, codFil) VALUES ('TELLA', 'Samir', 'M', '1990-01-01', 'SIL'), ('DIOP', 'Awa', 'F', '1992-05-12', 'SIL');

INSERT INTO ETUDIANT (nom, prenom, sexe, dateNais, telephone, codFil) VALUES ('NDIAYE', 'Mamadou', 'M', '1991-03-15', '771234567', 'BFA');

INSERT INTO ETUDIANT (nom, prenom, sexe, dateNais, telephone, codFil) VALUES ('SOW', 'Fatou', 'F', '1993-07-20', '778901234', 'SIL');

-- Modification des données
UPDATE ETUDIANT SET prenom='Warren' WHERE id=1;

UPDATE ETUDIANT SET codFil='BFA' WHERE codFil in ('SIL', 'BFA');

UPDATE ETUDIANT SET nom='DIOP', prenom='Awa' WHERE id=2;

-- Supprimer
DELETE FROM ETUDIANT WHERE id=3;

TRUNCATE TABLE ETUDIANT; (supprime toutes les lignes de la table ETUDIANT mais conserve la structure de la table)

DELETE FROM FILIERE WHERE codFil='SIL'; 


alter table ETUDIANT add email VARCHAR(100) after dateNais;

alter table ETUDIANT add telephone char(8) NOT NULL after email;

alter table ETUDIANT add ville char(50) DEFAULT 'Dakar' after telephone;

alter table ETUDIANT modify  email VARCHAR(150); (pour modifier le type de donnée dune colonne)

alter table ETUDIANT rename column  email TO email_etudiant; (pour renommer une colonne)

alter table ETUDIANT CHANGE email_etudiant email VARCHAR(200); (pour renommer et modifier le type de donnée dune colonne)

alter table ETUDIANT drop  email; (pour supprimer une colonne)

alter table ETUDIANT add CONSTRAINT un_telephone UNIQUE(telephone); (pour ajouter une contrainte dunicité sur une colonne)                                                                       

--Interrogation à la BD 

select * from ETUDIANT; (pour lire toutes les colonnes et toutes les lignes de la table ETUDIANT)

SELECT nom, prenom FROM ETUDIANT; (pour lire des colonnes spécifiques)

select nom as Nom_Etudiant, prenom as Prenom_Etudiant from ETUDIANT; (pour renommer les colonnes dans le résultat de la requête lors de laffichage)