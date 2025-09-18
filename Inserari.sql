-- secvente
CREATE SEQUENCE seq_jucator
  START WITH 1
  INCREMENT BY 1
  NOCACHE;

CREATE SEQUENCE seq_antrenor
  START WITH 1
  INCREMENT BY 1
  NOCACHE;

CREATE SEQUENCE seq_echipa
  START WITH 1
  INCREMENT BY 1
  NOCACHE;

CREATE SEQUENCE seq_meci
  START WITH 1
  INCREMENT BY 1
  NOCACHE;

CREATE SEQUENCE seq_stadion
  START WITH 1
  INCREMENT BY 1
  NOCACHE;
DROP SEQUENCE seq_stadion;

CREATE SEQUENCE seq_strategie
  START WITH 1
  INCREMENT BY 1
  NOCACHE;

CREATE SEQUENCE seq_sponsor
  START WITH 1
  INCREMENT BY 1
  NOCACHE;

CREATE SEQUENCE seq_arbitru
  START WITH 1
  INCREMENT BY 1
  NOCACHE;

CREATE SEQUENCE seq_competitie
  START WITH 1
  INCREMENT BY 1
  NOCACHE;

CREATE SEQUENCE seq_premiu
  START WITH 1
  INCREMENT BY 1
  NOCACHE;

CREATE SEQUENCE seq_tara
  START WITH 1
  INCREMENT BY 1
  NOCACHE;

CREATE SEQUENCE seq_regiune
  START WITH 1
  INCREMENT BY 1
  NOCACHE;
  
DROP SEQUENCE seq_jucator;
-- inserari tabele

CREATE TABLE Regiune (
    ID_regiune INT PRIMARY KEY,
    nume VARCHAR2(100),
    continent VARCHAR2(50)
);

CREATE TABLE Tara (
    ID_tara INT PRIMARY KEY,
    nume VARCHAR2(100),
    ID_regiune INT,
    cod_ISO VARCHAR2(10),
    CONSTRAINT fk_tara_regiune FOREIGN KEY (ID_regiune) REFERENCES Regiune(ID_regiune)
);

CREATE TABLE Stadion (
    ID_stadion INT PRIMARY KEY,
    nume VARCHAR2(100),
    oras VARCHAR2(100),
    capacitate INT,
    an_constructie INT,
    ID_tara INT,
    CONSTRAINT fk_stadion_tara FOREIGN KEY (ID_tara) REFERENCES Tara(ID_tara)
);

CREATE TABLE Strategie (
    ID_strategie INT PRIMARY KEY,
    nume_strategie VARCHAR2(100),
    descriere VARCHAR2(4000),
    sistem_joc VARCHAR2(50),
    nivel_risc VARCHAR2(50)
);

CREATE TABLE Echipa (
    ID_echipa INT PRIMARY KEY,
    nume VARCHAR2(100),
    data_infiintarii DATE,
    ID_stadion INT,
    ID_strategie INT,
    CONSTRAINT fk_echipa_stadion FOREIGN KEY (ID_stadion) REFERENCES Stadion(ID_stadion),
    CONSTRAINT fk_echipa_strategie FOREIGN KEY (ID_strategie) REFERENCES Strategie(ID_strategie)
);

CREATE TABLE Antrenor (
    ID_antrenor INT PRIMARY KEY,
    nume VARCHAR2(50),
    prenume VARCHAR2(50),
    data_nasterii DATE,
    nationalitate VARCHAR2(50),
    specializare VARCHAR2(100),
    data_angajare DATE,
    ID_echipa INT,
    CONSTRAINT fk_antrenor_echipa FOREIGN KEY (ID_echipa) REFERENCES Echipa(ID_echipa)
);

CREATE TABLE Jucator (
    ID_jucator INT PRIMARY KEY,
    nume VARCHAR2(50),
    prenume VARCHAR2(50),
    data_nasterii DATE,
    pozitie VARCHAR2(50),
    inaltime NUMBER(4,2),
    numar_tricou INT,
    ID_echipa INT,
    CONSTRAINT fk_jucator_echipa FOREIGN KEY (ID_echipa) REFERENCES Echipa(ID_echipa)
);

