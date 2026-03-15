Table Segment (indIP, nomSegment, etage)
table Salle (nSalle, nomSalle, nbPoste, #indIP)
table Poste (nPoste, nomPoste, typePoste, ad, #nSalle, #indIP)
table Logiciel(nLog, nomLog, dateAch, version, typeLog, prix)
table Installer  (numIns, dateIns, delai, #nPoste, #nLog) 
table Type (typeLP, nomType)


create table Segment (
    indIP VARCHAR(11),
    nomSegment VARCHAR(20),
    etage TINYINT(1),
    CONSTRAINT pk_Segment PRIMARY KEY (indIP)
);

create table Salle (
    nSalle VARCHAR(7),
    nomSalle VARCHAR(20) NOT NULL,
    nbPoste TINYINT(2),
    indIP VARCHAR(11),
    CONSTRAINT pk_Salle PRIMARY KEY (nSalle),
    CONSTRAINT fk_Salle_indIP_Segment FOREIGN KEY (indIP) REFERENCES Segment(indIP)
);

create table Poste (
    nPoste VARCHAR(7),
    nomPoste VARCHAR(20) NOT NULL,
    typePoste VARCHAR(9),
    ad SMALLINT,
    nSalle VARCHAR(7),
    indIP VARCHAR(11),
    typeLP VARCHAR(9),
    CONSTRAINT pk_Poste PRIMARY KEY (nPoste),
    CONSTRAINT ck_ad_Poste CHECK (ad BETWEEN 0 AND 255),
    CONSTRAINT fk_Poste_nSalle_Salle FOREIGN KEY (nSalle) REFERENCES Salle(nSalle),
    CONSTRAINT fk_Poste_indIP_Segment FOREIGN KEY (indIP) REFERENCES Segment(indIP),
);

create table Logiciel (
    nLog VARCHAR(5),
    nomLog VARCHAR(20),
    dateAch DATETIME,
    version VARCHAR(7),
    typeLog VARCHAR(9),
    prix DECIMAL(6,2),
    typeLP VARCHAR(9),
    CONSTRAINT pk_Logiciel PRIMARY KEY (nLog),
    CONSTRAINT ck_prix_Logiciel CHECK (prix >= 0),
);

create table Installer (
    numIns INTEGER(5),
    dateIns TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    delai SMALLINT,
    nPoste VARCHAR(7),
    nLog VARCHAR(5),
    CONSTRAINT pk_Installer PRIMARY KEY (numIns),
    CONSTRAINT fk_Installer_nPoste_Poste FOREIGN KEY (nPoste) REFERENCES Poste(nPoste),
    CONSTRAINT fk_Installer_nLog_Logiciel FOREIGN KEY (nLog) REFERENCES Logiciel(nLog)
);

create table Type (
    typeLP VARCHAR(9),
    nomType VARCHAR(20),
    CONSTRAINT pk_Type PRIMARY KEY (typeLP)
);


DESCRIBE Segment;
DESCRIBE Salle;
DESCRIBE Poste;
DESCRIBE Logiciel;
DESCRIBE Installer;
DESCRIBE Type;

DROP TABLE Installer;
DROP TABLE Poste;
DROP TABLE Logiciel;
DROP TABLE Salle;
DROP TABLE Segment;
DROP TABLE Type;

INSERT INTO Segment (indIP, nomSegment, etage) VALUES ('130.120.80', 'Brin RDC'), ('130.120.81', 'Brin 1er etage'), ('130.120.82', 'Brin 2e etage');

INSERT INTO Salle (nSalle, nomSalle, nbPoste, indIP) VALUES ('s01', 'Salle 1', 3, '130.120.80'), ('s02', 'Salle 2', 2, '130.120.80'), ('s03', 'Salle 3', 2, '130.120.80'), ('s11', 'Salle 11', 2, '130.120.81'), ('s12', 'Salle 2', 1, '130.120.81'), ('s21', 'Salle 21', 2, '130.120.82'), ('s22', 'Salle 22', 0, '130.120.83'), ('s23', 'Salle 23', 0, '130.120.83');

INSERT INTO Poste (nPoste, nomPoste, typePoste, ad, nSalle, indIP) VALUES ('p1', 'Poste 1', 'TX', 01, 's01', '130.120.80'), ('p2', 'Poste 2', 'UNIX', 02, 's01', '130.120.80'), ('p3', 'Poste 3', 'TX', 03, 's01', '130.120.80'), ('p4', 'Poste 4', 'PCWS', 04, 's02', '130.120.80'), ('p5', 'Poste 5', 'PCWS', 05, 's02', '130.120.80'), ('p6', 'Poste 6', 'UNIX', 06, 's03', '130.120.80'), ('p7', 'Poste 7', 'TX', 07, 's03', '130.120.80'), ('p8', 'Poste 8', 'UNIX', 01, 's11', '130.120.81'), ('p9', 'Poste 9', 'TX', 02, 's11', '130.120.81'), ('p10', 'Poste 10', 'UNIX', 03, 's12', '130.120.81'), ('p11', 'Poste 11', 'PCNT', 01, 's21', '130.120.82'), ('p12', 'Poste 12', 'PCWS', 02, 's21', '130.120.82');

INSERT INTO Logiciel (nLog, nomLog, dateAch, version, typeLog, prix) VALUES ('log1', 'Oracle 6', '1995-05-13', '6.2', 'UNIX', 3000), ('log2', 'Oracle 8', '1999-09-15', '8i', 'UNIX', 5600), ('log3', 'SQL Server', '1998-04-12', '7', 'PCNT', 2700), ('log4', 'Front Page', '1997-06-03', '5', 'PCWS', 500), ('log5', 'WinDev', '1997-05-12', '5', 'PCWS', 750), ('log6', 'SQL*Net', '', '2.0', 'UNIX', 500), ('log7', 'I. I. S.', '2002-04-12', '2', 'PCNT', 810), ('log8', 'DreamWeaver', '2003-09-21', '2.0', 'BeOS', 1400);

INSERT INTO Type (typeLP, nomType) VALUES ('TX', 'Terminal X-Window'), ('UNIX', 'Système UNIX'), ('PCNT', 'PC Windows NT'),  ('PCWS', 'PC Windows'), ('NC', 'Network Computer');

INSERT INTO Installer (numIns, dateIns, delai, nPoste, nLog) VALUES (1, '2003-05-15', '', 'p2', 'log1'), (2, '2003-09-17', '', 'p2', 'log2'), (3, '', '', 'p4', 'log5'), (4, '2003-05-20', '', 'p6', 'log6'), (5, '2003-05-20', '', 'p6', 'log1'), (6, '2003-05-19', '', 'p8', 'log2'), (7, '2003-05-20', '', 'p8', 'log6'), (8, '2003-04-20', '', 'p11', 'log3'), (9, '2003-04-20', '', 'p12', 'log4'), (10, '2003-04-20', '', 'p11', 'log7'), (11, '2002-04-01', '', 'p7', 'log7');

UPDATE Segment SET etage=0 WHERE indIP='130.120.80';
UPDATE Segment SET etage=1 WHERE indIP='130.120.81';
UPDATE Segment SET etage=2 WHERE indIP='130.120.82';

UPDATE Logiciel SET prix = prix - (prix * 0.1) WHERE typeLog = 'PCNT';