CREATE TABLE Arbitru (
    ID_arbitru INT PRIMARY KEY,
    nume VARCHAR2(50),
    prenume VARCHAR2(50),
    varsta INT,
    tara_origine VARCHAR2(50),
    nivel VARCHAR2(50)
);

CREATE TABLE Competitie (
    ID_competitie INT PRIMARY KEY,
    nume VARCHAR2(100),
    tip VARCHAR2(50),
    editie VARCHAR2(50)
);

CREATE TABLE Premiu (
    ID_premiu INT PRIMARY KEY,
    denumire VARCHAR2(100),
    suma NUMBER(15,2),
    ID_competitie INT,
    CONSTRAINT fk_premiu_competitie FOREIGN KEY (ID_competitie) REFERENCES Competitie(ID_competitie)
);

CREATE TABLE Meci (
    ID_meci INT PRIMARY KEY,
    data_meci DATE,
    scor_echipa1 INT,
    scor_echipa2 INT,
    ID_echipa1 INT,
    ID_echipa2 INT,
    ID_stadion INT,
    ID_competitie INT,
    ID_arbitru INT,
    CONSTRAINT fk_meci_echipa1 FOREIGN KEY (ID_echipa1) REFERENCES Echipa(ID_echipa),
    CONSTRAINT fk_meci_echipa2 FOREIGN KEY (ID_echipa2) REFERENCES Echipa(ID_echipa),
    CONSTRAINT fk_meci_stadion FOREIGN KEY (ID_stadion) REFERENCES Stadion(ID_stadion),
    CONSTRAINT fk_meci_competitie FOREIGN KEY (ID_competitie) REFERENCES Competitie(ID_competitie),
    CONSTRAINT fk_meci_arbitru FOREIGN KEY (ID_arbitru) REFERENCES Arbitru(ID_arbitru)
);

CREATE TABLE Participare (
    ID_jucator INT,
    ID_meci INT,
    minute_jucate INT,
    goluri INT,
    pase_decisive INT,
    cartonase_galbene INT,
    cartonase_rosii INT,
    PRIMARY KEY (ID_jucator, ID_meci),
    CONSTRAINT fk_participare_jucator FOREIGN KEY (ID_jucator) REFERENCES Jucator(ID_jucator),
    CONSTRAINT fk_participare_meci FOREIGN KEY (ID_meci) REFERENCES Meci(ID_meci)
);

CREATE TABLE Sponsor (
    ID_sponsor INT PRIMARY KEY,
    nume VARCHAR2(100),
    suma_contract NUMBER(15,2),
    data_start_contract DATE,
    data_sfarsit_contract DATE,
    ID_echipa INT,
    CONSTRAINT fk_sponsor_echipa FOREIGN KEY (ID_echipa) REFERENCES Echipa(ID_echipa)
);

--inserare regiuni

INSERT INTO Regiune (ID_regiune, nume, continent)
VALUES (1, 'Europa de Est', 'Europa');

INSERT INTO Regiune (ID_regiune, nume, continent)
VALUES (2, 'Europa de Vest', 'Europa');

INSERT INTO Regiune (ID_regiune, nume, continent)
VALUES (3, 'America de Sud', 'America');

INSERT INTO Regiune (ID_regiune, nume, continent)
VALUES (4, 'Asia de Sud-Est', 'Asia');

INSERT INTO Regiune (ID_regiune, nume, continent)
VALUES (5, 'Africa Centrala', 'Africa');

SELECT * from REGIUNE;

-- inserare tari

INSERT INTO Tara (ID_tara, nume, cod_ISO, ID_regiune)
VALUES (seq_tara.NEXTVAL, 'România', 'RO', 1);

INSERT INTO Tara (ID_tara, nume, cod_ISO, ID_regiune)
VALUES (seq_tara.NEXTVAL, 'Bulgaria', 'BG', 1);

INSERT INTO Tara (ID_tara, nume, cod_ISO, ID_regiune)
VALUES (seq_tara.NEXTVAL, 'Ucraina', 'UA', 1);

INSERT INTO Tara (ID_tara, nume, cod_ISO, ID_regiune)
VALUES (seq_tara.NEXTVAL, 'Germania', 'DE', 2);

INSERT INTO Tara (ID_tara, nume, cod_ISO, ID_regiune)
VALUES (seq_tara.NEXTVAL, 'Fran?a', 'FR', 2);

INSERT INTO Tara (ID_tara, nume, cod_ISO, ID_regiune)
VALUES (seq_tara.NEXTVAL, 'Spania', 'ES', 2);

INSERT INTO Tara (ID_tara, nume, cod_ISO, ID_regiune)
VALUES (seq_tara.NEXTVAL, 'Brazilia', 'BR', 3);

INSERT INTO Tara (ID_tara, nume, cod_ISO, ID_regiune)
VALUES (seq_tara.NEXTVAL, 'Argentina', 'AR', 3);

INSERT INTO Tara (ID_tara, nume, cod_ISO, ID_regiune)
VALUES (seq_tara.NEXTVAL, 'Japonia', 'JP', 4);

INSERT INTO Tara (ID_tara, nume, cod_ISO, ID_regiune)
VALUES (seq_tara.NEXTVAL, 'Coreea de Sud', 'KR', 4);

INSERT INTO Tara (ID_tara, nume, cod_ISO, ID_regiune)
VALUES (seq_tara.NEXTVAL, 'Nigeria', 'NG', 5);

INSERT INTO Tara (ID_tara, nume, cod_ISO, ID_regiune)
VALUES (seq_tara.NEXTVAL, 'Camerun', 'CM', 5);

SELECT * from TARA;

-- inserare stadion

INSERT INTO Stadion (ID_stadion, nume, oras, capacitate, an_constructie, ID_tara)
VALUES (seq_stadion.NEXTVAL, 'Arena Na?ional?', 'Bucure?ti', 55600, 2011, 1);

INSERT INTO Stadion (ID_stadion, nume, oras, capacitate, an_constructie, ID_tara)
VALUES (seq_stadion.NEXTVAL, 'Signal Iduna Park', 'Dortmund', 81365, 1974, 4);

INSERT INTO Stadion (ID_stadion, nume, oras, capacitate, an_constructie, ID_tara)
VALUES (seq_stadion.NEXTVAL, 'Parc des Princes', 'Paris', 47929, 1972, 5);

INSERT INTO Stadion (ID_stadion, nume, oras, capacitate, an_constructie, ID_tara)
VALUES (seq_stadion.NEXTVAL, 'Camp Nou', 'Barcelona', 99354, 1957, 6);

INSERT INTO Stadion (ID_stadion, nume, oras, capacitate, an_constructie, ID_tara)
VALUES (seq_stadion.NEXTVAL, 'Olimpiyskiy', 'Kiev', 70050, 1923, 3);

INSERT INTO Stadion (ID_stadion, nume, oras, capacitate, an_constructie, ID_tara)
VALUES (seq_stadion.NEXTVAL, 'Vasil Levski', 'Sofia', 43700, 1953, 2);

INSERT INTO Stadion (ID_stadion, nume, oras, capacitate, an_constructie, ID_tara)
VALUES (seq_stadion.NEXTVAL, 'Allianz Arena', 'Munchen', 75000, 2005, 4);

INSERT INTO Stadion (ID_stadion, nume, oras, capacitate, an_constructie, ID_tara)
VALUES (seq_stadion.NEXTVAL, 'Stade de France', 'Paris', 81338, 1998, 5);

INSERT INTO Stadion (ID_stadion, nume, oras, capacitate, an_constructie, ID_tara)
VALUES (seq_stadion.NEXTVAL, 'Maracanã', 'Rio de Janeiro', 78838, 1950, 7);

INSERT INTO Stadion (ID_stadion, nume, oras, capacitate, an_constructie, ID_tara)
VALUES (seq_stadion.NEXTVAL, 'Abuja National Stadium', 'Abuja', 60000, 2003, 11);

SELECT * from Stadion;

-- inserare strategie

INSERT INTO Strategie (ID_strategie, nume_strategie, descriere, sistem_joc, nivel_risc)
VALUES (seq_strategie.NEXTVAL, 'Atac Total', 'Accent pe ofensiv? continu?', '3-4-3', 'Mare');

INSERT INTO Strategie (ID_strategie, nume_strategie, descriere, sistem_joc, nivel_risc)
VALUES (seq_strategie.NEXTVAL, 'Tiki-Taka', 'Posesie rapid? ?i pase scurte', '4-3-3', 'Mediu');

INSERT INTO Strategie (ID_strategie, nume_strategie, descriere, sistem_joc, nivel_risc)
VALUES (seq_strategie.NEXTVAL, 'Contraatac Rapid', 'L?sarea adversarului s? atace, apoi explozie ofensiv?', '4-4-2', 'Mic');

INSERT INTO Strategie (ID_strategie, nume_strategie, descriere, sistem_joc, nivel_risc)
VALUES (seq_strategie.NEXTVAL, 'Joc Pe Flancuri', 'Exploatarea spa?iilor laterale cu centr?ri în careu', '4-2-2-2', 'Mediu');

INSERT INTO Strategie (ID_strategie, nume_strategie, descriere, sistem_joc, nivel_risc)
VALUES (seq_strategie.NEXTVAL, 'Build-up de la Portar', 'Construirea fazei înc? din propria jum?tate', '3-5-2', 'Mare');


SELECT * from Strategie;

--inserare echipa

INSERT INTO Echipa (ID_echipa, nume, data_infiintarii, ID_stadion, ID_strategie)
VALUES (seq_echipa.NEXTVAL, 'Steaua Bucure?ti', DATE '1947-06-07', 1, 1);

INSERT INTO Echipa (ID_echipa, nume, data_infiintarii, ID_stadion, ID_strategie)
VALUES (seq_echipa.NEXTVAL, 'Borussia Dortmund', DATE '1909-12-19', 2, 4);

INSERT INTO Echipa (ID_echipa, nume, data_infiintarii, ID_stadion, ID_strategie)
VALUES (seq_echipa.NEXTVAL, 'Paris Saint-Germain', DATE '1970-08-12', 3, 3);

INSERT INTO Echipa (ID_echipa, nume, data_infiintarii, ID_stadion, ID_strategie)
VALUES (seq_echipa.NEXTVAL, 'FC Barcelona', DATE '1899-11-29', 4, 2);

INSERT INTO Echipa (ID_echipa, nume, data_infiintarii, ID_stadion, ID_strategie)
VALUES (seq_echipa.NEXTVAL, 'Flamengo', DATE '1895-11-15', 9, 1);

INSERT INTO Echipa (ID_echipa, nume, data_infiintarii, ID_stadion, ID_strategie)
VALUES (seq_echipa.NEXTVAL, 'Enyimba FC', DATE '1976-01-01', 10, 5);

SELECT * from Echipa;

--inserare antrenor

INSERT INTO Antrenor (ID_antrenor, nume, prenume, data_nasterii, nationalitate, specializare, data_angajare, ID_echipa)
VALUES (seq_antrenor.NEXTVAL, 'Popescu', 'Mihai', DATE '1975-04-10', 'România', 'Antrenor Principal', DATE '2022-07-01', 1);

INSERT INTO Antrenor (ID_antrenor, nume, prenume, data_nasterii, nationalitate, specializare, data_angajare, ID_echipa)
VALUES (seq_antrenor.NEXTVAL, 'Ionescu', 'Dorin', DATE '1980-11-03', 'România', 'Antrenor Secund', DATE '2022-07-01', 1);

INSERT INTO Antrenor (ID_antrenor, nume, prenume, data_nasterii, nationalitate, specializare, data_angajare, ID_echipa)
VALUES (seq_antrenor.NEXTVAL, 'Schmidt', 'Karl', DATE '1970-06-18', 'Germania', 'Antrenor Principal', DATE '2023-01-10', 2);

INSERT INTO Antrenor (ID_antrenor, nume, prenume, data_nasterii, nationalitate, specializare, data_angajare, ID_echipa)
VALUES (seq_antrenor.NEXTVAL, 'Lemoine', 'Julien', DATE '1978-02-27', 'Fran?a', 'Antrenor Principal', DATE '2021-08-15', 3);

INSERT INTO Antrenor (ID_antrenor, nume, prenume, data_nasterii, nationalitate, specializare, data_angajare, ID_echipa)
VALUES (seq_antrenor.NEXTVAL, 'Moreau', 'Luc', DATE '1985-09-12', 'Fran?a', 'Preparator fizic', DATE '2021-08-15', 3);

INSERT INTO Antrenor (ID_antrenor, nume, prenume, data_nasterii, nationalitate, specializare, data_angajare, ID_echipa)
VALUES (seq_antrenor.NEXTVAL, 'Torres', 'Carlos', DATE '1972-03-08', 'Spania', 'Antrenor Principal', DATE '2020-01-05', 4);

INSERT INTO Antrenor (ID_antrenor, nume, prenume, data_nasterii, nationalitate, specializare, data_angajare, ID_echipa)
VALUES (seq_antrenor.NEXTVAL, 'Silva', 'Ricardo', DATE '1979-05-19', 'Brazilia', 'Antrenor Principal', DATE '2022-03-01', 5);

INSERT INTO Antrenor (ID_antrenor, nume, prenume, data_nasterii, nationalitate, specializare, data_angajare, ID_echipa)
VALUES (seq_antrenor.NEXTVAL, 'Moura', 'Felipe', DATE '1983-08-30', 'Brazilia', 'Antrenor Secund', DATE '2022-03-01', 5);

INSERT INTO Antrenor (ID_antrenor, nume, prenume, data_nasterii, nationalitate, specializare, data_angajare, ID_echipa)
VALUES (seq_antrenor.NEXTVAL, 'Okoro', 'Samuel', DATE '1980-12-10', 'Nigeria', 'Antrenor Principal', DATE '2021-04-20', 6);

SELECT * from Antrenor;

-- inserare jucator

INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Popescu', 'Andrei', DATE '2000-03-12', 'Atacant', 1.82, 9, 1);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Dumitrescu', 'Alex', DATE '1999-06-08', 'Mijloca?', 1.78, 8, 1);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Georgescu', 'Vlad', DATE '2001-01-20', 'Fundas', 1.85, 4, 1);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Stan', 'Mihai', DATE '1998-12-02', 'Portar', 1.90, 1, 1);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Iancu', 'Robert', DATE '2002-10-15', 'Atacant', 1.81, 11, 1);

INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Schneider', 'Lars', DATE '1997-02-18', 'Mijloca?', 1.80, 6, 2);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Becker', 'Tom', DATE '1999-07-11', 'Fundas', 1.86, 5, 2);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Weber', 'Paul', DATE '2000-11-30', 'Atacant', 1.84, 10, 2);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Keller', 'Erik', DATE '1998-05-22', 'Portar', 1.92, 1, 2);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Hahn', 'Felix', DATE '2001-09-03', 'Mijloca?', 1.79, 7, 2);

INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Lemoine', 'Julien', DATE '2000-04-09', 'Fundas', 1.83, 3, 3);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Morel', 'Lucas', DATE '1998-11-26', 'Mijloca?', 1.77, 6, 3);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Martin', 'Theo', DATE '2002-01-10', 'Atacant', 1.80, 9, 3);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Giraud', 'Nicolas', DATE '1997-08-14', 'Portar', 1.91, 1, 3);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Bernard', 'Jean', DATE '1999-06-07', 'Fundas', 1.85, 4, 3);

INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Torres', 'Miguel', DATE '2001-12-25', 'Atacant', 1.82, 11, 4);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Alonso', 'Javier', DATE '1998-07-30', 'Mijloca?', 1.79, 8, 4);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Ruiz', 'Carlos', DATE '2000-02-13', 'Fundas', 1.86, 5, 4);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Santos', 'Luis', DATE '1997-10-21', 'Portar', 1.88, 1, 4);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Gomez', 'Andres', DATE '1999-05-19', 'Mijloca?', 1.76, 6, 4);

INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Silva', 'João', DATE '1996-09-17', 'Fundas', 1.83, 3, 5);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Costa', 'Rafael', DATE '1998-03-29', 'Mijloca?', 1.79, 7, 5);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Oliveira', 'Pedro', DATE '2000-12-04', 'Atacant', 1.84, 10, 5);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Moura', 'Lucas', DATE '1999-01-27', 'Atacant', 1.80, 11, 5);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Ramos', 'Bruno', DATE '1997-06-16', 'Portar', 1.89, 1, 5);

INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Okoro', 'Emeka', DATE '1998-02-05', 'Atacant', 1.81, 9, 6);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Obasi', 'Chinedu', DATE '1996-08-22', 'Mijloca?', 1.77, 6, 6);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Ifeanyi', 'Uche', DATE '1997-04-12', 'Fundas', 1.85, 4, 6);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Adigun', 'Tunde', DATE '1999-11-01', 'Portar', 1.90, 1, 6);
INSERT INTO Jucator VALUES (seq_jucator.NEXTVAL, 'Eze', 'Victor', DATE '2000-07-09', 'Atacant', 1.83, 7, 6);

SELECT * from Jucator;
Truncate table jucator;
--inserare arbitrii

INSERT INTO Arbitru (ID_arbitru, nume, prenume, varsta, tara_origine, nivel)
VALUES (seq_arbitru.NEXTVAL, 'Popa', 'Iulian', 42, 'România', 'Avansat');

INSERT INTO Arbitru (ID_arbitru, nume, prenume, varsta, tara_origine, nivel)
VALUES (seq_arbitru.NEXTVAL, 'Lopez', 'Carlos', 39, 'Spania', 'Expert');

INSERT INTO Arbitru (ID_arbitru, nume, prenume, varsta, tara_origine, nivel)
VALUES (seq_arbitru.NEXTVAL, 'Muller', 'Hans', 45, 'Germania', 'Mediu');

INSERT INTO Arbitru (ID_arbitru, nume, prenume, varsta, tara_origine, nivel)
VALUES (seq_arbitru.NEXTVAL, 'Ogundele', 'Emeka', 41, 'Nigeria', 'Avansat');

INSERT INTO Arbitru (ID_arbitru, nume, prenume, varsta, tara_origine, nivel)
VALUES (seq_arbitru.NEXTVAL, 'Da Silva', 'Renato', 38, 'Brazilia', 'Mediu');

SELECT * from Arbitru;

--inserare competitie

INSERT INTO Competitie (ID_competitie, nume, tip, editie)
VALUES (seq_competitie.NEXTVAL, 'Liga Campionilor', 'Interna?ional?', '2024');

INSERT INTO Competitie (ID_competitie, nume, tip, editie)
VALUES (seq_competitie.NEXTVAL, 'Cupa României', 'Na?ional?', '2024');

INSERT INTO Competitie (ID_competitie, nume, tip, editie)
VALUES (seq_competitie.NEXTVAL, 'Superliga Brazilia', 'Na?ional?', '2024');

INSERT INTO Competitie (ID_competitie, nume, tip, editie)
VALUES (seq_competitie.NEXTVAL, 'Premier League Nigeria', 'Na?ional?', '2024');

INSERT INTO Competitie (ID_competitie, nume, tip, editie)
VALUES (seq_competitie.NEXTVAL, 'Cupa Intercontinental?', 'Interna?ional?', '2023');

SELECT * from Competitie;

--inserare premiu

INSERT INTO Premiu (ID_PREMIU, DENUMIRE, SUMA, ID_COMPETITIE)
VALUES (seq_premiu.NEXTVAL, 'Trofeu Liga Campionilor', 2000000, 1);

INSERT INTO Premiu (ID_PREMIU, DENUMIRE, SUMA, ID_COMPETITIE)
VALUES (seq_premiu.NEXTVAL, 'Cupa României - Trofeu', 100000, 2);

INSERT INTO Premiu (ID_PREMIU, DENUMIRE, SUMA, ID_COMPETITIE)
VALUES (seq_premiu.NEXTVAL, 'Superliga BR - Medalii + Bani', 500000, 3);

INSERT INTO Premiu (ID_PREMIU, DENUMIRE, SUMA, ID_COMPETITIE)
VALUES (seq_premiu.NEXTVAL, 'Trofeu Premier League Nigeria', 300000, 4);

INSERT INTO Premiu (ID_PREMIU, DENUMIRE, SUMA, ID_COMPETITIE)
VALUES (seq_premiu.NEXTVAL, 'Cupa Intercontinental? - Trofeu Aur', 1500000, 5);


SELECT * from Premiu;

--inserare meci

INSERT INTO Meci VALUES (seq_meci.NEXTVAL, DATE '2024-08-01', 2, 1, 1, 2, 1, 1, 1);
INSERT INTO Meci VALUES (seq_meci.NEXTVAL, DATE '2024-08-05', 3, 3, 3, 4, 2, 2, 2);
INSERT INTO Meci VALUES (seq_meci.NEXTVAL, DATE '2024-08-10', 1, 0, 5, 6, 3, 3, 3);
INSERT INTO Meci VALUES (seq_meci.NEXTVAL, DATE '2024-08-15', 0, 2, 2, 1, 4, 4, 4);
INSERT INTO Meci VALUES (seq_meci.NEXTVAL, DATE '2024-08-20', 2, 2, 4, 3, 5, 5, 5);
INSERT INTO Meci VALUES (seq_meci.NEXTVAL, DATE '2024-08-25', 4, 1, 6, 5, 6, 1, 1);
INSERT INTO Meci VALUES (seq_meci.NEXTVAL, DATE '2024-09-01', 1, 3, 1, 3, 7, 2, 2);
INSERT INTO Meci VALUES (seq_meci.NEXTVAL, DATE '2024-09-07', 0, 0, 2, 5, 8, 3, 3);
INSERT INTO Meci VALUES (seq_meci.NEXTVAL, DATE '2024-09-13', 2, 1, 4, 6, 9, 4, 4);
INSERT INTO Meci VALUES (seq_meci.NEXTVAL, DATE '2024-09-19', 3, 2, 3, 5, 10, 5, 5);
INSERT INTO Meci VALUES (seq_meci.NEXTVAL, DATE '2024-09-25', 1, 1, 1, 6, 1, 1, 1);
INSERT INTO Meci VALUES (seq_meci.NEXTVAL, DATE '2024-10-01', 0, 2, 2, 4, 2, 2, 2);
INSERT INTO Meci VALUES (seq_meci.NEXTVAL, DATE '2024-10-07', 2, 3, 3, 6, 3, 3, 3);
INSERT INTO Meci VALUES (seq_meci.NEXTVAL, DATE '2024-10-13', 3, 0, 5, 1, 4, 4, 4);
INSERT INTO Meci VALUES (seq_meci.NEXTVAL, DATE '2024-10-19', 1, 1, 6, 2, 5, 5, 5);

SELECT * from Meci;

--inserare participare

INSERT INTO Participare VALUES (1, 1, 90, 1, 0, 0, 0);
INSERT INTO Participare VALUES (2, 1, 88, 0, 1, 1, 0);
INSERT INTO Participare VALUES (3, 2, 75, 2, 1, 0, 0);
INSERT INTO Participare VALUES (4, 2, 60, 0, 0, 0, 0);
INSERT INTO Participare VALUES (5, 3, 90, 0, 2, 0, 0);
INSERT INTO Participare VALUES (6, 3, 90, 1, 0, 1, 0);
INSERT INTO Participare VALUES (7, 4, 30, 0, 0, 0, 0);
INSERT INTO Participare VALUES (8, 4, 90, 2, 0, 0, 1);
INSERT INTO Participare VALUES (9, 5, 89, 0, 1, 1, 0);
INSERT INTO Participare VALUES (10, 5, 76, 0, 0, 0, 0);
INSERT INTO Participare VALUES (11, 6, 90, 1, 0, 0, 0);
INSERT INTO Participare VALUES (12, 6, 58, 0, 1, 0, 0);
INSERT INTO Participare VALUES (13, 7, 90, 0, 1, 0, 0);
INSERT INTO Participare VALUES (14, 7, 84, 1, 0, 1, 0);
INSERT INTO Participare VALUES (15, 8, 72, 0, 0, 0, 0);
INSERT INTO Participare VALUES (16, 8, 90, 2, 2, 0, 0);
INSERT INTO Participare VALUES (17, 9, 90, 1, 0, 0, 0);
INSERT INTO Participare VALUES (18, 9, 90, 0, 1, 0, 0);
INSERT INTO Participare VALUES (19, 10, 85, 0, 1, 0, 0);
INSERT INTO Participare VALUES (20, 10, 90, 3, 0, 0, 1);
INSERT INTO Participare VALUES (21, 11, 90, 1, 1, 1, 0);
INSERT INTO Participare VALUES (22, 11, 66, 0, 0, 0, 0);
INSERT INTO Participare VALUES (23, 12, 90, 1, 0, 0, 0);
INSERT INTO Participare VALUES (24, 12, 87, 0, 0, 0, 0);
INSERT INTO Participare VALUES (25, 13, 45, 0, 0, 0, 0);
INSERT INTO Participare VALUES (26, 13, 90, 2, 2, 1, 0);
INSERT INTO Participare VALUES (27, 14, 90, 0, 1, 0, 1);
INSERT INTO Participare VALUES (28, 14, 90, 1, 1, 0, 0);
INSERT INTO Participare VALUES (29, 15, 90, 0, 0, 0, 0);
INSERT INTO Participare VALUES (30, 15, 60, 0, 1, 0, 0);

SELECT * from Participare;

--inserare sponsor

INSERT INTO Sponsor VALUES (seq_sponsor.NEXTVAL, 'Orange România', 500000, DATE '2023-01-01', DATE '2025-12-31', 1);
INSERT INTO Sponsor VALUES (seq_sponsor.NEXTVAL, 'Puma Germania', 650000, DATE '2022-07-01', DATE '2024-06-30', 2);
INSERT INTO Sponsor VALUES (seq_sponsor.NEXTVAL, 'Qatar Airways', 1000000, DATE '2023-08-01', DATE '2026-08-01', 3);
INSERT INTO Sponsor VALUES (seq_sponsor.NEXTVAL, 'Rakuten', 900000, DATE '2022-01-01', DATE '2025-01-01', 4);
INSERT INTO Sponsor VALUES (seq_sponsor.NEXTVAL, 'Petrobras', 700000, DATE '2023-03-01', DATE '2024-12-31', 5);
INSERT INTO Sponsor VALUES (seq_sponsor.NEXTVAL, 'GTBank', 300000, DATE '2022-05-15', DATE '2025-05-14', 6);

SELECT * from Sponsor;






















